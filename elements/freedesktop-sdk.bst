# Junction to freedesktop-sdk — the base platform for every image.
#
# Pin copied from tuna-os/ohio (2026-12-09), so the template's artifact
# keys line up with the Dakota cache from day one. Renovate /
# bst-ci's follow-junctions keep it moving from here (docs/04-caches.md).
# Ohio carries extra overrides and a patch queue on its junction; those
# are Dakota-specific tuning and are deliberately not copied.
kind: junction

sources:
- kind: git_repo
  url: gitlab:freedesktop-sdk/freedesktop-sdk.git
  track: freedesktop-sdk-26.08*
  ref: freedesktop-sdk-26.08.6-0-gc5c56bafc5ffd18a979e91622533d0b6bc1b9406

config:
  options:
    target_arch: '%{arch}'
    (?):
    - arch == 'x86_64':
        bootstrap_build_arch: 'x86_64'
    - arch == 'aarch64':
        bootstrap_build_arch: 'aarch64'
