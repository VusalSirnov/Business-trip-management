// Şəhər və ölkə axtarışı: qlobusda, şəhərlər səhifəsində və səfər planında eyni kod işləyir.

// "seki", "ŞƏKİ" və "Şəki" eyni sayılsın: kiçik hərf, Azərbaycan hərfləri latın qarşılığı ilə.
const LETTERS = { ə: "e", ı: "i", ö: "o", ü: "u", ş: "s", ç: "c", ğ: "g" };
export const fold = (text) => text.toLocaleLowerCase("az")
  .replace(/[əıöüşçğ]/g, (letter) => LETTERS[letter]).replace(/[^a-z0-9]+/g, " ").trim();

// Əvvəl adı yazılanla başlayan şəhərlər, sonra ölkəsi uyğun gələnlər, sonda adın içində keçənlər.
export function findCities(cities, text) {
  const wanted = fold(text);
  if (!wanted) return [];
  const score = ({ city, country }) => {
    const [name, land] = [fold(city), fold(country)];
    if (name.startsWith(wanted)) return 0;
    if (land.startsWith(wanted)) return 1;
    return `${name} ${land}`.includes(wanted) ? 2 : 3;
  };
  return cities.map((city) => [score(city), city]).filter(([s]) => s < 3)
    .sort(([a], [b]) => a - b).map(([, city]) => city);
}

// Ölkənin adı yazılıbsa, həmin ölkənin bütün şəhərləri
export function findCountry(cities, text) {
  const wanted = fold(text);
  const country = wanted.length > 1 && cities.find((c) => fold(c.country).startsWith(wanted))?.country;
  return country ? { country, cities: cities.filter((c) => c.country === country) } : null;
}

// Axtarış sahəsi + siyahı. options(mətn) → [{ title, note, pick }]. Klaviatura: ↑ ↓ Enter Esc.
export function searchBox(input, options) {
  const list = document.createElement("ul");
  list.className = "search-list";
  list.id = `${input.id}-list`;
  list.setAttribute("role", "listbox");
  list.hidden = true;
  input.after(list);
  for (const [name, value] of Object.entries({
    role: "combobox", "aria-expanded": "false", "aria-controls": list.id, "aria-autocomplete": "list", autocomplete: "off",
  })) input.setAttribute(name, value);

  let found = [];
  let active = -1;
  const close = () => {
    list.hidden = true;
    input.setAttribute("aria-expanded", "false");
    input.removeAttribute("aria-activedescendant");
  };
  const mark = (index) => {
    active = index;
    [...list.children].forEach((item, i) => item.setAttribute("aria-selected", i === active));
    const item = list.children[active];
    if (!item?.id) return input.removeAttribute("aria-activedescendant");
    input.setAttribute("aria-activedescendant", item.id);
    item.scrollIntoView({ block: "nearest" });
  };
  const choose = (index) => { close(); found[index].pick(); };
  const open = () => {
    found = options(input.value).slice(0, 40);
    list.replaceChildren(...found.map(({ title, note }, i) => {
      const item = document.createElement("li");
      item.id = `${list.id}-${i}`;
      item.setAttribute("role", "option");
      const strong = document.createElement("strong");
      strong.textContent = title;
      const small = document.createElement("small");
      small.textContent = note;
      item.append(strong, small);
      item.addEventListener("pointerdown", (event) => event.preventDefault()); // sahə fokusu itirməsin
      item.addEventListener("click", () => choose(i));
      return item;
    }));
    if (!found.length) {
      const empty = document.createElement("li");
      empty.className = "empty";
      empty.textContent = "Belə şəhər və ya ölkə tapılmadı.";
      list.append(empty);
    }
    list.hidden = !input.value.trim();
    input.setAttribute("aria-expanded", !list.hidden);
    mark(found.length ? 0 : -1);
  };
  input.addEventListener("input", open);
  input.addEventListener("focus", () => { input.select(); });
  input.addEventListener("blur", close);
  input.addEventListener("keydown", (event) => {
    if (event.key === "Escape") return close();
    if (list.hidden) return;
    if (event.key === "Enter" && active >= 0) choose(active);
    else if (event.key === "ArrowDown") mark(Math.min(active + 1, found.length - 1));
    else if (event.key === "ArrowUp") mark(Math.max(active - 1, 0));
    else return;
    event.preventDefault();
  });
}

// İki nöqtə arasında düz xətt üzrə məsafə, km (haversine düsturu)
export function distance(a, b) {
  const rad = (value) => value * Math.PI / 180;
  const [lat1, lng1, lat2, lng2] = [a.latitude, a.longitude, b.latitude, b.longitude].map(rad);
  const part = Math.sin((lat2 - lat1) / 2) ** 2 + Math.cos(lat1) * Math.cos(lat2) * Math.sin((lng2 - lng1) / 2) ** 2;
  return Math.round(2 * 6371 * Math.asin(Math.sqrt(part)));
}

// "Mövcud yerimi istifadə et": brauzer icazəni yalnız bu klikdən sonra soruşur.
// Koordinat serverə göndərilmir, ən yaxın şəhər elə brauzerdə tapılır. Alınmasa, seçilmiş şəhər qalır.
const TOO_FAR = 300; // km: bundan uzaqdırsa, "ən yaxın şəhər" yanıltıcı olar
export function locateButton(input, cityList, choose) {
  const button = document.getElementById("locate");
  const status = document.getElementById("locate-status");
  button.hidden = false;
  input.addEventListener("input", () => { status.textContent = ""; });
  button.addEventListener("click", async () => {
    const before = input.value;
    const keep = (reason) => { status.textContent = `${reason} ${input.value ? `Gediş yeri: ${input.value}.` : "Şəhəri özünüz yazın."}`; };
    button.disabled = true;
    status.textContent = "Yeriniz təyin edilir…";
    try {
      if (!navigator.geolocation) throw new Error("unsupported");
      const { coords } = await new Promise((resolve, reject) => {
        navigator.geolocation.getCurrentPosition(resolve, reject, { timeout: 10000, maximumAge: 600000 });
      });
      const cities = await cityList;
      if (input.value !== before) { status.textContent = ""; return; } // bu arada istifadəçi özü şəhər yazıb
      const [near] = cities.map((city) => ({ city, km: distance(coords, city) })).sort((a, b) => a.km - b.km);
      if (!near || near.km > TOO_FAR) return keep("Yaxınlığınızda siyahıda olan şəhər tapılmadı.");
      choose(near.city);
      status.textContent = near.km > 15 ? `Sizə ən yaxın şəhər: ${near.city.city}, ${near.km} km.` : `Yeriniz: ${near.city.city}.`;
    } catch (error) {
      keep(error.code === 1 ? "Yerinizi görməyə icazə verilmədi." : "Yeriniz təyin olunmadı.");
    } finally {
      button.disabled = false;
    }
  });
}
