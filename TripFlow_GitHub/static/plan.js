// Səfər planı forması: yerin növünə görə sualları dəyişir və cəmi hesablayır.
// Həm 3D səhnədə (city.js), həm də ezamiyyətin səhifəsində işləyir.
const QUESTIONS = {
  hotel: { quantity: "Neçə gecə", people: "Neçə otaq", unit_price: "Bir gecənin qiyməti, AZN" },
  restaurant: { quantity: "Neçə dəfə yeyəcəyik", people: "Neçə nəfər", unit_price: "Bir nəfərin qiyməti, AZN" },
};
const VISIT = { quantity: "Neçə dəfə", people: "Neçə nəfər", unit_price: "Bir nəfərin qiyməti, AZN" };
const DAY = 86400000;

function showTotal(form) {
  const { quantity, people, unit_price: price } = form.elements;
  const total = Number(quantity.value) * Number(people.value) * Number(price.value);
  form.querySelector("[data-total]").textContent = `${total.toFixed(2).replace(/\B(?=(\d{3})+(?!\d))/g, " ")} AZN`;
}

// place: { place_type, price }, trip: { start, end, people }
export function fillPlan(form, place, trip) {
  for (const [name, text] of Object.entries(QUESTIONS[place.place_type] ?? VISIT)) {
    form.querySelector(`[data-label="${name}"]`).textContent = text;
  }
  const { visit_date: date, quantity, people, unit_price: price } = form.elements;
  date.min = trip.start;
  date.max = trip.end;
  date.value = trip.start;
  const nights = Math.round((Date.parse(trip.end) - Date.parse(trip.start)) / DAY);
  quantity.value = place.place_type === "hotel" ? Math.max(nights, 1) : 1;
  people.value = Math.max(trip.people, 1);
  price.value = place.price;
  showTotal(form);
}

export function watchTotal(form) {
  form.addEventListener("input", () => showTotal(form));
}

// Ezamiyyətin səhifəsindəki forma
const form = document.getElementById("plan-form");
if (form) {
  const fill = () => {
    const option = form.elements.place_id.selectedOptions[0];
    fillPlan(form, { place_type: option.dataset.type, price: option.dataset.price }, form.dataset);
  };
  form.elements.place_id.addEventListener("change", fill);
  watchTotal(form);
  fill();
}
