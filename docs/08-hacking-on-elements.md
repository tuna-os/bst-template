# 08 — Hacking on elements (advanced)

To change one component and test it in the image, use a BuildStream
workspace (the gnome-build-meta workflow):

```bash
bst workspace open desktops/kde/<component>.bst --directory ../<component>/
# edit in ../<component>/ …
bst build oci/image.bst        # builds your checkout into the image
bst workspace close --remove-dir <element>
```

Notes from the GNOME guide, which apply unchanged:
- Open workspaces across junctions too:
  `bst workspace open freedesktop-sdk.bst:components/wireplumber.bst …`
- Only the element's declared dependencies are staged in a build shell;
  debugging tools (vim, strace) must be added as build-dependencies.
- Components shared with upstream are changed upstream: a fix to a
  freedesktop-sdk or GNOME element belongs in that project, and this
  repo picks it up when the junction advances (doc 04 / DESIGN §11).
