// scripts/build-web.cjs
// THUNDEROLL - Web Asset Builder

const fs = require('fs');
const path = require('path');

const root = path.resolve(__dirname, '..');
const output = path.join(root, 'www');

fs.mkdirSync(output, { recursive: true });

const files = [
  'index.html',
  'three.min.js'
];

for (const file of files) {
  const source = path.join(root, file);
  const destination = path.join(output, file);

  if (!fs.existsSync(source)) {
    throw new Error(
      `Required Thunderoll file missing: ${file}`
    );
  }

  fs.copyFileSync(source, destination);

  console.log(`Copied: ${file}`);
}

console.log('Thunderoll web assets ready.');
