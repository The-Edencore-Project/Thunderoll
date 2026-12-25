Hosting

Works out of the box on:

· GitHub Pages
· Netlify
· Vercel
· Cloudflare Pages

No build step, no npm install, no external assets required beyond the Three.js CDN (with automatic fallback CDN).

---

🚀 Status

Feature Status
Core flight controls (touch + keyboard) ✅ Working
Procedural night city + harbour bay ✅ Working
Target car chase + lock-on ✅ Working
Hostile gun-cars firing back ✅ Working
Homing rockets + gravity bombs ✅ Working
Narco speedboats mission ✅ Working
Hull / damage / camera shake ✅ Working
Quay helipads (refuel / coffee) ✅ Working
10-minute Intermission story cards ✅ Working
In-game crew credits card ✅ Working
Optional synthwave WebAudio ✅ Working
Save/progress persistence 🟡 Planned
Eternal multi-street city streaming 🟡 Planned
More mission types 🟡 Planned

---

🛠️ Technical Notes

· Three.js (r149 UMD via jsDelivr with cdnjs fallback)
· Single-file architecture — inline CSS + JS, no build tools
· Procedural canvas textures for building windows, road dashes, and harbour shimmer
· Additive glow beams/cones instead of heavy post-processing
· Object pooling / geometry disposal for bombs, rockets, and explosions
· Deterministic-safe mobile controls with pointer + touch fallback

---

No file should be more than 150 LOC

"Sunset. Rotors spinning. Another night in Harbour City."
— Thunderoll Team ⚡🚁