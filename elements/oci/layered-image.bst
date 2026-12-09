# The layered image: a published tuna-os image (elements/layered/base.bst)
# with this project's layer on top — the fast path, docs/09. Feature
# elements from elements/features/ wire in here exactly as they do in
# oci/image.bst — the two paths share them. The example feature is
# wired below so the shipped example actually composes a layer over
# the imported base, not just re-exports it.
#
# NOTE: as in oci/image.bst, the (?): conditional is proven only by
# the first CI build of this element.
kind: stack
description: Layered OCI image — published base plus your layer

depends:
- layered/base.bst

(?):
  - example_feature == true:
      depends:
      - features/example-feature/hello.bst
