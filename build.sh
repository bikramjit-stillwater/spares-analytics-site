#!/bin/sh
# Copies the dashboard (supplied to Render as a secret file at build time) into the published folder.
set -e
mkdir -p public
if [ -f /etc/secrets/index.html ]; then cp /etc/secrets/index.html public/index.html
elif [ -f index.html ]; then cp index.html public/index.html
else echo "Dashboard secret file index.html not found" >&2; exit 1; fi
cp robots.txt public/robots.txt
