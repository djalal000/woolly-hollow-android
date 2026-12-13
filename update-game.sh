#!/bin/sh
# Copy the latest web game into the app and sync it into the Android project.
# usage: ./update-game.sh /path/to/woolly   (folder with index.html and assets/)
set -e
SRC="${1:-../woolly}"
cp "$SRC/index.html" www/
cp "$SRC"/assets/three.min.js "$SRC"/assets/GLTFLoader.js "$SRC"/assets/*.glb.js www/assets/
npx cap sync android
echo "Game updated. Now bump versionCode in android/app/build.gradle before a new Play Store upload."
