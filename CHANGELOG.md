# Changelog — Mordeak Technica (JoyWare)

All notable changes to this project are documented in this file.

---

## 2026-12-11

### Fixed
- **Attunement `OnEquip` `refObject` parity with vanilla**: Changed `OnEquip` attunement `CombinedStatModifier_Record` entries across all 5 JoyWare implants (`DollChip.yaml`, `neverLock.yaml`, `rawDog.yaml`, `smoothSkin.yaml`, `velvetTouch.yaml`) from `refObject: Player` to `refObject: Self` to match vanilla `Attunements.*` records (while keeping `refObject: Player` on item-level `BaseStats.AttunementHelper` `statModifiers` to match vanilla `Items.AdvancedBiomonitorCommon_inline7`).

---

## 2026-12-10

### Changed
- **NeverLock Face (`EyesCW`) slotting**: Changed NeverLock's `cyberwareType` from `KiroshiOptics` to `NeverLock` and set `isCoreCW: False` in `neverLock.yaml` so it can be equipped alongside Kiroshi Optics (in Phantom Liberty's 2nd Face slot) and alongside both Kiroshi Optics and the Behavioral Imprint-synced Faceplate when 3+ Face slots are available (e.g. Cyberware-EX Override Mode), and can be freely unequipped.

---

## 2026-12-07

### Fixed
- **NeverLock optical threat highlight, hostile upload delay, quickhack crit chance & attunement**: Wired NeverLock's `10m → 45m` through-wall enemy/threat highlighting (`KiroshiHighlightEffector` chain based on Kiroshi "The Oracle" optics scaled by tier `scanRange`), added `BaseStats.QuickHackCritChance` (`+5% → +15%`), replaced the nonexistent `BaseStats.EnemyUploadTimeIncrease` with `BaseStats.NPCUploadTime` (`AdditiveMultiplier`, `+10% → +30%`), and moved Intelligence-scaled `BaseStats.BonusQuickHackDamage` into `OnEquip.stats` in `neverLock.yaml`.
- **RawDog stats & Body attunement**: Moved `BaseStats.Health`, `BaseStats.ThermalResistance`, and `BaseStats.ChemicalResistance` into `OnEquip.stats` and added Body-scaled `BaseStats.HealthOutOfCombatRegenRateAdd` (`Player.Strength * 2`) to the Body Attunement `OnEquip` package in `rawDog.yaml`.
- **SmoothSkin double-armor & Body attunement**: Removed duplicate item-level `Armor`, `PhysicalResistance`, and `MitigationChance` entries (which caused `Items.ItemArmorToArmor` to double-count flat armor) and moved Body-scaled `BaseStats.Armor` into the Body Attunement `OnEquip` package in `smoothSkin.yaml`.
- **DollChip quickhack upload scaling & Intelligence attunement**: Fixed `BaseStats.QuickHackUploadTimeDecrease` to use decimal values (`0.10 → 0.30` and `0.005 → 0.015` per Intelligence instead of `10 → 30` / `0.5 → 1.5`) and moved Intelligence-scaled `QuickHackUploadTimeDecrease` into `OnEquip.stats` in `DollChip.yaml`.
- **Velvet Touch stealth throwing damage, enemy detection speed & Cool attunement**: Replaced the nonexistent `BaseStats.DetectionSpeedDecrease` with `BaseStats.Visibility` (`-0.05 → -0.20`), replaced the nonexistent `BaseStats.StealthThrowingMeleeDamageIncrease` with a `ModifyDamageEffector` (`1.20× → 1.60×`) triggered on thrown stealth hits (`Perks.IsAttackThrownType` + `Prereqs.HitFlag` `Stealth`), and moved Cool-scaled `BaseStats.HeadshotDamageMultiplier` into `OnEquip.stats` in `velvetTouch.yaml`.
- **DollChip Attribute Point rewards (including retroactive grant)**: Changed `gamedataDevelopmentPointType.Secondary` to `gamedataDevelopmentPointType.Attribute` and added separate `na_dollchip_highest_attr_tier` tracking in `DollChipFact.reds` so existing saves automatically receive any missed Attribute Points on load without re-awarding Perk Points.

### Changed
- **Conflict-free Cyberware-EX integration (now optional & addon-compatible)**: Rewrote `DollChipExpansion.reds` inside `module MordeakTechnica` as a `ScriptableTweak` (`MordeakDollChipSlotTweak`) using `CyberwareHelper.CreateEquipSlotRecord` instead of defining `CyberwareEx.Customization.UserConfig`. This eliminates the duplicate-installation error and makes Mordeak Technica fully compatible with `CyberwareEx.ExtendedMode`, `CyberwareEx-Addon-ExtendedSlots`, `CyberwareEx-Addon-OverrideMode`, custom `CyberwareEx.Customization.reds`, other OS-slot mods, and setups without Cyberware-EX at all.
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
