#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUT_DIR="${ROOT_DIR}/evidence/android"
mkdir -p "${OUT_DIR}"

DATE_STR="$(date +%F)"
VIDEO_PATH="${OUT_DIR}/android-sample-evidence-${DATE_STR}.mp4"
DEVICE_VIDEO="/sdcard/android-sample-evidence.mp4"

echo "Building and installing Android Sample APK..."
"${ROOT_DIR}/packages/android/gradlew" -p "${ROOT_DIR}/packages/android" :sample:installDebug --console=plain

echo "Waiting for Android Emulator boot completion..."
adb wait-for-device
adb shell 'while [[ -z $(getprop sys.boot_completed) ]]; do sleep 1; done;'

# Unlock screen and launch MainActivity
adb shell input keyevent 82 || true
adb shell am start -W -n com.amdui.sample/.MainActivity
sleep 3

echo "Starting Android screenrecord..."
adb shell screenrecord --bit-rate 6000000 --time-limit 45 "${DEVICE_VIDEO}" &
REC_PID=$!

# Walk through Showcase tab (scroll down & up)
sleep 2
adb shell input swipe 540 1600 540 500 600
sleep 2
adb shell input swipe 540 1600 540 500 600
sleep 2
adb shell input swipe 540 500 540 1600 600
sleep 2

# Tap Syntax Guide tab (left primary tab) and scroll
adb shell input tap 180 280
sleep 2
adb shell input swipe 540 1600 540 600 600
sleep 2

# Tap Examples Index tab (right primary tab) and scroll
adb shell input tap 900 280
sleep 2
adb shell input swipe 540 1600 540 600 600
sleep 2

echo "Stopping Android screenrecord..."
adb shell pkill -l INT screenrecord || kill -INT "${REC_PID}" || true
sleep 3

echo "Pulling recorded MP4 from device -> ${VIDEO_PATH}"
adb pull "${DEVICE_VIDEO}" "${VIDEO_PATH}"
adb shell rm -f "${DEVICE_VIDEO}"

echo "Android video evidence recorded at: ${VIDEO_PATH}"

