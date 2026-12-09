# 02 — Choose a desktop (Step 2)

One option controls the desktop: `desktop` in `project.conf`.

| Value | Desktop | Comes from |
|---|---|---|
| `gnome` (default) | GNOME — Dakota out of the box | gnome-build-meta |
| `none` | base system only | this template |
| `kde` | KDE Plasma | tuna-os/tromso |
| `xfce` | XFCE (Wayland) | tuna-os/brussels |
| `tuna-desktop` | Tuna Desktop | tuna-os/ohio |
| `pantheon` | Pantheon | tuna-os/athens |
| `moscow` | Moscow — Niri (scrolling compositor) | hard fork of zirconium-dev/zirconium-hawaii (MIT) |

Moscow is named for Ivan Molodetskikh (YaLTeR), Niri's creator
(Moscow State University) — the tuna-os city scheme. Its elements are
forked from Zirconium Hawaii, a BuildStream Niri distribution; see
`elements/desktops/moscow/` (LICENSE, per-file provenance headers, and
`UPSTREAM.md` for how the fork tracks upstream).

Per build:

```bash
DESKTOP=kde just build
# equivalently: bst build -o desktop kde oci/image.bst
```

Permanently: change `default:` under the `desktop` option in
`project.conf`, and set `DESKTOP` in `image.env` so CI matches.

How it works: `elements/oci/image.bst` depends on
`elements/desktops/<name>/stack.bst` only when the option selects it.
Each folder is self-contained — read its `stack.bst` to see exactly
what a desktop pulls in, and `elements/desktops/README.md` for where
each set came from.

Want several desktops published? Run CI once per value (a matrix over
the option) — Bazzite-style variants from one tree; see doc 05.
