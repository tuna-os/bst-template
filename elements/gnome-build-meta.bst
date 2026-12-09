# Junction to gnome-build-meta — the GNOME stack and GNOME OS tooling.
#
# Pin copied from tuna-os/ohio (2026-12-09) — same reasoning as
# freedesktop-sdk.bst: matching pins are what make the Dakota cache
# hit. Ohio's junction carries Tuna Desktop overrides (its tuna/
# elements replace parts of GNOME); the template takes stock
# gnome-build-meta, plus the one structural override that points
# GBM's own freedesktop-sdk junction at this project's.
kind: junction

sources:
- kind: git_repo
  url: gnome:gnome-build-meta.git
  track: gnome-51
  ref: 51.1-69-gec1fa27342c4f5ae018fe2f06b20d6756ff98a13

config:
  options:
    arch: '%{arch}'

  overrides:
    # Use this project's freedesktop-sdk junction, not GBM's own pin.
    freedesktop-sdk.bst: freedesktop-sdk.bst
