#!/bin/sh
# Cloudflare Pages runs this (build command "sh build.sh", output "dist"):
# it publishes the site's pages and images, and leaves the README, this
# script and other notes in the repository.
set -e
rm -rf dist
mkdir dist
for item in *; do
  case "$item" in
    dist|build.sh|*.md|CNAME|LICENSE) ;;
    *) cp -R "$item" dist/ ;;
  esac
done
cp _headers dist/
echo "Published: $(find dist -type f | wc -l | tr -d ' ') files"
