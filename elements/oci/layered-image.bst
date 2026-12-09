# The layered image: a published tuna-os image (elements/layered/base.bst)
# with this project's layer on top — the fast path, docs/09. Feature
# elements from elements/features/ can be added to `depends` here just
# as they are wired into oci/image.bst; they are shared between the
# two paths.
kind: stack
description: Layered OCI image — published base plus your layer

depends:
- layered/base.bst
