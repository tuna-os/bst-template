# Base system shared by every desktop: freedesktop-sdk runtime via the
# junction, kernel, systemd, boot stack. Port of the common core in
# tuna-os/ohio (elements/core/) and tuna-os/athens
# (elements/stacks/base-system.bst). Dakota-cache hits come from here:
# these are the elements whose keys match Dakota's.
kind: stack
description: Base system (no desktop)

depends:
- freedesktop-sdk.bst:components/systemd.bst
# TODO at creation: kernel, initramfs, bootc/ostree integration,
# os-release — port from ohio elements/core/ + elements/oci/layers/.
