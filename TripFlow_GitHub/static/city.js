// Şəhər səhifəsi: məkanları yükləyir, siyahını, kartları və məlumat panelini göstərir.
// 3D hissə ayrıca scene.js faylındadır və yalnız lazım olanda yüklənir.

import { fillPlan, watchTotal } from "./plan.js";

const box = document.getElementById("scene");
const cards = document.getElementById("cards");
const message = document.getElementById("scene-message");
const panel = document.getElementById("place-panel");
const list = document.getElementById("place-list");

const placeDialog = document.getElementById("place-dialog");
const planDialog = document.getElementById("plan-dialog");
const deleteDialog = document.getElementById("delete-dialog");

const TYPES = { landmark: "Tanınmış yer", hotel: "Otel", market: "Market", restaurant: "Restoran" };
let places = [];
let trips = []; // istifadəçinin bu şəhərə olan, hələ bitməmiş ezamiyyətləri
let center = null;
let look = null; // şəhərin üslubu və təbiəti
let selectedId = null;
let view = "scene";
let scene = null;

function el(tag, text, className) {
  const node = document.createElement(tag);
  if (text) node.textContent = text;
  if (className) node.className = className;
  return node;
}

// ---- Məlumat: /api/cities/<id>/places → Flask → Oracle
// version: cavab gələnə qədər başqa dəyişiklik olubsa, köhnəlmiş cavab atılır.
let version = 0;
let loading = 0;
async function loadPlaces() {
  const mine = ++version;
  loading++;
  try {
    const response = await fetch(box.dataset.api, { cache: "no-store" });
    if (!response.ok) throw new Error(`API ${response.status}`);
    const answer = await response.json();
    if (mine === version) ({ places, center, look } = answer);
  } finally {
    loading--;
  }
}

// ---- Paneldə və kartda eyni məlumat göstərilir
function placeDetails(place) {
  const type = el("span", TYPES[place.place_type]);
  if (place.place_type !== "landmark") type.append(" ", el("span", "Nümunə", "demo-tag"));
  const nodes = [type, el("span", place.address)];
  if (place.price_info) nodes.push(el("strong", place.price_info));
  if (!place.footprint) nodes.push(el("small", "Şəhərdə boş yer qalmadığı üçün 3D binası yoxdur."));
  const bookable = place.place_type === "hotel" && place.price > 0;
  if (bookable) {
    const book = el("a", "Bu oteli bron et", "button primary");
    book.href = `${box.dataset.book}&hotel=${place.id}`;
    nodes.push(book);
  }
  if (trips.length) {
    const plan = el("button", "Plana əlavə et", bookable ? "" : "primary");
    plan.addEventListener("click", () => openPlanDialog(place));
    nodes.push(plan);
  } else if (!bookable) {
    const create = el("a", "Plana əlavə etmək üçün əvvəl səfər bron edin");
    create.href = box.dataset.book;
    nodes.push(create);
  }
  if (place.can_edit) {
    const actions = el("div", "", "actions");
    const edit = el("button", "Redaktə et", "link");
    const remove = el("button", "Sil", "link");
    edit.addEventListener("click", () => openPlaceDialog(place));
    remove.addEventListener("click", () => openDeleteDialog(place));
    actions.append(edit, remove);
    nodes.push(actions);
  }
  return nodes;
}

function render() {
  list.replaceChildren(...Object.entries(TYPES).flatMap(([type, title]) => {
    const group = places.filter((place) => place.place_type === type);
    if (!group.length) return [];
    return [el("li", `${title} (${group.length})`, "list-title"), ...group.map((place) => {
      const item = el("li");
      const button = el("button", "", type);
      button.setAttribute("aria-pressed", place.id === selectedId);
      button.append(el("strong", place.name), el("span", place.price_info ?? ""));
      button.addEventListener("click", () => select(place.id));
      item.append(button);
      return item;
    })];
  }));
  if (!places.length) list.append(el("li", "Bu şəhər üçün hələ məkan yoxdur.", "empty"));

  cards.replaceChildren(...places.map((place) => {
    const card = el("article", "", `card ${place.place_type}${place.id === selectedId ? " selected" : ""}`);
    card.append(el("h2", place.name), ...placeDetails(place));
    return card;
  }));

  const place = places.find((p) => p.id === selectedId);
  panel.hidden = !place || view !== "scene";
  if (panel.hidden) return;
  const close = el("button", "Bağla", "link");
  close.addEventListener("click", () => select(null));
  const head = el("div", "", "panel-head");
  head.append(el("h2", place.name), close);
  panel.replaceChildren(head, ...placeDetails(place));
}

// Yalnız klikdən çağırılır: kamera binaya yaxınlaşır və bina canlanır. grow: bina indicə əlavə olunub.
function select(id, grow = false) {
  selectedId = id;
  scene?.highlight(id, true, grow);
  render();
  cards.querySelector(".selected")?.scrollIntoView({ block: "nearest" });
}

// ---- Məkan əlavə etmək, dəyişmək və silmək
// Dəyişiklikdən sonra siyahı bazadan yenidən oxunur, səhnə isə yalnız fərqi göstərir.
async function refresh(selected = selectedId, grow = false) {
  await loadPlaces();
  scene?.sync(places);
  select(places.some((p) => p.id === selected) ? selected : null, grow);
}

async function send(method, url, body) {
  const response = await fetch(url, { method, body });
  const answer = await response.json().catch(() => ({}));
  if (!response.ok) throw new Error(answer.error ?? "Saxlanmadı. Yenidən cəhd edin.");
  return answer;
}

// Dialoqdakı formanı göndərir: xəta olsa dialoq açıq qalır və səbəbi göstərir.
function openDialog(dialog, action) {
  const form = dialog.querySelector("form");
  const notice = form.querySelector(".notice");
  const submit = form.querySelector("button:not([type])");
  notice.hidden = true;
  form.onsubmit = async (event) => {
    event.preventDefault();
    submit.disabled = true; // iki dəfə klik iki sorğu göndərməsin
    try {
      await action(form);
      dialog.close();
    } catch (error) {
      notice.textContent = error.message;
      notice.hidden = false;
    } finally {
      submit.disabled = false;
    }
  };
  dialog.showModal();
}

function openPlaceDialog(place) {
  const form = placeDialog.querySelector("form");
  document.getElementById("place-dialog-title").textContent = place ? "Məkanı redaktə et" : "Yeni məkan";
  form.reset();
  if (place) {
    for (const key of ["name", "address", "price_info", "place_type", "variant"]) form.elements[key].value = place[key] ?? "";
  }
  showVariant();
  openDialog(placeDialog, async () => {
    const body = new FormData(form);
    const { id } = place
      ? await send("PUT", `/api/places/${place.id}`, body)
      : await send("POST", box.dataset.api, body);
    await refresh(id, !place);
  });
}

// ---- Səfər planı
async function loadTrips() {
  const response = await fetch(box.dataset.trips);
  if (!response.ok) throw new Error(`API ${response.status}`);
  trips = (await response.json()).trips.filter((trip) => String(trip.city_id) === box.dataset.city
    && ["PLANNED", "ONGOING"].includes(trip.status));
}

let planTrip = new URLSearchParams(location.search).get("trip"); // ezamiyyətin səhifəsindən gəlibsə
const planForm = planDialog.querySelector("form");
watchTotal(planForm);

function openPlanDialog(place) {
  document.getElementById("plan-dialog-title").textContent = place.name;
  const select = planForm.elements.trip_id;
  select.replaceChildren(...trips.map((trip) => new Option(`${trip.purpose}, ${trip.dates}`, trip.id)));
  if (trips.some((trip) => String(trip.id) === planTrip)) select.value = planTrip;
  planForm.elements.place_id.value = place.id;
  const fill = () => fillPlan(planForm, place, trips.find((trip) => String(trip.id) === select.value));
  select.onchange = fill;
  fill();
  openDialog(planDialog, async () => {
    planTrip = select.value;
    const { trip } = await send("POST", `/api/trips/${planTrip}/plan`, new FormData(planForm));
    const status = document.getElementById("plan-status");
    const link = el("a", "Planı aç");
    link.href = trip;
    status.replaceChildren(`${place.name} plana əlavə olundu. `, link);
    status.hidden = false;
    status.scrollIntoView({ block: "nearest" });
  });
}

// "3D görünüş" yalnız tanınmış yer üçün seçilir
function showVariant() {
  const form = placeDialog.querySelector("form");
  document.getElementById("variant-field").hidden = form.elements.place_type.value !== "landmark";
}
placeDialog.querySelector("form").elements.place_type.addEventListener("change", showVariant);

function openDeleteDialog(place) {
  document.getElementById("delete-text").textContent = `"${place.name}" və onun 3D binası silinəcək.`;
  openDialog(deleteDialog, async () => {
    await send("DELETE", `/api/places/${place.id}`);
    await refresh();
  });
}

document.getElementById("add-place")?.addEventListener("click", () => openPlaceDialog(null));
document.querySelectorAll("[data-close]").forEach((b) => b.addEventListener("click", () => b.closest("dialog").close()));

// ---- Bazanı izləmək: SQL Developer-də COMMIT edilən dəyişiklik özü görünür
// Yeni bina animasiyasız, kamera isə yerindən tərpənmədən yenilənir: istifadəçi heç nəyə klikləməyib.
const POLL_MS = 5000;
const syncStatus = document.getElementById("sync-status");

async function poll() {
  // Səhifə görünmürsə və ya forma açıqdırsa, bazanı narahat etmirik.
  if (document.hidden || loading || document.querySelector("dialog[open]")) return;
  const before = JSON.stringify(places);
  try {
    await loadPlaces();
    syncStatus.textContent = "Məkanlar bazadan avtomatik yenilənir.";
  } catch (error) {
    console.error(error);
    syncStatus.textContent = "Baza ilə əlaqə yoxdur, yenidən cəhd edilir.";
    return;
  }
  if (JSON.stringify(places) === before) return;
  if (!places.some((p) => p.id === selectedId)) selectedId = null; // seçilmiş məkan silinib
  scene?.sync(places);
  scene?.highlight(selectedId);
  render();
}

// ---- Maşınlar, qayıq və fırlanan binalar yalnız bu düymədən sonra hərəkət edir
const aliveButton = document.getElementById("alive");
function setAlive(on) {
  aliveButton.setAttribute("aria-pressed", on);
  aliveButton.textContent = on ? "Dayandır" : "Şəhəri canlandır";
  scene?.live(on);
}
aliveButton.addEventListener("click", () => setAlive(aliveButton.getAttribute("aria-pressed") !== "true"));

// ---- 3D səhnə və kartlar arasında keçid
async function showView(name) {
  view = name;
  document.querySelectorAll("[data-view]").forEach((b) => b.setAttribute("aria-pressed", b.dataset.view === name));
  box.hidden = name !== "scene";
  aliveButton.hidden = name !== "scene" || !scene;
  if (name !== "scene") setAlive(false);
  cards.hidden = name !== "cards";
  message.hidden = true;
  document.getElementById("slow-hint").hidden = true;
  render();
  if (name !== "scene" || scene) return;
  message.hidden = false;
  try {
    const { buildScene } = await import("./scene.js");
    if (view !== "scene" || scene) return; // yüklənərkən görünüş dəyişib
    scene = buildScene(box, center, places, look, select);
    aliveButton.hidden = false;
    scene.highlight(selectedId);
    message.hidden = true;
    document.getElementById("slow-hint").hidden = !scene.slow;
  } catch (error) {
    console.error(error);
    await showView("cards");
    document.querySelector('[data-view="scene"]').disabled = true; // WebGL yoxdur
  }
}
document.querySelectorAll("[data-view]").forEach((b) => b.addEventListener("click", () => showView(b.dataset.view)));

try {
  await Promise.all([loadPlaces(), loadTrips()]);
  await showView(matchMedia("(max-width: 860px)").matches ? "cards" : "scene");
  syncStatus.textContent = "Məkanlar bazadan avtomatik yenilənir.";
  setInterval(poll, POLL_MS);
  document.addEventListener("visibilitychange", poll); // SQL Developer-dən qayıdanda dərhal
} catch (error) {
  console.error(error);
  message.textContent = "Məkanlar yüklənmədi. Səhifəni yeniləyin.";
}
