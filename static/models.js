// 3D bina şablonları: otel, restoran, market və tanınmış yerlər. Hamısı sadə fiqurlardan yığılır.
// Açar (məsələn, qiz_qalasi) bazadakı places.model dəyəridir. Binanın üzü +z tərəfə baxır.
// Tutduğu sahə buildings.py-dəki FOOTPRINTS və LANDMARK_AREA (9 × 9) ilə eyni olmalıdır.
import * as THREE from "three";

const paints = new Map();
export function paint(color, extra = {}) {
  const key = color + Object.keys(extra);
  if (!paints.has(key)) paints.set(key, new THREE.MeshLambertMaterial({ color, ...extra }));
  return paints.get(key);
}
// Pəncərələr: binaya klikləyəndə scene.js bu iki rəngi işıqlandırır
export const GLASS = "#7fa3ab", LIT = "#ffd890";
const lit = () => paint(LIT, { emissive: "#e09a35", emissiveIntensity: 0.6 });
const material = (color) => (color === LIT ? lit() : paint(color));

export const hash = (text) => [...text].reduce((sum, letter) => (sum * 31 + letter.codePointAt(0)) >>> 0, 7);

// Fiqurlar köməkçisi: [en, hündürlük, dərinlik], [x, alt səviyyə, z], rəng
class Kit {
  constructor(group = new THREE.Group()) { this.group = group; }

  add(geometry, [x, y, z], color) {
    const mesh = new THREE.Mesh(geometry, material(color));
    mesh.position.set(x, y, z);
    this.group.add(mesh);
    return mesh;
  }
  box([w, h, d], [x, y, z], color) { return this.add(new THREE.BoxGeometry(w, h, d), [x, y + h / 2, z], color); }
  cyl(top, bottom, h, [x, y, z], color, sides = 20) {
    return this.add(new THREE.CylinderGeometry(top, bottom, h, sides), [x, y + h / 2, z], color);
  }
  cone(r, h, at, color, sides = 20) { return this.cyl(0, r, h, at, color, sides); }
  ball(r, at, color) { return this.add(new THREE.SphereGeometry(r, 18, 12), at, color); }
  dome(r, at, color, stretch = 1) {
    const mesh = this.add(new THREE.SphereGeometry(r, 22, 10, 0, Math.PI * 2, 0, Math.PI / 2), at, color);
    mesh.scale.y = stretch;
    return mesh;
  }
  // Nöqtələr [radius, hündürlük]: şaquli ox ətrafında fırlanan forma (soğan günbəz, alov qülləsi)
  lathe(points, at, color, sides = 20) {
    return this.add(new THREE.LatheGeometry(points.map(([r, y]) => new THREE.Vector2(r, y)), sides), at, color);
  }
  onion(r, at, color) {
    return this.lathe([[r * 0.72, 0], [r, r * 0.45], [r * 0.98, r * 0.8], [r * 0.6, r * 1.35], [r * 0.16, r * 1.9], [0, r * 2.4]], at, color);
  }
  // Dördtərəfli dam: top = 0 piramida, top = 0.6 kəsik
  hip([w, h, d], at, color, top = 0) {
    const mesh = this.cyl(top * Math.SQRT1_2, Math.SQRT1_2, h, at, color, 4);
    mesh.geometry.rotateY(Math.PI / 4);
    mesh.scale.set(w, 1, d);
    return mesh;
  }
  // İkitərəfli dam, tini z oxu boyunca (across = true olanda x boyunca)
  gable([w, h, d], [x, y, z], color, across = false) {
    const [side, length] = across ? [d, w] : [w, d];
    const shape = new THREE.Shape([new THREE.Vector2(-side / 2, 0), new THREE.Vector2(side / 2, 0), new THREE.Vector2(0, h)]);
    const geometry = new THREE.ExtrudeGeometry(shape, { depth: length, bevelEnabled: false }).translate(0, 0, -length / 2);
    const mesh = this.add(geometry, [x, y, z], color);
    if (across) mesh.rotation.y = Math.PI / 2;
    return mesh;
  }
  // Tağlı keçidi olan divar
  arch([w, h, d], [x, y, z], color, open, openHeight) {
    const shape = new THREE.Shape().moveTo(-w / 2, 0).lineTo(-open / 2, 0).lineTo(-open / 2, openHeight - open / 2)
      .absarc(0, openHeight - open / 2, open / 2, Math.PI, 0, true).lineTo(open / 2, 0).lineTo(w / 2, 0).lineTo(w / 2, h).lineTo(-w / 2, h);
    return this.add(new THREE.ExtrudeGeometry(shape, { depth: d, bevelEnabled: false, curveSegments: 10 }).translate(0, 0, -d / 2), [x, y, z], color);
  }
  hoop(r, tube, at, color) { return this.add(new THREE.TorusGeometry(r, tube, 8, 36), at, color); }
  rod(from, to, r, color) {
    const [a, b] = [new THREE.Vector3(...from), new THREE.Vector3(...to)];
    const mesh = this.add(new THREE.CylinderGeometry(r, r, a.distanceTo(b), 8), a.clone().add(b).divideScalar(2).toArray(), color);
    mesh.quaternion.setFromUnitVectors(new THREE.Vector3(0, 1, 0), b.sub(a).normalize());
    return mesh;
  }
  // Alt qrup: birlikdə döndərmək, əymək və ya klikdən sonra fırlatmaq üçün
  part(at, draw, spin = null) {
    const kit = new Kit();
    kit.group.position.set(...at);
    kit.group.userData.spin = spin; // { axis, speed }: scene.js klikdən sonra fırladır
    draw(kit);
    this.group.add(kit.group);
    return kit.group;
  }
  windows(columns, floors, [x, y, z], [dx, dy], [w, h] = [0.8, 1.1], color = GLASS) {
    for (let i = 0; i < columns; i++) {
      for (let floor = 0; floor < floors; floor++) {
        const shine = color === GLASS && (floor * 3 + i) % 4 === 0;
        this.box([w, h, 0.14], [x + (i - (columns - 1) / 2) * dx, y + floor * dy, z], shine ? LIT : color);
      }
    }
  }
  columns(count, width, h, [x, y, z], color, r = 0.25) {
    for (let i = 0; i < count; i++) this.cyl(r, r, h, [x - width / 2 + (width / (count - 1)) * i, y, z], color, 10);
  }
  battlement([w, d], y, color) {
    for (let x = -w / 2 + 0.3; x < w / 2; x += 1) { this.box([0.5, 0.6, 0.3], [x, y, d / 2 - 0.15], color); this.box([0.5, 0.6, 0.3], [x, y, -d / 2 + 0.15], color); }
    for (let z = -d / 2 + 0.3; z < d / 2; z += 1) { this.box([0.3, 0.6, 0.5], [w / 2 - 0.15, y, z], color); this.box([0.3, 0.6, 0.5], [-w / 2 + 0.15, y, z], color); }
  }
}

// ---- Memarlıq üslubu: destinations.scene_style
export const STYLES = {
  azeri: { walls: ["#e8d3a4", "#dcc191", "#efe0bd"], roof: "#a9683f", trim: "#7a4a2c", shape: "flat", accent: "#2f8f94" },
  euro: { walls: ["#efe3cc", "#e6cdb0", "#d9d6cc"], roof: "#7a4a3f", trim: "#4b3a33", shape: "gable", accent: "#8f3b32" },
  nordic: { walls: ["#b5483a", "#e3b34f", "#f1efe6", "#5d7f95"], roof: "#3c4247", trim: "#f6f3ea", shape: "gable", accent: "#2f5d73" },
  medit: { walls: ["#fbf6ea", "#f4e3c6", "#f7d9b8"], roof: "#c9704a", trim: "#8f5a3c", shape: "hip", accent: "#2d7fa6" },
  east: { walls: ["#e6cfa0", "#dcc08a", "#f0e0bd"], roof: "#cfae74", trim: "#8d6a3c", shape: "dome", accent: "#2f9aa0" },
  india: { walls: ["#e9b28a", "#f1d3b0", "#d98f6c"], roof: "#b8684a", trim: "#8a3f35", shape: "dome", accent: "#e0a030" },
  asia: { walls: ["#efe6d5", "#dcd3c2", "#e7d3b8"], roof: "#3f5a5f", trim: "#9b2f2a", shape: "eaves", accent: "#c23b30" },
  modern: { walls: ["#dfe5e4", "#c3d1d3", "#eef0ea"], roof: "#6f8186", trim: "#26343a", shape: "tower", accent: "#1f8a9a" },
  tropic: { walls: ["#f7efdc", "#f2c98a", "#9fd0c4", "#f0a58f"], roof: "#8a6b45", trim: "#6a4a2e", shape: "hip", accent: "#1f8f7a" },
};
export const styleOf = (look) => STYLES[look.style] ?? STYLES.euro;

function roof(k, style, [w, d], y, size = 1, center = [0, 0]) {
  const [x, z] = center;
  if (style.shape === "gable") k.gable([w + 0.5, 1.9 * size, d + 0.5], [x, y, z], style.roof, w > d);
  else if (style.shape === "hip") k.hip([w + 0.7, 1.5 * size, d + 0.7], [x, y, z], style.roof, 0.25);
  else if (style.shape === "eaves") {
    k.hip([w + 1.1, 0.9 * size, d + 1.1], [x, y, z], style.roof, 0.72);
    k.hip([w * 0.75, 0.9 * size, d * 0.75], [x, y + 0.9 * size, z], style.roof, 0.3);
  } else {
    k.box([w + 0.35, 0.35, d + 0.35], [x, y, z], style.trim);
    if (style.shape === "dome") k.dome(Math.min(w, d) * 0.3, [x, y + 0.35, z], style.accent, 1.15);
  }
}

// ---- Otel: hər üslubda damı, rəngi, mərtəbə sayı fərqlidir. Yan bina və hovuz həmişə var.
function hotel(k, look, seed) {
  const style = styleOf(look), wall = style.walls[seed % style.walls.length];
  const floors = style.shape === "tower" ? 7 : 4 + (seed >>> 3) % 3;
  const h = 2.8 + floors * 2;
  k.box([6, h, 5], [0, 0, 0], wall);
  for (const z of [2.5, -2.5]) k.windows(4, floors, [0, 2.8, z], [1.4, 2]);
  for (const x of [3, -3]) k.part([x, 0, 0], (side) => side.windows(3, floors, [0, 2.8, 0], [1.3, 2], [0.7, 1.1])).rotation.y = Math.PI / 2;
  for (let floor = 1; floor <= floors && seed % 2; floor++) k.box([6.2, 0.12, 0.7], [0, 0.45 + floor * 2, 2.6], style.trim); // eyvanlar
  roof(k, style, [6, 4.8], h);
  k.box([3, 0.25, 1.6], [0, 1.9, 3.2], style.trim);
  k.box([1.6, 1.8, 0.15], [0, 0, 2.52], GLASS);
  const top = h + (style.shape === "tower" ? 0.35 : -0.9);
  k.box([3.4, 1.2, 0.3], [0, top, 2.75], "#ffc915");
  k.box([3, 3, 5], [4.5, 0, 0], wall);
  k.box([3.2, 0.25, 5.2], [4.55, 3, 0], style.trim);
  k.box([3.4, 0.25, 2.6], [4.4, 0, 4.4], "#fbfbf8");
  k.box([2.8, 0.1, 2], [4.4, 0.22, 4.4], "#4fb0c4");
}

function restaurant(k, look, seed) {
  const style = styleOf(look);
  k.box([6, 3.6, 5], [0, 0, 0], ["#c4573f", style.accent, style.walls[0]][seed % 3]);
  roof(k, style.shape === "tower" ? STYLES.azeri : style, [5.6, 4.6], 3.6, 0.8);
  k.box([3.6, 1.6, 0.15], [-0.8, 0.8, 2.5], LIT);
  k.box([1.1, 2.3, 0.15], [2, 0, 2.5], "#7a5a3e");
  for (let i = 0; i < 6; i++) k.box([1, 0.15, 1.8], [-2.5 + i, 2.6, 3.3], i % 2 ? "#fbfbf8" : "#ffc915").rotation.x = 0.3;
  for (const x of [-1.7, 1.6]) { // açıq havada iki masa və çətir
    k.cyl(0.6, 0.6, 0.9, [x, 0, 6], "#7a5a3e", 12);
    k.box([0.12, 2.6, 0.12], [x, 0, 6], "#fbfbf8");
    k.cone(1.4, 0.8, [x, 2.4, 6], "#ffc915", 8);
  }
}

// ---- Market: Şərq şəhərlərində tağlı bazar, müasir şəhərlərdə şüşəli supermarket, qalanlarda köşk damlı
function market(k, look, seed) {
  const style = styleOf(look), wall = style.walls[(seed + 1) % style.walls.length];
  if (style.shape === "dome" || style.shape === "flat") {
    for (const x of [-2.7, 0, 2.7]) {
      k.arch([2.7, 4, 5], [x, 0, 0], wall, 1.8, 3);
      k.box([1.8, 2.6, 0.2], [x, 0, -1.4], LIT);
      k.dome(1.05, [x, 4, 0], x ? style.trim : style.accent);
    }
    k.box([8.2, 0.3, 5.2], [0, 3.8, 0], style.trim);
  } else {
    k.box([8, 3.8, 5], [0, 0, 0], style.shape === "tower" ? "#eef0ea" : wall);
    k.windows(4, 1, [0, 0.5, 2.5], [1.9, 0], [1.6, 2], LIT);
    if (style.shape === "tower") k.box([8.3, 0.4, 5.6], [0, 3.8, 0.1], style.accent);
    else roof(k, style, [7.6, 4.5], 3.8, 0.9);
  }
  k.box([4.4, 1, 0.3], [0, 3, 2.85], "#1e7a4c"); // yaşıl lövhə: marketi oteldən ayırır
  k.box([3.4, 0.35, 0.1], [0, 3.32, 3.05], "#fbfbf8");
  const fruit = ["#d8452e", "#f0a020", "#5fa03a", "#7a3f8a"];
  for (let i = 0; i < 4; i++) { // meyvə-tərəvəz piştaxtaları
    const x = -3 + i * 2;
    k.box([1.5, 0.9, 1.3], [x, 0, 4.4], "#8a6440");
    k.box([1.3, 0.25, 1.1], [x, 0.9, 4.4], fruit[(i + seed) % 4]);
    k.box([1.8, 0.12, 1.9], [x, 2.3, 4.3], i % 2 ? "#fbfbf8" : "#1e7a4c").rotation.x = 0.22;
    k.box([0.1, 2.2, 0.1], [x + 0.75, 0, 5.1], "#fbfbf8");
  }
}

// ---- Tanınmış yerlər. Real binanın sadələşdirilmiş forması; hamısı 9 × 9 meydançaya sığır.
const STONE = "#d9c69c", WHITE = "#f4f1e8", GOLD = "#dcae3c", GREY = "#a9a89f", DARK = "#4a4a46", BRICK = "#b9653f", TEAL = "#2f9aa0";
const plaza = (k, color = "#c9c3b0") => k.box([8.9, 0.2, 8.9], [0, 0, 0], color);
const minaret = (k, x, z, h, color, cap) => {
  k.cyl(0.32, 0.42, h, [x, 0, z], color, 12);
  k.cyl(0.62, 0.42, 0.4, [x, h * 0.72, z], color, 12);
  k.cone(0.45, 1.4, [x, h, z], cap, 12);
};

const LANDMARKS = {
  qiz_qalasi(k) {
    plaza(k, "#cbb98f");
    k.cyl(2.7, 2.9, 11.5, [-1, 0, 0], "#cbb285", 28);
    for (let i = 0; i < 9; i++) k.cyl(2.94 - i * 0.02, 2.96 - i * 0.02, 0.3, [-1, 0.9 + i * 1.15, 0], "#b9a176", 28); // qabırğalı daş hörgü
    k.box([4, 11.2, 1.7], [2, 0, -0.6], "#c4ab7d"); // qüllənin yan çıxıntısı
    k.cyl(3, 2.85, 0.7, [-1, 11.3, 0], "#d8c297", 28);
    k.box([0.9, 1.9, 0.3], [-1, 0.2, 2.85], DARK);
    for (const y of [4.6, 7, 9.4]) k.box([0.35, 0.9, 0.3], [-1, y, 2.75], DARK);
  },
  shirvanshah(k) {
    plaza(k, "#d2bf94");
    k.box([4.6, 4.2, 3.4], [-2, 0.2, -2.5], STONE);
    k.windows(4, 1, [-2, 2.2, -0.8], [1, 0], [0.45, 1], DARK);
    k.arch([2.6, 6, 0.9], [-2.4, 0.2, 0], "#e6d4a8", 1.4, 4.2); // Murad qapısı
    k.cyl(2.1, 2.1, 3, [2.3, 0.2, -2], STONE, 8); // Divanxana
    k.columns(5, 3.6, 2.8, [2.3, 0.2, 0.4], "#e6d4a8", 0.16);
    k.dome(1.9, [2.3, 3.2, -2], "#c9b27e", 1.1);
    k.box([2.8, 2.8, 2.8], [2.5, 0.2, 2.8], STONE); // türbə
    k.lathe([[1.3, 0], [1.35, 0.7], [0.8, 1.7], [0, 2.4]], [2.5, 3, 2.8], "#c9b27e", 8);
    minaret(k, -3.6, 3, 8.5, "#e6d4a8", "#c9b27e");
  },
  khan_palace(k) {
    plaza(k, "#b9c39a");
    k.box([8.2, 5.4, 3.6], [0, 0.2, -1.4], "#efdcb8");
    const glass = ["#c8442f", "#2f7fb0", "#e0a52e", "#3f9a5f", "#7a4a9a"];
    for (const y of [0.9, 3.3]) { // şəbəkə pəncərələr
      for (let i = 0; i < 9; i++) k.box([0.52, 1.7, 0.16], [-2.4 + i * 0.6, y, 0.42], glass[(i + (y > 2 ? 2 : 0)) % 5]);
      for (const x of [-3.5, 3.5]) k.box([0.8, 1.9, 0.16], [x, y - 0.1, 0.42], WHITE);
    }
    k.box([8.3, 0.3, 0.3], [0, 2.8, 0.45], "#b5533c");
    k.hip([8.9, 1.7, 5], [0, 5.6, -1.4], "#8a4f35", 0.3);
    for (const x of [-3.2, 3.2]) { k.cyl(0.3, 0.42, 4, [x, 0, 3.1], "#8a7a62", 8); k.ball(1.3, [x, 4.7, 3.1], "#6f9a4a"); } // çinarlar
    k.cyl(0.9, 0.9, 0.3, [0, 0.2, 2.8], "#4fb0c4", 16);
  },
  flame_towers(k) {
    plaza(k);
    const flame = (x, z, h, r) => {
      k.lathe([[r * 0.8, 0], [r, h * 0.25], [r * 0.95, h * 0.45], [r * 0.6, h * 0.75], [r * 0.2, h * 0.94], [0, h]], [x, 0.2, z], "#4f86a8", 24);
      for (let i = 1; i < 7; i++) k.cyl(r * (1.02 - Math.max(0, i - 3) * 0.13), r * (1.03 - Math.max(0, i - 3) * 0.11), 0.22, [x, h * i * 0.115, z], LIT, 24);
    };
    flame(-2.3, 1.2, 17, 1.7); flame(2.4, 1, 19, 1.7); flame(0, -2.3, 22, 1.8);
  },
  mosque(k, look, seed) {
    const [wall, dome] = [["#efe6d0", TEAL], ["#ddd6c4", "#8d9fa3"], ["#f4efe2", GOLD], ["#e2c79a", "#3f8f78"]][seed % 4];
    plaza(k);
    k.box([6, 3.4, 5.2], [0, 0.2, -0.8], wall);
    k.arch([2.6, 4.8, 0.7], [0, 0.2, 2.1], wall, 1.5, 3.4);
    k.box([1.5, 2.6, 0.2], [0, 0.2, 1.8], dome);
    k.cyl(2.1, 2.1, 0.9, [0, 3.6, -0.8], wall, 16);
    k.dome(2.2, [0, 4.5, -0.8], dome, 1.1);
    k.cone(0.12, 1.1, [0, 6.8, -0.8], GOLD, 8);
    for (const x of [-2.3, 2.3]) for (const z of [-2.7, 1]) k.dome(0.65, [x, 3.6, z], dome);
    k.windows(2, 1, [-2.1, 1.4, 1.85], [1, 0], [0.5, 1.2]);
    k.windows(2, 1, [2.1, 1.4, 1.85], [1, 0], [0.5, 1.2]);
    for (const x of [-3.7, 3.7]) minaret(k, x, 1.9, 9.5 + seed % 3, wall, dome);
    if (seed % 3 === 0) for (const x of [-3.7, 3.7]) minaret(k, x, -3.5, 9.5, wall, dome);
  },
  madrasa(k) {
    plaza(k, "#d6c7a0");
    const wall = "#dcbf8a";
    k.arch([4.4, 8, 1.6], [0, 0.2, 1.6], wall, 2.7, 6.2); // peştaq
    k.box([4.6, 0.5, 1.7], [0, 7.8, 1.6], TEAL);
    for (const x of [-1.8, 1.8]) k.box([0.45, 7.4, 0.12], [x, 0.4, 2.45], "#2d6fa6");
    k.box([2.7, 5, 0.2], [0, 0.2, 0.9], "#2d6fa6");
    for (const x of [-3.3, 3.3]) {
      for (const y of [0.2, 2.6]) k.arch([2.2, 2.4, 3], [x, y, 0.6], wall, 1.1, 1.9);
      k.box([1.1, 4.6, 0.2], [x, 0.2, 0], "#8a6a40");
      k.cyl(0.95, 0.95, 0.9, [x, 5, 0.3], wall, 14);
      k.lathe([[1, 0], [1.15, 0.6], [0.8, 1.5], [0, 2.2]], [x, 5.9, 0.3], TEAL);
      minaret(k, x * 1.24, 2.6, 8.5, wall, TEAL);
    }
    k.box([8, 4, 4], [0, 0.2, -2.3], wall);
  },
  tomb_tower(k, look, seed) {
    plaza(k, "#cfc09a");
    const [wall, tile] = [["#c98d5c", TEAL], [STONE, "#2d6fa6"], ["#c7bfae", "#6f8a8f"]][seed % 3];
    k.cyl(3.1, 3.3, 1, [0, 0.2, 0], GREY, 10);
    k.cyl(2.5, 2.7, 8.2, [0, 1.2, 0], wall, 10);
    for (const y of [3, 5.4, 8]) k.cyl(2.72, 2.76, 0.4, [0, y, 0], tile, 10);
    for (let i = 0; i < 10; i++) {
      const turn = (i + 0.5) / 10 * Math.PI * 2;
      k.box([0.9, 5, 0.9], [Math.sin(turn) * 2.2, 2.2, Math.cos(turn) * 2.2], i ? tile : DARK).rotation.y = turn;
    }
    k.cone(2.9, 4, [0, 9.4, 0], tile, 10);
    k.ball(0.25, [0, 13.5, 0], GOLD);
  },
  mausoleum(k, look, seed) {
    const marble = look.style === "india"; // Tac Mahal ağ mərmərdəndir
    const color = marble ? WHITE : "#ead6ad", dome = marble ? WHITE : [TEAL, "#d8c18f"][seed % 2];
    k.box([8.8, 1, 8.8], [0, 0, 0], "#e0d8c6");
    k.box([5, 4, 5], [0, 1, 0], color);
    for (let i = 0; i < 4; i++) {
      const side = k.part([0, 1, 0], (s) => { s.arch([2.3, 4.7, 0.5], [0, 0, 2.6], color, 1.4, 3.6); s.box([1.4, 3, 0.1], [0, 0, 2.55], "#8f8a80"); });
      side.rotation.y = i * Math.PI / 2;
    }
    k.cyl(1.7, 1.7, 1, [0, 5, 0], color, 20);
    k.onion(2, [0, 6, 0], dome);
    k.cone(0.1, 1, [0, 10.6, 0], GOLD, 8);
    for (const x of [-1.9, 1.9]) for (const z of [-1.9, 1.9]) { k.cyl(0.5, 0.5, 0.8, [x, 5, z], color, 8); k.dome(0.6, [x, 5.8, z], dome); }
    for (const x of [-3.9, 3.9]) for (const z of [-3.9, 3.9]) { k.cyl(0.26, 0.36, 7.5, [x, 1, z], color, 12); k.dome(0.42, [x, 8.5, z], dome, 1.3); }
  },
  fortress(k, look, seed) {
    const color = [STONE, "#b9a07a", "#a59a86", "#c08a62"][seed % 4];
    plaza(k, "#bdb79a");
    for (const z of [-3.4, 3.4]) {
      if (z > 0) k.arch([6.6, 4, 0.9], [0, 0.2, z], color, 1.7, 2.9);
      else k.box([6.6, 4, 0.9], [0, 0.2, z], color);
    }
    for (const x of [-3.4, 3.4]) k.box([0.9, 4, 6.6], [x, 0.2, 0], color);
    k.battlement([7.6, 7.6], 4.2, color);
    for (const x of [-3.5, 3.5]) for (const z of [-3.5, 3.5]) {
      k.cyl(0.95, 1, 5.6, [x, 0, z], color, 14);
      k.cyl(1, 0.95, 0.5, [x, 5.6, z], color, 14);
    }
    k.box([3, 5.4 + seed % 3, 2.8], [0.3, 0.2, -0.8], color);
    k.box([3.3, 0.4, 3.1], [0.3, 5.6 + seed % 3, -0.8], DARK);
    k.windows(2, 1, [0.3, 3.6, 0.62], [1.2, 0], [0.4, 0.9], DARK);
  },
  castle(k, look, seed) {
    const color = [WHITE, "#cdbfa6", "#b3a894"][seed % 3], cap = ["#4f6f86", "#a8503a", "#4a5a52"][seed % 3];
    plaza(k, "#a9b98a");
    k.box([5.6, 4.6, 4.6], [0, 0.2, -0.6], color);
    k.gable([5.9, 2.4, 4.9], [0, 4.8, -0.6], cap, true);
    k.windows(4, 2, [0, 1.4, 1.75], [1.2, 1.7], [0.5, 0.9]);
    k.arch([2, 3, 0.7], [0, 0.2, 2], color, 1.1, 2.3);
    const tower = (x, z, h, r) => { k.cyl(r, r, h, [x, 0, z], color, 14); k.cyl(r * 1.18, r, 0.5, [x, h - 0.4, z], color, 14); k.cone(r * 1.25, r * 2.8, [x, h, z], cap, 14); };
    tower(-3.2, 2, 6.5, 0.9); tower(3.2, 2, 7.5, 0.9); tower(-3, -3, 9.5, 1); tower(3, -2.9, 8, 1); tower(0.6, -1.4, 11.5, 0.9);
  },
  palace(k, look, seed) {
    const color = ["#f0e2bf", "#e7b9a5", "#dfe3dc", "#cfe0e2"][seed % 4], top = ["#7a8f86", "#6a6f78", "#a8573c"][seed % 3];
    plaza(k, "#b7c39b");
    k.box([8.4, 5, 4], [0, 0.2, -1.6], color);
    k.windows(7, 2, [0, 1, 0.45], [1.15, 2.2], [0.55, 1.3]);
    k.box([8.6, 0.3, 4.2], [0, 5.2, -1.6], WHITE);
    k.hip([8.4, 1.4, 4], [0, 5.5, -1.6], top, 0.6);
    k.box([2.8, 5.8, 0.8], [0, 0.2, 0.6], color);
    k.columns(4, 2.6, 4.4, [0, 0.5, 1.5], WHITE, 0.2);
    k.box([3.2, 0.4, 1.4], [0, 4.9, 1.2], WHITE);
    k.gable([3.2, 1.1, 1.4], [0, 5.3, 1.2], WHITE);
    k.box([3.4, 0.35, 1.9], [0, 0.2, 1.6], GREY);
    k.cyl(0.05, 0.05, 2.6, [0, 6.8, -1.6], DARK, 6);
    k.box([1.1, 0.6, 0.06], [0.55, 8.7, -1.6], "#ffc915");
    k.cyl(1.1, 1.2, 0.4, [0, 0.2, 3.4], WHITE, 18);
    k.cyl(0.9, 0.9, 0.12, [0, 0.55, 3.4], "#4fb0c4", 18);
  },
  church(k, look, seed) {
    const color = [WHITE, "#d8c7a4", "#c6bfb2"][seed % 3], cap = ["#a8503a", "#53636b", "#6f8f7c"][seed % 3];
    plaza(k, "#a9b98a");
    k.box([4.2, 4, 5.6], [0, 0.2, -1.2], color);
    k.gable([4.6, 2.3, 5.8], [0, 4.2, -1.2], cap);
    k.box([2.3, 8, 2.3], [0, 0.2, 2.6], color);
    k.hip([2.6, 5, 2.6], [0, 8.2, 2.6], cap);
    k.box([0.14, 1.3, 0.14], [0, 13.1, 2.6], GOLD); k.box([0.7, 0.14, 0.14], [0, 13.8, 2.6], GOLD);
    k.arch([1.6, 2.4, 0.3], [0, 0.2, 3.8], color, 0.9, 1.9);
    k.box([0.9, 1.6, 0.1], [0, 0.2, 3.78], "#6a4630");
    k.box([0.7, 1.3, 0.2], [0, 6, 3.75], DARK);
    k.part([2.1, 0, 0], (s) => s.windows(4, 1, [1.2, 1.4, 0], [1.2, 0], [0.45, 1.6])).rotation.y = Math.PI / 2;
  },
  cathedral(k, look, seed) {
    const color = ["#d6cbb2", "#b9b3a8", "#e6d9bd"][seed % 3], cap = ["#5f6f72", "#7a6a5c"][seed % 2];
    plaza(k);
    k.box([4, 5.6, 6.6], [0, 0.2, -1], color);
    k.gable([4.3, 2.6, 6.7], [0, 5.8, -1], cap);
    k.box([7.4, 4.4, 2.2], [0, 0.2, -1.8], color);
    k.gable([7.5, 2, 2.4], [0, 4.6, -1.8], cap, true);
    for (const x of [-2.3, 2.3]) {
      k.box([1.9, 9, 1.9], [x, 0.2, 2.6], color);
      k.hip([2, 5.4, 2], [x, 9.2, 2.6], cap);
      for (const dx of [-0.8, 0.8]) k.cone(0.22, 1.8, [x + dx, 9.2, 3.4], color, 4);
      k.windows(1, 3, [x, 2.2, 3.58], [0, 2.4], [0.5, 1.7], DARK);
      for (const z of [-3.8, 0.4]) k.box([0.5, 4.6, 0.6], [x, 0.2, z], color); // dayaqlar
    }
    k.arch([2.7, 6.2, 0.4], [0, 0.2, 2.9], color, 1.2, 2.8);
    k.box([1.1, 2.2, 0.1], [0, 0.2, 2.75], "#6a4630");
    const rose = k.cyl(0.85, 0.85, 0.2, [0, 0, 0], "#5f86b8", 20);
    rose.rotation.x = Math.PI / 2; rose.position.set(0, 4.7, 3.1);
    k.cone(0.4, 3.4, [0, 8, -1.8], cap, 6);
  },
  orthodox(k, look, seed, name) {
    if (name.includes("Vasili")) seed = 0; // Moskva: rəngli günbəzlər
    else seed = 1 + seed % 2;
    const [wall, domes] = [["#b8432f", ["#dcae3c", "#3f8f5f", "#2d6fa6", "#c8442f", "#e0a52e"]], [WHITE, [GOLD, GOLD, GOLD, GOLD, GOLD]], ["#dfe7ea", ["#2d6fa6", "#2d6fa6", GOLD, "#2d6fa6", "#2d6fa6"]]][seed % 3];
    plaza(k);
    k.box([6, 3.6, 5.6], [0, 0.2, -0.3], wall);
    k.box([6.2, 0.3, 5.8], [0, 3.8, -0.3], WHITE);
    k.windows(4, 1, [0, 1.3, 2.55], [1.4, 0], [0.5, 1.4], DARK);
    const drum = (x, z, y, r, color) => { k.cyl(r * 0.72, r * 0.78, y - 3.8, [x, 3.8, z], wall, 12); k.cyl(r * 0.8, r * 0.8, 0.2, [x, y - 0.2, z], WHITE, 12); k.onion(r, [x, y, z], color); k.box([0.08, 0.8, 0.08], [x, y + r * 2.35, z], GOLD); };
    drum(0, -0.3, 8, 1.4, domes[0]);
    [[-2.1, 1.6], [2.1, 1.6], [-2.1, -2.2], [2.1, -2.2]].forEach(([x, z], i) => drum(x, z, 6 + (i % 2) * 0.5, 0.95, domes[i + 1]));
    k.arch([1.8, 2.8, 0.8], [0, 0.2, 2.9], WHITE, 1, 2.1);
  },
  dome(k, look, seed) {
    const cap = ["#7f9f94", GOLD, "#a8694a", "#e3ded0"][seed % 4];
    plaza(k, "#b7c39b");
    k.box([8.2, 3.6, 4.4], [0, 0.2, -0.8], WHITE);
    k.windows(6, 1, [0, 1.2, 1.42], [1.35, 0], [0.5, 1.5]);
    k.box([4, 0.8, 1.6], [0, 0.2, 2.2], GREY);
    k.columns(6, 3.8, 3, [0, 0.9, 2.4], WHITE, 0.2);
    k.box([4.4, 0.4, 1.8], [0, 3.8, 2], WHITE);
    k.gable([4.4, 1.1, 1.8], [0, 4.2, 2], WHITE);
    k.cyl(2.2, 2.3, 1, [0, 3.8, -0.8], WHITE, 24);
    for (let i = 0; i < 14; i++) k.cyl(0.13, 0.13, 1.8, [Math.sin(i / 14 * Math.PI * 2) * 2, 4.8, -0.8 + Math.cos(i / 14 * Math.PI * 2) * 2], WHITE, 8);
    k.cyl(1.7, 1.7, 1.8, [0, 4.8, -0.8], "#cfd6d2", 24);
    k.cyl(2.2, 2.2, 0.3, [0, 6.6, -0.8], WHITE, 24);
    k.dome(2, [0, 6.9, -0.8], cap, 1.25);
    k.cyl(0.4, 0.4, 0.9, [0, 9.3, -0.8], WHITE, 10);
    k.cone(0.45, 1.1, [0, 10.2, -0.8], cap, 10);
  },
  greek_temple(k) {
    const color = "#ece2c8";
    [[8.6, 6.8], [8.1, 6.3], [7.6, 5.8]].forEach(([w, d], i) => k.box([w, 0.4, d], [0, i * 0.4, 0], color));
    k.columns(6, 6.8, 4.4, [0, 1.2, 2.4], color, 0.36);
    k.columns(6, 6.8, 4.4, [0, 1.2, -2.4], color, 0.36);
    for (const x of [-3.4, 3.4]) for (const z of [-1.2, 0, 1.2]) k.cyl(0.36, 0.36, 4.4, [x, 1.2, z], color, 10);
    k.box([4.8, 4.2, 3], [0, 1.2, 0], "#d6c8a4");
    k.box([1.4, 3, 0.1], [0, 1.2, 1.52], DARK);
    k.box([7.8, 0.8, 5.8], [0, 5.6, 0], color);
    k.gable([8.2, 1.7, 6.2], [0, 6.4, 0], "#d9cba6");
  },
  colosseum(k) {
    plaza(k, "#cbbd98");
    const color = "#d8bf8f";
    const tier = (r, y, h) => {
      const wall = k.lathe([[r - 1.3, 0], [r - 1.3, h * 0.6], [r, h], [r, 0]], [0, y, 0], color, 40);
      wall.material = paint(color, { side: THREE.DoubleSide });
      for (let i = 0; i < 22; i++) {
        const turn = i / 22 * Math.PI * 2;
        k.box([0.6, h * 0.6, 0.12], [Math.sin(turn) * r, y + h * 0.15, Math.cos(turn) * r], "#6b5638").rotation.y = turn;
      }
    };
    tier(4.3, 0.2, 1.9); tier(4.15, 2.1, 1.8); tier(4, 3.9, 1.6);
    k.cyl(2.6, 2.6, 0.2, [0, 0.2, 0], "#e6d3a4", 32);
  },
  arch(k, look, seed) {
    const color = ["india", "east"].includes(look.style) ? "#cf9a68" : ["#e0d3b4", WHITE][seed % 2];
    plaza(k);
    k.arch([7, 7.6, 2.6], [0, 0.2, 0], color, 2.9, 5.6);
    k.box([7.5, 0.4, 3], [0, 6.1, 0], WHITE);
    k.box([7.2, 1.6, 2.7], [0, 7.8, 0], color);
    k.box([7.6, 0.35, 3.1], [0, 9.4, 0], WHITE);
    for (const x of [-2.55, 2.55]) for (const z of [-1.4, 1.4]) { k.box([1.2, 2.2, 0.3], [x, 2, z], "#b9a67c"); k.box([1.9, 1, 0.5], [x, 0.2, z], GREY); }
  },
  gate(k) {
    plaza(k);
    for (const z of [-1.1, 1.3]) k.columns(6, 7, 5.4, [0, 0.4, z], STONE, 0.36);
    for (let i = 0; i < 6; i++) k.box([0.35, 5.4, 2.2], [-3.5 + i * 1.4, 0.4, 0.1], "#cbb88c");
    k.box([8.4, 1.1, 3.6], [0, 5.8, 0.1], STONE);
    k.box([4.4, 1.2, 2.8], [0, 6.9, 0.1], STONE);
    for (let i = 0; i < 4; i++) { k.box([0.35, 1, 1.1], [-0.9 + i * 0.6, 8.3, 0.7], "#5f8f7c"); k.ball(0.25, [-0.9 + i * 0.6, 9.5, 1.2], "#5f8f7c"); } // dördatlı araba
    k.cone(0.45, 1.9, [0, 8.1, -0.5], "#5f8f7c", 8);
    k.ball(0.28, [0, 10.1, -0.5], "#5f8f7c");
  },
  clock_tower(k, look, seed) {
    const color = ["#d2b47c", BRICK, "#d9d2c0", "#b79a72"][seed % 4], cap = ["#4a5f58", "#53636b", "#6f8f7c"][seed % 3];
    plaza(k);
    k.box([7.8, 3, 3.4], [0, 0.2, -1.8], color);
    k.gable([8, 1.6, 3.6], [0, 3.2, -1.8], cap, true);
    k.windows(5, 1, [0, 1.1, -0.05], [1.5, 0], [0.55, 1.3]);
    k.box([2.8, 11, 2.8], [0, 0.2, 0.6], color);
    k.windows(2, 3, [0, 2, 2.05], [1, 2.4], [0.4, 1.5], DARK);
    k.box([3.3, 3.2, 3.3], [0, 10.6, 0.6], color);
    for (let i = 0; i < 4; i++) { // dörd tərəfdə saat; əqrəblər klikdən sonra fırlanır
      k.part([0, 12.2, 0.6], (side) => {
        const face = side.cyl(1.2, 1.2, 0.12, [0, 0, 0], "#fbfbf0", 24);
        face.rotation.x = Math.PI / 2; face.position.set(0, 0, 1.7);
        side.part([0, 0, 1.82], (hand) => hand.box([0.12, 1, 0.06], [0, 0, 0], DARK), { axis: "z", speed: -1.6 });
        side.part([0, 0, 1.86], (hand) => { hand.box([0.65, 0.14, 0.06], [0.3, -0.07, 0], DARK); }, { axis: "z", speed: -0.4 });
      }).rotation.y = i * Math.PI / 2;
    }
    k.hip([3.5, 3.8, 3.5], [0, 13.8, 0.6], cap);
    k.cone(0.1, 1.2, [0, 17.4, 0.6], GOLD, 6);
  },
  leaning_tower(k) {
    plaza(k, "#a9c08a");
    k.part([-0.5, 0.2, 0], (tower) => {
      for (let i = 0; i < 7; i++) {
        const r = i === 6 ? 1.5 : 1.95;
        tower.cyl(r * 0.8, r * 0.8, 1.7, [0, i * 1.7, 0], "#d9d3c4", 20);
        tower.cyl(r + 0.1, r + 0.1, 0.22, [0, i * 1.7 + 1.5, 0], WHITE, 24);
        for (let c = 0; c < 12; c++) tower.cyl(0.11, 0.11, 1.5, [Math.sin(c / 6 * Math.PI) * r, i * 1.7, Math.cos(c / 6 * Math.PI) * r], WHITE, 6);
      }
    }).rotation.z = -0.09;
  },
  lighthouse(k, look, seed) {
    const stripe = ["#c8442f", "#2d5f86", DARK][seed % 3];
    plaza(k, "#b9b39c");
    k.cyl(3.6, 4.2, 0.9, [0, 0, 0], GREY, 9);
    for (let i = 0; i < 6; i++) k.cyl(1.75 - (i + 1) * 0.14, 1.75 - i * 0.14, 1.7, [0, 0.9 + i * 1.7, 0], i % 2 ? stripe : WHITE, 20);
    k.cyl(1.5, 1.2, 0.35, [0, 11.1, 0], DARK, 20);
    k.cyl(0.7, 0.7, 1.4, [0, 11.45, 0], LIT, 14);
    k.dome(0.95, [0, 12.85, 0], stripe);
    k.part([0, 12.1, 0], (beam) => { for (const x of [-1.5, 1.5]) beam.box([1.4, 0.25, 0.25], [x, -0.12, 0], LIT); }, { axis: "y", speed: 2 });
    k.box([2.2, 1.9, 1.8], [2.5, 0.8, 1.6], WHITE);
    k.gable([2.4, 0.9, 2], [2.5, 2.7, 1.6], stripe);
  },
  tv_tower(k, look, seed) {
    plaza(k);
    const pod = ["#c9d2d4", "#c8442f", "#dcae3c"][seed % 3];
    k.cyl(2.2, 3, 1.6, [0, 0.2, 0], GREY, 20);
    k.cyl(0.55, 1.4, 12.5, [0, 1.8, 0], "#dcdad0", 16);
    if (seed % 2) { k.ball(1.9, [0, 14.6, 0], pod); k.cyl(1.98, 1.98, 0.4, [0, 14.4, 0], LIT, 22); }
    else { k.cyl(2.3, 1, 1.3, [0, 13.2, 0], pod, 24); k.cyl(2.3, 2.3, 0.7, [0, 14.5, 0], LIT, 24); k.cyl(1.2, 2.2, 0.8, [0, 15.2, 0], pod, 24); }
    k.cyl(0.25, 0.5, 3.4, [0, 15.6, 0], "#dcdad0", 10);
    for (let i = 0; i < 3; i++) k.cyl(0.13, 0.16, 1.3, [0, 19 + i * 1.3, 0], i % 2 ? WHITE : "#c8442f", 8);
  },
  eiffel(k, look, seed) {
    const color = look.style === "asia" ? "#d2502f" : "#8a6a4c"; // Tokio qülləsi qırmızı, Eyfel qəhvəyi
    plaza(k, "#b7c39b");
    const level = (y, size, h, next, thick) => {
      for (const x of [-1, 1]) for (const z of [-1, 1]) {
        k.rod([x * size, y, z * size], [x * next, y + h, z * next], thick, color);
        k.rod([x * size, y, z * size], [-x * (size + next) / 2, y + h / 2, z * (size + next) / 2], thick * 0.4, color);
        k.rod([x * size, y, z * size], [x * (size + next) / 2, y + h / 2, -z * (size + next) / 2], thick * 0.4, color);
      }
      k.box([next * 2.5, 0.4, next * 2.5], [0, y + h, 0], color);
    };
    level(0.2, 3.7, 4.6, 2.2, 0.36);
    level(4.9, 1.95, 4.4, 1.05, 0.26);
    level(9.6, 0.95, 5, 0.5, 0.18);
    level(14.8, 0.45, 4, 0.22, 0.12);
    for (let i = 0; i < 4; i++) k.part([0, 0.2, 0], (side) => side.arch([5.2, 4.4, 0.25], [0, 0, 2.95], color, 4.4, 4.1)).rotation.y = i * Math.PI / 2;
    k.cyl(0.06, 0.1, 2.6, [0, 18.9, 0], color, 6);
  },
  skyscraper(k, look, seed) {
    plaza(k);
    const glass = ["#6f9fb0", "#5f8296", "#86a7a4"][seed % 3];
    if (seed % 3 === 0) {
      [[6, 5], [4.8, 6], [3.6, 6], [2.2, 4]].reduce((y, [w, h]) => { k.box([w, h, w], [0, y, 0], glass); k.box([w + 0.2, 0.3, w + 0.2], [0, y + h, 0], WHITE); return y + h; }, 0.2);
      k.cyl(0.05, 0.22, 5, [0, 21.4, 0], WHITE, 8);
    } else if (seed % 3 === 1) {
      for (let i = 0; i < 12; i++) k.box([4.6 - i * 0.17, 1.65, 4.6 - i * 0.17], [0, 0.2 + i * 1.7, 0], i % 4 === 3 ? WHITE : glass).rotation.y = i * 0.11;
      k.cone(0.5, 3, [0, 20.6, 0], WHITE, 6);
    } else {
      k.hip([5, 20, 5], [0, 0.2, 0], glass, 0.42);
      for (let i = 1; i < 9; i++) k.box([5 - i * 0.31, 0.16, 5 - i * 0.31], [0, i * 2.2, 0], WHITE);
      k.box([0.5, 3.4, 1.8], [0, 20, 0], WHITE);
    }
    k.box([7.4, 1.6, 7.4], [0, 0.2, 0], "#d5dad6");
    k.windows(5, 1, [0, 0.5, 3.72], [1.35, 0], [1, 0.9], LIT);
  },
  twin_towers(k) {
    plaza(k);
    k.box([8.6, 2, 4], [0, 0.2, 0], "#d5dad6");
    for (const x of [-2.4, 2.4]) {
      [[1.75, 9], [1.5, 4.5], [1.15, 3], [0.7, 2]].reduce((y, [r, h]) => {
        k.cyl(r, r, h, [x, y, 0], "#9fb4ba", 16);
        for (let f = 1; f < h; f += 1.1) k.cyl(r + 0.06, r + 0.06, 0.18, [x, y + f, 0], "#e6ecec", 16);
        return y + h;
      }, 2.2);
      k.cone(0.4, 3.6, [x, 20.7, 0], "#e6ecec", 10);
    }
    k.box([3.4, 0.6, 0.9], [0, 9.6, 0], "#e6ecec");
    for (const x of [-1, 1]) k.rod([0, 9.7, 0], [x * 1.3, 6.6, 0], 0.12, "#e6ecec");
  },
  marina_bay(k) {
    plaza(k, "#9cc6cc");
    for (const x of [-2.9, 0, 2.9]) {
      k.box([1.9, 11, 1.1], [x, 0.2, -0.3], "#cfdadb").rotation.x = -0.05;
      k.box([1.9, 11, 1.1], [x, 0.2, 0.9], "#8fb0b8").rotation.x = 0.06;
      for (let f = 1; f < 10; f++) k.box([1.95, 0.1, 2.5], [x, 0.4 + f * 1.05, 0.3], WHITE);
    }
    const deck = k.cyl(1, 0.8, 0.8, [0, 11.3, 0.3], WHITE, 28);
    deck.scale.set(4.45, 1, 1.7);
    k.box([6.4, 0.12, 0.9], [0, 12.1, 0.6], "#4fb0c4");
    for (const x of [-3, -1.5, 1.5, 3]) k.ball(0.4, [x, 12.6, -0.4], "#4f8a55");
  },
  modern_museum(k, look, seed, name) {
    plaza(k, "#c3cfae");
    if (seed % 2 || name.startsWith("Heydər")) { // axıcı dalğalı forma
      const wave = (scale, depth, z, color) => {
        const shape = new THREE.Shape().moveTo(-4.2, 0).bezierCurveTo(-3.6, 0.6, -3.2, 6.4, -1.2, 6.2)
          .bezierCurveTo(0.6, 6, 0.4, 2.2, 1.7, 2.4).bezierCurveTo(2.9, 2.6, 3, 4, 3.6, 3.4).bezierCurveTo(4.2, 2.6, 4, 0.6, 4.2, 0);
        const mesh = k.add(new THREE.ExtrudeGeometry(shape, { depth, bevelEnabled: false, curveSegments: 18 }), [0, 0.2, z], color);
        mesh.scale.set(scale, scale, 1);
      };
      wave(1, 4.6, -3.2, WHITE);
      wave(0.9, 0.3, 1.25, GLASS);
      wave(0.72, 1.3, 1.4, "#e4e7e2");
      wave(0.6, 0.2, 2.6, LIT);
    } else { // üst-üstə sürüşmüş kublar
      k.box([7.6, 2.4, 5.6], [0, 0.2, -0.4], "#d3dad8");
      k.box([6, 2.2, 5], [-0.9, 2.6, 0.2], WHITE);
      k.box([5, 2.2, 6], [0.9, 4.8, -0.4], "#c3d1d3");
      k.box([3.2, 1.8, 3.2], [-0.6, 7, 0], GLASS);
      k.windows(5, 1, [0, 0.7, 2.42], [1.4, 0], [1.1, 1.5], LIT);
      k.box([5.2, 1.2, 0.1], [-0.9, 3.1, 2.72], GLASS);
    }
    k.cyl(0.12, 0.12, 2.6, [3.6, 0.2, 3.6], "#c8442f", 8);
    k.hoop(0.7, 0.14, [3.6, 3.4, 3.6], "#c8442f");
  },
  opera_sails(k) {
    k.box([8.9, 0.9, 8.9], [0, 0, 0], "#4fb0c4").scale.y = 0.3;
    k.box([8, 1.2, 6.6], [0, 0.2, 0], "#c9b59a");
    // Yelkən: arxası dolu, önü (+z) açıq qabıq; içində şüşə divar
    const sail = (x, z, size, back = false) => k.part([x, 1.4, z], (part) => {
      const shell = part.add(new THREE.SphereGeometry(1, 20, 12, Math.PI, Math.PI, 0, Math.PI / 2), [0, 0, 0], WHITE);
      shell.material = paint(WHITE, { side: THREE.DoubleSide });
      shell.scale.set(size * 0.62, size * 1.7, size);
      const glass = part.dome(1, [0, 0, -size * 0.3], GLASS);
      glass.scale.set(size * 0.55, size * 1.4, size * 0.12);
      shell.rotation.x = 0.28;
    }).rotation.y = back ? Math.PI : 0;
    for (const [x, big] of [[-1.8, 1], [1.8, 0.86]]) { sail(x, 2.4, 2.3 * big); sail(x, 0.6, 2.8 * big); sail(x, -1, 2.2 * big); sail(x, -1.9, 1.5 * big, true); }
  },
  atomium(k) {
    plaza(k, "#b7c39b");
    // Kub öz diaqonalı üstündə durur: 8 təpə + mərkəz
    const turn = new THREE.Quaternion().setFromUnitVectors(new THREE.Vector3(1, 1, 1).normalize(), new THREE.Vector3(0, 1, 0));
    const corners = [];
    for (const x of [-1, 1]) for (const y of [-1, 1]) for (const z of [-1, 1]) corners.push(new THREE.Vector3(x, y, z).multiplyScalar(2.15).applyQuaternion(turn).add(new THREE.Vector3(0, 5.2, 0)).toArray());
    const center = [0, 5.2, 0];
    corners.forEach((a, i) => {
      k.ball(1, a, "#c3ced2");
      k.rod(a, center, 0.16, "#9fb0b6");
      corners.slice(i + 1).forEach((b) => { if (new THREE.Vector3(...a).distanceTo(new THREE.Vector3(...b)) < 4.4) k.rod(a, b, 0.16, "#9fb0b6"); });
    });
    k.ball(1.1, center, "#d6dfe2");
    k.cyl(1.8, 2, 0.7, [0, 0.2, 0], GREY, 20);
  },
  wheel(k) {
    plaza(k);
    for (const z of [-1, 1]) for (const x of [-2.4, 2.4]) k.rod([x, 0.2, z * 1.5], [0, 6, z * 0.6], 0.18, WHITE);
    k.rod([0, 6, -0.9], [0, 6, 0.9], 0.3, GREY);
    k.part([0, 6, 0], (rim) => {
      for (const z of [-0.45, 0.45]) rim.hoop(4.1, 0.13, [0, 0, z], "#e8eeee");
      for (let i = 0; i < 12; i++) {
        const [x, y] = [Math.cos(i / 6 * Math.PI), Math.sin(i / 6 * Math.PI)];
        rim.rod([0, 0, 0], [x * 4.1, y * 4.1, 0], 0.05, "#cdd7d8");
        rim.box([0.62, 0.62, 0.8], [x * 4.1, y * 4.1 - 0.31, 0], i % 3 ? GLASS : LIT);
      }
    }, { axis: "z", speed: 0.7 });
    k.box([3, 1.1, 2], [0, 0.2, 2.9], "#ffc915");
  },
  windmill(k) {
    plaza(k, "#a9c08a");
    k.box([4, 1.8, 4], [0, 0.2, -0.4], BRICK);
    k.cyl(1.3, 2.1, 5.4, [0, 2, -0.4], "#6f5a44", 8);
    k.cyl(2.7, 2.7, 0.2, [0, 2.4, -0.4], WHITE, 16);
    k.dome(1.45, [0, 7.4, -0.4], DARK, 1.1);
    k.rod([0, 7.6, 0.4], [0, 7.6, 1.9], 0.16, DARK);
    k.part([0, 7.6, 1.9], (sails) => {
      for (let i = 0; i < 4; i++) sails.part([0, 0, 0], (blade) => { blade.box([0.14, 4, 0.12], [0, 0, 0], DARK); blade.box([0.85, 3.1, 0.06], [0.42, 0.8, 0], WHITE); }).rotation.z = i * Math.PI / 2 + 0.3;
    }, { axis: "z", speed: 1.4 });
    ["#c8442f", "#f0a020", "#d86f9a"].forEach((color, i) => k.box([8, 0.35, 0.55], [0, 0.2, 2.6 + i * 0.7], color)); // lalə zolaqları
  },
  bridge(k, look, seed, name) {
    if (/Harbor|Rus|Kvanqan|Erazm/.test(name)) seed = 1;
    if (name.startsWith("Qızıl Qapı")) seed = 0;
    if (/Daş|Köhnə|Karl|Qırmızı/.test(name)) seed = 2;
    const color = ["#c4472f", "#8f9a9c", STONE][seed % 3];
    k.box([8.9, 0.12, 8.9], [0, 0, 0], "#4fb0c4");
    for (const x of [-4.1, 4.1]) k.box([0.7, 1, 8.9], [x, 0, 0], "#b9b39c");
    if (seed % 3 === 2) { // daş tağlı körpü
      for (const x of [-2.4, 0, 2.4]) k.arch([2.5, 3, 2], [x, 0, 0], color, 1.8, 2.4);
      k.box([8.9, 0.6, 2.4], [0, 2.7, 0], color);
      for (const z of [-1.15, 1.15]) k.box([8.9, 0.5, 0.16], [0, 3.3, z], color);
      return;
    }
    k.box([8.9, 0.35, 2], [0, 2.2, 0], "#6f716c");
    for (const x of [-2.4, 2.4]) {
      for (const z of [-1.1, 1.1]) k.box([0.4, 8.4, 0.4], [x, 0, z], color);
      for (const y of [4.6, 8]) k.box([0.4, 0.4, 2.4], [x, y, 0], color);
      for (const z of [-1.1, 1.1]) for (let i = 1; i < 4; i++) for (const way of [-1, 1]) k.rod([x, 8.2 - i * 0.3, z], [x + way * i * 0.65, 2.5, z], 0.05, color);
    }
    for (const z of [-1.1, 1.1]) for (const x of [-1, 1]) k.rod([x * 2.4, 8.2, z], [x * 4.3, 2.5, z], 0.08, color);
  },
  monument(k, look, seed) {
    plaza(k);
    [[4.6, 0.5], [3.6, 0.5], [2.6, 1.2]].reduce((y, [w, h]) => { k.box([w, h, w], [0, y, 0], GREY); return y + h; }, 0.2);
    if (seed % 3 === 0) { k.hip([1.7, 10.5, 1.7], [0, 2.4, 0], "#e0d8c4", 0.62); k.hip([1.06, 1.1, 1.06], [0, 12.9, 0], GOLD); }
    else if (seed % 3 === 1) { k.cyl(0.55, 0.7, 9, [0, 2.4, 0], "#e0d8c4", 18); k.cyl(1, 0.6, 0.6, [0, 11.4, 0], GOLD, 18); k.cone(0.5, 1.9, [0, 12, 0], GOLD, 10); k.ball(0.32, [0, 14, 0], GOLD); }
    else { for (let i = 0; i < 3; i++) k.part([0, 2.4, 0], (leg) => { leg.box([0.7, 9.5, 0.5], [0, 0, 1], WHITE).rotation.x = -0.09; }).rotation.y = i / 3 * Math.PI * 2; k.ball(0.75, [0, 12.2, 0], GOLD); }
    for (const x of [-3.4, 3.4]) for (const z of [-3.4, 3.4]) k.ball(0.75, [x, 0.6, z], "#5d8a64");
  },
  statue(k, look, seed, name) {
    const color = name.startsWith("Azadlıq") ? "#6fa58f" : ["#a8763f", "#b9b7ac", "#8a6a4c"][seed % 3];
    plaza(k, "#b7c39b");
    k.cyl(3.6, 3.9, 0.7, [0, 0.2, 0], GREY, 8);
    k.hip([3, 4.2, 3], [0, 0.9, 0], "#d3c7a8", 0.78);
    k.cyl(0.6, 1.25, 4.6, [0, 5.1, 0], color, 10);
    k.box([1.7, 1.2, 0.9], [0, 9, 0], color);
    k.ball(0.55, [0, 10.8, 0], color);
    k.rod([0.7, 9.9, 0], [1.3, 12.4, 0.2], 0.22, color); // qaldırılmış əl
    k.cone(0.34, 0.8, [1.35, 12.5, 0.2], GOLD, 8);
    k.rod([-0.8, 9.9, 0], [-1, 8, 0.6], 0.2, color);
    k.box([0.7, 0.95, 0.18], [-1, 7.6, 0.7], color);
  },
  christ(k) {
    k.cyl(2.6, 4.4, 2.8, [0, 0, 0], "#6f8f62", 9);
    k.box([2, 2, 2], [0, 2.7, 0], GREY);
    k.cyl(0.7, 1.1, 5, [0, 4.7, 0], "#e3dfd2", 10);
    k.box([8.2, 0.75, 0.8], [0, 9, 0], "#e3dfd2");
    k.box([2, 1.2, 0.95], [0, 8.7, 0], "#e3dfd2");
    for (const x of [-2.4, 2.4]) k.hip([2.2, 0.9, 0.7], [x, 8.2, 0], "#e3dfd2", 1);
    k.ball(0.62, [0, 10.6, 0], "#e3dfd2");
  },
  pagoda(k, look, seed) {
    const [wall, top] = [["#b8432f", "#3f5a5f"], [WHITE, "#4a5a52"], ["#d9a93a", "#6a4630"]][seed % 3];
    plaza(k, "#b9b7a4");
    k.box([6.6, 0.8, 6.6], [0, 0.2, 0], GREY);
    let y = 1;
    for (let i = 0; i < 5; i++) {
      const size = 4.4 - i * 0.6;
      k.box([size, 1.7, size], [0, y, 0], wall);
      k.box([size * 0.4, 1.1, 0.1], [0, y + 0.2, size / 2 + 0.03], i % 2 ? LIT : DARK);
      k.hip([size + 2.4, 0.9, size + 2.4], [0, y + 1.6, 0], top, 0.5);
      y += 2.35;
    }
    k.cyl(0.08, 0.14, 2.8, [0, y, 0], GOLD, 8);
    for (let i = 0; i < 4; i++) k.cyl(0.32 - i * 0.05, 0.32 - i * 0.05, 0.12, [0, y + 0.7 + i * 0.45, 0], GOLD, 12);
  },
  asian_temple(k, look, seed) {
    const top = ["#d09a2e", "#4a6a62", "#3f4f5a"][seed % 3];
    k.box([8.8, 0.8, 7.6], [0, 0, 0], "#ddd6c4");
    k.box([7.8, 0.6, 6.4], [0, 0.8, 0], "#ddd6c4");
    k.box([2, 0.5, 1], [0, 0, 4], "#c9c2ae");
    k.box([6, 3, 4], [0, 1.4, -0.3], "#c23b30");
    k.columns(6, 6.8, 3, [0, 1.4, 2.5], "#a82f28", 0.22);
    k.columns(6, 6.8, 3, [0, 1.4, -2.7], "#a82f28", 0.22);
    k.windows(5, 1, [0, 1.8, 1.72], [1.15, 0], [0.8, 1.9], LIT);
    k.box([7.2, 0.4, 5.6], [0, 4.3, -0.1], "#2f7f78");
    k.hip([8.8, 1.3, 7.2], [0, 4.7, -0.1], top, 0.66);
    k.box([5.4, 1.1, 3.8], [0, 6, -0.1], "#c23b30");
    k.hip([7, 1, 5.4], [0, 7, -0.1], top, 0.62);
    k.gable([4.4, 1.4, 3.3], [0, 8, -0.1], top, true);
    k.box([4.6, 0.25, 0.3], [0, 9.3, -0.1], GOLD);
  },
  stupa(k, look, seed) {
    const [body, spire] = [[GOLD, GOLD], [WHITE, GOLD], ["#8f887a", "#7a7468"]][seed % 3];
    [[8.6, 0.7], [7.2, 0.8], [5.8, 0.8]].reduce((y, [w, h]) => { k.box([w, h, w], [0, y, 0], seed % 3 === 0 ? "#e6c36a" : "#ded6c2"); return y + h; }, 0);
    k.lathe([[2.7, 0], [2.6, 0.8], [2.2, 2.2], [1.3, 3.4], [0.8, 4.1], [0, 4.2]], [0, 2.3, 0], body, 26);
    k.box([1.4, 0.8, 1.4], [0, 6.4, 0], seed % 3 === 1 ? GOLD : body);
    for (let i = 0; i < 6; i++) k.cyl(0.55 - i * 0.08, 0.62 - i * 0.08, 0.5, [0, 7.2 + i * 0.5, 0], spire, 14);
    k.cone(0.14, 2, [0, 10.2, 0], GOLD, 8);
    for (const x of [-3.1, 3.1]) for (const z of [-3.1, 3.1]) { k.lathe([[0.55, 0], [0.5, 0.5], [0.15, 1.2], [0, 2.4]], [x, 0.7, z], body, 12); }
  },
  gopuram(k, look, seed) {
    const colors = seed % 2 ? ["#d98f4a", "#4fa3a8", "#d86f6a", "#e0b84a", "#7fae5f"] : ["#b7a88a", "#a89878", "#b7a88a", "#a89878", "#b7a88a"];
    plaza(k, "#cdbf9a");
    k.arch([6.4, 3, 4.4], [0, 0.2, 0], "#c9b48c", 1.5, 2.5);
    let y = 3.2;
    for (let i = 0; i < 6; i++) {
      const w = 6 - i * 0.75, d = 4 - i * 0.42;
      k.box([w, 1.2, d], [0, y, 0], colors[i % 5]);
      k.box([w + 0.3, 0.25, d + 0.3], [0, y + 1.2, 0], "#e6d9b8");
      for (let n = 0; n < 5 - (i >> 1); n++) k.cyl(0.16, 0.22, 0.8, [-w / 2 + 0.5 + n * ((w - 1) / (4 - (i >> 1))), y + 0.2, d / 2 + 0.08], colors[(i + 2) % 5], 6);
      y += 1.45;
    }
    k.dome(1, [0, y, 0], colors[0]);
    for (const x of [-0.6, 0, 0.6]) k.cone(0.14, 0.9, [x, y + 0.8, 0], GOLD, 6);
    if (!(seed % 2)) for (const x of [-3.6, 3.6]) k.lathe([[0.75, 0], [0.85, 2.6], [0.6, 4.2], [0, 6]], [x, 0.2, -2.6], "#a89878", 10);
  },
  pyramid(k) {
    k.box([8.9, 0.12, 8.9], [0, 0, 0], "#e6cf96");
    k.hip([7, 6.4, 7], [-0.8, 0.1, -0.8], "#dcbd7a");
    k.hip([1.3, 1.2, 1.3], [-0.8, 5.32, -0.8], "#f0e2bd");
    k.hip([3, 2.7, 3], [2.9, 0.1, 2.4], "#d3b06a");
    k.box([0.9, 1, 1.9], [-1.4, 0.1, 3.5], "#c9a562"); k.ball(0.55, [-1.4, 1.4, 4], "#c9a562"); // sfinks
  },
  step_pyramid(k) {
    plaza(k, "#a9b98a");
    for (let i = 0; i < 6; i++) k.box([8.4 - i * 1.15, 1.05, 8 - i * 1.15], [0, 0.2 + i * 1.05, -0.2], i % 2 ? "#c2b28c" : "#b3a27c");
    k.box([2.1, 1.7, 1.9], [0, 6.5, -0.2], "#c2b28c");
    k.box([0.8, 1.1, 0.1], [0, 6.5, 0.8], DARK);
    k.box([2.4, 0.35, 2.2], [0, 8.2, -0.2], "#8f8062");
    const stairs = k.box([1.8, 0.4, 7.6], [0, 0, 0], "#d9caa4");
    stairs.rotation.x = 1.03; stairs.position.set(0, 3.35, 2.55);
  },
};

export const MODELS = { hotel, restaurant, market, ...LANDMARKS };

// ---- Ağac və fon evləri
export function tree(kit, kind, x, z, size = 1) {
  if (kind === "palm") {
    kit.cyl(0.14, 0.24, 3.4 * size, [x, 0, z], "#8a6b45", 7);
    for (let i = 0; i < 6; i++) {
      kit.part([x, 3.4 * size, z], (leaf) => { leaf.box([0.42, 0.08, 1.9], [0, 0, 0.8], "#5f9a4c").rotation.x = 0.42; }).rotation.y = i / 3 * Math.PI;
    }
  } else if (kind === "pine") {
    kit.cyl(0.16, 0.2, 0.9, [x, 0, z], "#6a4a2e", 6);
    for (let i = 0; i < 3; i++) kit.cone((1.2 - i * 0.28) * size, 1.6 * size, [x, 0.7 + i * 0.95 * size, z], "#3f6f55", 8);
  } else if (kind === "cypress") {
    kit.lathe([[0.1, 0], [0.6, 0.9], [0.5, 2.6], [0, 4.4]].map(([r, y]) => [r * size, y * size]), [x, 0.2, z], "#456f4a", 8);
  } else {
    kit.cyl(0.14, 0.2, 1.3, [x, 0, z], "#7a5a3e", 6);
    kit.ball(1.05 * size, [x, 2, z], "#6a9a5c");
    kit.ball(0.7 * size, [x + 0.5, 2.6, z + 0.3], "#7aa866");
  }
}

export function house(kit, look, seed, height) {
  const style = styleOf(look), wall = style.walls[seed % style.walls.length];
  const [w, d] = [4 + seed % 3 * 0.5, 4 + (seed >>> 2) % 3 * 0.5];
  const h = style.shape === "tower" ? Math.min(height * 1.4, 13) : height;
  kit.box([w, h, d], [0, 0, 0], wall);
  roof(kit, style, [w, d], h, 0.8);
  for (let y = 0.8; y < h - 0.9; y += 1.7) {
    kit.box([w * 0.72, 0.75, d + 0.12], [0, y, 0], GLASS); // dörd tərəfdə pəncərə zolağı
    kit.box([w + 0.12, 0.75, d * 0.72], [0, y, 0], GLASS);
  }
}

// Eyni rəngli hissələri bir fiqurda birləşdirir: brauzer yüzlərlə əvəzinə bir neçə obyekt çəkir.
// Fırlanan hissələr (userData.spin) ayrıca qalır.
function merge(root) {
  root.updateMatrixWorld(true);
  const base = root.matrixWorld.clone().invert();
  const byMaterial = new Map();
  const spinning = [];
  const visit = (node) => {
    if (node !== root && node.userData.spin) return spinning.push(node);
    if (node.isMesh) byMaterial.set(node.material, [...(byMaterial.get(node.material) ?? []), node]);
    node.children.forEach(visit);
  };
  visit(root);
  const meshes = [...byMaterial].map(([mat, nodes]) => {
    const positions = [], normals = [];
    nodes.forEach((node) => {
      const flat = node.geometry.index ? node.geometry.toNonIndexed() : node.geometry;
      flat.applyMatrix4(base.clone().multiply(node.matrixWorld));
      positions.push(flat.attributes.position.array); normals.push(flat.attributes.normal.array);
      node.geometry.dispose();
    });
    const join = (arrays) => {
      const all = new Float32Array(arrays.reduce((sum, a) => sum + a.length, 0));
      arrays.reduce((at, a) => { all.set(a, at); return at + a.length; }, 0);
      return new THREE.BufferAttribute(all, 3);
    };
    const mesh = new THREE.Mesh(new THREE.BufferGeometry().setAttribute("position", join(positions)).setAttribute("normal", join(normals)), mat);
    mesh.castShadow = mesh.receiveShadow = true;
    return mesh;
  });
  spinning.forEach((node) => {
    root.attach(node); // yeri dəyişmir, yalnız valideyni
    merge(node);
  });
  root.clear();
  root.add(...meshes, ...spinning);
  return root;
}

// draw(kit) ilə fiqurları yığıb hazır qrup qaytarır
export function build(draw) {
  const kit = new Kit();
  draw(kit);
  return merge(kit.group);
}

export function buildPlace(place, look) {
  const draw = MODELS[place.model] ?? MODELS.monument;
  return build((kit) => draw(kit, look, hash(place.name), place.name));
}
