#!/bin/bash

# Destination folder for MP3 files
DEST="/root/mp3/songs"
mkdir -p "$DEST"

while true; do
    read -p "Enter YouTube URL (or 'q' to quit): " URL
    if [[ "$URL" == "q" ]]; then
        echo "Exiting..."
        break
    fi

    # Convert to MP3
#    yt-dlp -x --audio-format mp3 -o "$DEST/%(title)s.%(ext)s" "$URL"
    yt-dlp --no-cookies --no-config -x --audio-format mp3 --audio-quality 0 -o "$DEST/%(title)s.%(ext)s" "$URL"

    echo "Done! MP3 saved in $DEST"
done
