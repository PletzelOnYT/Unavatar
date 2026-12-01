# 🧬 Unavatar (v2.1)
> **An advanced, fully client-sided Roblox morphing and customization script.**

[![Version](https://img.shields.io/badge/Version-2.1.0-blue)](https://github.com/PletzelOnYT/Unavatar)
[![Status](https://img.shields.io/badge/Status-Active-green)](https://github.com/PletzelOnYT/Unavatar)
[![License](https://img.shields.io/badge/License-MIT-lightgrey)](https://github.com/PletzelOnYT/Unavatar)

> ⚠️ **WARNING:** This script includes anatomical morphing features. **BEWARE.**

---

## 🙌 Credits & Origins
This project is a major overhaul and enhancement of the original **[clemon_roclothes](https://github.com/clemonlang/clemon_roclothes)** by **[@clemonlang](https://github.com/clemonlang)**. 

Huge thanks to the original creator for laying the groundwork for client-sided morphing, UV toggling, and spring physics. This repository takes that foundation and upgrades it into a fully featured tool with a modern UI, local-only morphing, physics tuning, and better executor compatibility.

---

## 🆕 What's New in v2.1?
- 🍑 **Custom Physics Tuning**: Brand new controls to adjust the spring physics (bounce/jiggle) for breasts and butts to your exact preference.
- ⌨️ **New Bounce Keybinds**: Added `;`, `'`, `.`, `/` keys for fine-tuning anatomy bounce.
- 🎛️ **UI Bounce Buttons**: 4 new buttons added to the draggable UI for quick physics adjustments.

---

## 📜 Changelog

### 🚀 v2.0 — The UI Overhaul
- 🎨 **Custom Draggable UI**: A sleek, modern control panel (no more memorizing keybinds!).
- 👤 **Morph Only Me**: A brand new feature to cycle morphs *only* on your character without affecting the whole server.
- ⚖️ **Dynamic Scaling**: Easily scale specific body parts up or down with dedicated UI buttons.
- 🧹 **1-Line Loader**: The entire script is now hosted on GitHub, meaning your executor script is just **one clean line of code**.

### 🏁 v1.0 — Original Release
- Client-sided morphing system
- UV/Clothing toggle
- Spring-based body physics
- Multiple morph presets (ClemonFemale, ClemonMale, RoClothes1)
- Target player morphing
- Chat command support (`/execute [Name]`)

---

## 🚀 How to Use

### 1. The 1-Line Loader
Copy and paste this exact line into your Roblox executor (e.g., Delta, Fluxus, Hydrogen) and execute it:

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/PletzelOnYT/Unavatar/main/UnavatarUI.lua"))()
