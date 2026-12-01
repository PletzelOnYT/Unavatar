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

## 💬 Manual Roblox Chat Morph Sync

The manual chat sharing feature is now connected to Unavatar's current selected morph.

1. Both players run this Unavatar branch. The receiver starts listening automatically.
2. The sender clicks **Share Current Morph**.
3. Unavatar creates a random label (for example, `Yumers4821`) and shows numbered message lines.
4. Copy one line at a time, paste it into Roblox chat, and send it. Repeat for every line.
5. The other Unavatar client reassembles the messages, validates the morph data, and applies it locally.

The codename is a label, not a lookup key: every message line contains part of the actual morph data. No external backend or automatic chat sending is used.

### How the imported morph is handled
- Supported Roblox enum values are serialized as tagged data and restored from a strict enum allowlist.
- The receiver checks the Unavatar morph sections and allows only the morph hook names already used by the built-in morph definitions.
- Received text is decoded as data; it is never executed as Luau source.
- The received morph is assigned to the local player's selected morph and rendered through Unavatar's existing `Function.CharacterExecute` path.

### Limitations
- Requires Roblox `TextChatService` chat. Legacy/custom chat implementations and experiences with restricted chat may not work.
- Roblox moderation/filtering may alter or block the encoded payload. Each numbered line must arrive intact.
- Large morphs require multiple messages. The transport compresses the JSON payload before Base64 encoding, with a 24,000-byte JSON cap and a numbered chunk limit.
- Anyone who can read and copy a public payload can import it. A private whisper is preferable where supported; a code name is not encryption or authentication.
- This is client-side visual sharing only. It does not change server-authoritative character data.
- No Roblox Studio, Delta, or live-server runtime test has been performed.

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


## 🌐 Community Avatars

Approved presets are stored as individual JSON files in `CommunityAvatars/` on the public `main` branch. The client reads the GitHub folder listing and derives each preset's display name and short code from its filename:

- `twilight___dfrys.json` → name `twilight`, code `dfrys`
- `fliers___fliers2.json` → name `fliers`, code `fliers2`

The Community Avatars panel supports refreshing, searching, loading by preset code, and applying a selected preset locally. Preset files use the JSON-safe morph format produced by Unavatar's serializer (including tagged EnumItems and mixed-key tables). The client validates each downloaded file before applying it; downloaded text is treated as data, never executed as Luau.

Only approved files placed in this folder appear in the community list. Unapproved custom morphs remain shareable through the separate manual chat-morph feature. To submit a morph, send the morph export or chat-share payload to the project owner through the project's Discord submission channel; the owner reviews it and manually adds an approved JSON file to GitHub. No Discord webhook or automatic repository write access is built into the client.

### Community preset file format

Each filename must match `character-name___presetcode.json` using letters, numbers, underscores, or hyphens. The file contents must be a serialized Unavatar morph object with a top-level `Limbs` section. Keep each approved preset under the 24 KB JSON import limit. Do not add unreviewed files to the approved folder.
