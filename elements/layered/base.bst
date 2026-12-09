# Layering base: import a PUBLISHED tuna-os image as a BuildStream
# element, via the docker source plugin (bst-plugins-container; the
# `docker` source kind is already declared in project.conf's plugin
# block, inherited from ohio). See docs/09-layer-on-a-published-image.md.
#
# Layering is a SUPPORTED path in this template (docs/09). The digest
# below is ghcr.io/tuna-os/ohio:latest as published on 2026-12-09;
# Renovate bumps it by PR from there. The one thing still owed is the
# proof build: the first CI build of elements/oci/layered-image.bst
# must show the docker source importing this digest and the OCI export
# composing on top of it — no org bst repo has run this pattern before.
kind: import
description: Published Ohio image, imported as the base filesystem

sources:
- kind: docker
  image: ghcr.io/tuna-os/ohio
  # Pin by digest, never by tag alone. Renovate bumps this.
  digest: sha256:2b15e53eecfcebfb1fcd18f6a3538b2bd91451238b206f85718a6c68944fd998
