# Five or More (GTK 4)

**WARNING: Do not publish!**

> This is a 100% (Claude Code) port of GNOME Four-in-a-row. Not intended to be published on any software store. 

![Screenshot](https://raw.githubusercontent.com/sabriunal/claude-four-in-a-row/0779913b8daafc3e05fbdc5fd71bfd7d7fa12779/data/screenshot.png)

---

An unofficial GTK 4 and libadwaita port of GNOME Five or More, a game
where you align five or more objects of the same color to make them
disappear.

Application ID: `io.github.sabriunal.claude-five-or-more`

This port is not affiliated with the GNOME project and is maintained
separately from the upstream repository.

## Building

With Flatpak:

    flatpak run org.flatpak.Builder --user --install --force-clean build-dir io.github.sabriunal.claude-five-or-more.yaml
    flatpak run io.github.sabriunal.claude-five-or-more

With Meson (requires GTK ≥ 4.18, libadwaita ≥ 1.8, librsvg, libgee and Vala;
libgnome-games-support is bundled as a subproject):

    meson setup _build
    meson compile -C _build
    meson test -C _build

## Credits

Based on GNOME Five or More by Robert Szokovacs, Szabolcs Bán, Callum
McKenzie, Michael Catanzaro, Robert Roth and many contributors and
translators. Licensed under the GNU General Public License, version 2 or
later.
