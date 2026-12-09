# TunaOS BuildStream template — local build entry points.
# Run BuildStream inside the same pinned bst2 container CI uses
# (gnome-build-meta's no-install on-ramp), so local == CI.
set dotenv-load := true
export DESKTOP := env_var_or_default("DESKTOP", "none")

bst_image := "registry.gitlab.com/freedesktop-sdk/infrastructure/freedesktop-sdk-docker-images/bst2"

# Build the image (DESKTOP=kde just build)
build:
    podman run --rm -it -v "$PWD:/src" -w /src {{bst_image}} \
      bst build -o desktop {{DESKTOP}} oci/image.bst

# Build one element (just element desktops/kde/stack.bst)
element target:
    podman run --rm -it -v "$PWD:/src" -w /src {{bst_image}} \
      bst build -o desktop {{DESKTOP}} {{target}}

# Open a shell in the built image's sandbox
shell:
    podman run --rm -it -v "$PWD:/src" -w /src {{bst_image}} \
      bst shell -o desktop {{DESKTOP}} oci/image.bst

# Validate the project (same lint bst-ci runs)
lint:
    podman run --rm -it -v "$PWD:/src" -w /src {{bst_image}} \
      bst show -o desktop {{DESKTOP}} oci/image.bst > /dev/null && echo OK
