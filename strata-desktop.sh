#!/bin/sh
# Launcher for the packaged AppImage. The bundle lists its gdk-pixbuf loaders and its GTK
# input-method modules by bare name in the two caches, and neither gdk-pixbuf nor GTK
# resolves a bare name inside the mount, so the SVG loader and the Wayland input method are
# unreachable. The package ships those modules in /opt/strata/loaders and
# /opt/strata/immodules: the AppImage runtime appends a caller-provided LD_LIBRARY_PATH
# after its own directories, and dlopen finds the names there.
# Upstream carries the same bare caches (Strata issue #8031); drop these lines when
# tools/strata/module-check.sh with UPSTREAM_GATE=1 reports the bundle fixed.

APPIMAGE=/opt/strata/strata.AppImage

EXTRA=""
for dir in /opt/strata/loaders /opt/strata/immodules; do
  [ -d "$dir" ] && EXTRA="$EXTRA${EXTRA:+:}$dir"
done
if [ -n "$EXTRA" ]; then
  LD_LIBRARY_PATH="$EXTRA${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
  export LD_LIBRARY_PATH
fi

exec "$APPIMAGE" "$@"
