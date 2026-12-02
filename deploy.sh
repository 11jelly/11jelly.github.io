#!/usr/bin/env bash
cd "$(dirname "$0")" || exit 1
echo "Deploying blog..."
git add -A
git commit -m "update blog $(date +%Y%m%d-%H%M%S)"
git push origin main
if [ $? -eq 0 ]; then
  echo "Done. Site will update in about 1 minute."
else
  echo "Deploy failed. Check the git output above."
fi
