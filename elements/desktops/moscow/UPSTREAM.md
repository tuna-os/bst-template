# Moscow — upstream tracking

The elements in this folder are a **hard fork** of the Niri set from
**zirconium-dev/zirconium-hawaii** (MIT — see `LICENSE` in this folder).
A hard fork means this template owns the files now; upstream changes do
not flow in automatically. This file records where the fork stands so
the drift is visible and reviewable, and the `sync-moscow` workflow
(`.github/workflows/sync-moscow.yml`) opens a PR whenever upstream
moves — it never pushes element changes itself.

upstream-repo: zirconium-dev/zirconium-hawaii
upstream-commit: e8ef245e7128d9fe6f252d4edc75d082106a63c8
adopted: 2026-12-09

## What was taken

| Upstream file | Fork file | Changes |
|---|---|---|
| `elements/desktop/niri.bst` | `niri.bst` | Provenance header only; body byte-identical at adoption |
| `elements/desktop/iio-niri.bst` | `iio-niri.bst` | Header, plus one adaptation (below) |
| `files/iio-niri/iio-niri.service` | `files/iio-niri/iio-niri.service` (project root) | None |
| `LICENSE` | `LICENSE` | None |

## The one adaptation

Upstream's `iio-niri.bst` fetches a fix commit with zirconium-hawaii's
project-local `remote_patch` source plugin, which this template does
not carry. The identical patch (upstream commit
`Zhaith-Izaliel/iio-niri@40bc3996`, sha256
`3e94705d78df56fffe57b7d4c67502614a2ef83332499827620b4ff04ed10ef7`)
is vendored at `patches/moscow/iio-niri/0001-fix-update-Cargo.lock.patch`
and applied with the standard `patch_queue` source kind instead. Any
future port of upstream's `iio-niri.bst` must preserve this swap.

## Porting an upstream change

1. Diff the upstream file against the fork file, ignoring the fork's
   header comment block.
2. Apply the change to the fork file, keeping the header (and the
   `patch_queue` adaptation in `iio-niri.bst`).
3. Bump `upstream-commit:` above to the upstream commit you ported to,
   in the same PR.
