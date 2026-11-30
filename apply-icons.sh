#!/usr/bin/env bash
# Copies the OrderPulse launcher icons into the generated Android project
set -e
RES=android/app/src/main/res
for d in resources/mipmap-*; do
  n=$(basename "$d")
  mkdir -p "$RES/$n"
  cp "$d"/*.png "$RES/$n/"
done
# dark navy adaptive-icon background
mkdir -p "$RES/values"
cat > "$RES/values/ic_launcher_background.xml" <<'XML'
<?xml version="1.0" encoding="utf-8"?>
<resources>
    <color name="ic_launcher_background">#0F172A</color>
</resources>
XML
echo "Icons applied."
