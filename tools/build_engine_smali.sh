#!/usr/bin/env bash
# Regenerates app/src/main/assets/overlay_engine from the mpovl.engine Java sources.
# The injected workflow engine must be shipped as smali; this script is the only
# supported way to update those assets.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
ANDROID_HOME="${ANDROID_HOME:-/workspace/android-sdk}"
JAVA_BIN="${JAVA_HOME:+$JAVA_HOME/bin/}java"
JAVAC_BIN="${JAVA_HOME:+$JAVA_HOME/bin/}javac"

ANDROID_JAR="$ANDROID_HOME/platforms/android-37.0/android.jar"
[ -f "$ANDROID_JAR" ] || ANDROID_JAR="$(find "$ANDROID_HOME/platforms" -name android.jar | sort -V | tail -1)"
D8="$(find "$ANDROID_HOME/build-tools" -name d8 -type f | sort -V | tail -1)"
SMALI_ROOT="$ANDROID_HOME/cmdline-tools/latest/lib/external/com/android/tools/smali"
BAKSMALI="$SMALI_ROOT/smali-baksmali/3.0.3/smali-baksmali-3.0.3.jar"
DEXLIB="$SMALI_ROOT/smali-dexlib2/3.0.3/smali-dexlib2-3.0.3.jar"
SMALIUTIL="$SMALI_ROOT/smali-util/3.0.3/smali-util-3.0.3.jar"
GUAVA="$(find "$HOME/.gradle" -name 'guava-*.jar' | sort -V | tail -1)"
JCOMMANDER="$(find "$HOME/.gradle" -name 'jcommander-*.jar' | sort -V | tail -1)"

WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT
mkdir -p "$WORK/classes" "$WORK/dex" "$WORK/smali"

"$JAVAC_BIN" -source 8 -target 8 -classpath "$ANDROID_JAR" -d "$WORK/classes" \
  $(find "$ROOT/app/src/main/java/mpovl/engine" -name '*.java')
"$D8" --min-api 23 --lib "$ANDROID_JAR" --output "$WORK/dex" \
  $(find "$WORK/classes" -name '*.class')
"$JAVA_BIN" -cp "$BAKSMALI:$DEXLIB:$SMALIUTIL:$GUAVA:$JCOMMANDER" \
  com.android.tools.smali.baksmali.Main d "$WORK/dex/classes.dex" -o "$WORK/smali"
find "$WORK/smali" -name '*.smali' -exec sed -i \
  '/^[[:space:]]*\.line /d;/^[[:space:]]*\.source /d;/^[[:space:]]*\.local /d;/^[[:space:]]*\.prologue$/d;/^[[:space:]]*\.epilogue$/d' {} +

rm -rf "$ROOT/app/src/main/assets/overlay_engine/mpovl"
mkdir -p "$ROOT/app/src/main/assets/overlay_engine"
cp -r "$WORK/smali/mpovl" "$ROOT/app/src/main/assets/overlay_engine/"
echo "engine smali written: $(find "$ROOT/app/src/main/assets/overlay_engine" -name '*.smali' | wc -l) files"
