# 07 — Installer and live ISO

End to end: your image, on a disk, installed by a wizard that looks
like your desktop. You configure branding and nothing else.

## The pieces

| Piece | Lives in | You touch it? |
|---|---|---|
| Installer backend (partitioning, LUKS, user creation) | tuna-os/fisherman | no |
| Installer frontends — GNOME, KDE, COSMIC, Niri, XFCE | tuna-os/installer | no |
| Your brand: name, text, artwork, image catalog | `installer/` in this repo | **yes — only this** |
| ISO build pipeline | `.github/workflows/build-iso.yml` (→ bst-ci, see below) | no |
| ISO test (boots the medium as CD-ROM and USB, 7 stages) | tunaOS `image-installer.yml` reusable | no |

## Configure your brand

Edit `installer/branding.json` (product name, publisher, artwork) and
drop your artwork beside it. The ISO build ships that directory as
`/etc/bootc-installer/` on the live medium — the installer code has no
product name of its own; yours comes entirely from that file
(tuna-os/installer's customising guide is the reference).

Pick the boot stack in the same place: **systemd-boot + composefs**
for sealed images like Dakota's (and this template's default), or
GRUB2 for Bluefin/Bazzite-style images. The partition layout follows
the choice.

## Build the ISO

```bash
just iso        # local: from the published image, pinned by digest
```

CI does the same in `build-iso.yml`: verify + pin the published image,
embed it as the offline payload (installs work with no network), sign
the ISO bytes (Sigstore bundle), and require the UEFI ready marker and
a stable non-dark frame before keeping the artifact. The signed
installer OCI image is what users actually fetch — the browser builder
and Media Writer stream it from GHCR; the .iso stays an Actions
artifact (tunaOS ADR 0018's model).

## The medium is tested before it publishes

The 7-stage workflow boots the exact medium bytes as CD-ROM and as USB
under QEMU and runs the install stages; the installer image publishes
by digest only after all seven pass. It ships `publish: false` —
dispatch it once, see it green, then turn publishing on.
