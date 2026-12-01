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
- **Client-Sided Visibility**: All visual changes (meshes, scaling, physics) happen only on the current client. Other clients do not receive these changes, even if they run their own copy of the script.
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
- Added a sleek, draggable 10-button control panel.
- Added "Morph Only Me" feature (local-only morphing).
- Added dynamic scaling controls.
- Migrated to a clean 1-Line GitHub loader.

### 🏁 v1.0 — Original Release
- Base client-sided morphing, UV toggling, and spring physics.

---

## 🚀 How to Use

Copy and paste this exact line into your Roblox executor (e.g., Delta, Fluxus) and execute:

`loadstring(game:HttpGet("https://raw.githubusercontent.com/PletzelOnYT/Unavatar/feature/manual-chat-morph-poc/UnavatarUI.lua"))()`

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

## 💬 Manual Roblox Chat Morph Sync — Proof of Concept

`ChatMorphSync.lua` is an experimental transport prototype. It does **not** send chat messages automatically.

1. A future Unavatar integration serializes a morph into JSON-safe data and generates a random label such as `Yumers4821`.
2. The player manually copies the generated message lines into Roblox chat. A private whisper is preferable where supported.
3. Other Unavatar clients listen for the messages, reassemble the payload, and pass the decoded table to the morph importer.

The short codename alone cannot recreate a morph. The actual morph data must be included in the chat payload.

### Prototype API

```lua
local ChatMorphSync = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/PletzelOnYT/Unavatar/feature/manual-chat-morph-poc/ChatMorphSync.lua"
))()

local packet = ChatMorphSync.CreateMessages(morphData) -- JSON-safe table
print("Morph code:", packet.CodeName)
for _, message in ipairs(packet.Messages) do
    print(message) -- manually copy each line into chat
end

local stopListening = ChatMorphSync.Listen(function(morphData, codeName, senderUserId)
    -- TODO: pass validated data to Unavatar's existing morph importer.
end, warn)
```

### Current limitations
- This is **transport-only** and is not yet connected to the original morph UI or morph importer.
- Roblox chat filtering can alter or block payload text. TextChatService availability/settings vary by experience.
- Large morphs require multiple manually sent chat lines. The prototype caps JSON at 6,000 bytes and uses numbered chunks.
- Anyone who can read and copy a public payload can import it. A private whisper is preferable; a code name is not encryption or authentication.
- Only JSON-safe data is supported. EnumItems, Instances, functions, and other Roblox-only values need conversion before export.
- No Roblox Studio or Delta runtime test has been performed.

---

## ⚠️ Disclaimer
- This script is **100% client-sided**.
- Use responsibly. Do not use it to harass others or violate game Terms of Service.
- The creator is not responsible for any account actions taken by Roblox moderation.

---
*Made with ❤️ by [PletzelOnYT](https://github.com/PletzelOnYT) | Based on the original work by [clemonlang](https://github.com/clemonlang)*

## Review build notes

- This is an experimental client-only review branch, not a verified release.
- UI buttons call local BindableEvent controls directly; they do not simulate keyboard input.
- "Next Morph (All)" and "Apply to All" only change character visuals on this client. They do not change other players' own screens.
- Mesh loading, external Spring loading, and some asset operations depend on executor permissions and asset availability.
- No Roblox Studio or Delta runtime test has been performed. Test in a private place and inspect Output for warnings before relying on it.
- Do not copy this branch into main until the review and runtime testing are complete.
