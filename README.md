# GuaCursor

GuaCursor is a clean, publishable 64px Linux XCursor theme scaffold. It has no
borrowed artwork: every source PNG is a transparent placeholder intended to be
replaced with original artwork.

## Build

Install xcursorgen (usually supplied by an xcursor or libxcursor development
package), then run:

    chmod +x build.sh
    ./build.sh

The script compiles each source/*.in definition into cursors/ and creates
compatibility aliases as symbolic links.

## Customize

Every canonical cursor has source/<name>.png and source/<name>.in. Replace the
PNG with a 64x64 transparent PNG, then adjust its .in hotspot coordinates:
size hotspot-x hotspot-y image delay.

xcursorgen supports multiple lines for animated cursors; add frames when
replacing wait, progress, or another animated cursor. Cursor aliases are in
source/aliases.tsv. Re-run ./build.sh after changes.

## Install locally

After building, copy this directory to ~/.local/share/icons/GuaCursor or
/usr/share/icons/GuaCursor. Select GuaCursor in the desktop settings. On X11,
XCURSOR_THEME=GuaCursor can test the theme for one session.

## Packaging checklist

- Replace all transparent placeholders with original PNG artwork.
- Build and inspect every cursor at the target scale.
- Verify aliases with GNOME, KDE Plasma, X11, and XWayland applications.
- Ship index.theme, cursor.theme, and the generated cursors directory.

