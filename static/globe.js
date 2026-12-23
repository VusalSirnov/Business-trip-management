// Panel: ezamiyyət siyahısının filtri və 3D qlobus.
// Məlumat axını: Oracle → Flask (/api/cities, /api/trips) → JSON → markerlər və qruplar.
// Səhifə açılanda heç nə tərpənmir: kamera yalnız istifadəçinin klikindən sonra uçur.
import { findCities, findCountry, searchBox } from "./citysearch.js";

// Tünd qlobusda aydın görünsün deyə statusların açıq çalarları
const COLORS = { PLANNED: "#9fc9ff", ONGOING: "#ffb52e", COMPLETED: "#4cd08d", CANCELLED: "#ff7a68" };
const calm = matchMedia("(prefers-reduced-motion: reduce)").matches;
const box = document.getElementById("globe");
const message = document.getElementById("globe-message");
const panel = document.getElementById("trip-panel");
const rows = [...document.querySelectorAll(".trip-list li")];

const HOME_COUNTRY = "Azərbaycan";
const SURFACE = 0.0065;      // Azərbaycan qonşulardan bir az hündürdür, markerlər də bu səviyyədədir
const GROUP_GAP = 46;        // ekranda bir-birinə bundan (px) yaxın düşən şəhərlər bir qrupda göstərilir

let cities = [];
let trips = [];
let globe = null;
let filter = "all";
let country = "";        // ölkə süzgəci: boşdursa, bütün şəhərlər görünür
let selectedCity = null;
let home = null;       // ölkənin sərhədindən hesablanan mərkəz və ölçü
let level = null;      // far: qruplar, adsız, mid: adlar yer olduqca, near: bütün adlar
let markers = [];      // qlobusdakı { node, spot } cütləri
let touched = false;   // istifadəçi qlobusa toxunubsa, pəncərə dəyişəndə görünüş yerindən tərpənmir

const visibleTrips = () => trips.filter((t) => filter === "all" || t.status === filter);

// ---- Filtr: həm siyahıya, həm də qlobusa təsir edir
document.querySelectorAll("[data-filter]").forEach((button) => {
  button.addEventListener("click", () => {
    filter = button.dataset.filter;
    document.querySelectorAll("[data-filter]").forEach((b) => b.setAttribute("aria-pressed", b === button));
    rows.forEach((row) => { row.hidden = filter !== "all" && row.dataset.status !== filter; });
    document.getElementById("filter-empty").hidden = rows.some((row) => !row.hidden);
    selectCity(null);
  });
});

// Element yaradan kiçik köməkçi. textContent istifadə edirik ki,
// istifadəçinin yazdığı mətn HTML kimi icra olunmasın.
function el(tag, text, className) {
  const node = document.createElement(tag);
  if (text) node.textContent = text;
  if (className) node.className = className;
  return node;
}

// ---- Kürə həndəsəsi: şəhər vahid vektordur, iki şəhər arasındakı bucaq skalyar hasildən tapılır
const RAD = Math.PI / 180;
const vector = (lat, lng) => [
  Math.cos(lat * RAD) * Math.cos(lng * RAD), Math.cos(lat * RAD) * Math.sin(lng * RAD), Math.sin(lat * RAD),
];
const dot = (a, b) => a[0] * b[0] + a[1] * b[1] + a[2] * b[2];
const angle = (a, b) => Math.acos(Math.min(Math.max(dot(a, b), -1), 1));
const point = ([x, y, z]) => ({ lat: Math.asin(z / Math.hypot(x, y, z)) / RAD, lng: Math.atan2(y, x) / RAD });
const middle = (list) => point(list.reduce((sum, { v }) => sum.map((n, i) => n + v[i]), [0, 0, 0]));

// ---- Görünüşlər
// GeoJSON-da sıra [uzunluq, enlik]-dir. Mərkəz və ölçü sərhədin özündən hesablanır.
function measureHome(feature) {
  const points = feature.geometry.coordinates.flat(2);
  const lngs = points.map(([lng]) => lng), lats = points.map(([, lat]) => lat);
  const [west, east, south, north] = [Math.min(...lngs), Math.max(...lngs), Math.min(...lats), Math.max(...lats)];
  const lat = (south + north) / 2;
  return { lat, lng: (west + east) / 2, width: (east - west) * RAD * Math.cos(lat * RAD), height: (north - south) * RAD };
}
const halfView = () => Math.tan(globe.camera().fov / 2 * RAD);
const aspect = () => box.clientWidth / box.clientHeight;

// Ölkənin ekrana bütöv sığdığı kamera mövqeyi (eni dar telefonda kamera uzaqlaşır)
function homeView() {
  const size = Math.max(home.height, home.width / aspect());
  return { lat: home.lat, lng: home.lng, altitude: size * 1.3 / 2 / halfView() };
}
// Bütün qlobusun ekrana sığdığı məsafə
function worldView() {
  const edge = 0.88 * halfView() * Math.min(1, aspect());
  return { lat: 30, lng: 44, altitude: Math.sqrt(1 + 1 / edge ** 2) - 1 };
}
function limitZoom() {
  const radius = globe.getGlobeRadius();
  globe.controls().minDistance = radius * (1 + homeView().altitude * 0.45);
  globe.controls().maxDistance = radius * (1 + worldView().altitude * 1.25);
}

// ---- Sürət: qlobus yalnız hərəkət olanda çəkilir, dayananda prosessor və videokart dincəlir
let onScreen = true;
let awake = true; // yeni qlobus işlək vəziyyətdə yaranır
let sleepTimer = 0;
function sleep() {
  clearTimeout(sleepTimer);
  awake = false;
  globe.pauseAnimation();
}
function wake() {
  if (!globe || !onScreen) return;
  clearTimeout(sleepTimer);
  sleepTimer = setTimeout(sleep, 700); // hərəkətin sönməsinə vaxt qalır
  if (awake) return;
  awake = true; // əvvəlcə yazılır: resumeAnimation dərhal onZoom → wake çağıra bilər
  globe.resumeAnimation();
}

// ---- Siyahı həmişə birincidir: istifadəçi ona toxunanda qlobusun ağır işi gözləyir
const pause = (ms) => new Promise((done) => setTimeout(done, ms));
let listUsed = -Infinity;
for (const type of ["pointermove", "pointerdown", "focusin", "touchstart"]) {
  document.querySelector(".board").addEventListener(type, () => { listUsed = performance.now(); }, { passive: true });
}
async function listFree() {
  await pause(30); // əvvəlcə brauzer ekranı çəksin və klikləri işləsin
  while (performance.now() - listUsed < 1000) await pause(100);
}

// Ölkələrin forması countries.bin faylında hazırdır: brauzerdə hesablanması 6 saniyə çəkirdi.
// Fayl: 6 ədəd (3 hissənin nöqtə və indeks sayı), sonra nöqtələr (Float32), sonra indekslər (Uint16).
// Hissələr: yan divarlar, üst səthlər, sərhəd xətləri. Azərbaycan burada yoxdur, onu globe.gl çəkir.
async function addCountries(buffer) {
  let land;
  const find = () => globe.scene().traverse((o) => { if (o.__globeObjType === "polygon" && o.children[0].geometry?.index) land = o; });
  while (find(), !land) await pause(20); // globe.gl Azərbaycanı bir az sonra qurur
  const [surface, border] = land.children;
  // three.js siniflərini hazır obyektdən götürürük: globe.gl onları ayrıca vermir
  const Geometry = Object.getPrototypeOf(surface.geometry.constructor);
  const Points = surface.geometry.attributes.position.constructor;
  const Index = surface.geometry.index.constructor;
  const paint = (material, color) => { material.color.set(color); return material; };
  const layers = [
    [surface.constructor, paint(land.__defaultSideMaterial, "#2b525b")],
    [surface.constructor, paint(land.__defaultCapMaterial.clone(), "#4d7b80")],
    [border.constructor, paint(border.material.clone(), "#7ba3a4")],
  ];
  const sizes = new Uint32Array(buffer, 0, 6);
  let offset = 24;
  const read = (Kind, length) => { const part = new Kind(buffer, offset, length); offset += part.byteLength; return part; };
  const points = layers.map((_, i) => read(Float32Array, sizes[i * 2] * 3));
  layers.forEach(([Kind, material], i) => {
    const geometry = new Geometry();
    geometry.setAttribute("position", new Points(points[i], 3));
    geometry.setIndex(new Index(read(Uint16Array, sizes[i * 2 + 1]), 1));
    land.parent.add(new Kind(geometry, material));
  });
}

// ---- Kinematik uçuş: böyük dairə üzrə gedir, uzaq şəhərə uçanda əvvəl qalxır, sonra enir.
// Yalnız klikdən sonra başlayır, istifadəçi qlobusa toxunan kimi dayanır.
let flight = 0;
function fly(target) {
  cancelAnimationFrame(flight);
  touched = true;
  const from = globe.pointOfView();
  const [a, b] = [vector(from.lat, from.lng), vector(target.lat, target.lng)];
  const way = angle(a, b);
  const zoom = Math.log(target.altitude / from.altitude);
  const lift = Math.max(0, way * 0.8 - Math.max(from.altitude, target.altitude) * 0.5);
  const duration = Math.min(700 + way * 800 + Math.abs(zoom) * 260, 2600);
  const begin = performance.now();
  const tick = (now) => {
    wake();
    const part = calm ? 1 : Math.min(Math.max((now - begin) / duration, 0), 1);
    const t = part < 0.5 ? 4 * part ** 3 : 1 - (2 - 2 * part) ** 3 / 2; // yavaş başlayır, yavaş dayanır
    // Slerp: iki vektor arasında kürənin səthi ilə hərəkət
    const s = Math.sin(way) || 1;
    const [k, m] = way < 1e-4 ? [1 - t, t] : [Math.sin((1 - t) * way) / s, Math.sin(t * way) / s];
    globe.pointOfView({
      ...point(a.map((n, i) => n * k + b[i] * m)),
      altitude: from.altitude * Math.exp(zoom * t) + lift * Math.sin(Math.PI * t),
    }, 0);
    if (part < 1) flight = requestAnimationFrame(tick);
  };
  flight = requestAnimationFrame(tick);
}
for (const type of ["pointerdown", "wheel"]) {
  box.addEventListener(type, () => { cancelAnimationFrame(flight); touched = true; wake(); }, { capture: true, passive: true });
}

document.querySelectorAll("[data-map]").forEach((button) => {
  button.addEventListener("click", () => {
    if (!globe) return;
    setCountry("");
    selectCity(null);
    fly(button.dataset.map === "home" ? homeView() : worldView());
  });
});

// ---- Marker seçiləndə açılan panel
function selectCity(cityId) {
  selectedCity = cityId;
  const city = cities.find((c) => c.id === cityId);
  const cityTrips = visibleTrips().filter((t) => t.city_id === cityId);
  panel.hidden = !city;
  rows.forEach((row) => row.classList.toggle("selected", cityTrips.some((t) => String(t.id) === row.dataset.trip)));
  refresh(true);
  if (!city) return;

  const close = el("button", "Bağla", "link");
  close.addEventListener("click", () => selectCity(null));
  const head = el("div", "", "panel-head");
  head.append(el("h2", city.city), close);
  const office = cities.find((c) => c.office);
  const km = office ? String(Math.round(angle(office.v, city.v) * 6371)).replace(/\B(?=(\d{3})+$)/g, " ") : null;
  const where = el("p", [city.country, city.continent].filter(Boolean).join(", "));
  if (km && !city.office) where.append(el("small", `. ${office.city}dan ${km} km`));
  const counts = el("ul", "", "chips");
  for (const [key, label] of [["landmarks", "tanınmış yer"], ["hotels", "otel"], ["markets", "market"], ["restaurants", "restoran"]]) {
    if (city[key]) counts.append(el("li", `${city[key]} ${label}`));
  }
  panel.replaceChildren(head, where, counts);

  cityTrips.forEach((trip) => {
    const item = el("div", "", "panel-trip");
    const link = el("a", trip.purpose);
    link.href = `/trips/${trip.id}`;
    item.append(
      el("span", trip.status_label, `status ${trip.status.toLowerCase()}`), link,
      el("span", `${trip.dates}, ${trip.people} işçi`),
      el("span", `Büdcə ${trip.budget}, xərc ${trip.spent}`),
    );
    panel.append(item);
  });
  const actions = el("div", "", "actions");
  const scene = el("a", "Şəhəri 3D-də aç", "button primary");
  scene.href = `/cities/${cityId}`;
  actions.append(scene);
  if (!city.office) {
    const book = el("a", "Səfər bron et", "button primary");
    book.href = `${box.dataset.book}?city=${cityId}`;
    actions.prepend(book);
    scene.classList.remove("primary");
  }
  panel.append(actions);
}

function visit(city) {
  if (country && city.country !== country) setCountry(""); // axtarışla başqa ölkəyə gedilir
  selectCity(city.id);
  if (!globe) return;
  const altitude = city.country === HOME_COUNTRY ? homeView().altitude * 0.7 : 0.32;
  // Telefonda panel aşağıdadır: şəhər onun altında qalmasın deyə mərkəz bir az cənuba çəkilir
  const shift = box.clientWidth < 640 ? altitude * halfView() * 0.45 / RAD : 0;
  fly({ lat: city.latitude - shift, lng: city.longitude, altitude });
}

// ---- Qruplaşma: yer kürəsində yox, ekranda neçə piksel aralı göründüklərinə baxılır
function group(list, altitude) {
  const near = Math.cos(GROUP_GAP * 2 * altitude * halfView() / box.clientHeight);
  const groups = [];
  for (const city of list) {
    const found = groups.find(([lead]) => dot(lead.v, city.v) > near);
    if (found) found.push(city);
    else groups.push([city]);
  }
  return groups;
}

// Qrupun başında vacib şəhər durur: seçilmiş, səfəri olan, ofis, sonra əhalisi çox olan
function ranked() {
  const status = new Map();
  visibleTrips().forEach((t) => {
    // Bir şəhərə bir neçə səfər varsa, davam edənin rəngi üstün tutulur.
    if (!status.has(t.city_id) || t.status === "ONGOING") status.set(t.city_id, t.status);
  });
  const weight = (c) => (c.id === selectedCity ? 4e9 : 0) + (status.has(c.id) ? 2e9 : 0) + (c.office ? 1e9 : 0) + c.population;
  return cities.filter((c) => !country || c.country === country).map((city) => ({ city, status: status.get(city.id), weight: weight(city) }))
    .sort((a, b) => b.weight - a.weight).map(({ city, status: s }) => Object.assign(city, { status: s }));
}

const spots = new Map(); // eyni marker üçün eyni obyekt: qlobus düyməni yenidən yaratmır
let shownKey = "";
function refresh(force = false) {
  if (!globe) return;
  wake();
  const { lat, lng, altitude } = globe.pointOfView();
  const fit = homeView().altitude;
  const next = altitude < fit * 1.7 ? "near" : altitude < 1 ? "mid" : "far";
  // Yaxında yalnız baxılan yerin ətrafı çəkilir. Kamera az tərpənibsə, heç nə yenidən hesablanmır.
  const reach = altitude < 1 ? altitude * 1.6 + 0.1 : Math.PI;
  const step = reach / 4 / RAD;
  const cell = altitude < 1 ? `${Math.round(lat / step)},${Math.round(lng * Math.cos(lat * RAD) / step)}` : "";
  const key = `${Math.round(Math.log(altitude) / Math.log(1.15))}|${cell}`;
  if (!force && key === shownKey) return queueLabels();
  shownKey = key;
  if (next !== level || force) {
    level = next;
    box.dataset.level = level;
  }
  const eye = vector(lat, lng);
  const atHome = level !== "far" && angle(eye, vector(home.lat, home.lng)) < 0.1;
  document.querySelectorAll("[data-map]").forEach((b) => b.setAttribute("aria-pressed", b.dataset.map === "world" ? level === "far" : atHome));
  const around = ranked().filter((c) => altitude >= 1 || angle(eye, c.v) < reach);
  const data = group(around, altitude).map((members) => {
    const lead = members[0];
    const id = [lead.id, members.length, lead.status, lead.id === selectedCity].join("|");
    if (!spots.has(id)) spots.set(id, { lat: lead.latitude, lng: lead.longitude, lead });
    return Object.assign(spots.get(id), { members });
  });
  const wanted = new Set(data);
  markers = markers.filter(({ spot }) => wanted.has(spot));
  globe.htmlElementsData(data);
  queueLabels();
}

// ---- Adların yeri: uzaqdan adlar görünmür, yaxınlaşanda hər ad boş tərəfə qoyulur, yer yoxdursa yalnız nöqtə qalır
const SIDES = {
  right: (x, y, w, h, r) => [x + r, y - h / 2], left: (x, y, w, h, r) => [x - r - w, y - h / 2],
  top: (x, y, w, h, r) => [x - w / 2, y - r - h], bottom: (x, y, w, h, r) => [x - w / 2, y + r],
};
const hits = (a, b) => a[0] < b[2] + 2 && b[0] < a[2] + 2 && a[1] < b[3] + 2 && b[1] < a[3] + 2;

function placeLabels() {
  // Uzaqdan adlar göstərilmir, ona görə yer axtarmağa ehtiyac yoxdur
  if (level === "far") return markers.forEach(({ node }) => { node.lastChild.style.visibility = "hidden"; });
  globe.camera().updateMatrixWorld(); // kamera indicə tərpənibsə, köhnə mövqe ilə hesablamasın
  const rank = new Map(globe.htmlElementsData().map((spot, i) => [spot, i]));
  const shown = markers.filter(({ node }) => node.isConnected && node.style.visibility !== "hidden")
    .sort((a, b) => rank.get(a.spot) - rank.get(b.spot))
    .map((marker) => {
      const { x, y } = globe.getScreenCoords(marker.spot.lat, marker.spot.lng, SURFACE);
      const label = marker.node.lastChild;
      marker.size ??= [label.offsetWidth, label.offsetHeight]; // ölçü bir dəfə oxunur
      const r = marker.spot.members.length > 1 ? 18 : 12;
      return { ...marker, label, x, y, r, dot: [x - r + 3, y - r + 3, x + r - 3, y + r - 3] };
    });
  const taken = [];
  shown.forEach(({ node, label, size: [w, h], x, y, r }, i) => {
    const area = (side) => {
      const [left, top] = SIDES[side](x, y, w, h, r);
      const place = [left, top, left + w, top + h];
      if (left < 4 || left + w > box.clientWidth - 4) return null;
      return shown.some((other, k) => k !== i && hits(place, other.dot)) || taken.some((other) => hits(place, other)) ? null : place;
    };
    // Hazırkı tərəf birinci yoxlanır ki, xəritə hərəkət edəndə adlar o yan-bu yana tullanmasın.
    const side = [node.dataset.side, ...Object.keys(SIDES)].find((name) => name && area(name));
    if (side) { taken.push(area(side)); node.dataset.side = side; }
    label.style.visibility = side ? "" : "hidden";
  });
}
// Adlar markerlə birgə hərəkət edir, tərəfi isə saniyədə ən çox 10 dəfə yenidən seçilir
let labelTimer = 0;
const queueLabels = () => { labelTimer ||= setTimeout(() => { labelTimer = 0; placeLabels(); }, 100); };

// ---- Marker: tək şəhər nöqtə və ad, qrup isə içində say olan dairədir
function makeMarker(spot) {
  const { lead, members } = spot;
  const many = members.length > 1;
  const node = el("button", "", ["marker", many && "cluster", lead.office && "office", lead.id === selectedCity && "selected"].filter(Boolean).join(" "));
  node.append(el("i", many ? String(members.length) : ""), el("span", lead.city));
  node.setAttribute("aria-label", many ? `${lead.city} və ətrafında daha ${members.length - 1} şəhər: yaxınlaşdır` : `${lead.city}, ${lead.country}`);
  node.dataset.city = lead.id;
  if (lead.status) node.style.setProperty("--dot", COLORS[lead.status]);
  node.addEventListener("pointerdown", (event) => event.stopPropagation());
  node.addEventListener("click", () => {
    if (spot.members.length > 1) openGroup(spot.members);
    else visit(lead);
  });
  markers = markers.filter((marker) => marker.spot !== spot);
  markers.push({ node, spot });
  return node;
}

// Qrupa klik: qrup ayrı-ayrı şəhərlərə bölünənə qədər yaxınlaşırıq
function openGroup(members) {
  const least = homeView().altitude * 0.5;
  let { altitude } = globe.pointOfView();
  const parts = Math.min(members.length, 4);
  do altitude *= 0.75; while (altitude > least && group(members, altitude).length < parts);
  selectCity(null);
  fly({ ...middle(members), altitude: Math.max(altitude, least) });
}

// ---- Axtarış: şəhər ona uçurur, ölkə isə bütün şəhərlərini ekrana sığdırır
function visitCountry({ country, cities: list }) {
  selectCity(null);
  if (!globe) return;
  if (country === HOME_COUNTRY) return fly(homeView());
  const center = middle(list);
  const size = Math.max(...list.map((c) => angle(vector(center.lat, center.lng), c.v)));
  fly({ ...center, altitude: Math.min(Math.max(size * 1.4 / halfView() / Math.min(1, aspect()), 0.3), 1.8) });
}
// ---- Ölkə süzgəci: yalnız həmin ölkənin şəhərləri qalır və qlobus ora uçur
const countrySelect = document.getElementById("globe-country");
function setCountry(name) {
  country = name;
  countrySelect.value = name;
  document.getElementById("city-count").textContent = `${cities.filter((c) => !name || c.country === name).length} şəhər`;
}
countrySelect.addEventListener("change", () => {
  setCountry(countrySelect.value);
  if (country) visitCountry({ country, cities: cities.filter((c) => c.country === country) });
  else { selectCity(null); if (globe) fly(worldView()); }
});

const search = document.getElementById("globe-search");
searchBox(search, (text) => {
  const land = findCountry(cities, text);
  return [
    ...(land ? [{ title: land.country, note: `ölkə, ${land.cities.length} şəhər`, pick: () => { search.value = land.country; setCountry(land.country); visitCountry(land); } }] : []),
    ...findCities(cities, text).map((city) => ({ title: city.city, note: city.country, pick: () => { search.value = city.city; visit(city); } })),
  ];
});

async function load(url, kind = "json") {
  const response = await fetch(url);
  if (!response.ok) throw new Error(`${url} ${response.status}`);
  return response[kind]();
}
const loadScript = (src) => new Promise((done, fail) => {
  document.head.append(Object.assign(document.createElement("script"), { src, onload: done, onerror: fail }));
});

async function start() {
  const shapes = load(box.dataset.countries, "arrayBuffer");
  shapes.catch(() => {}); // xəta aşağıda, await shapes sətrində tutulur
  const [cityAnswer, tripAnswer, homeLand] = await Promise.all(
    [box.dataset.cities, box.dataset.trips, box.dataset.home].map((url) => load(url)));
  cities = cityAnswer.cities.map((city) => ({ ...city, v: vector(city.latitude, city.longitude) }));
  trips = tripAnswer.trips;
  countrySelect.append(...[...new Set(cities.map((c) => c.country))].sort((a, b) => a.localeCompare(b, "az")).map((name) => new Option(name, name)));
  setCountry("");

  home = measureHome(homeLand);
  const buffer = await shapes;
  await listFree();
  await loadScript(box.dataset.lib);
  await listFree();

  try {
    globe = new Globe(box, { animateIn: false });
  } catch (error) {
    console.warn(error);
    message.textContent = "Bu brauzer 3D qlobusu göstərə bilmir. Şəhərləri axtarışla tapa bilərsiniz.";
    return;
  }
  box.style.visibility = "hidden"; // yarımçıq qlobus görünməsin
  globe
    .backgroundColor("rgba(0,0,0,0)")
    .atmosphereColor("#a8d4da")
    .atmosphereAltitude(0.17)
    .polygonsData([homeLand])
    .polygonCapColor(() => "#d8a840")
    .polygonSideColor(() => null) // yan divar yaxından sahili örtürdü
    .polygonStrokeColor(() => "#fff3cf")
    .polygonAltitude(SURFACE)
    .polygonsTransitionDuration(0)
    .enablePointerInteraction(false) // markerlər adi düymədir, ölkələrin üstündə siçan axtarmaq lazım deyil
    .htmlElement(makeMarker)
    .htmlAltitude(SURFACE)
    .htmlTransitionDuration(0)
    .htmlElementVisibilityModifier((node, visible) => { node.style.visibility = visible ? "visible" : "hidden"; });

  globe.globeMaterial().color.set("#15323f");
  globe.controls().enableZoom = true;
  globe.renderer().setPixelRatio(Math.min(devicePixelRatio, 1.5));
  // Qlobus ekranda görünməyəndə çəkilmir: telefonda sürüşdürmə axıcı qalır
  new IntersectionObserver(([entry]) => {
    onScreen = entry.isIntersecting;
    if (onScreen) wake();
    else sleep();
  }).observe(box);
  document.addEventListener("visibilitychange", wake);

  const fit = () => {
    globe.width(box.clientWidth).height(box.clientHeight);
    limitZoom();
    if (!touched) globe.pointOfView(worldView(), 0);
    refresh(true);
  };
  await addCountries(buffer);
  await listFree();
  fit();
  globe.onZoom(() => refresh());
  new ResizeObserver(fit).observe(box);
  message.hidden = true;
  box.style.visibility = "";
  // Yüklənmə vaxtı axtarılan şəhər və ya ölkə
  const wanted = cities.find((c) => c.id === selectedCity);
  if (wanted) visit(wanted);
  else if (country) visitCountry({ country, cities: cities.filter((c) => c.country === country) });
  setTimeout(queueLabels, 60); // markerlər səhifəyə əlavə olunandan sonra
}

start().catch((error) => {
  console.error(error);
  message.hidden = false;
  message.textContent = "Qlobus yüklənmədi. Ezamiyyətlər siyahıda görünür.";
});
