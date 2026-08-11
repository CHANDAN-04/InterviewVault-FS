const fs = require('fs');
const path = require('path');

const APP_DIR = path.join(__dirname, 'src', 'app');
const result = {};

function readDir(dir) {
  const files = fs.readdirSync(dir);

  for (const file of files) {
    const fullPath = path.join(dir, file);
    const stat = fs.statSync(fullPath);

    if (stat.isDirectory()) {
      readDir(fullPath);
    } else {
      const relativePath = path.relative(__dirname, fullPath).replace(/\\/g, '/');
      result[relativePath] = fs.readFileSync(fullPath, 'utf8');
    }
  }
}

readDir(APP_DIR);

fs.writeFileSync('angular-app.json', JSON.stringify(result, null, 2), 'utf8');

console.log('Created angular-app.json');
