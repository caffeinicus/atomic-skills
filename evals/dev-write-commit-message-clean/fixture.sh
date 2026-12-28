#!/bin/bash
set -e
git init -q
git -c user.name=eval -c user.email=eval@example.invalid commit -q --allow-empty -m init
cat > app.js <<'JS'
function total(items) {
  return items.reduce((s, i) => s + i.price * i.qty, 0);
}
module.exports = { total };
JS
cat > app.test.js <<'JS'
const assert = require("node:assert");
const { total } = require("./app");
assert.strictEqual(total([{ price: 2, qty: 3 }]), 6);
JS
git add app.js app.test.js
