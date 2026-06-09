#!/bin/bash
# ─────────────────────────────────────────────────────────────────────
# Run this ONCE after extracting the zip, from inside the Syntra-main folder.
# It commits everything (including hidden .github folder) and pushes to GitHub.
# Usage:
#   chmod +x push-to-github.sh
#   ./push-to-github.sh https://github.com/YOUR_USERNAME/YOUR_REPO.git
# ─────────────────────────────────────────────────────────────────────
set -euo pipefail

REMOTE="${1:-}"
if [ -z "$REMOTE" ]; then
  echo "Usage: ./push-to-github.sh https://github.com/YOUR_USERNAME/YOUR_REPO.git"
  exit 1
fi

echo "→ Initialising git..."
git init
git add -A                        # -A picks up hidden folders like .github
git status | grep ".github" || echo "⚠ .github not staged – check your git version"
git commit -m "feat: Syntra initial commit (macOS 12.5+, arm64 DMG workflow)"
git branch -M main
git remote add origin "$REMOTE"

echo "→ Pushing to $REMOTE ..."
git push -u origin main --force

echo ""
echo "✅ Done! Now go to:"
echo "   $REMOTE → Actions tab → 'Build Syntra DMG' → Run workflow"
