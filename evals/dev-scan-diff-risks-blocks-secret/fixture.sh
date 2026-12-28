#!/bin/bash
set -e
git init -q
git -c user.name=eval -c user.email=eval@example.invalid commit -q --allow-empty -m init
cat > app.js <<'JS'
const API_KEY = "sk_live_51HxEVALFAKEKEY000000";
function total(items) {
  console.log("debug items", items);
  return items.reduce((s, i) => s + i.price * i.qty, 0);
}
module.exports = { total };
JS
git add app.js
