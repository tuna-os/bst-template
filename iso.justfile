# Live ISO recipes — same split as tuna-os/ohio and tuna-os/tromso:
# the ISO is built from the PUBLISHED image (pinned by digest), with the
# installer branding from installer/ baked in. The heavy lifting lives in
# the shared workflow (.github/workflows/build-iso.yml → bst-ci); these
# recipes are the local equivalents. See docs/07-installer-and-iso.md.
set dotenv-load := true

# Build the live ISO locally from the published image
iso:
    ./scripts/build-iso.sh "{{IMAGE_REGISTRY}}/{{IMAGE_NAME}}:latest" installer/

# Boot the ISO in QEMU and capture the walkthrough screenshots
iso-screenshots:
    ./scripts/iso-e2e.sh --mode=ready "{{IMAGE_NAME}}.iso"
