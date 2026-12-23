// Ezamiyyət forması: təyinat üçün şəhər axtarışı və xülasə.
// Bu fayl olmasa da forma işləyir: təyinat adi mətn sahəsidir.
import { distance, findCities, fold, locateButton, searchBox } from "./citysearch.js";

const form = document.getElementById("trip-form");
const fields = form.elements;
const text = (id, value) => { document.getElementById(id).textContent = value || "–"; };
let cities = [];

for (const input of [fields.origin, fields.destination]) {
  searchBox(input, (query) => findCities(cities, query).map((city) => ({
    title: city.city, note: city.country,
    pick: () => { input.value = city.city; summarize(); },
  })));
}

const number = (value, digits = 0) => value.toFixed(digits).replace(/\B(?=(\d{3})+(?!\d))/g, " ");

function summarize() {
  const place = fields.destination.value.trim();
  const origin = fields.origin.value.trim();
  const [from, to] = [origin, place].map((name) => name && cities.find((c) => fold(c.city) === fold(name)));
  text("sum-route", place ? `${origin || "?"} → ${place}` : "");
  text("sum-distance", from && to && from !== to ? `${number(distance(from, to))} km` : "");
  const [start, end] = [fields.start_date.value, fields.end_date.value];
  fields.end_date.min = start;
  const days = start && end ? Math.round((Date.parse(end) - Date.parse(start)) / 86400000) + 1 : 0;
  text("sum-days", days > 0 ? `${days} gün` : "");
  const budget = Number(fields.budget.value);
  text("sum-daily", days > 0 && budget > 0 ? `${number(budget / days, 2)} AZN` : "");
}
form.addEventListener("input", summarize);
summarize();
const cityList = fetch(form.dataset.cities).then((response) => response.json()).then((answer) => answer.cities);
locateButton(fields.origin, cityList, (city) => { fields.origin.value = city.city; summarize(); });
cityList.then((answer) => { cities = answer; summarize(); }).catch(console.error);
