#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUT_DIR="${ROOT_DIR}/evidence/ios"
mkdir -p "${OUT_DIR}"

DATE_STR="$(date +%F)"
VIDEO_PATH="${OUT_DIR}/ios-sample-evidence-${DATE_STR}.mp4"

# Find an available iPhone simulator UDID
SIM_UDID=$(xcrun simctl list devices available | grep -E "iPhone (16|15|14)" | head -n 1 | grep -oE "[0-9A-F]{8}-([0-9A-F]{4}-){3}[0-9A-F]{12}")

if [ -z "${SIM_UDID}" ]; then
  echo "No iPhone 14/15/16 simulator found, falling back to first available iPhone..."
  SIM_UDID=$(xcrun simctl list devices available | grep "iPhone" | head -n 1 | grep -oE "[0-9A-F]{8}-([0-9A-F]{4}-){3}[0-9A-F]{12}")
fi

echo "Booting iOS Simulator (${SIM_UDID})..."
xcrun simctl boot "${SIM_UDID}" || true
xcrun simctl bootstatus "${SIM_UDID}" -b

echo "Starting iOS Simulator video recording -> ${VIDEO_PATH}"
xcrun simctl io "${SIM_UDID}" recordVideo --codec=h264 --force "${VIDEO_PATH}" &
REC_PID=$!

cleanup() {
  if kill -0 "${REC_PID}" 2>/dev/null; then
    echo "Stopping iOS Simulator video recording..."
    kill -INT "${REC_PID}" || true
    wait "${REC_PID}" 2>/dev/null || true
  fi
}
trap cleanup EXIT

echo "Running DemoMarkdownUI XCUITest walkthrough..."
xcodebuild test \
  -project "${ROOT_DIR}/packages/swift/DemoMarkdownUI/DemoMarkdownUI.xcodeproj" \
  -scheme DemoMarkdownUI \
  -destination "platform=iOS Simulator,id=${SIM_UDID}" \
  -only-testing:DemoMarkdownUIUITests/DemoMarkdownUIUITests/testNightlyVideoEvidenceWalkthrough

echo "iOS video evidence recorded at: ${VIDEO_PATH}"

