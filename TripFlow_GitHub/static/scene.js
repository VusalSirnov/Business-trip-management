// Şəhər səhnəsi. Three.js-dən gələnlər: Scene, Camera, Renderer, Mesh, Raycaster, OrbitControls.
// Bizim yazdığımız: bina şablonları (models.js), onların bazadakı koordinata görə yerləşməsi,
// şəhərin təbiəti (dəniz, çay, dağ, səhra) və klikdən sonrakı hərəkətlər.
// Qayda: səhifə açılanda və siçan binanın üstündən keçəndə heç nə tərpənmir, yalnız klikdən sonra.
import * as THREE from "three";
import { OrbitControls } from "./vendor/OrbitControls.js";
import { GLASS, LIT, build, buildPlace, hash, house, paint, styleOf, tree } from "./models.js";

const SCALE = 3000; // 0.001 dərəcə = səhnədə 3 vahid (buildings.py ilə eyni)
const WATER = "#5aa9b8";

const LAND = { // destinations.terrain → yerin rəngi və ağaclar
  coast: { ground: "#d9d3b4", trees: ["leaf", "palm"] },
  river: { ground: "#cfd3b2", trees: ["leaf"] },
  mountain: { ground: "#c7ceaf", trees: ["pine", "leaf"] },
  desert: { ground: "#e6d09c", trees: ["palm"] },
  plain: { ground: "#d3d3b0", trees: ["leaf"] },
};
const TREES = { nordic: ["pine", "leaf"], medit: ["cypress", "leaf"], tropic: ["palm"] };

const overlaps = ([ax0, az0, ax1, az1], [bx0, bz0, bx1, bz1]) => ax0 < bx1 && bx0 < ax1 && az0 < bz1 && bz0 < az1;

// Şəhərin arxası və kənarları: binaların yerinə (36 vahid) və yollara toxunmur
function scenery(kit, terrain, trees, seed) {
  const plant = (x, z, size = 1) => tree(kit, trees[Math.abs(Math.round(x + z)) % trees.length], x, z, size);
  if (terrain === "coast") {
    kit.box([500, 0.5, 6], [0, -0.42, -42], "#ecdcae"); // çimərlik
    kit.box([500, 0.2, 300], [0, -0.16, -195], WATER);
    kit.box([3, 0.35, 16], [14, 0, -50], "#8a6440"); // körpücük
    for (let i = 0; i < 8; i++) { const x = -44 + i * 12; if (Math.abs(x) > 6) plant(x, -39.5); }
  } else if (terrain === "river") {
    kit.box([500, 0.16, 15], [0, -0.08, -47], WATER);
    kit.box([500, 0.5, 1], [0, 0, -39.2], "#b9b39c"); kit.box([500, 0.5, 1], [0, 0, -54.8], "#b9b39c");
    for (const x of [-26, 0, 26]) { // çaydan keçən yol və körpülər
      kit.box([5.6, 0.5, 17], [x, 0.5, -47], "#b7b5a6");
      for (const side of [-2.7, 2.7]) kit.box([0.3, 0.9, 17], [x + side, 1, -47], "#e6e0cf");
    }
    for (let i = 0; i < 12; i++) plant(-58 + i * 10 + seed % 5, -60 - i % 3 * 4, 1.2);
  } else if (terrain === "mountain") {
    for (let i = 0; i < 9; i++) {
      const h = 17 + (seed >>> i) % 14, x = -112 + i * 25, z = -74 - i % 3 * 14;
      kit.cone(h * 1.05, h, [x, -1, z], i % 2 ? "#8b9a86" : "#7c8c80", 6);
      if (h > 21) kit.cone(h * 0.35, h * 0.335, [x, -0.95 + h * 0.67, z], "#f4f6f4", 6); // qarlı zirvə
    }
    for (let i = 0; i < 14; i++) plant(-62 + i * 9, -44 - i % 4 * 5, 1.25);
  } else if (terrain === "desert") {
    for (let i = 0; i < 8; i++) kit.dome(15 + (seed >>> i) % 9, [-95 + i * 27, -1.5, -62 - i % 3 * 12], i % 2 ? "#dfc48c" : "#e8d29f", 0.26);
    for (let i = 0; i < 7; i++) plant(-46 + i * 14, -42 - i % 2 * 5, 1.1);
    kit.cyl(6, 6, 0.1, [-24, 0, -47], WATER, 18);
  } else {
    ["#b9c98a", "#d9c678", "#a9bd7e", "#e0cf94"].forEach((color, i) => kit.box([26, 0.12, 22], [-48 + i * 32, 0, -54], color)); // tarlalar
    for (let i = 0; i < 14; i++) plant(-62 + i * 9, -41 - i % 2 * 27, 1.15);
  }
}

// places və look: /api/cities/<id>/places cavabı. onSelect: binaya klikləyəndə çağırılır.
// highlight(id, true) binanı seçib canlandırır, sync(places) səhnəni yeni məlumata uyğunlaşdırır.
export function buildScene(box, center, places, look, onSelect) {
  const renderer = new THREE.WebGLRenderer({ antialias: true, alpha: true });
  renderer.setPixelRatio(Math.min(devicePixelRatio, 2));
  renderer.shadowMap.enabled = true;
  renderer.shadowMap.autoUpdate = false; // kölgə yalnız bina dəyişəndə yenidən hesablanır
  box.append(renderer.domElement);

  const calm = matchMedia("(prefers-reduced-motion: reduce)").matches;
  const scene = new THREE.Scene();
  scene.fog = new THREE.Fog("#e6d2ab", 115, 235); // uzaq yerlər axşam dumanında itir
  const camera = new THREE.PerspectiveCamera(38, 1, 1, 420);
  const home = new THREE.Vector3(42, 40, 66);
  camera.position.copy(home);
  const controls = new OrbitControls(camera, renderer.domElement);
  controls.target.set(0, 2, 0);
  controls.maxPolarAngle = 1.4;
  controls.minDistance = 22;
  controls.maxDistance = 125;
  controls.enableDamping = !calm;

  scene.add(new THREE.HemisphereLight("#e3edf2", "#c0a27a", 1.7));
  const sun = new THREE.DirectionalLight("#ffd9a3", 2.7);
  sun.position.set(46, 38, 14);
  sun.castShadow = true;
  sun.shadow.mapSize.set(2048, 2048);
  sun.shadow.normalBias = 0.12; // əyri səthlərdə nöqtəli kölgə olmasın
  Object.assign(sun.shadow.camera, { left: -48, right: 48, top: 48, bottom: -48 });
  scene.add(sun);

  // ---- Şəhərin planı: adı, üslubu, təbiəti və əhalisi hər şəhərə fərqli mənzərə verir
  const seed = hash(look.city);
  const terrain = LAND[look.terrain] ? look.terrain : "plain";
  const trees = terrain === "desert" ? LAND.desert.trees : TREES[look.style] ?? LAND[terrain].trees;
  const size = 0.75 + Math.min(Math.max(Math.log10((look.population || 1e5) / 2e4), 0), 3) * 0.42; // böyük şəhərdə evlər hündürdür
  const roadEnd = terrain === "coast" ? -38.5 : -250; // dənizdə yol yoxdur

  scene.add(build((kit) => {
    if (terrain === "coast") kit.box([500, 1, 290], [0, -1, 106], LAND.coast.ground);
    else if (terrain === "river") { kit.box([500, 1, 290], [0, -1, 105.6], LAND.river.ground); kit.box([500, 1, 200], [0, -1, -154.8], LAND.river.ground); }
    else kit.box([500, 1, 500], [0, -1, 0], LAND[terrain].ground);
    const road = "#8f8e84", walk = "#d8d3c2", line = "#f1ead2";
    kit.box([500, 0.05, 7], [0, 0, 0], walk);
    kit.box([7, 0.05, 250 - roadEnd], [0, 0.004, (250 + roadEnd) / 2], walk);
    kit.box([500, 0.08, 5], [0, 0, 0], road);
    kit.box([5, 0.08, 250 - roadEnd], [0, 0.004, (250 + roadEnd) / 2], road);
    for (let i = -60; i <= 60; i += 4) {
      if (Math.abs(i) < 4) continue;
      kit.box([1.8, 0.03, 0.16], [i, 0.08, 0], line);
      if (i > roadEnd && !(terrain === "river" && i < -37)) kit.box([0.16, 0.03, 1.8], [0, 0.084, i], line);
    }
    for (let i = -30; i <= 30; i += 7) { // yol kənarındakı ağaclar və fənərlər
      if (Math.abs(i) < 6) continue;
      tree(kit, trees[0], i, 4.4, 0.8); tree(kit, trees[trees.length - 1], -4.4, i, 0.8);
      kit.box([0.1, 2.6, 0.1], [i + 3.4, 0, -4], "#4a4a46"); kit.ball(0.22, [i + 3.4, 2.7, -4], LIT);
    }
    scenery(kit, terrain, trees, seed);
  }));

  // Fon evləri və parklar: məkan gələndə yerini ona verir. Düzülüşü şəhərin adına bağlıdır.
  const fillers = [];
  for (let i = 0; i < 8; i++) {
    for (let j = 0; j < 8; j++) {
      const x = (i < 4 ? -33 + i * 8 : 9 + (i - 4) * 8), z = (j < 4 ? -33 + j * 8 : 9 + (j - 4) * 8);
      const own = hash(`${look.city}${i}${j}`);
      if (own % 7 === 0) continue; // boş meydança
      const group = build((kit) => {
        if (own % 4 === 0) for (const [dx, dz] of [[-1.6, 0.4], [1.5, 1.4], [0.4, -1.7]]) tree(kit, trees[(own >>> 3) % trees.length], dx, dz, 0.9);
        else house(kit, look, own >>> 2, (2.6 + (own >>> 4) % 4 * 1.1) * size * (x > -8 && z > 0 ? 0.6 : 1)); // öndəki evlər alçaqdır, mənzərəni bağlamır
      });
      group.position.set(x, 0, z);
      group.rotation.y = Math.abs(x) < Math.abs(z) ? (x > 0 ? -Math.PI / 2 : Math.PI / 2) : (z > 0 ? Math.PI : 0);
      fillers.push({ group, area: [x - 3.4, z - 3.4, x + 3.4, z + 3.4] });
    }
  }

  // Maşınlar və qayıq dayanır, "Şəhəri canlandır" düyməsindən sonra hərəkət edir
  const movers = [["#c8442f", 1, 1], ["#2d6fa6", 1, -1], ["#f0b02e", 0, 1], ["#fbfbf8", 0, -1]].map(([color, along, way], i) => {
    const group = build((kit) => {
      kit.box([2.2, 0.55, 1.05], [0, 0.25, 0], color); kit.box([1.2, 0.5, 0.95], [-0.1, 0.8, 0], GLASS);
      for (const x of [-0.7, 0.7]) kit.box([0.45, 0.45, 1.15], [x, 0.05, 0], "#2a2a28");
    });
    const start = (i * 17 + seed % 13) % 50 - 25, lane = way * 1.25;
    group.rotation.y = along ? (way > 0 ? 0 : Math.PI) : (way > 0 ? -Math.PI / 2 : Math.PI / 2);
    const [low, high] = along ? [-60, 60] : [Math.max(roadEnd + 2, terrain === "river" ? -37 : -60), 60];
    return { group, speed: way * (6 + i), at: Math.max(start, low), low, high, put: (at) => (along ? group.position.set(at, 0.05, lane) : group.position.set(-lane, 0.05, at)) };
  });
  if (terrain === "coast" || terrain === "river") {
    const group = build((kit) => { kit.hip([2, 1, 5], [0, -0.6, 0], "#7a4a2c", 0.9); kit.box([0.14, 5, 0.14], [0, 0, 0], "#6a4a2e"); kit.gable([3, 3.4, 0.08], [0.1, 1.2, 0], "#fbfbf8"); });
    group.rotation.y = Math.PI / 2;
    const z = terrain === "coast" ? -58 : -47;
    movers.push({ group, speed: 2.2, at: 14 + seed % 5, low: terrain === "coast" ? -60 : 5, high: terrain === "coast" ? 60 : 21, back: terrain === "river", put: (at) => group.position.set(at, 0, z) });
  }
  movers.forEach((mover) => { mover.put(mover.at); scene.add(mover.group); });

  const ring = new THREE.Mesh(new THREE.RingGeometry(6.2, 7, 48), new THREE.MeshBasicMaterial({ color: "#ffc915" }));
  ring.rotation.x = -Math.PI / 2;
  ring.position.y = 0.14;
  ring.visible = false;
  scene.add(ring);

  const buildings = new Map(); // place.id → { place, group, label, top }

  const labelPoint = new THREE.Vector3();
  const tools = box.parentElement.querySelector(".map-tools"); // yuxarıdakı düymələr
  const draw = () => {
    renderer.render(scene, camera);
    const taken = [], right = tools.offsetLeft + tools.offsetWidth, bottom = tools.offsetTop + tools.offsetHeight;
    [...buildings.values()].map((item) => {
      labelPoint.copy(item.top).project(camera); // -1…1 aralığı
      item.size ??= [item.label.offsetWidth, item.label.offsetHeight];
      return { item, x: (labelPoint.x + 1) / 2 * box.clientWidth, y: (1 - labelPoint.y) / 2 * box.clientHeight };
    }).sort((a, b) => b.y - a.y).forEach(({ item: { label, size: [w, h] }, x, y }) => {
      if (y > 0 && y < bottom + h + 4 && x - w / 2 < right) y = bottom + h + 4; // düymələrin arxasında qalmasın
      // Adlar bir-birini örtməsin: üst-üstə düşən ad yuxarı qalxır
      const hit = () => taken.find((t) => Math.abs(t.x - x) < (t.w + w) / 2 + 3 && Math.abs(t.y - y) < h + 3);
      for (let other = hit(); other; other = hit()) y = other.y - h - 4;
      taken.push({ x, y, w });
      label.style.transform = `translate(-50%, -100%) translate(${x}px, ${y}px)`;
    });
  };
  controls.addEventListener("change", draw);

  // Kameranı yumşaq hərəkət etdirir: yavaş başlayır, yavaş dayanır.
  let motion = 0;
  const animate = (duration, step) => {
    cancelAnimationFrame(motion);
    const begin = performance.now();
    const tick = (now) => {
      const part = calm ? 1 : Math.min(Math.max((now - begin) / duration, 0), 1);
      step(part < 0.5 ? 4 * part ** 3 : 1 - (2 - 2 * part) ** 3 / 2);
      controls.update(); // "change" hadisəsi səhnəni yenidən çəkir
      if (part < 1) motion = requestAnimationFrame(tick);
    };
    motion = requestAnimationFrame(tick);
  };
  // İstifadəçi səhnəyə toxunanda uçuş dayanır, buraxanda sürət yavaşca sönür.
  const settle = () => { if (controls.update()) motion = requestAnimationFrame(settle); };
  controls.addEventListener("start", () => cancelAnimationFrame(motion));
  controls.addEventListener("end", settle);

  // Kamera binaya yaxınlaşır və ona yolun tərəfindən baxır; seçim ləğv olunanda ümumi görünüşə qayıdır
  const flyTo = (item) => {
    const from = [camera.position.clone(), controls.target.clone()];
    let to = [home.clone(), new THREE.Vector3(0, 2, 0)];
    if (item) {
      const target = item.group.position.clone().setY(Math.min(item.top.y * 0.42, 7));
      const face = item.group.rotation.y + 0.55; // bir az yandan
      const distance = 24 + item.top.y * 1.05;
      to = [target.clone().add(new THREE.Vector3(Math.sin(face) * distance, distance * 0.5, Math.cos(face) * distance)), target];
    }
    animate(1300, (t) => {
      camera.position.lerpVectors(from[0], to[0], t);
      controls.target.lerpVectors(from[1], to[1], t);
      camera.position.y += Math.sin(Math.PI * t) * 5; // yüngül qövs
    });
  };

  // ---- Binanın klikdən sonrakı hərəkəti: bir dəfə "nəfəs alır", pəncərələri yanır, fırlanan hissələri işləyir
  const spins = (root) => { const found = []; root.traverse((node) => { if (node.userData.spin) found.push(node); }); return found; };
  const turn = (nodes, seconds) => nodes.forEach((node) => { node.rotation[node.userData.spin.axis] += node.userData.spin.speed * seconds; });
  let waking = null;
  const wake = (group, grow = false) => {
    waking?.();
    if (calm) return draw();
    const wheels = spins(group);
    const lamps = group.children.filter((mesh) => mesh.isMesh // fırlanan hissə qrupdur, materialı yoxdur
      && (mesh.material === paint(GLASS) || mesh.material.color.equals(new THREE.Color(LIT))));
    const before = lamps.map((mesh) => mesh.material);
    const glow = lamps.map((mesh) => {
      mesh.material = mesh.material.clone();
      mesh.material.emissive.set("#ffb347");
      return mesh.material;
    });
    const base = before.map((m) => m.emissiveIntensity * (m.emissive.getHex() ? 1 : 0));
    const duration = wheels.length ? 5000 : 2200;
    const begin = performance.now();
    let last = begin, frame = 0;
    waking = () => {
      cancelAnimationFrame(frame);
      waking = null;
      group.scale.set(1, 1, 1);
      lamps.forEach((mesh, i) => { mesh.material = before[i]; glow[i].dispose(); });
      renderer.shadowMap.needsUpdate = true;
      draw();
    };
    const tick = (now) => {
      const time = Math.max(now - begin, 0), part = time / duration;
      if (part >= 1) return waking();
      const rise = Math.min(time / 750, 1);
      group.scale.y = grow ? Math.max(1 - (1 - rise) ** 3, 0.01) : 1 + Math.sin(rise * Math.PI) * 0.09;
      const power = Math.sin(Math.min(part * 1.15, 1) * Math.PI);
      glow.forEach((m, i) => { m.emissiveIntensity = base[i] + power * 1.1; });
      turn(wheels, (now - last) / 1000 * Math.min(1, power * 1.6));
      last = now;
      renderer.shadowMap.needsUpdate = rise < 1 || wheels.length > 0;
      draw();
      frame = requestAnimationFrame(tick);
    };
    frame = requestAnimationFrame(tick);
  };

  let current = null;
  const highlight = (id, clicked = false, grow = false) => {
    const item = buildings.get(id);
    if (clicked && (id !== current || item)) {
      if (item || current !== null) flyTo(item);
      if (item) wake(item.group, grow);
    }
    current = item ? id : null;
    buildings.forEach(({ label }, key) => label.classList.toggle("selected", key === id));
    ring.visible = Boolean(item);
    if (item) {
      const [x0, z0, x1, z1] = item.place.footprint;
      ring.position.set((x0 + x1) / 2, 0.14, (z0 + z1) / 2);
    }
    draw();
  };

  const addBuilding = (place) => {
    const group = buildPlace(place, look);
    const top = new THREE.Vector3(0, new THREE.Box3().setFromObject(group).max.y + 1, 0);
    // Yeri: koordinatının şəhər mərkəzindən fərqi × miqyas.
    group.position.set((place.longitude - center.longitude) * SCALE, 0, (center.latitude - place.latitude) * SCALE);
    group.rotation.y = THREE.MathUtils.degToRad(place.rotation);
    group.traverse((part) => { part.userData.placeId = place.id; });
    scene.add(group);

    // Binanın adı adi HTML düyməsidir: draw() 3D nöqtəni ekran koordinatına çevirir.
    const label = document.createElement("button");
    label.className = `scene-label ${place.place_type}`;
    label.textContent = place.name;
    label.tabIndex = -1; // klaviatura üçün eyni məkanlar soldakı siyahıda var
    label.addEventListener("click", () => onSelect(place.id));
    box.append(label);
    buildings.set(place.id, { place, group, label, top: top.add(group.position) });
  };

  const removeBuilding = (id) => {
    const { group, label } = buildings.get(id);
    if (id === current) waking?.();
    buildings.delete(id);
    label.remove();
    scene.remove(group);
    group.traverse((part) => part.geometry?.dispose());
  };

  // Açar place.id-dir: məlumat neçə dəfə yüklənsə də, bir məkanın bir binası olur.
  const shape = (place) => [place.model, place.latitude, place.longitude, place.rotation].join();
  const sync = (next) => {
    const wanted = new Map(next.filter((place) => place.footprint).map((place) => [place.id, place]));
    [...buildings.keys()].filter((id) => !wanted.has(id)).forEach(removeBuilding);
    wanted.forEach((place, id) => {
      const old = buildings.get(id);
      if (old && shape(old.place) === shape(place)) {
        old.place = place;
        old.label.textContent = place.name;
        old.size = undefined;
        return;
      }
      if (old) removeBuilding(id);
      addBuilding(place);
    });
    fillers.forEach(({ group, area }) => {
      if ([...wanted.values()].some((place) => overlaps(area, place.footprint))) scene.remove(group);
      else scene.add(group);
    });
    renderer.shadowMap.needsUpdate = true;
    draw();
  };

  // ---- "Şəhəri canlandır": maşınlar, qayıq və fırlanan binalar düymə ilə işləyir və dayanır
  let living = 0;
  const live = (on) => {
    cancelAnimationFrame(living);
    living = 0;
    if (!on) return;
    let last = performance.now();
    const tick = (now) => {
      const seconds = Math.min((now - last) / 1000, 0.1);
      last = now;
      movers.forEach((mover) => {
        mover.at += mover.speed * seconds;
        if (mover.back && (mover.at > mover.high || mover.at < mover.low)) { mover.speed *= -1; mover.at = Math.min(Math.max(mover.at, mover.low), mover.high); mover.group.rotation.y += Math.PI; }
        else if (mover.at > mover.high) mover.at = mover.low;
        else if (mover.at < mover.low) mover.at = mover.high;
        mover.put(mover.at);
      });
      if (!waking) buildings.forEach(({ group }) => turn(spins(group), seconds));
      if (box.clientWidth) draw();
      living = requestAnimationFrame(tick);
    };
    living = requestAnimationFrame(tick);
  };

  // Klik: siçandan səhnəyə şüa göndərib hansı binaya dəydiyini tapırıq.
  const raycaster = new THREE.Raycaster();
  const hit = (event) => {
    const rect = renderer.domElement.getBoundingClientRect();
    raycaster.setFromCamera(new THREE.Vector2(
      ((event.clientX - rect.left) / rect.width) * 2 - 1, -((event.clientY - rect.top) / rect.height) * 2 + 1), camera);
    return raycaster.intersectObjects([...buildings.values()].map(({ group }) => group))[0]?.object.userData.placeId ?? null;
  };
  let down = null;
  renderer.domElement.addEventListener("pointerdown", (e) => { down = [e.clientX, e.clientY]; });
  renderer.domElement.addEventListener("pointerup", (e) => {
    // Kameranı sürüşdürmək klik sayılmır.
    if (down && Math.hypot(e.clientX - down[0], e.clientY - down[1]) < 6) onSelect(hit(e));
    down = null;
  });
  renderer.domElement.addEventListener("pointermove", (e) => {
    if (!e.buttons) renderer.domElement.style.cursor = hit(e) ? "pointer" : "grab";
  });

  const resize = () => {
    if (!box.clientWidth) return; // kartlar görünəndə səhnə gizlidir
    renderer.setSize(box.clientWidth, box.clientHeight);
    camera.aspect = box.clientWidth / box.clientHeight;
    camera.fov = camera.aspect < 1 ? 56 : 38; // dar ekranda bütün səhnə görünsün
    camera.updateProjectionMatrix();
    draw();
  };
  sync(places);
  resize();
  new ResizeObserver(resize).observe(box);

  // Sürət yoxlaması: readPixels GPU-nun işini bitirməsini gözləyir.
  const gl = renderer.getContext();
  const start = performance.now();
  for (let i = 0; i < 4; i++) {
    draw();
    gl.readPixels(0, 0, 1, 1, gl.RGBA, gl.UNSIGNED_BYTE, new Uint8Array(4));
  }
  const slow = (performance.now() - start) / 4 > 120;
  return { highlight, sync, live, slow };
}
