#!/bin/sh
# Deploy carmap to Cloudflare Pages (project "carmap"). Replaces the Railway/Caddy deploy (2026-12-20).
set -e
cd "$(dirname "$0")"
rm -rf dist && mkdir dist && cp index.html 404.html dist/
WRANGLER_HIDE_BANNER=true npx --yes wrangler@4.176.2 pages deploy dist --project-name=carmap --branch="${1:-main}" --commit-dirty=true
