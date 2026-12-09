# 03 — Add your own elements (Step 3)

A feature = a folder under `elements/features/` + one bool option.

The template ships a worked example. Copy it:

```bash
cp -r elements/features/example-feature elements/features/my-feature
```

1. Write your element(s) in the folder. An element is a `.bst` YAML
   file: a `kind` (autotools/meson/cmake/manual/…), `sources`, and
   `depends`. `hello.bst` in the example is a `manual` element that
   installs one file — the smallest useful shape.
2. Add a bool option in `project.conf`, following `example_feature`:
   ```yaml
   my_feature:
     type: bool
     description: …
     default: false
   ```
3. Wire it into `elements/oci/image.bst` with a conditional dependency,
   exactly like the `example_feature` line.
4. Build with it on: `bst build -o my_feature true oci/image.bst`.

Rules of thumb from the org's repos:
- Static files (configs, wallpapers, units) don't need an element —
  drop them under `files/` mirroring the target path.
- Patches to an existing element's source go in `patches/`, referenced
  from that element — don't fork the element.
- Shared components are changed upstream (the gnome-build-meta rule):
  if it's in freedesktop-sdk or GNOME, fix it there, not in a copy here.
- Hacking on one component with a live source tree: doc 08
  (`bst workspace open`).
