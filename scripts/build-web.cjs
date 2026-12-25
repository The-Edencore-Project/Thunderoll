// scripts/build-web.cjs
// THUNDEROLL - Babylon.js Asset Builder

const fs = require('fs');
const path = require('path');

const root = path.resolve(__dirname, '..');
const output = path.join(root, 'www');

fs.mkdirSync(output, { recursive: true });

function copy(source, destination) {
  if (!fs.existsSync(source)) {
    throw new Error(`Missing file: ${source}`);
  }

  fs.copyFileSync(source, destination);

  console.log(`Copied: ${destination}`);
}

copy(
  path.join(root, 'index.html'),
  path.join(output, 'index.html')
);

copy(
  path.join(
    root,
    'node_modules',
    'babylonjs',
    'babylon.js'
  ),
  path.join(output, 'babylon.js')
);

console.log('Thunderoll Babylon assets ready.');
