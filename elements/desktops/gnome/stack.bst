# GNOME — stock gnome-build-meta core (shell + apps) via the junction.
# Selected with: -o desktop gnome
#
# Targets verified against the pinned GBM ref (51.1-69, 2026-12-09):
# these are the same core meta elements tuna-os/ohio's junction
# overrides reference. (GBM has no gnomeos/gnomeos.bst at this ref;
# gnomeos/deps-all.bst is the GNOME OS image-layers stack, not the
# desktop set.)
kind: stack
description: GNOME desktop
depends:
- gnome-build-meta.bst:core/meta-gnome-core-shell.bst
- gnome-build-meta.bst:core/meta-gnome-core-apps.bst
