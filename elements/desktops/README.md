# Desktop stacks

One folder per desktop. Each folder's `stack.bst` is the single element
the image depends on when that desktop is selected in `project.conf`
(`-o desktop <name>`). Provenance of each port:

| Folder | Port of | Status |
|---|---|---|
| kde/ | tuna-os/tromso `elements/kde/` + `kde-linux-system/` | exists today |
| xfce/ | tuna-os/brussels `elements/xfce-linux/` | exists today |
| gnome/ | gnome-build-meta desktop stack (via junction) | exists today |
| tuna-desktop/ | tuna-os/ohio `elements/tuna/` | exists today |
| pantheon/ | tuna-os/athens `elements/desktop/` + `stacks/pantheon.bst` | exists today |
| moscow/ | zirconium-dev/zirconium-hawaii `elements/desktop/niri.bst` + `iio-niri.bst` | hard fork, MIT (see `moscow/LICENSE`, `moscow/UPSTREAM.md`) |

**Moscow** is the Niri desktop, renamed for the tuna-os city scheme
(Ohio, Tromsø, Brussels, Athens): Ivan Molodetskikh (YaLTeR), Niri's
creator, is at Moscow State University. The folder holds the compositor
element and its rotation helper, forked from Zirconium Hawaii — a
BuildStream Niri distribution — with provenance headers in each file.

Longer term (DESIGN.md §9): these folders can shrink to thin stacks
depending across junctions to the source repos, so desktop fixes
propagate the same way bst-ci improvements do.
