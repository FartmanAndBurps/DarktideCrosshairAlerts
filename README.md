# Darktide Crosshair Alerts

Version **1.1.3** for the Darktide Mod Framework (DMF).

Crosshair Alerts replaces ordinary reticles with a configurable dot and shows short, high-contrast alerts near the crosshair. The alerts cover mission objectives, ammunition, toughness, dodges, ability and blitz charges, the Arbites dog command, Cartel Stimm readiness and stimm expiration. Every alert has its own toggle in Mod Options.

## Requirements

- Darktide with a working **Darktide Mod Loader** and **DMF**.
- **Optional:** [Simple Assets](https://www.nexusmods.com/warhammer40kdarktide/mods/1008) 2.0.x, for the alert icons. Without it every alert is shown as text and everything else works the same.

## Crosshair

- Every reticle vanilla resolves becomes the custom dot, in hip fire, while braced and in alternate-fire spread modes (`assault`, `bfg`, `cross`, `flamer`, `shotgun`, `shotgun_wide`, `spray_n_pray`, `dot_special`, and any type added by a future patch). Hit markers are drawn as before.
- Five types are kept because they carry information the dot can't show, or mean "no reticle": `ironsight` (aiming down sights), `charge_up` (staff charge bars, with the centre restyled as your dot), `charge_up_ads` (Helbore charge bars while aiming), `projectile_drop` (the drop ladder on the gauntlet and Rumbler) and `none` (reloads and similar). The vanilla dot is hidden only while the weapon's alternate fire is a true sight.
- The dot defaults to cyan, 6 UI units (vanilla uses 4), at full opacity. Turning **Replace ordinary crosshairs** off restores every vanilla reticle.

## Alerts

One alert appears at a time. By default it sits 60 UI units below screen centre. Under **Appearance**, adjust **Horizontal offset** to move it left (negative) or right (positive) and **Vertical offset** to move it up (negative) or down (positive). The icon and text move together. The crosshair stays in place.

| Position | Horizontal offset | Vertical offset |
|---|---:|---:|
| Below the crosshair (default) | 0 | 60 |
| Above the crosshair | 0 | −60 |
| Left of the crosshair | −150 | 0 |
| Right of the crosshair | 150 | 0 |

Use `/dca_preview hold` to check the position and `/dca_preview clear` to finish. Setting both offsets to 0 puts the alert directly over the crosshair.

An alert appears at 125% size, settles over 180 ms and fades out over its final 180 ms, with a dark four-direction outline. Alerts run in standard co-op missions and the Psykhanium shooting range, only while you control a living player unit.

| Alert | When it appears | Default |
|---|---|---|
| **TASK** | A data interrogator is interrupted and waiting for a restart. Once per stall; a later stall alerts again. | On, 5 s |
| **RELOAD** | The wielded ranged weapon's magazine drops to its low threshold (20%), or to the small-magazine count (1 round) for magazines of three or more. Never for one- or two-round weapons. | On, 2.5 s |
| **RELOAD on weapon swap** | Draw a ranged weapon with a low magazine. Uses the same thresholds and duration as LOW MAG. | Off |
| **AMMO LOW** | A shot takes total ammunition (magazine plus reserve) below your threshold. The default is 25%. Hive Scum can use a separate threshold with Pickpocket. Weapons without reserve never trigger this alert. | On, 2.5 s |
| **TOUGHNESS** | Toughness drops below 25%. Rearms after recovering above 50%. | On, 2.5 s |
| **BROKEN** | Toughness goes from a positive value to zero. | Off, 2.5 s |
| **FULL** | Toughness reaches 100% after falling below the configured warning threshold. | Off, 1 s |
| **DODGE** | The remaining effective dodge count drops to one with the same weapon. Rearms above one. | On, 1 s |
| **ABILITY** | The combat ability goes from no usable charge to one. | On, 2 s |
| **GRENADE +N** / **BLITZ +N** | Blitz charges increase. Large pools (more than four) alert only when refilled from empty. | On, 2 s |
| **DOG** | The Arbites whistle (Remote Detonation) regains a charge from empty. | On, 2 s |
| **STIM** | Hive Scum's personal Cartel Stimm regains a usable charge. | On, 2 s |
| **STIM 3s** | An injected combat stimm has your threshold (3 s) or less left. Once per injection, at most 2 s on screen. | On |
| **STIM 3s** | The player's last active Stimm Supply benefits approach a known expiration. Normal fields require a local simulation. At most 2 s on screen. | Off |

In descending priority, the order for waiting alerts is TASK, BROKEN, TOUGHNESS, STIM expiration, DODGE, RELOAD, AMMO LOW, ABILITY, STIM readiness, DOG, GRENADE or BLITZ, then FULL. A visible readiness notice finishes its display while another readiness notice waits. TASK, BROKEN, TOUGHNESS and STIM expiration can interrupt ammunition alerts immediately. DODGE can interrupt AMMO LOW immediately and RELOAD after its first second. A blocked dodge warning is discarded. Ammunition alerts keep their one-second protection from other ammunition alerts.

With **Colour alerts by category** on (default), RELOAD is amber, AMMO LOW and BROKEN red, TOUGHNESS cyan, FULL blue, DODGE orange, ABILITY golden yellow, DOG lavender, STIM lime and GRENADE or BLITZ light grey. TASK and previews use **Notification colour** (default #FFF56B). With category colours off, every alert uses Notification colour. The colour tints the icon as well as the text.

### How alerts behave

- **Baselines.** Starting a mission, respawning, hot-joining, changing equipment, changing an ability or adjusting a threshold sets a fresh baseline. These changes alone never count as shots or weapon swaps. The low and broken toughness warnings keep their baselines through disables, so a crossing during a disable can show on release.
- **Ammunition.** Only the wielded ranged weapon counts, and only the clips in use. Refilling the magazine above its warning level rearms RELOAD. Restoring total ammo to the threshold or higher rearms AMMO LOW. If another alert takes priority, AMMO LOW and RELOAD can each wait up to 10 seconds. Stowing the gun pauses the AMMO LOW timer. The RELOAD timer keeps running. A reload keeps the last stable total, so a shot that crosses the threshold as a reload starts warns once when the reload ends. A pending RELOAD waits while you reload and is cancelled if the reload refills the magazine.
- **Hive Scum with Pickpocket.** Set **Pickpocket ammo threshold (%)** under **Ammunition → LOW AMMO**. Leave it at **0** (default) to use the normal threshold for everyone. For example, with the normal threshold at 25% and Pickpocket at 10%, AMMO LOW warns below 10% only while the talent is active. Both settings count magazine plus reserve. Changing talents or thresholds alone won't trigger a warning. RELOAD has its own settings.
- **RELOAD on weapon swap.** This option is off by default. Enable it under **Ammunition → LOW MAG** to get one reminder each time you draw a ranged weapon with a low magazine. With the default threshold, 2 rounds in a 10-round magazine qualify. If a shot warning is already waiting, the new draw gets its own 10 seconds to appear. You only see one RELOAD. Drawing during a reload stays silent. Putting the weapon away, refilling above the threshold, losing control of your character or turning the option off cancels a waiting swap reminder. AMMO LOW still depends on total ammunition.
- **Abilities and blitz.** ABILITY follows the synced charge count, as the vanilla ability icon does. A paused cooldown or free-use buff doesn't count. Multi-charge abilities alert only on the empty-to-usable step. Gains in the same 100 ms sample combine, and a further gain while GRENADE +N is visible or waiting updates it (GRENADE +2). Smite and Chain Lightning have no charge count and never alert.
- **Cartel Stimm readiness.** STIM reads the personal pocketable ability's charge. A refill from empty, including a shortened cooldown, is announced once for the same configured duration as ABILITY and DOG (2 s by default). The first readable sample, equipment changes, respawning and returning to player control are silent. So is a charge that reappears within two seconds of use: online, a network correction can briefly show the spent charge again, and a real refill takes at least 15 seconds. With Practiced Deployment and both readiness toggles enabled, ABILITY takes precedence if both events are waiting. If STIM has already appeared, an ABILITY refill within 0.75 seconds of the stimm refill is suppressed while both charges are available. This covers the talent's half-second restore tick and normal sampling delay. The talent never restores the stimm, so a STIM refill after ABILITY counts as a separate event.
- **Pickups are silent.** Your own grenade and ammunition-crate pickups don't show GRENADE +N: a read-only hook on the pickup interaction gives each pickup a two-second credit, and the next blitz gain within that time uses it. Ordinary ammunition clips count as blitz pickups only with talents that let ammunition refill the blitz (Zealot Throwing Knives). Another player's pickup doesn't affect yours.
- **Waiting notices.** Ability, Cartel Stimm readiness and blitz notices use the shared **Readiness and blitz duration**, and can wait for up to four seconds. ABILITY, STIM readiness and DOG each finish their configured display before another readiness notice can appear. For a waiting readiness notice, the four seconds start only when the visible one finishes or is interrupted, so it isn't lost at longer durations. TASK, toughness, stimm expiration, dodge and ammunition warnings can still interrupt readiness immediately. Pending notices compete in the priority order above, with at most one waiting notice per alert. A waiting notice is dropped if it expires, its charge is spent or the ability is used again, its toggle is turned off, or the ability changes. Cartel Stimm also drops a waiting notice if its slot becomes unreadable.
- **Injected stimms.** STIM expiration reads the running stimm buff, including Stimm Lab's extra duration and later extensions. This covers the Hive Scum stimm and picked-up power, speed and ability stimms. A stimm already inside the threshold when first seen (joining, respawning) stays silent. A STIM held back by TASK or toughness shows the real remaining time, and is dropped if the effect has ended.
- **Stimm Supply.** Every player class can receive the warning. Normal fields in a local simulation use the real field job's scheduled end, while the player's actual Supply buff is attached to that field. Leaving early removes that benefit and cancels the warning as soon as the buff is removed. Fast Acting Stimms starts a timed lingering effect when the recipient leaves or the field ends. STIM uses the actual lingering buff's timer, including the data synced to online clients. Overlapping Supply buffs use their latest known expiration, and an active Supply buff with an unknown end keeps the Supply warning silent. Renewal above the threshold can rearm a later expiration. Returning to an already-warned expiration or re-entering a field inside the warning window stays silent. Injection and Supply warnings within one second of the same expiration share a notice.
- **Toughness.** TOUGHNESS and FULL follow the game's own toughness bar. Temporary golden toughness sits on top of a full bar, so using it up or losing it doesn't lower the percentage. Gaining it raises the percentage, and can rearm the warning or complete a FULL recovery. The low warning rearms above its configured rearm threshold, which is at least one percentage point above the warning threshold. BROKEN takes precedence when damage crosses both warning thresholds in one sample. FULL uses the warning threshold even with the low warning off. An already-low baseline is silent. FULL can wait for the HUD slot for up to two seconds from the first full-toughness sample and appears only at full toughness. Minor damage leaves that deadline in place. Being downed clears the recovery cycle, keeping the automatic refill on revival silent.
- **Dodge.** The count uses Darktide's weapon and talent/buff allowance, spent consecutive dodges and reset rules. It floors the remaining allowance to a whole number, matching the vanilla dodge counter. A new weapon, unreadable state or return to player control starts a silent baseline. The alert is skipped if a more urgent alert occupies the slot at the crossing.

## Display modes and icons

**Alert display mode** under Appearance:

- **Icon + text** (default): the icon sits left of the text and the pair stays centred.
- **Icon only**: the icon alone, centred.
- **Text only**: text alone, as in earlier versions.

Timing, priorities, durations, colours, fade and pop are the same in every mode. DODGE and previews (TEST ALERT, TEST WARNING) stay text in every mode.

The icons ship as transparent PNGs in `assets/icons/64` and `assets/icons/128`. TASK uses the objective icon, RELOAD the magazine, AMMO LOW low ammunition, TOUGHNESS the outlined shield, FULL the solid shield, BROKEN the broken shield, ABILITY the lightning bolt, GRENADE and BLITZ the grenade, DOG the dog command, and STIM the stimulant. STIM readiness and expiration use the same icon in Icon only mode. The icon is 28 UI units at the default text size and scales with the text. The 128 px export is used when the icon is drawn larger than 64 screen pixels (for example at 4K).

**Simple Assets is optional.** Icons need it to load the PNGs; it serves them to vanilla's texture loader. Without Simple Assets, while icons are still loading, or for any icon that failed to load, that alert shows its text exactly as in Text only. A missing 64 px or 128 px file falls back to the other size. A failed file is retried at most three times (5 and then 30 seconds apart). Loaded icons are kept across missions and released on a DMF reload, or at game exit before the game shuts down its texture loader.

## Mod Options

**Vertical offset** keeps your saved **Distance below centre** value. Other saved settings carry over, including the original stimm warning and its threshold, the shared readiness duration, and the DODGE, FULL and Cartel Stimm readiness choices. For settings without a saved value, DODGE and Cartel Stimm readiness default to on, and FULL and Stimm Supply expiration default to off. DMF saves every default when a version first loads, so 1.1.0 stored DODGE as off unless you turned it on, and it stays off after upgrading. The shared warning threshold stays accessible when either expiration toggle is off.

| Group | Settings (default) |
|---|---|
| **Crosshair** | Replace ordinary crosshairs (on) · Dot colour (cyan) · Dot size (6, 2–16) · Dot opacity % (100) |
| **Appearance** | Notification colour (#FFF56B) · Notification text size (23, 14–48) · Vertical offset (60, −250 to 250) · Horizontal offset (0, −500 to 500) · Colour alerts by category (on) · Alert display mode (Icon + text) |
| **Mission Alerts** | TASK (on) · Task text size (26) · Task duration (5 s) |
| **Ammunition** | LOW MAG (on) · Low magazine threshold % (20) · Small magazine warning, rounds (1; 0 turns it off) · Low magazine duration (2.5 s) · RELOAD on weapon swap (off) · LOW AMMO (on) · Low ammunition threshold % (25) · Pickpocket ammo threshold % (0 uses the normal threshold) · Low ammunition duration (2.5 s) |
| **Toughness** | Warning threshold % (25, shared by TOUGHNESS and FULL) · Warn at low toughness (on) · Rearm above % (50) · Warn when toughness breaks (off) · Show full toughness recovery (off) |
| **Dodge** | Warn at one effective dodge (on) |
| **Abilities & Blitz** | Combat ability ready (on) · Blitz or grenade replenished (on) · Arbites dog command ready (on) · Readiness and blitz duration (2 s) |
| **Stimm** | Stimm expiration warning (on) · Stimm Supply expiration warning (off) · Warning threshold, seconds (3, 1–10) · Cartel Stimm ready (on) |
| **Testing & Diagnostics** | Enable preview notifications (on) · Preview brief notification (key, unbound) · Brief preview duration (2 s) · on-demand magazine, ammunition supply, toughness and ability diagnostics (off) |

## Install

You need a working Darktide Mod Loader and DMF. Close Darktide first.

1. Extract `DarktideCrosshairAlerts-1.1.3.zip` into the game's `mods` folder, so that `mods/DarktideCrosshairAlerts/DarktideCrosshairAlerts.mod` exists. A mod manager that installs Darktide mods into `mods` does the same.
2. Add the line `DarktideCrosshairAlerts` to `mods/mod_load_order.txt`, after `dmf` if it is listed.
3. Start the game and open **Mod Options → Crosshair Alerts**.

**Optional icons:** install [Simple Assets](https://www.nexusmods.com/warhammer40kdarktide/mods/1008) 2.0.x the same way (its `SimpleAssets` folder, keeping `bin/simple-assets-runtime.dll`, plus the line `SimpleAssets` in `mods/mod_load_order.txt`). Its position in the list doesn't matter. Without it, alerts are shown as text.

### Linux example (Steam)

The scripts below do the same from a terminal, with checks and backups. Set `game_dir` to your own Darktide folder and place the ZIP in `~/Downloads`.

Fresh install:

```bash
(
  set -e
  game_dir="/run/media/$USER/Games/SteamLibrary/steamapps/common/Warhammer 40,000 DARKTIDE"
  archive="$HOME/Downloads/DarktideCrosshairAlerts-1.1.3.zip"
  mod_dir="$game_dir/mods/DarktideCrosshairAlerts"
  load_order="$game_dir/mods/mod_load_order.txt"

  unzip -tq "$archive"
  test -f "$game_dir/mods/dmf/dmf.mod"
  test -f "$load_order"
  test ! -e "$mod_dir" && test ! -L "$mod_dir" || exit 1
  unzip -n "$archive" -d "$game_dir/mods"
  if ! grep -Fxq 'DarktideCrosshairAlerts' "$load_order"; then
    backup=$(mktemp "$load_order.dca-backup.XXXXXX")
    cp -p -- "$load_order" "$backup"
    printf '\nDarktideCrosshairAlerts\n' >> "$load_order"
    printf 'Saved load order backup at %s\n' "$backup"
  fi
)
```

### Upgrade

Replace the `mods/DarktideCrosshairAlerts` folder with the new one while the game is closed. Saved settings, the load order, Simple Assets and DMF stay in place, and no files need deleting. (From a 0.8.x or earlier development build, also delete `scripts/mods/DarktideCrosshairAlerts/alert_symbols.lua`.) Restart the game to release the previous build's icon textures. Upgrading from 1.1.0 leaves DODGE off unless you had enabled it: turn on **Warn at one effective dodge** under **Dodge** in Mod Options if you want it. **Cartel Stimm ready** under **Stimm** starts on unless a development build saved it off. **Stimm Supply expiration warning** starts off and is enabled separately. The script below backs up the installed mod folder outside the game before replacing its files.

```bash
(
  set -e
  game_dir="/run/media/$USER/Games/SteamLibrary/steamapps/common/Warhammer 40,000 DARKTIDE"
  archive="$HOME/Downloads/DarktideCrosshairAlerts-1.1.3.zip"
  mod_dir="$game_dir/mods/DarktideCrosshairAlerts"

  unzip -tq "$archive"
  test -f "$mod_dir/DarktideCrosshairAlerts.mod"
  grep -Fxq 'DarktideCrosshairAlerts' "$game_dir/mods/mod_load_order.txt"
  backup=$(mktemp -d "$HOME/DarktideCrosshairAlerts-previous.XXXXXX")
  cp -a -- "$mod_dir" "$backup/"
  unzip -o "$archive" -d "$game_dir/mods"
  printf 'Previous build saved at %s\n' "$backup/DarktideCrosshairAlerts"
)
```

**Roll back:** close the game and copy the saved folder back over `mods/DarktideCrosshairAlerts`, or extract an earlier ZIP the same way.

**Uninstall:** close the game and remove the line `DarktideCrosshairAlerts` from `mods/mod_load_order.txt`; delete the `mods/DarktideCrosshairAlerts` folder if you no longer need it. Saved settings stay in DMF's settings file.

## Previews and diagnostics

- **Previews:** bind **Preview brief notification** to a key, or type `/dca_preview` in chat for a brief TEST ALERT, `/dca_preview hold` for a persistent TEST WARNING and `/dca_preview clear` to dismiss it. Previews need a living player unit.
- **Ammo check.** Enable on-demand ammunition supply diagnostics under **Testing & Diagnostics**. Draw your gun and type `/dca_reserve` in chat. A single message shows total ammo (magazine plus reserve), percentage remaining and the active threshold. For example, `253/264 (95.8%) | Pickpocket 10%` means AMMO LOW will warn below 10%. **Normal** means the usual threshold applies.
- **Detailed diagnostics.** Enable the matching option under **Testing & Diagnostics**. Use `/dca_reserve full`, `/dca_mag`, `/dca_toughness` or `/dca_ability` to see a snapshot and up to five recent changes. Copy the output right after a missing or unexpected alert and turn diagnostics off when done.

## Known limitations

- **Sampling.** Alerts normally sample game state every 100 ms. A very short decoder interruption, a dodge count that skips one between samples, or a toughness crossing that reverses between samples can be missed. With RELOAD on weapon swap enabled, the HUD also checks when the game confirms a new weapon slot, even during the draw animation. If the weapon hook is unavailable, the HUD checks for slot changes each frame and can miss a round trip completed between frames.
- **Inferred firing.** RELOAD treats a magazine decrease outside reload and wield actions as a shot. Unusual weapon actions that move rounds may need representative testing.
- **Blitz pickups.** Pickups are matched to blitz gains by time (two-second credits), because the refill happens on the server. A talent regeneration that lands within a pickup's two seconds is silent, and in rare timing the regeneration may use the credit so the refill shows instead.
- **Stimm Supply in online missions.** Game scripts 1.14.3 (15 December 2026) give normal Supply buffs no duration. The server removes them when the player leaves the field or its job ends. Remote crate units lack the proximity job and the buff-add RPC lacks its expiry. An advance warning is therefore unavailable for normal Supply in an online mission, including for the crate's owner. A local simulation has the actual job and recipient buff data. Fast Acting Stimms adds extra duration and resets the buff start time at the start of its linger, which the server syncs to the recipient. The mod uses those real values. A countdown first received inside the threshold stays silent.
- **Practiced Deployment.** The pairing window is 0.75 seconds for the 0.5-second server talent tick and HUD sampling. A larger client sync delay can still produce separate notices.
- **Other effects.** The corruption-healing stimm has no shared stimm timer. Ordinary dog targeting has no client-visible cooldown, so only the whistle charge shows DOG.
- **Mod reload.** A full DMF reload during an existing decoder stall can report that stall as new. Upgrading from 0.9.4 or earlier without restarting the game keeps that build's icon references until the game exits.
- **Icons.** If a vanilla texture request raises an error after it has been counted, that one icon file keeps one loader reference until the game exits; other icons are unaffected.

## Development and testing

Run `luajit tests/test_mod.lua` (or `lua5.1 tests/test_mod.lua`) from the repository root. The suite covers the Pickpocket threshold, talent and loadout changes, ammo refills and both forms of `/dca_reserve`. It drives the mod entry point, hooks, HUD drawing, alert timelines and priorities, all three display modes, and the icon texture lifecycle against game, DMF and Simple Assets stand-ins modelled on the vanilla sources. It includes Cartel Stimm charge transitions and Practiced Deployment, local field-recipient mappings, synced lingering buff timers, overlapping effects and stale expiration notices. It also covers readiness notices waiting behind each other at every configurable duration, network corrections just after a stimm is used, and golden toughness being gained, depleted and lost. Releases are also checked in game.

The `DarktideCrosshairAlerts` folder is the mod as shipped, including its copy of `LICENSE`; release ZIPs contain only that folder.

### Fedora in-game checks

For 1.1.3, use a gun with a reserve in the Psykhanium. Check the total ammo shown by `/dca_reserve`. For a weapon with a 14-round magazine and 250 rounds in reserve, 10% means the first warning appears at 26 rounds out of 264.

1. Set **Low ammunition threshold** to 25% and **Pickpocket ammo threshold** to 10%. Enable ammunition supply diagnostics under **Testing & Diagnostics**.
2. Draw the gun with Pickpocket equipped and type `/dca_reserve`. Check for **Pickpocket 10%** in a single message without history. Shoot from above 25% to just below it. Expect no AMMO LOW until total ammo drops below 10%.
3. Use Pickpocket to replenish the reserve with a melee kill on an elite or specialist. Draw the gun and check that the refill itself is silent. If total ammo reached at least 10%, firing below 10% should warn again.
4. Swap to a build without Pickpocket and check for **Normal 25%**. Refill and fire below 25% to confirm. Repeat with Pickpocket and its slider at 0. Check RELOAD still uses LOW MAG.
5. After firing several shots, check that `/dca_reserve` still shows just the total, percentage remaining and active threshold. Use `/dca_reserve full` to confirm the detailed snapshot and history remain available. Turn diagnostics off when done.

For 1.1.2, try these checks in the Psykhanium.

1. With **RELOAD on weapon swap** off, fire down to the warning threshold, wait for RELOAD to finish, switch to melee and draw the gun again. The draw should be silent.
2. Enable the option and switch rapidly between melee and the low gun, including during the draw animation. Expect one fresh RELOAD per draw, none on melee and no repeats while holding the gun. Reload above the threshold, switch away and back, and check that the reminder stays silent. Try a five-round cylinder and a two-round shotgun.
3. Use `/dca_preview hold` and try the four positions in the table above. Check that changing either offset leaves the other axis and crosshair in place. Clear the preview with `/dca_preview clear`.
4. Set **Vertical offset** to −60 and check a live RELOAD above the crosshair in all three display modes. Restart the game to check that your position is saved. Set the offsets to 0 horizontal and 60 vertical to restore the original layout.

For the 1.1.1 regression checks, confirm Cartel Stimm readiness is enabled and enable the optional Supply warning separately under Mod Options → Stimm.

1. On Hive Scum, use the personal Cartel Stimm and verify exactly one lime STIM for two seconds at the default duration when its charge returns, and none when it is used, including online. Choose another **Readiness and blitz duration** and confirm STIM, ABILITY and DOG use it. Include both natural and talent-assisted refills. Joining, respawning and enabling the option with a ready stimm should be silent. Confirm blitz gains still show their counts.
2. With Stimm Supply and Practiced Deployment, spend both charges and let the personal Stimm refill. Check near-simultaneous ABILITY and STIM readiness produces one notice. Repeat with each readiness option switched off independently. Without the talent, stagger STIM and ABILITY refills and confirm the first visible notice completes its duration, then the valid waiting notice shows. Repeat with **Readiness and blitz duration** at 6 seconds, and check that using the waiting ability or stimm before its turn cancels its notice. Repeat on Arbites with DOG and ABILITY. Verify TASK, toughness, STIM expiration, DODGE and ammunition warnings can still interrupt readiness.
3. In a local simulation (such as the Psykhanium), stay in a normal Supply field and check for STIM at the configured threshold before its benefit ends. Walk out early, return near the end, and stand near a crate without receiving its buff. Only the verified active recipient effect should warn.
4. In online co-op, normal Supply should remain silent. With Fast Acting Stimms, stay until the crate expires and confirm that STIM counts down the actual lingering buff. Repeat by leaving early, re-entering before the linger ends, and leaving again. Try a non-Hive Scum recipient, overlapping fields and a personal or picked-up stimm. Enable and disable Supply and injection warnings separately and vary the shared threshold.
5. Check STIM expiration delayed by TASK or toughness still shows the real time left, or disappears if the benefit ends or is renewed. Check all three display modes, category colours off and the text-only fallback without Simple Assets.
6. With FULL enabled, gain golden toughness from a Veteran shout talent or Zealot relic, your own or a teammate's. TOUGHNESS should appear only when the game's toughness bar drops below the threshold, and stay silent while golden toughness is used up or expires. After a genuine low warning, FULL should appear once when the bar fills.

For the 1.1.0 regression checks, confirm DODGE is enabled and enable FULL in Mod Options before testing them.

1. In the Psykhanium, enable the vanilla dodge counter. Check that DODGE appears once as the counter drops to one remaining bar, then repeat after all bars refill. Try a melee weapon and a ranged weapon with different dodge limits, and include a dodge into a slide.
2. Spend dodges, then quickly switch to a weapon whose smaller limit leaves one remaining. Verify the switch is silent. Also check mission loading, joining a mission in progress, respawning and enabling the toggle while at one.
3. In co-op, take toughness below the warning threshold and recover to full. Check the shield appears once, then repeat with the low toughness warning off. A minor hit, staying exactly at the threshold, and spawning already full should all be silent. Go down after arming FULL and verify the automatic refill on revival is silent.
4. Check alert overlap. TASK, toughness warnings and STIM should take precedence over DODGE. Reach one dodge during RELOAD's first second and confirm the warning does not appear later. Try another crossing after the first second. Recover to full while TASK occupies the HUD, then let TASK outlast FULL's two-second window and confirm no late shield appears after a minor dip and refill.
5. Check Icon + text, Icon only and Text only. With Simple Assets loaded and category colours enabled, the solid blue recovery shield should appear for one second in the icon modes. With Simple Assets unavailable, the alert should read FULL. DODGE should stay orange text in each mode with category colours enabled.
6. Quit the game normally, once after reaching character selection and once after a Psykhanium session. In the newest console log, `DMF:ON_GAME_STATE_CHANGED(), status: exit, state: StateGame` should come before `DMF:ON_UNLOAD()`. Check for zero unreleased Crosshair Alerts textures.

## Version history

- **1.1.3** adds an optional LOW AMMO threshold for Hive Scum with Pickpocket. Leave it at 0 to keep your usual threshold on every build. Use `/dca_reserve` for a brief ammo check or `/dca_reserve full` for the detailed history.
- **1.1.3-dev.2** shortens `/dca_reserve` to a single chat message. Use `/dca_reserve full` for the original snapshot and recent history.
- **1.1.3-dev.1** adds a separate LOW AMMO threshold for Hive Scum with Pickpocket. It defaults to 0 so all builds keep your existing threshold until you choose a value.
- **1.1.2** adds an optional RELOAD reminder when you draw a ranged weapon with a low magazine, including during rapid swaps. Horizontal and vertical offsets let you position alerts and previews on either side of the crosshair, above it or below it. Your saved position and the default layout stay the same.
- **1.1.2-dev.3** fixes missed RELOAD reminders during rapid weapon swaps. The reminder can now appear as soon as the game confirms the draw. Returning to the same gun starts a fresh reminder even if the switch to melee and back happened between HUD frames.
- **1.1.2-dev.2** renames Distance below centre to Vertical offset and extends the range to −250 through 250. You can now put alerts above the crosshair. Existing positions and the default of 60 below centre stay the same.
- **1.1.2-dev.1** adds an optional RELOAD reminder when drawing a ranged weapon with a low magazine. Horizontal offset moves all alerts and previews left or right. Distance below centre now goes down to 0. Both changes preserve the original defaults.
- **1.1.1** adds Cartel Stimm readiness and optional Stimm Supply expiration alerts, shortens the ABILITY and DOG labels, gives readiness notices a shared duration and their full time on screen, turns DODGE on by default, and measures TOUGHNESS and FULL against the game's own toughness bar.
- **1.1.1-dev.4** measures TOUGHNESS and FULL against the game's own toughness bar. Golden toughness no longer triggers an early low warning or delays FULL.
- **1.1.1-dev.3** stops a network correction just after using the Cartel Stimm from showing a false STIM readiness notice.
- **1.1.1-dev.2** keeps a readiness notice waiting behind another one at durations above four seconds, treats a STIM refill after ABILITY as a separate event with Practiced Deployment, and corrects the DODGE upgrade guidance for 1.1.0 users.
- **1.1.1-dev** shortens ABILITY and DOG, enables DODGE and Cartel Stimm readiness by default, and gives readiness notices a shared duration and protection against interruption by each other. Adds optional Stimm Supply expiration and uses the synced lingering buff timer for Fast Acting Stimms. Normal Supply expiration can be detected in a local simulation.
- **1.1.0** adds the optional DODGE and FULL alerts and fixes icon texture cleanup on shutdown.
- **1.1.0-dev.4** releases icon textures at game exit before the game shuts down its texture loader, so the exit log no longer reports them as still loaded. README corrections.
- **1.1.0-dev.3** clears FULL on knockdown, limits its wait to two seconds, and protects RELOAD's first second from DODGE.
- **1.1.0-dev.2** shortens the labels to DODGE and FULL and gives full toughness recovery a solid shield with a one-second duration.
- **1.1.0-dev.1** fixes the missing DODGE 1 warning for fractional weapon dodge allowances.
- **1.1.0-dev** adds DODGE 1 and full toughness recovery alerts.
- **1.0.0:** first release under the MIT License, identical in code to 1.0.0-rc1 and the verified 0.9.6 source.
- **1.0.0-rc1:** release candidate. Version and documentation only.
- **0.9.5–0.9.6:** icon textures retried a bounded number of times after a failure, released on mod unload, and requested one file at a time so one failing file can't affect the others.
- **0.9.2–0.9.4:** audit and review corrections: AMMO LOW across reloads, held RELOAD during reloads, validated and queued ability and blitz notices, STIM extensions, and pickup credits that expire independently.
- **0.9.0–0.9.1:** approved icon artwork through Simple Assets, three display modes, the lightning-bolt ABILITY READY icon and golden-yellow colour.
- **0.7.0–0.8.x:** STIM expiration warning; display-mode option.
- **0.4.0–0.6.x:** abilities, blitz and dog alerts; category colours; total-ammunition LOW AMMO; dot-first crosshair replacement. 0.6.0 removed the peril and heat alerts (their saved values are ignored).
- **0.1.0–0.3.x:** crosshair dot, TASK, LOW MAG, LOW AMMO, TOUGHNESS and BROKEN.

## License

Released under the [MIT License](LICENSE). Copyright (c) 2026 FartmanAndBurps. The release ZIP includes the same `LICENSE` inside the `DarktideCrosshairAlerts` folder.

The license covers the mod's code and its ten HUD icons, which were made for this project. Warhammer 40,000: Darktide, the Darktide Mod Loader, DMF and Simple Assets are separate works by their respective owners; none of them is included or covered by this license.

## References

Game script references use the decompiled Darktide 1.14.3 snapshot (15 December 2026). The patch since 1.14.2 changed no alert-related script paths used by 1.1.0. [Source revision](https://github.com/Aussiemon/Darktide-Source-Code/commit/185d23f0469d9e90bf3db0f91dae99052ff35935)

- [Pickpocket talent](https://github.com/Aussiemon/Darktide-Source-Code/blob/185d23f0469d9e90bf3db0f91dae99052ff35935/scripts/settings/ability/archetype_talents/talents/broker_talents.lua#L2121-L2152) · [Applied talent tiers](https://github.com/Aussiemon/Darktide-Source-Code/blob/185d23f0469d9e90bf3db0f91dae99052ff35935/scripts/extension_systems/talent/player_unit_talent_extension.lua#L72-L179) · [Pickpocket reserve refill](https://github.com/Aussiemon/Darktide-Source-Code/blob/185d23f0469d9e90bf3db0f91dae99052ff35935/scripts/settings/buff/archetype_buff_templates/broker_buff_templates.lua#L2923-L2954)
- [Cartel Stimm pocketable ability](https://github.com/Aussiemon/Darktide-Source-Code/blob/185d23f0469d9e90bf3db0f91dae99052ff35935/scripts/settings/ability/player_abilities/abilities/broker_abilities.lua#L132-L179) · [Synced ability charges](https://github.com/Aussiemon/Darktide-Source-Code/blob/185d23f0469d9e90bf3db0f91dae99052ff35935/scripts/extension_systems/ability/player_unit_ability_extension.lua#L746-L939) · [Practiced Deployment interval](https://github.com/Aussiemon/Darktide-Source-Code/blob/185d23f0469d9e90bf3db0f91dae99052ff35935/scripts/settings/buff/archetype_buff_templates/broker_buff_templates.lua#L3821-L3863)
- [Untimed Stimm Supply variants](https://github.com/Aussiemon/Darktide-Source-Code/blob/185d23f0469d9e90bf3db0f91dae99052ff35935/scripts/settings/buff/broker_buff_utils.lua#L14-L36) · [Field job, recipient application and linger lifecycle](https://github.com/Aussiemon/Darktide-Source-Code/blob/185d23f0469d9e90bf3db0f91dae99052ff35935/scripts/extension_systems/proximity/side_relation_gameplay_logic/proximity_broker_stimm_field.lua) · [Local and husk crate setup](https://github.com/Aussiemon/Darktide-Source-Code/blob/185d23f0469d9e90bf3db0f91dae99052ff35935/scripts/extension_systems/unit_templates/broker_stimm_field_crate_deployable_unit_template.lua)
- [Linger duration and start time](https://github.com/Aussiemon/Darktide-Source-Code/blob/185d23f0469d9e90bf3db0f91dae99052ff35935/scripts/extension_systems/buff/player_unit_buff_extension.lua#L566-L593) · [Remote recipient timer synchronization](https://github.com/Aussiemon/Darktide-Source-Code/blob/185d23f0469d9e90bf3db0f91dae99052ff35935/scripts/extension_systems/buff/player_unit_buff_extension.lua#L175-L207) · [Buff duration and progress](https://github.com/Aussiemon/Darktide-Source-Code/blob/185d23f0469d9e90bf3db0f91dae99052ff35935/scripts/extension_systems/buff/buffs/buff.lua#L579-L647) · [Buff add and timer RPCs](https://github.com/Aussiemon/Darktide-Source-Code/blob/185d23f0469d9e90bf3db0f91dae99052ff35935/scripts/extension_systems/buff/buff_extension_base.lua#L1468-L1566)
- [Vanilla toughness bar](https://github.com/Aussiemon/Darktide-Source-Code/blob/185d23f0469d9e90bf3db0f91dae99052ff35935/scripts/ui/hud/elements/player_panel_base/hud_element_player_panel_base.lua#L460-L482) · [Player toughness extension](https://github.com/Aussiemon/Darktide-Source-Code/blob/185d23f0469d9e90bf3db0f91dae99052ff35935/scripts/extension_systems/toughness/player_unit_toughness_extension.lua) · [Knockdown and revival](https://github.com/Aussiemon/Darktide-Source-Code/blob/185d23f0469d9e90bf3db0f91dae99052ff35935/scripts/extension_systems/character_state_machine/character_states/player_character_state_knocked_down.lua#L63-L163) · [HUD player extensions](https://github.com/Aussiemon/Darktide-Source-Code/blob/185d23f0469d9e90bf3db0f91dae99052ff35935/scripts/managers/ui/ui_hud.lua)
- [Effective dodge count and reset](https://github.com/Aussiemon/Darktide-Source-Code/blob/185d23f0469d9e90bf3db0f91dae99052ff35935/scripts/extension_systems/character_state_machine/character_states/utilities/dodge.lua#L254-L277) · [Dodge cost and diminishing returns](https://github.com/Aussiemon/Darktide-Source-Code/blob/185d23f0469d9e90bf3db0f91dae99052ff35935/scripts/extension_systems/character_state_machine/character_states/player_character_state_dodging.lua)
- [Vanilla dodge counter rounding](https://github.com/Aussiemon/Darktide-Source-Code/blob/185d23f0469d9e90bf3db0f91dae99052ff35935/scripts/ui/hud/elements/dodge_counter/hud_element_dodge_counter.lua#L140-L186)
- [Decoder device system](https://github.com/Aussiemon/Darktide-Source-Code/blob/185d23f0469d9e90bf3db0f91dae99052ff35935/scripts/extension_systems/decoder_device/decoder_device_system.lua) · [Decoder extension](https://github.com/Aussiemon/Darktide-Source-Code/blob/185d23f0469d9e90bf3db0f91dae99052ff35935/scripts/extension_systems/decoder_device/decoder_device_extension.lua)
- [Ammo utility](https://github.com/Aussiemon/Darktide-Source-Code/blob/185d23f0469d9e90bf3db0f91dae99052ff35935/scripts/utilities/ammo.lua) · [Weapon slot and action selection](https://github.com/Aussiemon/Darktide-Source-Code/blob/185d23f0469d9e90bf3db0f91dae99052ff35935/scripts/extension_systems/weapon/player_unit_weapon_extension.lua#L692-L748) · [Vanilla weapon HUD](https://github.com/Aussiemon/Darktide-Source-Code/blob/185d23f0469d9e90bf3db0f91dae99052ff35935/scripts/ui/hud/elements/player_weapon/hud_element_player_weapon.lua)
- [Vanilla crosshair](https://github.com/Aussiemon/Darktide-Source-Code/blob/185d23f0469d9e90bf3db0f91dae99052ff35935/scripts/ui/hud/elements/crosshair/hud_element_crosshair.lua) · [Centre dot and hit indicators](https://github.com/Aussiemon/Darktide-Source-Code/blob/185d23f0469d9e90bf3db0f91dae99052ff35935/scripts/ui/utilities/crosshair.lua)
- [URL texture loader](https://github.com/Aussiemon/Darktide-Source-Code/blob/185d23f0469d9e90bf3db0f91dae99052ff35935/scripts/managers/url_loader/url_loader_manager.lua) · [Simple Assets source](https://github.com/deluxghost/darktide-mods/tree/main/SimpleAssets)
- [DMF mod layout](https://github.com/Darktide-Mod-Framework/Darktide-Mod-Framework/wiki/Creating-Mods) · [Hooks](https://github.com/Darktide-Mod-Framework/Darktide-Mod-Framework/wiki/hooks) · [Custom HUD elements](https://github.com/Darktide-Mod-Framework/Darktide-Mod-Framework/wiki/hud-elements)
