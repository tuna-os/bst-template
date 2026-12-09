# Moscow — the Niri desktop. Selected with: -o desktop moscow
#
# Named for Ivan Molodetskikh (YaLTeR), Niri's creator (Moscow State
# University), in the tuna-os city naming scheme (Ohio, Tromsø,
# Brussels, Athens). The elements are a hard fork of
# zirconium-dev/zirconium-hawaii's BuildStream niri set (MIT — see
# LICENSE in this folder and docs/02-choose-a-desktop.md).
#
# This stack is the compositor plus its rotation helper. A full
# session also wants a greeter, bar/launcher and portal pieces —
# zirconium-hawaii's elements/desktop/ is the reference set to port
# next; the template ships the compositor core first.
# Provenance and upstream tracking: see UPSTREAM.md in this folder.
kind: stack
description: Moscow — Niri scrolling compositor desktop

depends:
- desktops/moscow/niri.bst
- desktops/moscow/iio-niri.bst
