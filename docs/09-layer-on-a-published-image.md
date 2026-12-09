# 09 — Layer on a published image (the fast path)

Don't want to build a desktop from recipes? Start from one of the
images tuna-os already publishes — Ohio, Tromsø, Brussels, Athens —
and add only your layer.

## How it works

`elements/layered/base.bst` imports the published OCI image's
filesystem as a BuildStream element, using the `docker` source plugin
(the bst-plugins-container source: "import a Docker image as flat
files in the BuildStream universe"). Your feature elements and
`files/` overlay compose on top of it, and the normal OCI element
exports the result. The base is pinned **by digest**; Renovate tracks
digest bumps and opens PRs, so your image follows upstream on your
say-so.

```bash
bst build oci/layered-image.bst
```

Configure: the image ref + digest in `elements/layered/base.bst` are
what the build uses. `image.env`'s `LAYER_BASE` records the same
default ref for scripts and humans — keep the two in sync. The worked
example in `elements/oci/layered-image.bst` also wires in the example
feature (with `-o example_feature true`), so the layer you build is
the base plus a real element, not a bare re-export.

## Recipes vs layering — which to pick

| | Build from recipes (docs 01–03) | Layer on a published image |
|---|---|---|
| First build | hours cold, ~an hour cache-warm | **minutes** — download + your layer |
| Your repo holds | the whole OS definition | only your delta |
| Change a base package / version | yes | **no** — add and overlay only |
| Remove something from the base | yes | no (you can shadow files, not remove cleanly) |
| Kernel / boot stack | yours to choose | the base's, as tested |
| Dakota cache | central | mostly irrelevant — the base *is* the cache |
| Updates | junction bumps (doc 04) | digest bumps (Renovate PRs) |
| Provenance | one project, reproducible from source | two projects; base is a binary input |

Pick layering for: a personal spin, a small team variant, trying an
idea today. Pick recipes for: a distribution you maintain, anything
where you must control or audit the whole stack. You can start layered
and graduate — your feature elements and `files/` carry over unchanged;
only the base underneath them changes.

Honest limits: the import flattens the base image's layers (the output
is a fresh composition — fine for bootc). Layering is a supported path
in this template, built from the upstream plugins' documented
mechanism. One caveat, stated plainly: no org bst repo has run this
pattern in production yet, so the first CI build of
`oci/layered-image.bst` is its proof build — dispatch **Build image**
with `bst_target=oci/layered-image.bst` (or `bst build
oci/layered-image.bst` locally). It has to show the docker source
importing the pinned digest and the stack composing the layer cleanly
before you lean on it. The digest pin itself is verified: it matches
what `ghcr.io/tuna-os/ohio:latest` resolved to on 2026-12-09.
