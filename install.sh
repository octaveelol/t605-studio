#!/bin/sh
set -eu
cd "$(dirname "$0")"
prefix="$HOME/.local"
apps="${XDG_DATA_HOME:-$HOME/.local/share}/applications"
python3 -c 'import tkinter' || { echo "Install Python 3 with Tk first." >&2; exit 1; }
command -v gdbus >/dev/null || { echo "Install the GLib gdbus utility first." >&2; exit 1; }
install -Dm755 usr/bin/t605-studio "$prefix/bin/t605-studio"
install -Dm644 usr/share/t605-studio/fr.json "$prefix/share/t605-studio/fr.json"
install -Dm644 LICENSE "$prefix/share/doc/t605-studio/LICENSE"
install -Dm644 usr/share/metainfo/io.github.octaveelol.T605Studio.metainfo.xml "$prefix/share/metainfo/io.github.octaveelol.T605Studio.metainfo.xml"
install -Dm644 usr/share/icons/hicolor/scalable/apps/io.github.octaveelol.T605Studio.svg "$prefix/share/icons/hicolor/scalable/apps/io.github.octaveelol.T605Studio.svg"
python3 - "$prefix/bin/t605-studio" "$apps" <<'PY'
from pathlib import Path
import sys
exe, target = sys.argv[1:]
# Escape the quoted Exec argument, then escape backslashes for the desktop file.
for ch in ('\\', '"', '`', '$'):
    exe = exe.replace(ch, '\\' + ch)
exe = exe.replace('\\', '\\\\').replace('%', '%%')
folder = Path(target)
folder.mkdir(parents=True, exist_ok=True)
desktop = Path('usr/share/applications/io.github.octaveelol.T605Studio.desktop').read_text()
(folder/'io.github.octaveelol.T605Studio.desktop').write_text(desktop.replace('Exec=t605-studio', 'Exec="' + exe + '"'))
PY
echo "Installed. Open Studio T605 from your applications menu."
