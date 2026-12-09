# 04 — Caches: Dakota by default

## What you get out of the box

`project.conf` and `buildstream-ci.conf` both list, pull-only:

- Dakota — `https://cache.projectbluefin.io:11001`
- GNOME — `https://gbm.gnome.org:11003`
- (CI config also) freedesktop-sdk — `https://cache.freedesktop-sdk.io:11001`

Both files need the list: project.conf's remotes do not reach junction
elements, so CI keeps its own copy (this is why ohio carries the
duplication — without it, CI rebuilt SDK pieces Dakota had built).

## Why it works — and when it doesn't

BuildStream artifact keys are hashes of the element definition, its
options, and its junction refs. The template pins the same
gnome-build-meta / freedesktop-sdk junctions Dakota builds, so the
whole shared base hits. Change a junction pin or a base option and
those keys change — the build still works, it just builds instead of
downloading. Your own elements are never in Dakota's cache; CI shares
them between its chunk runners as CAS tarballs on GHCR (bst-ci's job).

You cannot push to Dakota's cache. Nobody can, except Bluefin.

## Using your own cache

Run any BuildStream-compatible artifact server (CAS endpoint), then:

1. Replace the URLs in `project.conf` (`artifacts:` and
   `source-caches:`) and in `buildstream-ci.conf`.
2. For pushing, set `push: true` on your server entry in
   `buildstream-ci.conf` and provide its credentials as CI secrets —
   never commit them.
3. Keep the GNOME/freedesktop-sdk entries if you still want their
   public artifacts; caches are tried in order and compose freely.
