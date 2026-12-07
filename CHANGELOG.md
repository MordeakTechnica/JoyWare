# Changelog — Mordeak Technica (JoyWare)

All notable changes to this project are documented in this file.

---

## 2026-12-07

### Fixed
- **DollChip Attribute Point rewards**: Changed `gamedataDevelopmentPointType.Secondary` to `gamedataDevelopmentPointType.Attribute` in `DollChipFact.reds` so reaching new DollChip tier milestones properly awards both Attribute Points and Perk Points.

### Changed
- **Cyberware-EX is now optional (recommended)**: Guarded `DollChipExpansion.reds` with `@if(ModuleExists("CyberwareEx"))` so the mod compiles and runs cleanly without Cyberware-EX (using V's single vanilla OS slot for DollChip), while automatically adding the extra Optimization-unlocked OS slot when Cyberware-EX is installed.
- **Nexus Mods image assets**: Resized documentation icon assets (`dollchip_icon.jpg`, `rawdog_icon.jpg`, `velvet_touch_icon.jpg`, `smoothskin_icon.jpg`, `neverlock_icon.jpg`, `skankworks_skunk_v3.png`) from `1024×1024` to `512×512` and added `docs/images/dollchip_hud_preview.png` for Nexus Mods BBCode compatibility.

---

## 2026-12-01

### Added
- **Driving guard for DollChip HUD**: Blocked the DollChip HUD while driving by removing the `VehicleDriveBase` input context (`PlayMateHUD.xml`), adding `PlayerStateMachine.Vehicle` state checks (`Driving`, `DriverCombat`, `Combat`) to `IsHUDRestricted`, and listening for vehicle state changes (`OnVehicleStateChanged`) to close the HUD immediately when driving starts. The HUD remains usable while riding as a passenger.
- **RCF hub banner update**: Updated `MordeakTechnica.card.json` to display `docs/images/nexus_banner.png`.

### Changed
- **Centered & smooth-fading `TRAUMA ALERT` badge**: Centered the `TRAUMA ALERT` label horizontally and vertically inside its black background box (`SetFitToContent(false)`, `SetVerticalAlignment(Center)`) and added a smooth cubic-eased fade animation (`1.0s` fade out / `1.0s` fade in) while keeping the black background steady.
- **Documentation**: Updated `README.md` to note driving among the HUD restrictions.

### Fixed
- **30% / 60% automatic HUD open vs. manual toggle (`Y`)**: Separated the 8-second delayed auto-open from manual HUD toggling. Pressing the toggle key (default **Y**) now opens or closes the HUD immediately (and opens immediately while cancelling any pending 8-second countdown). Added a dedicated `na_sick_count` listener (`OnSicknessCountChanged`) so the HUD automatically schedules the 8-second delayed open when Negotiable Affection sickness transitions to 30% (`6`) or 60% (`12`), cancelling cleanly if combat, driving, dialogue, an NA scene/shift, or unequipping DollChip occurs before it opens.

---

## 2026-11-28

### Added & Changed
- **Nexus Mods documentation assets**: Added `docs/images/nexus_banner.png` and `docs/images/skankworks_skunk_v3.png`, reorganized preview and cyberware icon images from `docs/images/RCF/` into `docs/images/`, updated `README.md` image references, and expanded `.gitignore`.

---

## 2026-11-27

### Added
- **Negotiable Affection scene & shift guards**: Registered quest fact listeners and restriction checks for `na_active` and `na_ponc_active` so the HUD cannot open during active Negotiable Affection scenes or shifts and closes automatically when one starts.

### Changed
- **HUD color options**: Replaced `Black` with `White` for the **HUD Color** accent/text setting (`Red`, `Yellow`, `Blue`, `Pink`, `White`) while keeping `Black` as an option for **Background Color** (`Red`, `Yellow`, `Blue`, `Pink`, `Black`), across `DollChipHUD.reds`, `DollChipRCF.reds`, `DollChipSettingsPopup.reds`, and `README.md`.

---

## 2026-11-26

### Added
- **Scrolling pulse trace & HUD visual refresh**:
  - Added a 64-segment scrolling pulse trace (~6.4 seconds) to the diagnostic log that speeds up with Negotiable Affection's sickness counter (from `1.0s` per beat at `0` down to `0.4s` at `20+`), displaying `PULSE // OFFLINE` or `PULSE // UNAVAILABLE` when NA or sickness data is unavailable.
  - Added 11-segment tier bars for each JoyWare unit, decorative corner circuit traces, and dark heading/summary backings for readability.
  - Added an SVG HUD preview (`dollchip_hud_preview.svg`), mod page cyberware icons, and project `README.md`.
- **In-game HUD key rebinding**: Added a **HUD Toggle Key** rebind option in the RCF settings popup (`DollChipSettingsPopup.reds`, `DollChipRCF.reds`, `PlayMateHUD.xml`) with keyboard/gamepad support, Escape/back cancellation, a 5-second capture timeout, and RCF persistence, plus `MordeakTechnica.card.json` metadata.

### Changed
- **`TRAUMA ALERT` badge styling**: Changed the infection warning badge to red text on a solid black background for high contrast.

---

## 2026-11-25

### Added
- **Initial release & project setup**:
  - Five upgradeable cyberware items (`Common` through `Legendary++`) with Humanity cost scaling, custom icons, English localization, and district-based ripperdoc stock: **DollChip** (OS), **RawDog** (Circulatory), **Velvet Touch** (Hands), **SmoothSkin** (Integumentary), and **NeverLock** (Eyes, with `NVSupport`).
  - Core Redscript architecture (`MordeakTechnicaManager`, per-item `*Fact` trackers, `MordeakTechnicaDebug`, and one-time DollChip tier progression attribute/perk point rewards).
  - Cyberware-EX extra Operating System slot unlocked by the Optimization perk (`DollChipExpansion`) with perk-refund protection (`DollChipSlot`).
  - Configurable DollChip HUD (`DollChipHUD`) with optional Negotiable Affection telemetry and RCF settings popup with live HUD preview (`DollChipRCF`, `DollChipSettingsPopup`).
  - WolvenKit project (`MordeakTechnica.cpmodproj`), `.gitignore`, and initial RCF banner.
