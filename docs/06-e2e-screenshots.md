# 06 — E2E screenshot tests in your PRs

## What you get

Open a PR and, once the PR's image is built, the **E2E Tests** workflow
boots that exact image in QEMU, runs the suites, and uploads
**screenshots as artifacts on the PR run** — open the run, scroll to
Artifacts, see your desktop. A red run shows you the frame it died on.

Suites (from projectbluefin/testsuite, the harness tuna-os/ohio and
projectbluefin/dakota delegate to): `smoke`, `developer`, `dx`,
`software`, `vanilla-gnome`, and `installer` — the last runs fisherman
post-boot assertions over SSH (UEFI boot entry present, LUKS kernel
cmdline when the target has LUKS, installer Flatpak excluded from the
installed system).

## What it proves

- The image boots and reaches a graphical session (not a black frame —
  the harness checks for a stable, non-dark frame).
- The desktop renders: shell, dock/panel, defaults — in a picture, not
  a log line.
- An installed system keeps its promises (the installer suite).

## Configuration

Almost none. `.github/workflows/e2e.yml` is on by default for PRs;
choose suites with the `suites` input on manual dispatch, or edit the
default in the caller. It needs `packages: write` (the testsuite
pushes the desktop screenshot to GHCR) — already in the caller.

Why PRs here and not in ohio/dakota? Their PRs don't publish a testing
image first, so a PR run would test a stale image; they run e2e on
dispatch against `:testing`. This template's PRs *do* build an image
(bst-ci), so e2e tests the PR's own bytes — that's the point.

## The scheduled lanes (optional, inherited patterns)

- Weekly desktop screenshots of every variant × desktop, published to
  a rolling `screenshots` release and committed under
  `docs/images/desktops/` (tunaOS's `weekly-desktop-screenshots.yml`).
- Installer walkthrough captures (welcome → done) committed under
  `docs/images/installer/` (tunaOS's `installer-screenshots.yml`).
Both are copy-in workflows in tunaOS today; DESIGN.md recommends they
become bst-ci reusables so template users get them as callers too.
