#!/usr/bin/env bash
# Fetches the Chirp AI homepage and prints the integration scopes it currently lists.
# Run: ./fetch.sh
set -euo pipefail

URL="https://ghostinc.online/chirpai/"
HTML=$(curl -sL --max-time 30 "$URL")

echo "Homepage: $URL"
echo "Title: $(printf '%s' "$HTML" | grep -oE '<title>[^<]+' | head -1 | sed 's/<title>//')"
echo "Read-only scopes found on page:"
printf '%s' "$HTML" | grep -oE 'read-only [a-z]+' | sort | uniq -c
