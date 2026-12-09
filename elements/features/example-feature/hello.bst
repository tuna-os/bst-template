# The worked example feature: one trivial element, wired into the image
# by the `example_feature` bool option in project.conf. Copy this folder
# to add your own feature — docs/03-add-your-own-elements.md walks it.
kind: manual
description: Example feature — installs a hello file

config:
  install-commands:
  - |
    mkdir -p %{install-root}%{datadir}/example-feature
    echo "hello from the example feature" > %{install-root}%{datadir}/example-feature/hello.txt
