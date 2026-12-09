# TunaOS BuildStream Template

Build your own Linux image with BuildStream, using the same tooling as
the tuna-os desktops (Ohio, Tromsø, Brussels, Athens) — the shared
**bst-ci** build pipeline, the **Dakota cache** by default, a choice of
six desktops, a graphical installer, a live ISO, and screenshot e2e
tests in your PRs. End to end: image → installer → ISO.

Questions: [tuna-os discussions](https://github.com/tuna-os) · the
per-desktop repos linked in `elements/desktops/README.md`.

## Step 0: Prerequisites

- A GitHub account.
- `podman` and `just` on your machine (BuildStream itself runs in a
  container; nothing else to install).
- Disk and patience, honestly stated: a first build with the Dakota
  cache warm is mostly downloads; a cold cache build of a full desktop
  is hours and tens of GB. CI does the heavy lifting if you let it.

## Step 1: Use the template and build the base image

1. Click **Use this template** → create your repo.
2. In your new repo: **Actions tab → enable workflows**.
3. Edit `image.env`: set `IMAGE_NAME` and `IMAGE_REGISTRY`.
4. Clone, then:
   ```bash
   just build        # GNOME image — Dakota out of the box
   ```
   The default desktop is GNOME, and the shared base comes from the
   Dakota cache (see `docs/04-caches.md`). Want the bare base system
   instead? `DESKTOP=none just build`.
   → Full walkthrough: **docs/01-getting-started.md**

## Step 2: Turn on a desktop

Set one option — in `project.conf`, or per build:

```bash
DESKTOP=kde just build     # or: xfce, gnome, tuna-desktop, pantheon, moscow
```

→ **docs/02-choose-a-desktop.md**

## Step 3: Make it yours

- Add features as elements under `elements/features/`, one bool option
  each → **docs/03-add-your-own-elements.md**
- Or skip recipes entirely and layer your changes on a published
  tuna-os image → **docs/09-layer-on-a-published-image.md**
- Brand the installer in `installer/branding.json`, build the live ISO
  with `just iso` → **docs/07-installer-and-iso.md**
- Every PR gets e2e screenshot tests of the image it built →
  **docs/06-e2e-screenshots.md**

## Reference

- `docs/04-caches.md` — Dakota by default; your own cache; why keys matter
- `docs/05-ci.md` — how bst-ci builds your image; signing; chunk tuning
- `docs/08-hacking-on-elements.md` — `bst workspace` development workflow
