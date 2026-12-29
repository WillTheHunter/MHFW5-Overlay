#!/bin/bash
# Starts f5overlay.exe INSIDE the Wine prefix of your game, so it can read the game's memory.
#   ./run_overlay_linux.sh <steam appid of the game's prefix> [path to a Proton folder]      (Steam / Proton)
#   ./run_overlay_linux.sh /path/to/the/wine/prefix                                          (plain Wine, Lutris, Bottles)
# Use the same prefix (and the same Proton) as the game and the Mod Manager. The game must be windowed or borderless.
APPID="$1"; PROTON_DIR="$2"
[ -z "$APPID" ] && { sed -n '2,5p' "$0"; exit 1; }
DIR="$(cd "$(dirname "$0")" && pwd)"
[ -f "$DIR/f5overlay.exe" ] || { echo "f5overlay.exe is not in $DIR (copy dist_exe/f5overlay.exe made by build_exe.bat next to this script)"; exit 1; }
if [ -d "$APPID" ]; then
  command -v wine >/dev/null || { echo "wine not found in PATH"; exit 1; }
  export WINEPREFIX="$(cd "$APPID" && pwd)"; echo "Wine prefix: $WINEPREFIX"
  cd "$DIR" && exec wine "$DIR/f5overlay.exe"
fi
for S in "$HOME/.steam/steam" "$HOME/.local/share/Steam" "$HOME/.var/app/com.valvesoftware.Steam/.local/share/Steam"; do [ -d "$S/steamapps" ] && STEAM="$S" && break; done
[ -z "$STEAM" ] && { echo "Steam folder not found"; exit 1; }
PFX="$STEAM/steamapps/compatdata/$APPID"; [ -d "$PFX/pfx" ] || { echo "No prefix at $PFX (wrong appid, or start the game once from Steam first)"; exit 1; }
if [ -z "$PROTON_DIR" ]; then
  PROTON_DIR="$(ls -d "$STEAM"/compatibilitytools.d/*/ "$STEAM"/steamapps/common/Proton*/ 2>/dev/null | sort -V | tail -n1)"; PROTON_DIR="${PROTON_DIR%/}"
fi
[ -x "$PROTON_DIR/proton" ] || { echo "Proton not found ($PROTON_DIR). Pass the folder as 2nd argument."; exit 1; }
echo "Steam: $STEAM"; echo "Prefix: $PFX"; echo "Proton: $PROTON_DIR"
[ -f "$PFX/version" ] && echo "This prefix was created by Proton: $(cat "$PFX/version")  (use the same Proton as the 2nd argument if it differs from the line above)"
export STEAM_COMPAT_DATA_PATH="$PFX" STEAM_COMPAT_CLIENT_INSTALL_PATH="$STEAM"
export LC_ALL="${MHF_LOCALE:-ja_JP.UTF-8}" LANG="${MHF_LOCALE:-ja_JP.UTF-8}"
cd "$DIR" && exec "$PROTON_DIR/proton" run "$DIR/f5overlay.exe"
