# F5 HP / Size overlay

**Version 1.5.1**

An HP, size and hunt-information overlay for **Monster Hunter Frontier Forward.5 (F5)**, written in Python. It only reads the game's memory and draws its own window on top of the game. No game files are changed.

For every monster it shows:

- current HP, maximum HP and HP percentage
- quest size percentage and Small / Silver / Gold crown
- capture-range highlight, capture icon and dead icon
- optionally small monsters too

For large monsters it can also show:

- poison, paralysis, sleep, Stun and tranquilizer build-ups, with percentage
- rage build-up with percentage, and an enrage timer
- sleep, paralysis, Stun, flash, shock trap, pitfall and trip timers
- break parts by name: part health, staggers done / needed (breakable or severable parts in light blue)
- a hit-zone table
- attack / defense multipliers and effective HP

It also shows the quest timer and the return countdown, has two visual styles and a console menu, and can start the game and fill in the login fields.

## Contents

1. [What is new in 1.5](#what-is-new-in-15) (and 1.5.1)
2. [Requirements](#requirements)
3. [Start](#start)
4. [Building the executable](#building-the-executable)
5. [Linux (Wine / Proton)](#linux-wine--proton)
6. [What the overlay shows](#what-the-overlay-shows)
7. [The console menu](#the-console-menu)
8. [f5_overlay.ini](#f5_overlayini)
9. [Other files](#other-files)
10. [Crowns](#crowns)
11. [Colours and transparency](#colours-and-transparency)
12. [Limits and troubleshooting](#limits-and-troubleshooting)
13. [Contributors](#contributors)
14. [Credits and acknowledgements](#credits--acknowledgements)

## What is new in 1.5

**1.5.1**
- A cut-off tail now turns white (`Tail (x1)` with `bk` on, `Tail CUT` with it off).
- The data files (atlas log, chains, trip lengths, part names) are no longer written unless you turn on `data_files` (`df`). With logs off, only `f5_overlay.ini` is written.

**1.5**

- Game values are read from the game's own scrambled pointers and quest state, so the overlay no longer flickers, shows junk monsters in town or wrong maximum HP.
- Hit-zone table, break-part names and health, and status, trap, flash and trip timers.
- Rage build-up with percentage, and a switch for it (`rb`).
- Several large monsters: show all of them in full, or one at a time with a cycle key (`mv`, `mk`).
- Broken parts can keep showing health and the stagger count (`bk`).
- Trip timers show whole seconds and no longer count up as a fall ends.
- Menu regrouped from many small pages into eight.
- Linux support through Wine / Proton (not tested yet).
- A single program file: the monster data is built in.

## Requirements

- Windows 10 or 11, or Linux with the game running under Wine / Proton
- Python 3.9 or newer with Tkinter when running from source (not needed for the built executable)
- the game in **windowed or borderless** mode

`numpy` is optional. It speeds up the memory searches of the diagnostic log.

## Start

1. Put `f5_overlay.py` in a folder you can write to. It needs no other files.
2. Run `python f5_overlay.py`, or double-click it. `f5_overlay.ini` is created next to it on the first run.
3. A console window opens with the menu. The overlay appears when you are in a quest.
4. To quit, press **Ctrl+C**, type `q` and press Enter, or close the console window.

On Windows the program asks for Administrator rights by itself, because the game may run elevated (`run_as_admin = false` turns this off).

Command-line options: `--console` (print the data, no overlay), `--once`, `--count N`, `--demo` (fake monsters), `--style lvdew|alexander`, `--config PATH` (another monster table), `--log [PATH]`, `--debug`, `--no-launch`, `--no-admin`.

## Building the executable

Run `build_exe.bat` on Windows, in the folder with `f5_overlay.py`. It prepares its own Python 3.13 in a temporary environment and builds a single file, `dist_exe\f5overlay.exe`.

Copy the exe wherever you like. It creates `f5_overlay.ini` next to itself. Your source folder's ini is not copied, because it can hold your login.

Antivirus programs often flag PyInstaller programs that read another process's memory. Build it yourself from the source.

## Linux (Wine / Proton)

The overlay reads the game through Windows calls, so it runs inside the game's Wine prefix.

1. Build the exe on Windows with `build_exe.bat`.
2. Copy `f5overlay.exe` and `run_overlay_linux.sh` into one folder on a normal local disk on Linux, with your `f5_overlay.ini` if you want your settings.
3. `chmod +x run_overlay_linux.sh`
4. Start the game, then run:
   - Steam / Proton: `./run_overlay_linux.sh <appid> [Proton folder]`
   - plain Wine, Lutris, Bottles: `./run_overlay_linux.sh /path/to/prefix`

This has **not been tested** under Wine or Proton yet. If Proton gives no keyboard input to the menu, change settings in `f5_overlay.ini`.

## What the overlay shows

**Status lines.** `Para 100/200 (50%) 8s` is the build-up, the threshold, the percentage and the time left of a running effect. The layout of the lines is set with `ls`. In most cases only the area host sees build-ups, because the game keeps them on the host's side.

**Rage.** `Rage 120/300 (40%)` while the monster is calm, `Enrage 45s` while it is enraged.

**Trips and falls.** `Trip 7s` is the time left, rounded up. The lengths come from the animations and from measured hunts, and the overlay keeps the longest length it has seen for each fall (until you close it, or in `f5_trip_lengths.json` with `data_files` on). Not every fall is known. Some air knockdowns depend on height and have no fixed length. A fall that is not known at all counts up (`Trip +3s`).

**Parts.** `Head 200 (1/2)` is part health and staggers done / needed for the break. `(x3)` is a stagger count on a part that does not break. Light blue parts can be broken or cut off. A broken part shows `BROKEN` and a cut-off tail `CUT`, or with `bk` on keeps its health and count (`Head 150 (x3)`). Parts that the source data does not name are hidden until they are staggered.

**Hit-zone table** (`ht`). Part, hit zone, part health and the damage values, in its own window. Orange means a value changed since the start of the quest (for example on enrage), red means the part is broken. With several monsters the tables are placed side by side when they do not fit in one column.

**Several large monsters** (`mv`). `all` shows everything for each. `one` keeps name, HP and bar for all of them, and shows statuses, parts and the hit-zone table for one, marked `> Name 1/3`. The cycle key (`mk`, default `F8`) switches while the game window is in front. Dead monsters are skipped.

**Quest timer and return countdown.** Both come from the game. The overlay is hidden in town (`j`).

## The console menu

Type a key and press Enter. Numbers, colours and texts are the key followed by the value: `f 12`, `tc gold`, `mk F9`. `>` and `<` change page, a page number jumps to it, `0` lists every option at once, `s` saves, `q` quits. A `-` means the option does not exist in the selected style.

### Page 1 - Display

| Key | Option |
|---|---|
| `o` | overlay on / off |
| `m` | small monsters |
| `z` | monster size % |
| `c` | crown (Small / Silver / Gold) |
| `p` | HP percentage |
| `h` | max HP |
| `k` | capture range highlight |
| `d` | hide dead small monsters |
| `t` | style |
| `v` | preview with fake monsters (to place the overlay) |
| `mv` | several large monsters: statuses / tables of all, or one at a time |
| `mk` | cycle key for 'one at a time', e.g. F8, Ctrl+Tab |

### Page 2 - Look and position

| Key | Option |
|---|---|
| `f` | text size (lvdew points / alexander pixels) |
| `w` | position preset (custom = use x and y) |
| `x` | custom position X in % of the game window (100 = right) |
| `y` | custom position Y in % (0 = top) |
| `r` | lvdew: HP bar |
| `l` | lvdew: bar position |
| `n` | lvdew: HP numbers |
| `e` | lvdew: bar mode (simple / capture) |
| `b` | lvdew: bar width in pixels |
| `g` | lvdew: bar height in pixels |

### Page 3 - Colours (name or #rrggbb) and opacity 0-100

| Key | Option |
|---|---|
| `tc` | text colour |
| `tcc` | text colour in the capture range |
| `bg` | box colour (alexander: boxes, lvdew: optional box) |
| `bgc` | alexander: box colour in the capture range |
| `bc` | lvdew: HP bar colour |
| `bcc` | lvdew: HP bar colour in the capture range |
| `bb` | lvdew: empty part of the HP bar |
| `sc` | lvdew: text shadow colour |
| `fc` | lvdew: frame colour |
| `op` | whole overlay (the only way to fade the text) |
| `bgo` | boxes (lvdew: optional box, 0 = none) |
| `bgco` | alexander: boxes in the capture range |
| `bo` | lvdew: filled part of the HP bar |
| `bbo` | lvdew: empty part of the HP bar |
| `fo` | lvdew: frame |

### Page 4 - Status build-ups and how they look

| Key | Option |
|---|---|
| `st` | show status build-ups: off / active (only above 0) / all |
| `sp` | poison |
| `sa` | paralysis |
| `ss` | sleep |
| `sk` | Stun |
| `sq` | tranquilizer |
| `rb` | rage build-up while the monster is calm (Rage 120/300) |
| `sv` | in mode all: also show statuses the monster does not have, as '-' |
| `sm` | attack / defense multiplier |
| `se` | effective HP (HP / defense multiplier) |
| `sl` | build-up % (Para 100/200 (50%)) |
| `sj` | hide the % at: none / zero (0%) / full (100%) / both |
| `sd` | status names (off = icons and numbers only) |
| `si` | status icons: off / always / active (only while running) |
| `so` | black outline of the status icons |
| `ls` | status lines, e.g. poison,para\|stun,enrage,trip\|parts |
| `cq` | capture state only for monsters that can be tranquilized |
| `cu` | no capture state for monsters that cannot be trapped (elder dragons, list in ini) |

### Page 5 - Timers: statuses, traps, trips, quest

| Key | Option |
|---|---|
| `sz` | active state timers (sleep / para): master switch |
| `sw` | sleep timer (time since it fell asleep) |
| `sy` | paralysis timer (time since it was paralysed) |
| `sg` | Stun timer |
| `sn` | enrage timer |
| `sf` | flash timer |
| `sx` | pitfall timer |
| `su` | shock trap timer |
| `sr` | trip timer (monster tripped or fallen: seconds left) |
| `tm` | quest timer |
| `td` | quest timer counts up (elapsed) / down (time left) |
| `cm` | return countdown after the quest |
| `tw` | show the timer even when no monster is present (quests only) |

### Page 6 - Parts and hit-zone table

| Key | Option |
|---|---|
| `sb` | break-part health with part names |
| `df` | write data files (atlas log, chains, trip lengths, part names) |
| `bk` | broken parts keep health + stagger count instead of BROKEN |
| `ht` | hit-zone table of the large monsters (own window; orange = values changed, red = part broken) |
| `hx` | table window position X in % of the game window (100 = right) |
| `hy` | table window position Y in % of the game window |
| `hf` | table text size in points |
| `hq` | table window opacity in % (20-100) |

### Page 7 - Starting the game

| Key | Option |
|---|---|
| `gs` | start the game with this program (if not running) |
| `ge` | game path (full path of mhf.exe) |
| `gu` | login name |
| `gp` | password (kept as plain text in the ini) |
| `gf` | launcher field number for the name (0 = automatic, see log) |
| `gm` | login: fill = fill the fields, autolc = /AUTOLC |
| `go` | start the game now (if it is not running) |
| `xg` | FORCE STOP the game (mhf.exe) now, also when it is frozen; the overlay keeps running |
| `ws` | start this overlay program when Windows starts (current user) |

### Page 8 - Window, system and logs

| Key | Option |
|---|---|
| `j` | hide the overlay outside quests (town) |
| `a` | only while the game window is focused |
| `ot` | overlay stacking: game = only above the game window / always = on top of all |
| `sh` | hide while taking screenshots |
| `ic` | crown / capture / dead icons (lvdew style) |
| `is` | icon size in pixels (0 = automatic) |
| `u` | read / redraw interval in ms (lower = faster) |
| `cl` | clear this console after every command |
| `bn` | text art title above the menu |
| `ms` | status messages in the console (waiting for mhf.exe, game running, ok ...) |
| `ad` | ask for Administrator when started (next start) |
| `la` | ALL logs on / off at once (normal log + trace file + hit-zone research dump) |
| `i` | normal log file (f5_overlay.log): small, enough for most problems |
| `tr` | trace file with EVERY monster field change (f5_overlay_trace.log, big: ~10 MB per hunt) |
| `df` | read the extra monster fields the trace file needs (only used while the trace is on) |
| `lv` | log detail: info / debug (debug also logs every change of the monster list) |
| `hz` | hit-zone research dump at quest start (f5_hitzone_dump.json, one time, scans the game memory ~40 s) |

## f5_overlay.ini

Created on the first run. Change it with the menu or by editing it. Invalid values fall back to the default. An ini of a much older version is renamed to `f5_overlay.ini.old`.

**The password, if you save one, is plain text.** Do not share or upload your ini.

### [General]

| Key | Default | Description |
|---|---|---|
| `style` | `lvdew` |  |
| `update_time` | `0.03` | seconds between memory reads and redraws. 0.03 = about 30 times a second. Lower = faster, 0.01 is the limit |
| `show_small_monsters` | `false` | also list small monsters (Velociprey, Hermitaur ...) below the large ones |
| `hide_dead_small_monsters` | `true` | hide small monsters at 0 HP |
| `show_size` | `true` | show the quest size of large monsters |
| `show_crown` | `true` | write Small / Silver / Gold next to the name when the size is inside the crown range |
| `show_hp_percentage` | `true` | show HP as a percentage |
| `show_initial_hp` | `true` | show the maximum HP next to the current HP |
| `highlight_capturable` | `true` | yellow text / bar (lvdew) or capture colours (alexander) while HP is inside the capture range |
| `show_icons` | `true` | lvdew style: small / silver / gold crown icon at the end of the name line; capture icon and skull (bones) icon at the end of the HP line. Off = crown written as text, no capture / dead icons |
| `show_timer` | `true` | show the quest time above the monsters (read from the game, 30 frames = 1 second) |
| `show_return_timer` | `true` | after a quest: show the return countdown (60 seconds, or shorter in some quests) instead of the quest time |
| `timer_without_monsters_v43` | `true` | show the quest timer on its own, even when no (large) monster is present (only while a quest is running) |
| `capture_skip_untrappable` | `true` | never show the capture state for monsters that cannot be trapped / captured (elder dragons, list below) |
| `untrappable_ids` | `2,7,50,55,58,72,93,149` | monster numbers that cannot be trapped or captured (Fatalis, Lao-Shan Lung, Ashen Lao-Shan Lung, Shen Gaoren, Yama Tsukami, Raviente, Berserk Raviente); edit freely |
| `diag_fields` | `true` | write the monster fields that change during a hunt into the log (needed to find the flash / trap / enrage fields; switch off when everything works, it makes the log bigger) |
| `capture_needs_tranq` | `true` | show the capture state only for monsters that can be tranquilized (the game gives them a tranquilizer threshold above 0; monsters that cannot be captured have 0) |
| `stack_mode` | `game` | game = the overlay sits just above the game window and goes behind other programs when you switch away; always = it stays on top of every window |
| `timer_direction` | `up` | up = time since the quest started, like !timer (0:55 / 50:00); down = time left (49:05 / 50:00) |
| `low_hp_percent` | `0` | also highlight large monsters that have no capture range once HP is below this percent (0 = never) |
| `only_in_quest` | `true` | hide the overlay outside quests (in town the game keeps odd entries). It needs at least one known large monster; unknown ids are ignored. Switch off if the overlay stays hidden in a real quest |
| `only_when_focused` | `false` | show the overlay only while the game window is the active window (it is always hidden while this console / terminal is active) |
| `hide_on_screenshot` | `false` | hide the overlay for a moment when a screenshot key is pressed (off by default) |
| `screenshot_hide_seconds` | `2` | how long it stays hidden after a screenshot key |
| `screenshot_keys` | `PrintScreen, Alt+PrintScreen, Win+Shift+S` | screenshot keys, comma separated. Modifiers: Ctrl, Alt, Shift, Win. Keys: PrintScreen, F1-F24, A-Z, 0-9 ... |
| `run_as_admin` | `true` | when started without Administrator rights, ask Windows for them (one UAC prompt) and restart. Needed when the game runs as Administrator |
| `clear_screen` | `true` | clear this console window after every menu command so you never have to scroll |
| `menu_mode` | `pages` | console menu: pages (grouped pages) or all (every option in one list; key 0 switches) |
| `banner` | `true` | text art title above the menu |
| `show_messages` | `true` | show the game status messages in the console ([waiting for mhf.exe], [game running, no quest], [ok] and the status line of the menu) |

### [Layout]

| Key | Default | Description |
|---|---|---|
| `large_view` | `all` | several large monsters: all = statuses, parts and hit-zone tables of all of them; one = of one at a time, switched with the cycle key (name, HP and bar stay visible for every monster) |
| `cycle_key` | `F8` | key that shows the next monster when large_view = one, for example F8, Ctrl+Tab, Alt+N |
| `preset` | `custom` | custom = use x and y below. left-center = Lvdew's original place (left side, centered on height). Others: top-left, top-right, bottom-left, bottom-right, right-center |
| `x` | `1` |  |
| `y` | `50` |  |
| `fix_x` | `0` | extra pixels added to the position (fine tuning) |
| `fix_y` | `0` |  |

### [Lvdew]

| Key | Default | Description |
|---|---|---|
| `text_size` | `9` | text size in points |
| `font_family` | `Segoe UI` | font name (must be installed) |
| `font_weight` | `bold` |  |
| `numbers` | `below` | HP numbers: below = own line under the name, inline = same line as the name, off = hidden |
| `show_bar` | `true` | draw the HP bar |
| `bar_mode` | `simple` | simple = whole bar turns yellow in the capture range; capture = bar stays green and the capture range part of it is painted yellow |
| `icon_size` | `0` | icon size in pixels. 0 = automatic (same as the text height). Built in sizes: 12 16 20 24 32 48, the nearest is used |
| `bar_width` | `180` | bar length in pixels |
| `bar_height` | `8` | bar thickness in pixels |
| `bar_position` | `below` | where the bar sits relative to the text of each monster |
| `max_rows` | `5` | show at most this many monsters |
| `row_gap` | `8` | pixels between two monsters |
| `shadow` | `true` | black shadow behind the text (easier to read) |
| `frame` | `false` | dark rectangle behind everything |
| `frame_color` | `#000000` |  |
| `frame_opacity` | `100` | opacity settings (0-100): 0 = not drawn, 100 = solid. Values in between are drawn as a fine dither (Windows cannot blend a single item), so they can look grainy; text itself cannot be made see-through separately, use the overall opacity for that |
| `box_color` | `#000000` | optional box behind each monster (off by default) |
| `box_opacity` | `0` |  |
| `shadow_color` | `#000000` | colour of the text shadow |
| `bar_opacity` | `100` | opacity of the filled part of the bar |
| `bar_back_opacity` | `100` | opacity of the empty part of the bar |
| `text_color` | `#FFFFFF` | colours: names (white, yellow ...) or #rrggbb |
| `text_capture_color` | `#F0F000` | text colour in the capture range |
| `bar_color` | `#10D010` |  |
| `bar_capture_color` | `#F0F000` |  |
| `bar_back_color` | `#303030` | empty part of the bar |
| `opacity` | `100` | opacity of the whole overlay, 0-100 |

### [Alexander]

| Key | Default | Description |
|---|---|---|
| `font_size` | `18` | text size in pixels |
| `font_family` | `Consolas, monaco, monospace` |  |
| `font_weight` | `bold` |  |
| `align` | `true` | give every box the same width |
| `orientation` | `center` | text alignment |
| `text_color` | `aquamarine` | colours: names or #rrggbb |
| `background_color` | `#2f4f4f` |  |
| `capture_text_color` | `yellow` |  |
| `capture_background_color` | `#1e6b1e` |  |
| `background_opacity` | `100` | opacity of the boxes: 0 = no boxes, 100 = solid, in between = dither (see Lvdew section) |
| `capture_background_opacity` | `100` |  |
| `window_opacity` | `85` | opacity of the whole overlay, 0-100 (Windows cannot fade only the box backgrounds) |

### [Status]

| Key | Default | Description |
|---|---|---|
| `mode` | `active` | off = nothing, active = only statuses that have started to build up (value above 0), all = every status always |
| `show_invalid` | `false` | in mode 'all': also list the statuses the monster has no threshold for, as '-' (for example 'Para -') |
| `poison` | `true` | show poison |
| `para` | `true` | show paralysis |
| `sleep` | `true` | show sleep |
| `stun` | `true` | show Stun |
| `tranq` | `true` | show tranquilizer |
| `active_timers` | `true` | show how long a monster has been asleep / paralysed (counted from the moment the game sets the state) |
| `sleep_timer` | `true` | show the time since the monster fell asleep |
| `para_timer` | `true` | show the time since the monster was paralysed |
| `enrage_timer` | `true` | show how long a monster has been enraged (detected from its attack multiplier going up), as 'Enrage 12s' |
| `flash_timer` | `true` | show the flash (flash bomb) time left as 'Flash 9s' (experimental: found from one observation of the monster data, the counter at +0xB46 with flag 0x800 at +0xA6A) |
| `pitfall_timer` | `true` | show the pitfall hold time left as 'Pitfall 14s' (counter at +0xC32, its start value is the real hold length) |
| `shock_timer` | `true` | show the shock trap hold time left as 'Shock 6s' (counter at +0x8, 240 frames = 8 s on the Rathian) |
| `rage_meter` | `true` | while a monster is calm, show its rage build-up and threshold: 'Rage 120/300' |
| `parts` | `false` | list the breakable parts by name with their part health and staggers done / needed for the break: 'Head 200 (1/2)' |
| `broken_part_health` | `false` | broken / cut parts keep showing their health and the total stagger count ('Head 150 (x3)') instead of 'BROKEN' |
| `names` | `true` | show the status names (Poison, Para, Enrage ...). Off = only the icon and the numbers; a name is only hidden on lines that have an icon, so with icons off the names stay |
| `icon_outline` | `true` | keep the black outline of the status icons. Off = the near-black pixels around the icons are made transparent |
| `layout` | `poison,para,sleep,tranq\|stun,enrage,trip,flash,shock,pitfall\|parts` | lvdew style: which statuses go on which line. Lines are separated by \|, statuses by commas, in display order. Names: poison para sleep stun tranq enrage trip flash shock pitfall parts. A status that is not listed goes on the first line. Empty = everything on one line |
| `percent` | `true` | show the build-up percentage of poison / para / sleep / Stun / tranq: 'Para 100/200 (50%) 8s' (never for enrage, traps, flash or trip) |
| `percent_hide` | `none` | hide the percentage when the build-up is at 0% (zero), at 100% (full), at both (both) or never (none) |
| `icons` | `always` | status icons (lvdew style): off = none, always = an icon in front of every status line, active = the icon only while that status / trap / enrage timer is running |
| `trip_timer` | `true` | show the 'Trip' timer: the monster stumbles / is held for about 16.5 s (the counter at +0x8 counts up 0..120 twice) |
| `stun_timer` | `true` | show the Stun time left as 'Stun 8/125 7s' (counter at +0x8, 300 frames = 10 s) |
| `trap_color` | `#7fd4ff` |  |
| `pitfall_color` | `#70c888` |  |
| `shock_color` | `#b890c0` |  |
| `sleep_seconds` | `0` | length of a sleep in seconds used for the countdown (0 = measure it: the overlay learns it and counts up until then) |
| `para_seconds` | `0` | length of a paralysis in seconds for the countdown (0 = measure and learn) |
| `enrage_seconds` | `0` | length of an enrage in seconds for the countdown (0 = measure and learn) |
| `status_time_overrides` | (empty) | per monster lengths, 'number:sleep:para' separated by commas, e.g. 27:40:25,11:30:30 |
| `multipliers` | `false` | show the monster's attack and defense multiplier (rage / enrage, hardened states) |
| `effective_hp` | `false` | show HP divided by the defense multiplier (effective HP) next to the HP numbers |
| `poison_color` | `#c084fc` | colours: names or #rrggbb |
| `para_color` | `#ffb347` |  |
| `sleep_color` | `#6cb8ff` |  |
| `stun_color` | `#ffe066` |  |
| `tranq_color` | `#66e08a` |  |
| `enrage_color` | `#ff6a4d` |  |
| `flash_color` | `#fff3a0` |  |

### [Launch]

| Key | Default | Description |
|---|---|---|
| `close_script_errors` | `true` | close the launcher's "Script Error" pop-up windows by itself |
| `autostart` | `false` | start the game when this program starts |
| `game_exe` | (empty) | full path of the game, for example D:\Extra\f5\mhf.exe |
| `username` | (empty) | login name, typed into the launcher field for you |
| `password` | (empty) | password, typed into the launcher field for you |
| `user_field` | `0` | which edit control of the launcher gets the login name. 0 = automatic (the field right above the password). The log lists the launcher's controls with numbers: put the right number here if the name lands in the wrong place |
| `login_mode` | `fill` | fill = like Lvdew: fill in the launcher's fields and you press Login yourself. autolc = start the game with /AUTOLC username password (some launchers then pick server 2 instead of 1) |

### [Hitzones]

| Key | Default | Description |
|---|---|---|
| `table` | `false` | show the hit-zone table of the large monsters (own small window) |
| `x` | `99` | position of the table window in percent of the game window (100 = right) |
| `y` | `50` |  |
| `text_size` | `10` | text size of the table |
| `opacity` | `85` | opacity of the table window in percent |

### [Debug]

| Key | Default | Description |
|---|---|---|
| `log` | `false` | write the log file |
| `log_file` | `f5_overlay.log` | relative paths are next to f5_overlay.py |
| `trace_log` | `false` | with the log on, also write the trace file (f5_overlay_trace.log): the normal log plus EVERY change of every monster field, status build-ups and hits, and the search for the return counter. Big, but it is what is needed to find new timers |
| `hitzone_dump` | `false` | ONE-TIME research: when a quest starts, search the monsters' loaded data for the hit-zone tables (header with pointers at +0xD4..+0x11C, 0x28-byte entries ended by 0xFFFF, found by the relocation code of mhfo.dll) and write them to f5_hitzone_dump.json next to the ini (a few hundred KB). Send me that file to build the hit-zone display |
| `trace_file` | `f5_overlay_trace.log` | name of the trace file |
| `log_level` | `info` | debug also logs every change of the monster list |

## Other files

The overlay writes these next to the ini:

| File | Content |
|---|---|
| `f5_trip_lengths.json` | learned fall lengths (only with `data_files` on) |
| `f5_part_names.json` | part names of the hit-zone table; edit a name to rename it (created only with `data_files` on) |
| `f5_chains.json` | pointer paths found while running |
| `f5_overlay.log` | written when logging is on (`i`) |
| `f5_atlas.log`, `f5_chains.json` | written only with `data_files` on (`df`) |

To report a problem, turn the log on with `i`, reproduce it and send `f5_overlay.log`. Check the log before sharing it: it contains your folder paths and the name typed into the launcher.

## Crowns

Thresholds come from SirFist's MHF monster size table. The size read from the game is compared with them:

- **Small**: size at or below the Small value
- **Silver**: size at or above the Silver value
- **Gold**: size at or above the Gold value

100 is normal size. Monsters without thresholds in the table get no crown; some F5 monsters may differ from the MHF table, so use `[Crowns]` to correct them. Baruragaru's Silver value is listed as 1.00 in the source and is ignored, since it would trigger at normal size.

## Colours and transparency

Both styles accept colours for text, capture text, boxes, bars, shadow and frame.

Windows and Tkinter allow only some transparency:

- The **whole overlay** can be faded evenly, text included (`op`).
- Boxes, bars and frames cannot be blended smoothly with the game. Their opacity is drawn as a fine dither between 0 and 100, which can look grainy; 100 is solid and 0 is not drawn.
- Text cannot be made see-through on its own.
- Icons keep their own soft edges and follow the whole-overlay opacity.

## Limits and troubleshooting

- Built for the F5 client and its memory layout. Other versions use different addresses.
- Windowed or borderless only, not exclusive fullscreen.
- If the overlay stays hidden in a real quest, turn `j` off and send the log.
- The overlay polls from outside the game, so a value can be a fraction of a second late.

## Contributors

- **Will** - project owner. Ran the timer search hunt and the `!timer` comparison that located the quest timer. Set the goals and requirements, supplied the F5 client and server setup, the icons, the reference tools and the tuned default settings, and tested every version on the real game (reports and logs that drove most fixes).
- **Labin222** - tested the overlay, gave suggestions, helped with the tranq bomb icon.
- **Claude (Anthropic)** - wrote the code and documentation together with Will: the memory reader, both overlay styles, the console menu, icons, auto-start and login, and the exe build.


## Credits & Acknowledgements

This project was made possible in part by the work, research and ideas of other Monster Hunter community developers. Special thanks to:

- **[Relial - MHFZ Monster Viewer](https://github.com/Relial/mhfz-monster-viewer)** (status build-ups, multipliers and effective HP are ported from it)
  Reference and inspiration for reading live monster information from Monster Hunter Frontier, especially hitzone values (HZVs) and monster identification during hunts.

- **[Alexander Lancellott - GitHub](https://github.com/Alexander-Lancellott)**
  Inspiration for the overlay's visual presentation, especially the stacked-box style of the Alexander layout. His Monster Hunter HP overlays were a useful reference.

- **Lvdew - Lvdew's MHF HP Display (Lvdew.exe, Revive2)**
  Reference for the original Monster Hunter Frontier HP overlay: its HP display, monster table, capture-range highlighting, launcher login filling and `Config.txt` format. Its `ReadMe!!.txt` documents the Revive2 version for the Season 8.0 client.

- **[SirFist - MHF Monster Sizes](https://gist.github.com/SirFist/f4f6640467d9166d3e4f132aea5d3cbc)**
  Source of the monster size data: base sizes and the Small, Silver and Gold crown thresholds.

- **MHFZ Ferias English Project**
  Source of the built-in part names, hit-zone names and stagger counts.

### A note on attribution

These projects are credited for their contributions, references and inspiration. This overlay was adapted and developed for Monster Hunter Frontier Forward.5, with its own memory-reading implementation, size detection, crown display, configuration system and other features. All credit for the original work belongs to its respective authors. The icon artwork belongs to its respective owners.

