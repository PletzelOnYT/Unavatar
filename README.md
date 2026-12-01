# 🧬 Unavatar
> **An advanced, fully client-sided Roblox morphing and customization script.**

[![Version](https://img.shields.io/badge/Version-2.2.0-blue)](https://github.com/PletzelOnYT/Unavatar)
[![Status](https://img.shields.io/badge/Status-Client--Side-blue)](https://github.com/PletzelOnYT/Unavatar)

> ⚠️ **WARNING:** This script includes anatomical morphing features. **BEWARE.**

---

## 🆕 What's New in v2.2
- 👥 **No Shared Player Registry**: Removed the misleading client-created `UnavatarData` folder.
- 📖 **Improved Documentation**: Clarified client-only visibility and the limits of local scripts.
- 🛡️ **Clarified Visibility**: Morphs are local to the client. This script does not synchronize morphs or detect other users running it.

---

## ⚙️ How It Works
- **The 1-Line Loader**: `game:HttpGet` downloads the raw script text from GitHub. `loadstring` executes that text locally on your device. The basic morphing features do not require an external server.
- **Client-Sided Visibility**: Visual changes (meshes, scaling, and related effects) happen only on the current client. Other clients do not receive these changes, even if they run their own copy of the script.
- **No Synchronization**: The script creates no shared registry. A folder or ValueObject created by one client in Workspace is not replicated to other clients. Shared morph visibility requires a server-authorized RemoteEvent/RemoteFunction and server-side validation.

---

## 🙌 Credits & Origins
This project is a major overhaul of the original **[clemon_roclothes](https://github.com/clemonlang/clemon_roclothes)** by **[@clemonlang](https://github.com/clemonlang)**. Huge thanks to the original creator for laying the groundwork for client-sided morphing, UV toggling, and spring physics.

---

## 📜 Changelog

### 🎨 v2.1 — Physics Tuning
- Added custom spring physics controls for breast and butt bounce.
- Added new UI buttons and keybinds (`;`, `'`, `.`, `/`) for fine-tuning.

### 🚀 v2.0 — The UI Overhaul
- Added a draggable 10-button control panel.
- Added the "Morph Only Me" feature (local-only morphing).
- Added dynamic scaling controls.
- Migrated to a one-line GitHub loader.

### 🏁 v1.0 — Original Release
- Base client-sided morphing, UV toggling, and spring physics.

---

## 🚀 How to Use

Copy and paste this line into your Roblox executor (for example, Delta) and execute:

`loadstring(game:HttpGet("https://raw.githubusercontent.com/PletzelOnYT/Unavatar/main/UnavatarUI.lua"))()`

**Using the UI:** A "U" button appears in the bottom-right. Click it to expand the menu, click buttons to trigger actions, and drag the "U" button to move the menu.

---

## ⌨️ Default Keybinds
| Key | Action | Description |
| :---: | :--- | :--- |
| **`C`** | Toggle Clothes | Toggles visibility of clothing/UV textures. |
| **`P`** | Next Morph (All) | Cycles the morph and applies it to every visible player character on this client. |
| **`M`** | Next Morph (Local) | Cycles the morph and applies it only to you. |
| **`B`** | Apply to All | Applies your current morph to every visible player character on this client. |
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
- Executor support, asset availability, and Roblox API changes may affect whether particular features work.
- No Roblox Studio or Delta runtime test has been performed, so compatibility should not be considered runtime-verified.
- The creator is not responsible for any account actions taken by Roblox moderation.

---

*Made with ❤️ by [PletzelOnYT](https://github.com/PletzelOnYT) | Based on the original work by [clemonlang](https://github.com/clemonlang)*
