# 🧬 Unavatar (v2.2)
> **An advanced, fully client-sided Roblox morphing and customization script.**

[![Version](https://img.shields.io/badge/Version-2.2.0-blue)](https://github.com/PletzelOnYT/Unavatar)
[![Status](https://img.shields.io/badge/Status-Active-green)](https://github.com/PletzelOnYT/Unavatar)

> ⚠️ **WARNING:** This script includes anatomical morphing features. **BEWARE.**

---

## 🆕 What's New in v2.2
- 👥 **Player Detection System**: Added a shared `UnavatarData` folder in Workspace so players running the script can automatically detect who else is using it.
- 📖 **Improved Documentation**: Added "How It Works" section to accurately explain Roblox client-server replication.
- 🛡️ **Clarified Visibility**: Morphs are 100% client-sided, but the detection system lets script users find each other in the server.

---

## ⚙️ How It Works
- **The 1-Line Loader**: `game:HttpGet` simply downloads the raw text of the script from GitHub. `loadstring` executes that text locally on your device. No external server is required.
- **Client-Sided Visibility**: Because this script is **100% client-sided**, all visual changes (meshes, scaling, physics) only happen on your screen. Other players will **not** see your morph unless they are also running this script. Roblox's security (FilteringEnabled) prevents local character modifications from syncing to the server.
- **Player Detection**: The script creates a shared folder in `workspace.UnavatarData` with each player's name and current morph. This lets clients detect who else is running Unavatar, opening the door for future features like player lists or shared morph sessions.

---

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

`loadstring(game:HttpGet("https://raw.githubusercontent.com/PletzelOnYT/Unavatar/main/UnavatarUI.lua"))()`

**Using the UI:** A "U" button will appear in the bottom-right. Click to expand, click buttons to trigger actions, and drag the "U" to move the menu.

---

## ⌨️ Default Keybinds
| Key | Action | Description |
| :---: | :--- | :--- |
| **`C`** | Toggle Clothes | Toggles visibility of clothing/UV textures. |
| **`P`** | Next Morph (All) | Cycles morph and applies to **everyone** (if they have the script). |
| **`M`** | Next Morph (Local)| 🌟 Cycles morph and applies **ONLY to you**. |
| **`B`** | Apply to All | Forces your current morph onto everyone (if they have the script). |
| **`]`** | Scale Up | Increases breast/butt scale by `0.1`. |
| **`[`** | Scale Down | Decreases breast/butt scale by `0.1`. |
| **`;`** | Breast Bounce + | Increases breast spring physics bounce. |
| **`'`** | Breast Bounce - | Decreases breast spring physics bounce. |
| **`.`** | Butt Bounce + | Increases butt spring physics bounce. |
| **`/`** | Butt Bounce - | Decreases butt spring physics bounce. |

---

## ⚠️ Disclaimer
- This script is **100% client-sided**. 
- Use responsibly. Do not use it to harass others or violate game Terms of Service.
- The creator is not responsible for any account actions taken by Roblox moderation.

---
*Made with ❤️ by [PletzelOnYT](https://github.com/PletzelOnYT) | Based on the original work by [clemonlang](https://github.com/clemonlang)*
