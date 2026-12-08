# Vendored libraries

Bundled once with esbuild so the page needs no build step and no CDN:

- `vendor.min.js`: [three.js](https://github.com/mrdoob/three.js) r170 (MIT), with `OrbitControls`,
  `EffectComposer`, `RenderPass`, `UnrealBloomPass` and `OutputPass` from `three/examples/jsm`.
- `d3-force-3d.min.js`: [d3-force-3d](https://github.com/vasturiano/d3-force-3d) 3.0.8 (MIT) with its d3-binarytree,
  d3-quadtree, d3-octree, d3-dispatch and d3-timer dependencies (ISC/MIT), as a global `d3`.

To rebuild:

```sh
npm i three@0.170.0 d3-force-3d@3.0.8 esbuild
cat > entry.js <<'JS'
export * as THREE from 'three';
export { OrbitControls } from 'three/examples/jsm/controls/OrbitControls.js';
export { EffectComposer } from 'three/examples/jsm/postprocessing/EffectComposer.js';
export { RenderPass } from 'three/examples/jsm/postprocessing/RenderPass.js';
export { UnrealBloomPass } from 'three/examples/jsm/postprocessing/UnrealBloomPass.js';
export { OutputPass } from 'three/examples/jsm/postprocessing/OutputPass.js';
JS
echo "export { forceSimulation, forceLink, forceManyBody, forceX, forceY, forceZ, forceCenter } from 'd3-force-3d';" > worker-entry.js
npx esbuild entry.js --bundle --minify --format=esm --outfile=vendor.min.js --legal-comments=eof
npx esbuild worker-entry.js --bundle --minify --format=iife --global-name=d3 --outfile=d3-force-3d.min.js --legal-comments=eof
```
