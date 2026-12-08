// 3D explorer of the Swedish statute book: acts as nodes, kernel-proved references as links, proved references to
// repealed law as red links. Static: reads data/graph.json (tools/build_graph.py), no server, no model calls.
import { THREE, OrbitControls } from "./vendor/vendor.min.js";

const $ = (id) => document.getElementById(id);
const esc = (s) => String(s ?? "").replace(/[&<>"']/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" }[c]));
const fmt = (n) => n.toLocaleString("en-US");
const REPO = "https://github.com/GustavFredrikson/lean-swedish-law/blob/main/";

// One accent (teal) for the acts everything rests on, ink for statutes, greys for the rest.
const TYPE_COLORS = ["#0a5c50", "#0e7c6b", "#3a3a3c", "#a1a1a6", "#c7c7cc", "#b9b2d6", "#d1d1d6"];
const DEPT_PALETTE = ["#2f6fb2", "#0e7c6b", "#c94f6d", "#8a5cc7", "#e0892b", "#5aa6c9", "#a7a23a", "#3a3a3c"];
const REPEALED_COLOR = "#b42318";
const DIM_COLOR = "#d1d1d6";
const FAULT_LIVE = "#b42318", FAULT_SPENT = "#d9a35c";
const INK = "#1c1c1e", ACCENT = "#0e7c6b";

// ---------------------------------------------------------------- data
const loadMsg = $("loadMsg"), loadBar = $("loadBar");
const res = await fetch("data/graph.json");
const G = await res.json();
const N = G.nodes.length;
const nd = G.nodes.map((r, i) => ({
  i, sfs: r[0], title: r[1], type: r[2], dept: r[3], repealed: r[4] === 1, path: r[5],
  inRefs: r[6], inActs: r[7], outRefs: r[8], outActs: r[9], fLive: r[10], fSpent: r[11], rmods: r[12],
  year: parseInt(r[0], 10) || 0, faultIn: 0,
}));
const outAdj = Array.from({ length: N }, () => []);
const inAdj = Array.from({ length: N }, () => []);
const fOut = Array.from({ length: N }, () => []);
const fIn = Array.from({ length: N }, () => []);
for (const [s, t, w] of G.links) { outAdj[s].push([t, w]); inAdj[t].push([s, w]); }
for (const [s, t, l, p] of G.faultLinks) { fOut[s].push([t, l, p]); fIn[t].push([s, l, p]); nd[t].faultIn += l + p; }
for (const a of [outAdj, inAdj, fOut]) for (const l of a) l.sort((x, y) => y[1] - x[1]);
const deg = nd.map((n) => outAdj[n.i].length + inAdj[n.i].length + fOut[n.i].length + fIn[n.i].length);
const isolated = nd.filter((n) => deg[n.i] === 0 && !n.repealed).length;
const radius = nd.map((n) => (n.repealed ? 1.3 + 0.7 * Math.cbrt(n.faultIn) : 1.1 + 0.85 * Math.cbrt(n.inRefs)));

function shortName(n) {
  const t = n.title;
  const m = t.match(/^(Lag|Förordning|Kungörelse|Tillkännagivande)\s*\(([^)]+)\)\s*(.*)$/i);
  if (m) {
    const rest = m[3].replace(/^(om|med|angående)\s+/i, "");
    return `${m[1]} ${m[2]}${rest ? " · " + (rest.length > 34 ? rest.slice(0, 33) + "…" : rest) : ""}`;
  }
  const k = t.indexOf(" (");
  return k > 0 ? t.slice(0, k) : t.length > 48 ? t.slice(0, 47) + "…" : t;
}
nd.forEach((n) => { n.short = shortName(n); n.search = (n.sfs + " " + n.title).toLowerCase(); });

// department colours: the twelve with most acts in force get their own colour
const deptCount = new Array(G.depts.length).fill(0);
nd.forEach((n) => { if (!n.repealed) deptCount[n.dept]++; });
const deptRank = deptCount.map((c, i) => [i, c]).filter(([i]) => G.depts[i] !== "Okänt").sort((a, b) => b[1] - a[1]);
const deptColor = new Array(G.depts.length).fill("#d1d1d6");
deptRank.slice(0, DEPT_PALETTE.length).forEach(([i], k) => { deptColor[i] = DEPT_PALETTE[k]; });

// ---------------------------------------------------------------- state
const state = {
  colorMode: "type",
  typeOn: G.types.map(() => true),
  dept: -1,
  showRefs: true, showLive: false, showSpent: false,
  showRepealed: false, showIsolated: false, minIn: 5, minW: 3, onlyFaulty: false,
  labels: true, view: "backbone",
  selected: -1, hover: -1, focus: 0, focusSet: null, path: null,
};
let visible = new Uint8Array(N);

// ---------------------------------------------------------------- three.js scene
const stage = $("stage");
const renderer = new THREE.WebGLRenderer({ antialias: true, powerPreference: "high-performance" });
renderer.setPixelRatio(Math.min(window.devicePixelRatio, 2));
renderer.setSize(window.innerWidth, window.innerHeight);
stage.appendChild(renderer.domElement);
const scene = new THREE.Scene();
scene.background = new THREE.Color("#ffffff");
const camera = new THREE.PerspectiveCamera(55, window.innerWidth / window.innerHeight, 1, 30000);
camera.position.set(0, 0, 2600);
const controls = new OrbitControls(camera, renderer.domElement);
controls.enableDamping = true;
controls.dampingFactor = 0.08;
controls.rotateSpeed = 0.6;
controls.zoomSpeed = 1.1;
controls.autoRotate = false;
controls.autoRotateSpeed = 0.35;
controls.minDistance = 20;
controls.maxDistance = 9000;
scene.add(new THREE.AmbientLight(0xffffff, 2.2));
const sun = new THREE.DirectionalLight(0xffffff, 1.4);
sun.position.set(1, 1.4, 1.2);
scene.add(sun);

const pos = new Float32Array(N * 3);
const nodeGeo = new THREE.IcosahedronGeometry(1, 1);
const nodeMat = new THREE.MeshLambertMaterial({ color: 0xffffff });
const nodes = new THREE.InstancedMesh(nodeGeo, nodeMat, N);
nodes.instanceMatrix.setUsage(THREE.DynamicDrawUsage);
nodes.instanceColor = new THREE.InstancedBufferAttribute(new Float32Array(N * 3), 3);
nodes.frustumCulled = false;
scene.add(nodes);

function makeLines(maxSeg, opacity) {
  const g = new THREE.BufferGeometry();
  g.setAttribute("position", new THREE.BufferAttribute(new Float32Array(maxSeg * 6), 3).setUsage(THREE.DynamicDrawUsage));
  g.setAttribute("color", new THREE.BufferAttribute(new Float32Array(maxSeg * 6), 3).setUsage(THREE.DynamicDrawUsage));
  g.setDrawRange(0, 0);
  const m = new THREE.LineBasicMaterial({ vertexColors: true, transparent: true, opacity, depthWrite: false });
  const l = new THREE.LineSegments(g, m);
  l.frustumCulled = false;
  scene.add(l);
  return l;
}
const refLines = makeLines(G.links.length, 0.55);
const faultLines = makeLines(G.faultLinks.length, 0.8);
const hlLines = makeLines(4000, 0.9);

// ---------------------------------------------------------------- colours and visibility
const tmpC = new THREE.Color(), tmpC2 = new THREE.Color();
const YEAR_STOPS = [new THREE.Color("#d1d1d6"), new THREE.Color("#7fb8ad"), new THREE.Color("#0a5c50")];
function baseColor(n, out) {
  if (n.repealed) return out.set(REPEALED_COLOR);
  switch (state.colorMode) {
    case "dept": return out.set(deptColor[n.dept]);
    case "faults": return out.set(n.fLive ? FAULT_LIVE : n.fSpent ? FAULT_SPENT : DIM_COLOR);
    case "year": {
      const t = Math.max(0, Math.min(1, (n.year - 1950) / (2026 - 1950)));
      return t < 0.5 ? out.copy(YEAR_STOPS[0]).lerp(YEAR_STOPS[1], t * 2) : out.copy(YEAR_STOPS[1]).lerp(YEAR_STOPS[2], (t - 0.5) * 2);
    }
    default: return out.set(TYPE_COLORS[n.type]);
  }
}

let selNb = null; // a selected act always shows all its neighbours, even those the filters hide
function computeVisible() {
  selNb = state.selected >= 0 && !state.path ? neighbourSet(state.selected, 1) : null;
  for (const n of nd) {
    let v = state.typeOn[n.type] || n.repealed;
    if (v && state.dept >= 0 && n.dept !== state.dept && !n.repealed) v = false;
    if (v && n.repealed && !state.showRepealed) v = false;
    if (v && n.repealed && !((state.showLive && fIn[n.i].some((f) => f[1])) || (state.showSpent && fIn[n.i].some((f) => f[2])))) v = false;
    if (v && !n.repealed && deg[n.i] === 0 && !state.showIsolated) v = false;
    if (v && !n.repealed && n.inActs < state.minIn) v = false;
    if (v && state.onlyFaulty && !n.repealed && !n.fLive && !(state.showSpent && n.fSpent)) v = false;
    if (selNb && selNb.has(n.i) && !state.focusSet) v = true;
    if (state.focusSet && !state.focusSet.has(n.i)) v = false;
    if (state.path) v = v || state.path.includes(n.i);
    if (n.i === state.selected) v = true;
    visible[n.i] = v ? 1 : 0;
  }
}

function neighbourSet(i, hops) {
  const set = new Set([i]);
  let frontier = [i];
  for (let h = 0; h < hops; h++) {
    const next = [];
    for (const a of frontier) {
      for (const lst of [outAdj[a], inAdj[a], fOut[a], fIn[a]]) for (const [b] of lst) if (!set.has(b)) { set.add(b); next.push(b); }
    }
    frontier = next;
  }
  return set;
}

const WHITE = new THREE.Color("#ffffff");
let hiSet = null; // nodes kept bright while something is selected
function refreshColors() {
  const arr = nodes.instanceColor.array;
  for (const n of nd) {
    baseColor(n, tmpC);
    if (n.i === state.selected) tmpC.set(n.repealed ? FAULT_LIVE : ACCENT);
    if (hiSet && !hiSet.has(n.i)) tmpC.lerp(WHITE, 0.82);
    arr[n.i * 3] = tmpC.r; arr[n.i * 3 + 1] = tmpC.g; arr[n.i * 3 + 2] = tmpC.b;
  }
  nodes.instanceColor.needsUpdate = true;
  refreshEdgeColors();
}

function refreshMatrices() {
  const m = nodes.instanceMatrix.array;
  for (let i = 0; i < N; i++) {
    let s = visible[i] ? radius[i] : 0;
    if (i === state.selected) s *= 1.35;
    else if (i === state.hover) s *= 1.2;
    const o = i * 16;
    m[o] = s; m[o + 1] = 0; m[o + 2] = 0; m[o + 3] = 0;
    m[o + 4] = 0; m[o + 5] = s; m[o + 6] = 0; m[o + 7] = 0;
    m[o + 8] = 0; m[o + 9] = 0; m[o + 10] = s; m[o + 11] = 0;
    m[o + 12] = pos[i * 3]; m[o + 13] = pos[i * 3 + 1]; m[o + 14] = pos[i * 3 + 2]; m[o + 15] = 1;
  }
  nodes.instanceMatrix.needsUpdate = true;
  nodes.boundingSphere = null;
  nodes.boundingBox = null;
}

let refIdx = [], faultIdx = [];
function rebuildEdgeLists() {
  refIdx = [];
  if (state.showRefs) G.links.forEach(([s, t, w], k) => { if (visible[s] && visible[t] && w >= state.minW) refIdx.push(k); });
  faultIdx = [];
  G.faultLinks.forEach(([s, t, l, p], k) => {
    if (visible[s] && visible[t] && ((state.showLive && l) || (state.showSpent && p))) faultIdx.push(k);
  });
  refLines.geometry.setDrawRange(0, refIdx.length * 2);
  faultLines.geometry.setDrawRange(0, faultIdx.length * 2);
  refreshEdgeColors();
  refreshEdgePositions();
}

function writeSeg(arr, j, s, t) {
  arr[j * 6] = pos[s * 3]; arr[j * 6 + 1] = pos[s * 3 + 1]; arr[j * 6 + 2] = pos[s * 3 + 2];
  arr[j * 6 + 3] = pos[t * 3]; arr[j * 6 + 4] = pos[t * 3 + 1]; arr[j * 6 + 5] = pos[t * 3 + 2];
}
function writeCol(arr, j, a, b) {
  arr[j * 6] = a.r; arr[j * 6 + 1] = a.g; arr[j * 6 + 2] = a.b;
  arr[j * 6 + 3] = b.r; arr[j * 6 + 4] = b.g; arr[j * 6 + 5] = b.b;
}
function refreshEdgePositions() {
  const a = refLines.geometry.attributes.position;
  refIdx.forEach((k, j) => writeSeg(a.array, j, G.links[k][0], G.links[k][1]));
  a.needsUpdate = true;
  const b = faultLines.geometry.attributes.position;
  faultIdx.forEach((k, j) => writeSeg(b.array, j, G.faultLinks[k][0], G.faultLinks[k][1]));
  b.needsUpdate = true;
  writeHighlight();
}
function refreshEdgeColors() {
  const a = refLines.geometry.attributes.color;
  // light at the citing end, darker at the cited end; nearly white while something is selected
  const from = new THREE.Color(hiSet ? "#f4f4f2" : "#e2e2de"), to = new THREE.Color(hiSet ? "#ececea" : "#9c9c98");
  refIdx.forEach((k, j) => writeCol(a.array, j, from, to));
  a.needsUpdate = true;
  const b = faultLines.geometry.attributes.color;
  const red = new THREE.Color(FAULT_LIVE), orange = new THREE.Color(FAULT_SPENT);
  faultIdx.forEach((k, j) => {
    const [, , l] = G.faultLinks[k];
    const c = (l && state.showLive ? red : orange).clone();
    if (hiSet) c.lerp(WHITE, 0.8);
    writeCol(b.array, j, c.clone().lerp(WHITE, 0.55), c);
  });
  b.needsUpdate = true;
}

// highlighted links of the selection (or a path)
let hlSegs = []; // [s, t, colorStart, colorEnd]
const C_OUT = new THREE.Color(ACCENT), C_IN = new THREE.Color("#5c5c61"), C_FAULT = new THREE.Color(FAULT_LIVE),
  C_SPENT = new THREE.Color(FAULT_SPENT), C_PATH = new THREE.Color(INK);
function buildHighlight() {
  hlSegs = [];
  const i = state.selected;
  const showF = (l, p) => (l && state.showLive) || (p && state.showSpent);
  if (state.path) {
    for (let k = 0; k + 1 < state.path.length; k++) {
      const [a, b] = [state.path[k], state.path[k + 1]];
      const forward = outAdj[a].some(([t]) => t === b);
      hlSegs.push(forward ? [a, b, C_PATH] : [b, a, C_PATH]);
    }
  } else if (i >= 0) {
    for (const [t] of outAdj[i]) if (visible[t]) hlSegs.push([i, t, C_OUT]);
    for (const [s] of inAdj[i]) if (visible[s]) hlSegs.push([s, i, C_IN]);
    for (const [t, l, p] of fOut[i]) if (visible[t] && showF(l, p)) hlSegs.push([i, t, l ? C_FAULT : C_SPENT]);
    for (const [s, l, p] of fIn[i]) if (visible[s] && showF(l, p)) hlSegs.push([s, i, l ? C_FAULT : C_SPENT]);
  }
  hlSegs = hlSegs.slice(0, 4000);
  const ca = hlLines.geometry.attributes.color;
  hlSegs.forEach(([, , c], j) => writeCol(ca.array, j, tmpC.copy(c).lerp(WHITE, 0.6), c));
  ca.needsUpdate = true;
  hlLines.geometry.setDrawRange(0, hlSegs.length * 2);
  writeHighlight();
}
function writeHighlight() {
  const a = hlLines.geometry.attributes.position;
  hlSegs.forEach(([s, t], j) => writeSeg(a.array, j, s, t));
  a.needsUpdate = true;
}

function applyAll() {
  computeVisible();
  hiSet = null;
  if (state.path) hiSet = new Set(state.path);
  else if (state.selected >= 0) hiSet = neighbourSet(state.selected, 1);
  refreshMatrices();
  rebuildEdgeLists();
  refreshColors();
  buildHighlight();
  updateBottom();
  labelsDirty = true;
}

// ---------------------------------------------------------------- layout (web worker)
refreshMatrices();
let layoutDone = false, userMoved = false;
function layoutFinished() {
  layoutDone = true;
  $("loading").style.opacity = 0;
  setTimeout(() => { $("loading").style.display = "none"; }, 700);
  readHash();
  setTimeout(() => { $("hint").style.opacity = 0; }, 10000);
}
// ---------------------------------------------------------------- camera moves
let tween = null;
function flyTo(target, dist, ms = 1100) {
  const dir = camera.position.clone().sub(controls.target).normalize();
  if (!isFinite(dir.x) || dir.lengthSq() < 0.5) dir.set(0, 0, 1);
  tween = {
    t0: performance.now(), ms,
    fromP: camera.position.clone(), fromT: controls.target.clone(),
    toT: target.clone(), toP: target.clone().add(dir.multiplyScalar(dist)),
  };
}
function boundsOf(ids) {
  const c = new THREE.Vector3(); let k = 0;
  for (const i of ids) { c.x += pos[i * 3]; c.y += pos[i * 3 + 1]; c.z += pos[i * 3 + 2]; k++; }
  if (!k) return null;
  c.divideScalar(k);
  const d = [];
  for (const i of ids) d.push(Math.hypot(pos[i * 3] - c.x, pos[i * 3 + 1] - c.y, pos[i * 3 + 2] - c.z));
  d.sort((a, b) => a - b);
  return { c, r: Math.max(40, d[Math.floor(d.length * 0.96)] || 40) };
}
function fitVisible(animate = true) {
  const ids = [];
  for (let i = 0; i < N; i++) if (visible[i]) ids.push(i);
  const b = boundsOf(ids);
  if (!b) return;
  const dist = b.r / Math.sin((camera.fov * Math.PI) / 360) * 1.05;
  if (animate) flyTo(b.c, dist);
  else {
    const dir = camera.position.clone().sub(controls.target).normalize();
    controls.target.copy(b.c);
    camera.position.copy(b.c).add(dir.multiplyScalar(dist));
  }
}
function nodeVec(i) { return new THREE.Vector3(pos[i * 3], pos[i * 3 + 1], pos[i * 3 + 2]); }

// ---------------------------------------------------------------- selection and panel
function select(i, { fly = true, keepFocus = false } = {}) {
  state.selected = i;
  state.path = null;
  if (!keepFocus) { state.focus = 0; state.focusSet = null; }
  if (i < 0) { $("panel").classList.remove("show"); applyAll(); writeHash(); return; }
  stopAuto();
  applyAll();
  renderPanel();
  writeHash();
  if (fly) {
    const ids = [...neighbourSet(i, 1)].filter((j) => visible[j]);
    const b = boundsOf(ids);
    const dist = Math.max(260, Math.min(1500, (b ? b.r : 100) * 1.25), radius[i] * 16);
    flyTo(nodeVec(i), dist);
  }
}

function setFocus(hops) {
  if (state.selected < 0) return;
  state.focus = hops;
  state.focusSet = hops ? neighbourSet(state.selected, hops) : null;
  applyAll();
  renderPanel();
  writeHash();
  if (hops) fitVisible(true); else flyTo(nodeVec(state.selected), 500);
}

function typeChip(n) {
  const c = n.repealed ? REPEALED_COLOR : TYPE_COLORS[n.type];
  return `<span class="chip"><span class="sw" style="background:${c}"></span>${esc(G.types[n.type])}</span>`;
}
function li(j, num, max, color, extra = "") {
  const n = nd[j];
  const w = max ? Math.max(4, (num / max) * 100) : 0;
  return `<div class="li" data-j="${j}" title="${esc(n.title)}"><span class="bar" style="width:${w}%;background:${color}"></span>
    <span class="sw" style="background:${n.repealed ? REPEALED_COLOR : TYPE_COLORS[n.type]}"></span>
    <span class="t">${esc(n.short)}</span><span class="n">${extra}${fmt(num)}</span></div>`;
}
const CTX = G.meta.contexts;
function renderPanel() {
  const i = state.selected;
  if (i < 0) return;
  const n = nd[i];
  $("pTitle").textContent = n.title;
  $("pChips").innerHTML = `<span class="chip mono">SFS ${esc(n.sfs)}</span>${typeChip(n)}
    ${n.repealed ? '<span class="chip rep">Repealed</span>' : '<span class="chip">In force</span>'}
    <span class="chip">${esc(G.depts[n.dept])}</span>`;
  const enc = n.sfs.replace(/ /g, "%20");
  let h = `<div class="stats">
    ${n.repealed ? "" : `<div class="stat"><b>${fmt(n.inActs)}</b><span>acts cite it (${fmt(n.inRefs)} places)</span></div>
    <div class="stat"><b>${fmt(n.outActs)}</b><span>acts it cites (${fmt(n.outRefs)} places)</span></div>`}
    ${n.repealed
      ? `<div class="stat red"><b>${fmt(n.faultIn)}</b><span>proved references to it from acts in force</span></div><div class="stat"><b>${fIn[i].length}</b><span>acts still citing it</span></div>`
      : `<div class="stat ${n.fLive ? "red" : ""}"><b>${fmt(n.fLive)}</b><span>faults in live law</span></div><div class="stat"><b>${fmt(n.fSpent)}</b><span>faults in spent provisions</span></div>`}
  </div>
  <div class="links">
    <a href="https://rkrattsbaser.gov.se/sfst?bet=${enc}" target="_blank" rel="noopener">Read the act</a>
    <a href="https://github.com/lexifina/sweden-law/tree/${G.meta.src_commit}/${esc(n.path)}" target="_blank" rel="noopener">Source text</a>
    ${n.rmods.slice(0, 3).map((m) => `<a href="${REPO}SweLaw/R/R${m}.lean" target="_blank" rel="noopener" title="Lean module with this act's proved references">Lean R${m}</a>`).join("")}
  </div>
  <div class="actions">
    <button data-focus="1" class="${state.focus === 1 ? "on" : ""}">Only its neighbours</button>
    <button data-focus="2" class="${state.focus === 2 ? "on" : ""}">Two steps out</button>
    ${state.focus ? '<button data-focus="0">Show all</button>' : ""}
    <button id="pathBtn">Path to another act</button>
  </div>
  <div id="pathbox"><input id="pathq" placeholder="Find the shortest chain of citations to…" autocomplete="off"><div id="pathsugg"></div><div id="pathres"></div></div>`;

  const fl = G.faults[i] || [];
  if (fl.length) {
    const live = fl.filter((f) => f[5] === 0), spent = fl.filter((f) => f[5] !== 0);
    const row = (f) => {
      const tgt = f[1] >= 0 ? `<a href="#" data-j="${f[1]}">${esc(nd[f[1]].short)}</a>` : esc(f[2] || "this act");
      const what = f[7] === "actInactive" ? "repealed act" : `repealed ${esc(f[3] ? f[3].replace("kap-", "") + " kap." : "provision")}`;
      return `<div class="fault ${f[5] ? "spent" : ""}"><div>${esc(f[4])}: <span class="w">“${esc(f[0])}”</span></div>
        <div class="meta">cites ${tgt} (${what}) · ${esc(CTX[f[5]] || "")} · <a href="${REPO}${f[6].replace(/\./g, "/")}.lean" target="_blank" rel="noopener">${esc(f[6])}</a></div></div>`;
    };
    h += `<div class="sec"><h4><span>Proved references to repealed law</span><span>${live.length} live · ${spent.length} spent</span></h4>
      ${live.slice(0, 40).map(row).join("")}${spent.slice(0, 20).map(row).join("")}
      ${fl.length > 60 ? `<p class="note">${fl.length - 60} more in results/faults.csv.</p>` : ""}</div>`;
  }
  if (n.repealed && fIn[i].length) {
    const mx = Math.max(...fIn[i].map((f) => f[1] + f[2]));
    h += `<div class="sec"><h4><span>Still cited by</span><span>refs</span></h4>${fIn[i].slice().sort((a, b) => b[1] + b[2] - a[1] - a[2]).slice(0, 30).map(([s, l, p]) => li(s, l + p, mx, FAULT_LIVE, l ? "" : "spent · ")).join("")}</div>`;
  }
  if (inAdj[i].length) {
    const mx = inAdj[i][0][1];
    h += `<div class="sec"><h4><span>Most cited by</span><span>places</span></h4>${inAdj[i].slice(0, 15).map(([s, w]) => li(s, w, mx, "#5c5c61")).join("")}
      ${inAdj[i].length > 15 ? `<p class="note">and ${inAdj[i].length - 15} more acts</p>` : ""}</div>`;
  }
  if (outAdj[i].length) {
    const mx = outAdj[i][0][1];
    h += `<div class="sec"><h4><span>Cites most</span><span>places</span></h4>${outAdj[i].slice(0, 15).map(([t, w]) => li(t, w, mx, ACCENT)).join("")}
      ${outAdj[i].length > 15 ? `<p class="note">and ${outAdj[i].length - 15} more acts</p>` : ""}</div>`;
  }
  const ch = G.chapters[i];
  if (ch && ch.length > 1) {
    const mx = ch[0][1];
    h += `<div class="sec"><h4><span>Most cited chapters</span><span>places</span></h4>${ch.slice(0, 12).map(([c, w]) =>
      `<div class="li" style="cursor:default"><span class="bar" style="width:${Math.max(4, (w / mx) * 100)}%;background:#5c5c61"></span><span class="t">${esc(c)} kap.</span><span class="n">${fmt(w)}</span></div>`).join("")}</div>`;
  }
  h += `<p class="note" style="margin-top:16px">Counts are distinct citing places (paragraph, stycke or punkt) whose reference the Lean kernel proved to resolve to a provision in force, from SFS as of 28 Oct 2026.</p>`;
  $("pBody").innerHTML = h;
  $("pBody").scrollTop = 0;
  $("panel").classList.add("show");
}

$("pBody").addEventListener("click", (e) => {
  const f = e.target.closest("[data-focus]");
  if (f) { setFocus(+f.dataset.focus); return; }
  if (e.target.id === "pathBtn") { $("pathbox").classList.toggle("show"); $("pathq").focus(); return; }
  const a = e.target.closest("[data-j]");
  if (a && !a.closest("#pathsugg")) { e.preventDefault(); select(+a.dataset.j); }
});
$("pBody").addEventListener("mouseover", (e) => {
  const a = e.target.closest("[data-j]");
  setHover(a ? +a.dataset.j : -1, false);
});
$("pBody").addEventListener("input", (e) => {
  if (e.target.id !== "pathq") return;
  const list = searchActs(e.target.value, 6).filter((j) => j !== state.selected);
  $("pathsugg").innerHTML = list.map((j) => `<div class="sg" data-j="${j}"><span class="sfs">${esc(nd[j].sfs)}</span><span class="t">${esc(nd[j].short)}</span></div>`).join("");
});
$("pBody").addEventListener("click", (e) => {
  const s = e.target.closest("#pathsugg [data-j]");
  if (!s) return;
  showPath(state.selected, +s.dataset.j);
});
$("closePanel").onclick = () => select(-1);

function shortestPath(a, b) {
  const prev = new Int32Array(N).fill(-1);
  prev[a] = a;
  const q = [a];
  for (let h = 0; h < q.length; h++) {
    const x = q[h];
    if (x === b) break;
    for (const lst of [outAdj[x], inAdj[x]]) for (const [y] of lst) if (prev[y] < 0) { prev[y] = x; q.push(y); }
  }
  if (prev[b] < 0) return null;
  const p = [b];
  while (p[p.length - 1] !== a) p.push(prev[p[p.length - 1]]);
  return p.reverse();
}
function showPath(a, b) {
  const p = shortestPath(a, b);
  const box = $("pathres");
  $("pathsugg").innerHTML = "";
  if (!p) { box.innerHTML = `<p class="note">No chain of proved references connects these acts.</p>`; return; }
  state.path = p;
  computeVisible();
  hiSet = new Set(p);
  refreshMatrices(); rebuildEdgeLists(); refreshColors(); buildHighlight();
  labelsDirty = true;
  box.innerHTML = `<div class="sec"><h4><span>Shortest chain · ${p.length - 1} ${p.length === 2 ? "step" : "steps"}</span></h4>${p.map((j, k) => {
    let arrow = "";
    if (k + 1 < p.length) arrow = outAdj[j].some(([t]) => t === p[k + 1]) ? "cites ↓" : "is cited by ↓";
    return `<div class="pathstep"><a href="#" data-j="${j}">${esc(nd[j].short)}</a>${arrow ? `<div class="arr">${arrow}</div>` : ""}</div>`;
  }).join("")}<button class="btn" id="clearPath" style="margin-top:6px;font-size:12px;padding:5px 9px">Clear path</button></div>`;
  $("clearPath").onclick = () => { state.path = null; applyAll(); box.innerHTML = ""; };
  const bb = boundsOf(p);
  flyTo(bb.c, Math.max(200, bb.r * 2.6));
}

// ---------------------------------------------------------------- search
function searchActs(q, k = 10) {
  q = q.trim().toLowerCase();
  if (!q) return [];
  const words = q.split(/\s+/);
  const out = [];
  for (const n of nd) {
    if (!words.every((w) => n.search.includes(w))) continue;
    let score = Math.log1p(n.inRefs) + (n.repealed ? -3 : 0);
    if (n.sfs.toLowerCase() === q) score += 100;
    else if (n.sfs.toLowerCase().startsWith(q)) score += 20;
    const t = n.title.toLowerCase();
    if (t.startsWith(q)) score += 12;
    else if (t.includes(" " + q) || t.includes("(" + q)) score += 4;
    out.push([score, n.i]);
  }
  return out.sort((a, b) => b[0] - a[0]).slice(0, k).map((x) => x[1]);
}
let suggOn = -1, suggList = [];
function renderSugg() {
  $("sugg").innerHTML = suggList.map((j, k) => {
    const n = nd[j];
    return `<div class="sg ${k === suggOn ? "on" : ""}" data-j="${j}"><span class="sfs">${esc(n.sfs)}</span><span class="t">${esc(n.title)}</span><span class="n">${n.repealed ? "repealed" : fmt(n.inActs) + " ←"}</span></div>`;
  }).join("") || `<div class="sg"><span class="t" style="color:var(--muted)">No act matches.</span></div>`;
  $("sugg").classList.toggle("show", $("search").value.trim() !== "");
}
$("search").addEventListener("input", () => { suggList = searchActs($("search").value); suggOn = 0; renderSugg(); });
$("search").addEventListener("keydown", (e) => {
  if (e.key === "ArrowDown") { suggOn = Math.min(suggList.length - 1, suggOn + 1); renderSugg(); e.preventDefault(); }
  else if (e.key === "ArrowUp") { suggOn = Math.max(0, suggOn - 1); renderSugg(); e.preventDefault(); }
  else if (e.key === "Enter" && suggList.length) { pickSugg(suggList[Math.max(0, suggOn)]); }
  else if (e.key === "Escape") { $("search").value = ""; $("sugg").classList.remove("show"); $("search").blur(); }
});
$("sugg").addEventListener("mousedown", (e) => { const s = e.target.closest("[data-j]"); if (s) { e.preventDefault(); pickSugg(+s.dataset.j); } });
$("search").addEventListener("blur", () => setTimeout(() => $("sugg").classList.remove("show"), 120));
function pickSugg(j) {
  $("sugg").classList.remove("show");
  $("search").value = "";
  $("search").blur();
  if (!visible[j]) {
    // make sure the act can be seen: relax the filters that hide it
    const n = nd[j];
    state.typeOn[n.type] = true;
    if (state.dept >= 0 && state.dept !== n.dept) { state.dept = -1; $("deptSel").value = "-1"; }
    if (n.inActs < state.minIn) { state.minIn = 0; $("minIn").value = 0; $("minVal").textContent = 0; }
    if (deg[j] === 0) { state.showIsolated = true; $("showIsolated").checked = true; }
    if (n.repealed) { state.showRepealed = true; $("showRepealed").checked = true; }
    renderLegend();
  }
  select(j);
}

// ---------------------------------------------------------------- controls panel
function renderLegend() {
  const L = $("legend");
  const inForce = nd.filter((n) => !n.repealed);
  if (state.colorMode === "type") {
    $("legendTitle").textContent = "Act type · click to hide";
    L.innerHTML = G.types.map((t, k) => `<div class="lg ${state.typeOn[k] ? "" : "off"}" data-t="${k}"><span class="sw" style="background:${TYPE_COLORS[k]}"></span><span class="nm">${t}</span><span class="ct">${fmt(inForce.filter((n) => n.type === k).length)}</span></div>`).join("")
      + `<div class="lg" style="cursor:default"><span class="sw" style="background:${REPEALED_COLOR}"></span><span class="nm">Repealed, still cited</span><span class="ct">${fmt(nd.length - inForce.length)}</span></div>`;
  } else if (state.colorMode === "dept") {
    $("legendTitle").textContent = "Ministry or agency · click to isolate";
    const rows = deptRank.slice(0, DEPT_PALETTE.length).map(([i, c]) => `<div class="lg ${state.dept >= 0 && state.dept !== i ? "off" : ""}" data-d="${i}"><span class="sw" style="background:${deptColor[i]}"></span><span class="nm">${esc(G.depts[i])}</span><span class="ct">${fmt(c)}</span></div>`);
    const other = deptRank.slice(DEPT_PALETTE.length).reduce((s, [, c]) => s + c, 0) + (deptCount[G.depts.indexOf("Okänt")] || 0);
    rows.push(`<div class="lg" style="cursor:default"><span class="sw" style="background:#d1d1d6"></span><span class="nm">Other and earlier ministries</span><span class="ct">${fmt(other)}</span></div>`);
    L.innerHTML = rows.join("");
  } else if (state.colorMode === "faults") {
    $("legendTitle").textContent = "Proved faults";
    const live = inForce.filter((n) => n.fLive).length, spent = inForce.filter((n) => !n.fLive && n.fSpent).length;
    L.innerHTML = `<div class="lg"><span class="sw" style="background:${FAULT_LIVE}"></span><span class="nm">Cites repealed law in live provisions</span><span class="ct">${live}</span></div>
      <div class="lg"><span class="sw" style="background:${FAULT_SPENT}"></span><span class="nm">Only in spent provisions</span><span class="ct">${spent}</span></div>
      <div class="lg"><span class="sw" style="background:${DIM_COLOR}"></span><span class="nm">No proved fault</span><span class="ct">${fmt(inForce.length - live - spent)}</span></div>
      <div class="lg"><span class="sw" style="background:${REPEALED_COLOR}"></span><span class="nm">Repealed act, still cited</span><span class="ct">${fmt(nd.length - inForce.length)}</span></div>`;
  } else {
    $("legendTitle").textContent = "Year of the act";
    L.innerHTML = `<div style="height:10px;border-radius:5px;background:linear-gradient(90deg,#d1d1d6,#7fb8ad,#0a5c50);margin:4px 0"></div>
      <div class="row" style="font-size:11px;color:var(--muted)"><span>1950 and earlier</span><span>1988</span><span>2026</span></div>`;
  }
}
$("legend").addEventListener("click", (e) => {
  const t = e.target.closest("[data-t]"), d = e.target.closest("[data-d]");
  if (t) { const k = +t.dataset.t; state.typeOn[k] = !state.typeOn[k]; }
  else if (d) { const k = +d.dataset.d; state.dept = state.dept === k ? -1 : k; $("deptSel").value = String(state.dept); }
  else return;
  renderLegend(); applyAll();
});
$("colorMode").addEventListener("click", (e) => {
  const b = e.target.closest("button");
  if (!b) return;
  state.colorMode = b.dataset.m;
  [...$("colorMode").children].forEach((x) => x.classList.toggle("on", x === b));
  if (state.colorMode === "faults" && !state.showLive) { state.showLive = true; $("showLive").checked = true; }
  renderLegend(); applyAll();
});
deptRank.forEach(([i, c]) => {
  const o = document.createElement("option");
  o.value = i; o.textContent = `${G.depts[i]} (${c})`;
  $("deptSel").appendChild(o);
});
$("deptSel").onchange = () => { state.dept = +$("deptSel").value; renderLegend(); applyAll(); if (state.selected < 0) fitVisible(true); };
for (const id of ["showRefs", "showLive", "showSpent", "showRepealed", "showIsolated"]) {
  $(id).onchange = () => { state[id] = $(id).checked; applyAll(); if (state.selected >= 0) renderPanel(); };
}
$("minIn").oninput = () => { state.minIn = +$("minIn").value; $("minVal").textContent = state.minIn; applyAll(); };
$("minW").oninput = () => { state.minW = +$("minW").value; $("minWVal").textContent = state.minW; applyAll(); };
for (const el of [$("minIn"), $("minW")]) el.addEventListener("input", () => { state.view = ""; [...$("viewSeg").children].forEach((x) => x.classList.remove("on")); });
$("showLabels").onchange = () => { state.labels = $("showLabels").checked; labelsDirty = true; };
$("ctRefs").textContent = fmt(G.links.length);
$("ctLive").textContent = fmt(G.faultLinks.filter((f) => f[2]).length);
$("ctSpent").textContent = fmt(G.faultLinks.filter((f) => f[3]).length);
$("ctRep").textContent = fmt(nd.filter((n) => n.repealed).length);
$("ctIso").textContent = fmt(isolated);
$("toggleControls").onclick = () => $("controls").classList.toggle("show");

function updateBottom() {
  let v = 0;
  for (let i = 0; i < N; i++) v += visible[i];
  const m = G.meta;
  $("bottom").innerHTML = `Showing <b>${fmt(v)}</b> of ${fmt(m.acts_in_force)} acts and <b>${fmt(refIdx.length + faultIdx.length)}</b> of ${fmt(m.links)} links. ${fmt(m.link_refs)} proved references between acts, ${fmt(m.faults_live)} of them to repealed law in live provisions.`;
}

// ---------------------------------------------------------------- views
function stopAuto() { controls.autoRotate = false; }
function stopTour() {}
const VIEWS = {
  backbone: { showRefs: true, minIn: 5, minW: 3, showLive: false, showSpent: false, showRepealed: false, onlyFaulty: false, colorMode: "type" },
  all: { showRefs: true, minIn: 0, minW: 1, showLive: false, showSpent: false, showRepealed: false, onlyFaulty: false, colorMode: "type" },
  faults: { showRefs: false, minIn: 0, minW: 1, showLive: true, showSpent: false, showRepealed: true, onlyFaulty: true, colorMode: "faults" },
};
function setView(v) {
  state.view = v;
  Object.assign(state, VIEWS[v]);
  state.path = null;
  syncControls();
  select(-1);
  fitVisible(true);
}
const VIEW_NOTES = {
  backbone: "Acts cited by at least five others, joined where one cites the other three or more times. Click an act to see all its links.",
  all: "Every act with at least one link, and every link.",
  faults: "Acts whose live provisions cite repealed law, in red, and the repealed acts they cite.",
  "": "Custom filters.",
};
function syncControls() {
  $("viewNote").textContent = VIEW_NOTES[state.view] || "";
  [...$("viewSeg").children].forEach((x) => x.classList.toggle("on", x.dataset.v === state.view));
  [...$("colorMode").children].forEach((x) => x.classList.toggle("on", x.dataset.m === state.colorMode));
  for (const id of ["showRefs", "showLive", "showSpent", "showRepealed", "showIsolated"]) $(id).checked = state[id];
  $("minIn").value = state.minIn; $("minVal").textContent = state.minIn;
  $("minW").value = state.minW; $("minWVal").textContent = state.minW;
  renderLegend();
}
$("viewSeg").addEventListener("click", (e) => { const b = e.target.closest("button"); if (b) setView(b.dataset.v); });
$("resetBtn").onclick = resetView;
function resetView() { setView(state.view || "backbone"); }

// ---------------------------------------------------------------- picking, hover, tooltip
const ray = new THREE.Raycaster();
const mouse = new THREE.Vector2(-9, -9);
let mouseXY = [0, 0], pickPending = false, downAt = null;
renderer.domElement.addEventListener("pointermove", (e) => {
  mouse.set((e.clientX / window.innerWidth) * 2 - 1, -(e.clientY / window.innerHeight) * 2 + 1);
  mouseXY = [e.clientX, e.clientY];
  pickPending = true;
});
renderer.domElement.addEventListener("pointerleave", () => { mouse.set(-9, -9); setHover(-1); });
renderer.domElement.addEventListener("pointerdown", (e) => {
  downAt = [e.clientX, e.clientY];
  userMoved = true;
  tween = null;
  stopAuto();
  stopTour();
});
renderer.domElement.addEventListener("pointerup", (e) => {
  if (!downAt || Math.hypot(e.clientX - downAt[0], e.clientY - downAt[1]) > 5) return;
  const j = pick();
  if (j >= 0) select(j, { keepFocus: !!state.focusSet && state.focusSet.has(j) });
  else if (state.selected >= 0 && !state.focusSet) select(-1);
});
renderer.domElement.addEventListener("dblclick", () => {
  const j = pick();
  if (j >= 0) { select(j, { fly: false }); setFocus(1); }
});
renderer.domElement.addEventListener("wheel", () => { userMoved = true; tween = null; stopAuto(); }, { passive: true });
function pick() {
  if (mouse.x < -2) return -1;
  ray.setFromCamera(mouse, camera);
  const hits = ray.intersectObject(nodes, false);
  for (const h of hits) if (visible[h.instanceId]) return h.instanceId;
  return -1;
}
function setHover(j, tipOn = true) {
  if (j === state.hover) return;
  const prev = state.hover;
  state.hover = j;
  renderer.domElement.style.cursor = j >= 0 ? "pointer" : "";
  const tip = $("tip");
  if (j < 0 || !tipOn) tip.style.display = "none";
  else {
    const n = nd[j];
    tip.innerHTML = `<div><b>${esc(n.title)}</b></div><div class="s">SFS ${esc(n.sfs)} · ${n.repealed ? "repealed · still cited " + n.faultIn + "× by acts in force" : `cited by ${fmt(n.inActs)} acts · cites ${fmt(n.outActs)}`}${n.fLive ? ` · <span style="color:var(--red)">${n.fLive} live faults</span>` : ""}</div>`;
    tip.style.display = "block";
  }
  // only the two instances that changed need new matrices
  for (const i of [prev, j]) if (i >= 0) {
    let s = visible[i] ? radius[i] : 0;
    if (i === state.selected) s *= 1.35; else if (i === state.hover) s *= 1.2;
    const m = nodes.instanceMatrix.array, o = i * 16;
    m[o] = s; m[o + 5] = s; m[o + 10] = s;
  }
  nodes.instanceMatrix.needsUpdate = true;
  labelsDirty = true;
}

// ---------------------------------------------------------------- labels
const labelLayer = $("labels");
const labelPool = [];
let labelsDirty = true, labelList = [];
const hubs = nd.filter((n) => !n.repealed).sort((a, b) => b.inRefs - a.inRefs).map((n) => n.i);
function chooseLabels() {
  const L = new Map();
  if (!state.labels) { labelList = []; return; }
  const add = (i, cls) => { if (visible[i] && !L.has(i)) L.set(i, cls); };
  if (state.hover >= 0) add(state.hover, "sel");
  if (state.selected >= 0) {
    add(state.selected, "sel");
    const nb = [...outAdj[state.selected], ...inAdj[state.selected]].sort((a, b) => b[1] - a[1]);
    for (const [j] of nb.slice(0, 14)) add(j, "nb");
    for (const [j] of fOut[state.selected].slice(0, 6)) add(j, "nb");
  }
  if (state.path) for (const j of state.path) add(j, "nb");
  if (!hiSet) { let k = 0; for (const i of hubs) { if (k >= 16) break; if (visible[i]) { add(i, "hub"); k++; } } }
  else if (state.focusSet) { let k = 0; for (const i of hubs) { if (k >= 30) break; if (state.focusSet.has(i)) { add(i, ""); k++; } } }
  const pri = { sel: 0, nb: 1, "": 2, hub: 3 };
  labelList = [...L.entries()].sort((a, b) => pri[a[1]] - pri[b[1]]);
}
const v3 = new THREE.Vector3();
const placed = [];
function drawLabels() {
  if (labelsDirty) { chooseLabels(); labelsDirty = false; }
  const w = window.innerWidth, h = window.innerHeight;
  placed.length = 0;
  while (labelPool.length < labelList.length) { const d = document.createElement("div"); labelLayer.appendChild(d); labelPool.push(d); }
  labelPool.forEach((d, k) => {
    if (k >= labelList.length) { d.style.display = "none"; return; }
    const [i, cls] = labelList[k];
    v3.set(pos[i * 3], pos[i * 3 + 1] + radius[i], pos[i * 3 + 2]).project(camera);
    if (v3.z > 1 || v3.z < -1) { d.style.display = "none"; return; }
    const x = ((v3.x + 1) / 2) * w, y = ((1 - v3.y) / 2) * h;
    const lw = nd[i].short.length * (cls === "sel" ? 7.5 : 6.2) + 8;
    if (cls !== "sel" && placed.some((r) => Math.abs(r[0] - x) < (r[2] + lw) / 2 && Math.abs(r[1] - y) < 15)) { d.style.display = "none"; return; }
    placed.push([x, y, lw]);
    d.style.display = "block";
    const cn = "lbl " + cls;
    if (d.className !== cn) d.className = cn;
    const txt = nd[i].short;
    if (d.textContent !== txt) d.textContent = txt;
    d.style.transform = `translate(${x}px, ${y}px) translate(-50%, -130%)`;
  });
}

// ---------------------------------------------------------------- hash (deep links)
function writeHash() {
  const n = state.selected >= 0 ? nd[state.selected] : null;
  const h = n ? `#act=${encodeURIComponent(n.sfs)}${state.focus ? `&focus=${state.focus}` : ""}` : "";
  try { if (location.hash !== h) history.replaceState(null, "", h || location.pathname + location.search); } catch (e) { /* sandboxed frame */ }
}
function readHash() {
  const p = new URLSearchParams(location.hash.slice(1));
  const sfs = p.get("act");
  if (!sfs) return;
  const n = nd.find((x) => x.sfs === sfs) || nd.find((x) => x.sfs.replace(/ /g, "") === sfs.replace(/ /g, ""));
  if (!n) return;
  userMoved = true;
  pickSugg(n.i);
  const f = +p.get("focus");
  if (f) setFocus(f);
}

window.addEventListener("keydown", (e) => {
  if (e.target.tagName === "INPUT") return;
  if (e.key === "Escape") {
    if (state.path) { state.path = null; applyAll(); if ($("pathres")) $("pathres").innerHTML = ""; }
    else if (state.focusSet) setFocus(0);
    else if (state.selected >= 0) select(-1);
    else resetView();
  } else if (e.key === "/") { e.preventDefault(); $("search").focus(); }
});
window.addEventListener("resize", () => {
  camera.aspect = window.innerWidth / window.innerHeight;
  camera.updateProjectionMatrix();
  renderer.setSize(window.innerWidth, window.innerHeight);
});

// ---------------------------------------------------------------- render loop
syncControls();
const ease = (t) => (t < 0.5 ? 4 * t * t * t : 1 - Math.pow(-2 * t + 2, 3) / 2);
let last = performance.now();
function frame(now) {
  const dt = Math.min(0.1, (now - last) / 1000);
  last = now;
  if (tween) {
    const t = Math.min(1, (now - tween.t0) / tween.ms), k = ease(t);
    camera.position.lerpVectors(tween.fromP, tween.toP, k);
    controls.target.lerpVectors(tween.fromT, tween.toT, k);
    if (t >= 1) tween = null;
  }
  controls.update();
  if (pickPending) {
    pickPending = false;
    const j = pick();
    setHover(j);
    if (j >= 0) { const tip = $("tip"); tip.style.left = `${mouseXY[0] + 14}px`; tip.style.top = `${mouseXY[1] + 14}px`; }
  }
  renderer.render(scene, camera);
  drawLabels();
  requestAnimationFrame(frame);
}
requestAnimationFrame(frame);

// The layout is precomputed by tools/graph_layout.mjs; without it, the same layout is computed here in a worker.
const pre = await fetch("data/layout.json").then((r) => (r.ok ? r.json() : null)).catch(() => null);
if (pre && pre.n === N) {
  pos.set(pre.pos);
  applyAll();
  fitVisible(false);
  // open with a slow glide in from far away
  const target = camera.position.clone();
  camera.position.multiplyScalar(1.3);
  flyTo(controls.target.clone(), target.distanceTo(controls.target), 900);
  layoutFinished();
} else {
  const worker = new Worker("layout-worker.js");
  const allLinks = G.links.concat(G.faultLinks.map(([s, t, l, p]) => [s, t, l + p]));
  worker.postMessage({ n: N, links: allLinks, ticks: 260 });
  let firstFrame = true;
  loadMsg.textContent = "Computing the layout";
  worker.onmessage = (ev) => {
    pos.set(ev.data.pos);
    loadBar.style.width = `${Math.round((ev.data.k / 260) * 100)}%`;
    if (firstFrame) { firstFrame = false; applyAll(); }
    else { refreshMatrices(); refreshEdgePositions(); }
    labelsDirty = true;
    if (!userMoved) fitVisible(false);
    if (ev.data.done) layoutFinished();
  };
}
window.__explorer = { state, select, nd, setFocus, showPath, fitVisible, isDone: () => layoutDone };
