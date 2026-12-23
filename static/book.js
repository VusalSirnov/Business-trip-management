// Bron forması: şəhər axtarışı, otellərin siyahısı və cəmi məbləğ.
// Buradakı cəm yalnız göstərmək üçündür: server qiyməti bazadan yenidən oxuyur.
import { findCities, fold, locateButton, searchBox } from "./citysearch.js";

const form = document.getElementById("book-form");
const fields = form.elements;
const list = document.getElementById("hotels");
const message = document.getElementById("hotel-message");
const sorter = document.getElementById("hotel-sort");
const { bookedId, bookedName, bookedPrice } = form.dataset; // yalnız bronu dəyişəndə
let cities = [];
let hotels = [];
let places = [];
const visitBox = document.getElementById("visits"); // bronu dəyişəndə yoxdur: yerlər səfər planındadır
const picked = new Map(JSON.parse(form.dataset.visits).map(({ id, date, times }) => [id, { date, times }]));
const TYPES = { restaurant: "Restoran", landmark: "Tanınmış yer", market: "Market" };
let chosen = form.dataset.hotel;
let direction = 1;

const text = (id, value) => { document.getElementById(id).textContent = value || "–"; };
const money = (value) => `${value.toFixed(2).replace(/\B(?=(\d{3})+(?!\d))/g, "\u00a0")} AZN`;
function el(tag, value, className) {
  const node = document.createElement(tag);
  if (value) node.textContent = value;
  if (className) node.className = className;
  return node;
}

// ---- Şəhər: siyahıdan seçiləndə id gizli sahəyə yazılır, əl ilə yazılanda adına görə tapılır
function citySearch(name, changed) {
  const input = fields[name], id = fields[`${name}_id`];
  if (input.type === "hidden") return; // bronu dəyişəndə təyinat sabitdir
  const set = (city) => {
    if (String(city?.id ?? "") === id.value) return;
    id.value = city?.id ?? "";
    changed();
  };
  searchBox(input, (query) => findCities(cities, query).map((city) => ({
    title: city.city, note: city.country,
    pick: () => { input.value = city.city; set(city); summarize(); },
  })));
  input.addEventListener("input", () => {
    const same = cities.find((c) => String(c.id) === id.value);
    if (same && fold(same.city) === fold(input.value)) return;
    set(cities.find((c) => fold(c.city) === fold(input.value)));
  });
}
citySearch("origin", summarize);
citySearch("destination", loadHotels);

// ---- Otellər
let request = 0;
async function loadHotels() {
  const mine = ++request;
  const city = fields.destination_id.value;
  hotels = [];
  places = [];
  showHotels();
  showVisits("Əvvəl hara getdiyinizi seçin.");
  if (!city && !bookedName) { message.textContent = "Əvvəl hara getdiyinizi seçin."; return; }
  message.textContent = "Otellər yüklənir…";
  try {
    if (city) {
      const response = await fetch(form.dataset.hotels.replace("/0/", `/${city}/`));
      if (!response.ok) throw new Error(`API ${response.status}`);
      const answer = await response.json();
      if (mine !== request) return; // bu arada başqa şəhər seçilib
      hotels = answer.hotels;
      places = answer.places;
    }
    // Bron edilmiş otel öz qiyməti ilə qalır, bazadan silinsə də siyahıda görünür
    if (bookedName) {
      const booked = { id: Number(bookedId), name: bookedName, address: "Hazırkı bronunuz", price: Number(bookedPrice) };
      hotels = [booked, ...hotels.filter((h) => h.id !== booked.id)];
    }
    message.textContent = hotels.length ? "" : "Bu şəhərdə hələ otel yoxdur. Başqa şəhər seçin.";
  } catch (error) {
    console.error(error);
    message.textContent = "Otellər yüklənmədi. Səhifəni yeniləyin.";
  }
  showHotels();
  showVisits("Bu şəhərdə hələ restoran və gəzməli yer yoxdur.");
}

// ---- Gediləcək yerlər: qutu seçiləndə gün və say soruşulur
function showVisits(emptyText) {
  if (!visitBox) return;
  const order = Object.keys(TYPES);
  const sorted = [...places].sort((a, b) => order.indexOf(a.place_type) - order.indexOf(b.place_type));
  visitBox.replaceChildren(...sorted.map((place) => {
    const saved = picked.get(place.id);
    const card = el("div", "", "visit");
    const label = el("label", "", "hotel");
    const box = Object.assign(el("input"), { type: "checkbox", name: "visit", value: place.id, checked: Boolean(saved) });
    const name = el("span", "", "hotel-name");
    name.append(el("strong", place.name), el("small", TYPES[place.place_type]));
    const price = el("span", "", "hotel-price");
    if (place.price) price.append(el("strong", money(place.price)), el("small", "1 nəfər, demo"));
    else price.append(el("small", place.price_info));
    label.append(box, name, price);
    const date = Object.assign(el("input"), { type: "date", name: `visit_date_${place.id}`, value: saved?.date ?? "", required: true });
    const times = Object.assign(el("input"), { type: "number", name: `visit_times_${place.id}`, min: 1, max: 99, value: saved?.times || 1, required: true });
    const day = el("label", "Hansı gün");
    day.append(date);
    const count = el("label", place.place_type === "restaurant" ? "Neçə dəfə yeyəcəyik" : "Neçə dəfə");
    count.append(times);
    const more = el("div", "", "pair");
    more.append(day, count);
    const update = () => {
      more.hidden = !box.checked;
      date.disabled = times.disabled = !box.checked; // seçilməyən yerin sahələri göndərilmir
      if (box.checked) picked.set(place.id, { date: date.value, times: times.value });
      else picked.delete(place.id);
    };
    card.addEventListener("input", update);
    update();
    card.append(label, more);
    return card;
  }));
  const note = document.getElementById("visits-message");
  note.textContent = emptyText;
  note.hidden = places.length > 0;
  summarize();
}

// Yerlərin günü səfərin tarixləri arasında qalır, boşdursa, gediş günü yazılır
function fitVisits(start, end) {
  if (!visitBox) return;
  for (const [id, visit] of picked) {
    const date = fields[`visit_date_${id}`];
    if (!date) continue;
    date.min = start;
    date.max = end;
    if (start && document.activeElement !== date && (!date.value || date.value < start || (end && date.value > end))) date.value = start;
    visit.date = date.value;
  }
  const chosenPlaces = places.filter((p) => picked.has(p.id));
  document.getElementById("sum-visits").hidden = !chosenPlaces.length;
  const people = Number(fields.travelers.value);
  let total = 0;
  const lines = chosenPlaces.map((p) => {
    const times = Number(picked.get(p.id).times);
    const cost = p.price * times * people;
    total += cost;
    const line = el("li", `${p.name}, ${times} dəfə`);
    if (cost) line.append(el("span", money(cost)));
    return line;
  });
  if (total) { const line = el("li", "Yerlər cəmi"); line.append(el("strong", money(total))); lines.push(line); }
  document.getElementById("sum-visit-list").replaceChildren(...lines);
}

function showHotels() {
  if (!hotels.some((h) => String(h.id) === chosen && h.price) && hotels.length) chosen = "";
  // Qiyməti olmayan otel həmişə sondadır
  hotels.sort((a, b) => (b.price > 0) - (a.price > 0) || (a.price - b.price) * direction);
  list.replaceChildren(...hotels.map((hotel) => {
    const card = el("label", "", "hotel");
    const radio = el("input");
    Object.assign(radio, { type: "radio", name: "hotel_id", value: hotel.id, required: true, disabled: !hotel.price, checked: String(hotel.id) === chosen });
    const name = el("span", "", "hotel-name");
    name.append(el("strong", hotel.name), el("small", hotel.address));
    const price = el("span", "", "hotel-price");
    if (hotel.price) price.append(el("strong", money(hotel.price)), el("small", "1 otaq, 1 gecə, demo"));
    else price.append(el("small", "Qiyməti yazılmayıb"));
    card.append(radio, name, price);
    return card;
  }));
  sorter.hidden = hotels.length < 2;
  message.hidden = !message.textContent || hotels.length > 0;
  summarize();
}
list.addEventListener("change", (event) => { chosen = event.target.value; });
sorter.addEventListener("click", (event) => {
  const button = event.target.closest("button");
  if (!button) return;
  direction = Number(button.dataset.sort);
  sorter.querySelectorAll("button").forEach((b) => b.setAttribute("aria-pressed", b === button));
  showHotels();
});

// ---- Xülasə
function summarize() {
  const hotel = hotels.find((h) => String(h.id) === chosen);
  fields.room_price.value = hotel?.price ?? "";
  const [start, end] = [fields.start_date.value, fields.end_date.value];
  if (start) { // qayıdış ən tezi növbəti gündür
    const next = new Date(Date.parse(start) + 86400000);
    if (!Number.isNaN(next.valueOf())) fields.end_date.min = next.toISOString().slice(0, 10);
  }
  const nights = start && end ? Math.round((Date.parse(end) - Date.parse(start)) / 86400000) : 0;
  const rooms = Number(fields.rooms.value);
  fitVisits(start, end);
  fields.rooms.max = fields.travelers.value || 100;
  text("sum-route", fields.destination.value && `${fields.origin.value || "?"} → ${fields.destination.value}`);
  text("sum-nights", nights > 0 ? `${nights} gecə` : "");
  text("sum-hotel", hotel?.name);
  const ready = hotel?.price && nights > 0 && rooms > 0;
  text("sum-math", ready ? `${money(hotel.price)} × ${nights} gecə × ${rooms} otaq` : "");
  text("sum-total", ready ? money(hotel.price * nights * rooms) : "");
}
form.addEventListener("input", summarize);
form.addEventListener("change", summarize);

// Admin işçi seçdikcə səyahətçilərin sayı ən azı seçilənlər qədər olur
form.querySelectorAll('[name="employees"]').forEach((box) => box.addEventListener("change", () => {
  const count = form.querySelectorAll('[name="employees"]:checked').length;
  if (count > Number(fields.travelers.value)) { fields.travelers.value = count; summarize(); }
}));

loadHotels();
const cityList = fetch(form.dataset.cities).then((response) => response.json()).then((answer) => answer.cities);
locateButton(fields.origin, cityList, (city) => {
  fields.origin.value = city.city;
  fields.origin_id.value = city.id;
  summarize();
});
cityList
  .then((answer) => {
    cities = answer;
    // Siyahı yüklənənə qədər şəhər yazılıbsa, indi tapılır
    for (const name of ["origin", "destination"]) {
      const input = fields[name];
      if (input.type === "hidden" || !input.value || fields[`${name}_id`].value) continue;
      input.dispatchEvent(new Event("input", { bubbles: true }));
      if (document.activeElement !== input) input.dispatchEvent(new Event("blur")); // siyahı açıq qalmasın
    }
  }).catch(console.error);
