# 01 — Getting started (Step 1)

Goal: a bootable GNOME image — Dakota out of the box — built mostly
from cache, in under an hour.

1. **Use this template** on GitHub; leave every setting except the name
   alone. Enable workflows (Actions tab) — template copies start with
   Actions off.
2. **Set your identity.** Edit `image.env` (`IMAGE_NAME`,
   `IMAGE_REGISTRY`). Both the Justfile and CI read it.
3. **Clone and build.**
   ```bash
   git clone <your repo> && cd <your repo>
   just build
   ```
   `just build` runs BuildStream in the pinned `bst2` container — the
   same one CI uses (gnome-build-meta's on-ramp; nothing to install
   beyond podman + just).
4. **What just happened:** BuildStream resolved `oci/image.bst`,
   downloaded every base artifact whose key matches Dakota's cache
   (`cache.projectbluefin.io`) or GNOME's, and built the rest. Your
   elements are never in anyone's cache — they build, once, and CI
   shares them between chunk runners on GHCR after that.
5. **Try it:** `just iso` builds a live ISO from the published image;
   boot it in a VM. The installer on it is yours already — see
   doc 07. Or continue to doc 02 and pick a desktop first.

Costs, honestly: cold-cache full-desktop builds are hours and ~60 GB.
For the smallest possible first step, `DESKTOP=none just build` builds
the bare base system with no desktop at all.
