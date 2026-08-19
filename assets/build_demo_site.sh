#!/usr/bin/env bash
# Builds the Flutter web app and arranges the output so the Android phone
# simulator (web/phone.html) is served as the site's index page, with the
# real compiled Flutter app moved to gym_app.html alongside it.
#
# Flutter's tooling requires the build template to live at web/index.html
# and always outputs the compiled app to build/web/index.html, so that
# convention can't be renamed at the source level. This script performs the
# rename as a post-build step instead:
#   1. flutter build web            -> build/web/index.html (the real app)
#   2. rename that to gym_app.html
#   3. copy web/phone.html in as the new build/web/index.html (the simulator)
#
# Usage: run from the gym_mobile_flutter/gym_mobile_flutter project root.
set -euo pipefail

cd "$(dirname "$0")"

flutter build web "$@"

mv build/web/index.html build/web/gym_app.html
cp web/phone.html build/web/index.html

echo "Done. build/web/index.html now serves the phone simulator;"
echo "the compiled Flutter app is at build/web/gym_app.html."
