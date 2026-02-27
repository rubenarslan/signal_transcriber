#!/bin/bash
set -euo pipefail

# Build the Signal Voice Transcriber macOS app using Platypus
# Requires: platypus CLI (https://sveinbjorn.org/platypus)

cd "$(dirname "$0")"

if ! command -v platypus &>/dev/null; then
    echo "Error: platypus CLI not installed."
    echo "Download from https://github.com/sveinbjornt/Platypus/releases"
    echo "Then install the CLI tool from Platypus.app/Contents/Resources/InstallCommandLineTool.sh"
    exit 1
fi

platypus \
    --name 'Signal Voice Transcriber' \
    --interface-type 'None' \
    --quit-after-execution \
    --interpreter '/bin/bash' \
    --app-icon icon.icns \
    --bundle-identifier 'com.rubenarslan.signal-voice-transcriber' \
    --app-version '1.0' \
    --author 'Ruben Arslan' \
    --overwrite \
    signal_voice_transcribe \
    'Signal Voice Transcriber.app'

echo "Built: Signal Voice Transcriber.app ($(du -sh 'Signal Voice Transcriber.app' | cut -f1))"
