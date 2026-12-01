# 🧬 Unavatar (review build)
> **An advanced, fully client-sided Roblox morphing and customization script.**

[![Version](https://img.shields.io/badge/Version-2.2.0-blue)](https://github.com/PletzelOnYT/Unavatar)
[![Status](https://img.shields.io/badge/Status-Review-orange)](https://github.com/PletzelOnYT/Unavatar)

> ⚠️ **WARNING:** This script includes anatomical morphing features. **BEWARE.**

---

## 🆕 What's New in v2.2
- 👥 **No Shared Player Registry**: Removed the misleading client-created `UnavatarData` folder.
- 📖 **Improved Documentation**: Clarified client-only visibility and the limits of local scripts.
- 🛡️ **Clarified Visibility**: Morphs are local to the client. This build does not synchronize morphs or detect other users running the script.

---

## ⚙️ How It Works
- **The 1-Line Loader**: `game:HttpGet` simply downloads the raw text of the script from GitHub. `loadstring` executes that text locally on your device. No external server is required.
- **Local Morphing**: The original morph system still applies visual changes locally.
- **Optional Avatar Sync**: When enabled, Unavatar sends a bounded morph snapshot to a temporary Cloudflare relay. Other compatible clients in the same Roblox server independently render it. This is visual client-side syncing, not Roblox server replication.

---

## 🌐 Optional Avatar Sync

The original morph controls and local workflow are unchanged. To enable cross-client visual syncing, deploy the lightweight Worker in `avatar-sync-worker/`, set `API_BASE` in `AvatarSyncClient.lua`, and enable **Avatar Sync** from the existing Unavatar menu. Each receiving client renders the remote morph locally. This is not Roblox server replication, and Cloudflare Free has daily request limits.

## 🙌 Credits & Origins
This project is a major overhaul of the original **[clemon_roclothes](https://github.com/clemonlang/clemon_roclothes)** by **[@clemonlang](https://github.com/clemonlang)**. Huge thanks to the original creator for laying the groundwork for client-sided morphing, UV toggling, and spring physics.

---

## 📜 Changelog

### 🎨 v2.1 — Physics Tuning
- Added custom spring physics controls for breast and butt bounce.
- Added new UI buttons and keybinds (`;`, `'`, `.`, `/`) for fine-tuning.

### 🚀 v2.0 — The UI Overhaul
- Added a sleek, draggable 10-button control panel.
- Added "Morph Only Me" feature (local-only morphing).
- Added dynamic scaling controls.
- Migrated to a clean 1-Line GitHub loader.

### 🏁 v1.0 — Original Release
- Base client-sided morphing, UV toggling, and spring physics.

---

## 🚀 How to Use

Copy and paste this exact line into your Roblox executor (e.g., Delta, Fluxus) and execute:

`loadstring(game:HttpGet("https://raw.githubusercontent.com/PletzelOnYT/Unavatar/feature/avatar-sync-only/UnavatarUI.lua"))()`

**Using the UI:** A "U" button will appear in the bottom-right. Click to expand, click buttons to trigger actions, and drag the "U" to move the menu.

---

## ⌨️ Default Keybinds
| Key | Action | Description |
| :---: | :--- | :--- |
| **`C`** | Toggle Clothes | Toggles visibility of clothing/UV textures. |
| **`P`** | Next Morph (All) | Cycles morph and applies it to every visible player character on this client. |
| **`M`** | Next Morph (Local)| 🌟 Cycles morph and applies **ONLY to you**. |
| **`B`** | Apply to All | Applies your current morph to every visible player character on this client. |
| **`]`** | Scale Up | Increases breast/butt scale by `0.1`. |
| **`[`** | Scale Down | Decreases breast/butt scale by `0.1`. |
| **`;`** | Breast Bounce + | Increases breast spring physics bounce. |
| **`'`** | Breast Bounce - | Decreases breast spring physics bounce. |
| **`.`** | Butt Bounce + | Increases butt spring physics bounce. |
| **`/`** | Butt Bounce - | Decreases butt spring physics bounce. |

---

## ⚠️ Disclaimer
- Morph rendering remains client-sided. Optional Avatar Sync uses a Cloudflare Worker relay; it does not create authoritative Roblox replication. 
- Use responsibly. Do not use it to harass others or violate game Terms of Service.
- The creator is not responsible for any account actions taken by Roblox moderation.

---
*Made with ❤️ by [PletzelOnYT](https://github.com/PletzelOnYT) | Based on the original work by [clemonlang](https://github.com/clemonlang)*


## Review build notes

- This is an experimental client-only review branch, not a verified release.
- UI buttons call local BindableEvent controls directly; they do not simulate keyboard input.
- “Next Morph (All)” and “Apply to All” still change character visuals locally. Avatar Sync separately shares your own active morph with compatible Unavatar clients.
- Mesh loading, external Spring loading, and some asset operations depend on executor permissions and asset availability.
- Avatar Sync requires deploying the Worker in `avatar-sync-worker/` and setting `API_BASE` in `AvatarSyncClient.lua`. No Roblox Studio, Delta, or two-client runtime test has been performed. Test in a private place and inspect Output before relying on it.
- Do not copy this branch into main until the review and runtime testing are complete.
