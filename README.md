# 🧬 Unavatar (v2.0)
> **An advanced, fully client-sided Roblox morphing and customization script.**

[![Version](https://img.shields.io/badge/Version-2.0.0-blue)](https://github.com/PletzelOnYT/Unavatar)
[![Status](https://img.shields.io/badge/Status-Active-green)](https://github.com/PletzelOnYT/Unavatar)
[![License](https://img.shields.io/badge/License-MIT-lightgrey)](https://github.com/PletzelOnYT/Unavatar)

> ⚠️ **WARNING:** This script includes anatomical morphing features (e.g., boobs, etc.). **BEWARE.**

---

## 🙌 Credits & Origins
This project is a heavily modified and enhanced fork of the original **[clemon_roclothes](https://github.com/clemonlang/clemon_roclothes)** by **[@clemonlang](https://github.com/clemonlang)**. 

Huge thanks to the original creator for laying the groundwork for client-sided morphing, UV toggling, and spring physics. This repository takes that foundation and adds a modern UI, local-only morphing, and better executor compatibility.

---

## ✨ What's New in v2.0?
We've completely overhauled the user experience to make morphing easier, cleaner, and more powerful:
- 🎨 **Custom Draggable UI**: A sleek, modern, and fully draggable control panel (no more memorizing keybinds!).
- 👤 **Morph Only Me**: A brand new feature to cycle morphs *only* on your character without affecting the whole server.
- ⚖️ **Dynamic Scaling**: Easily scale specific body parts up or down with dedicated UI buttons.
- 📱 **Executor Optimized**: Designed to work seamlessly with modern executors like **Delta** (PC & Mobile).
- 🧹 **1-Line Loader**: The entire script is now hosted on GitHub, meaning your executor script is just **one clean line of code**.

---

## 🚀 How to Use

### 1. The 1-Line Loader
Copy and paste this exact line into your Roblox executor (e.g., Delta, Fluxus, Hydrogen) and execute it:

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/PletzelOnYT/Unavatar/main/UnavatarUI.lua"))()
