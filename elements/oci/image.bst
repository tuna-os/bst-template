# The image. Every desktop and feature arrives here as a conditional
# dependency, selected by project options — the pattern ohio uses for
# its `gaming` variant, generalised. See docs/02-choose-a-desktop.md.
#
# NOTE: element-level (?): conditionals on `desktop`/`example_feature`
# follow ohio's usage but are proven only by the first CI build
# (fallback, if bst 2.8 rejects them: the Justfile generates one image
# element per desktop from this file).
kind: stack
description: The bootable OCI image

depends:
- core/base.bst

(?):
  - desktop == "kde":
      depends:
      - desktops/kde/stack.bst
  - desktop == "xfce":
      depends:
      - desktops/xfce/stack.bst
  - desktop == "gnome":
      depends:
      - desktops/gnome/stack.bst
  - desktop == "tuna-desktop":
      depends:
      - desktops/tuna-desktop/stack.bst
  - desktop == "pantheon":
      depends:
      - desktops/pantheon/stack.bst
  - desktop == "moscow":
      depends:
      - desktops/moscow/stack.bst
  - example_feature == true:
      depends:
      - features/example-feature/hello.bst
