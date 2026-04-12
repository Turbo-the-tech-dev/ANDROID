#!/data/data/com.termux/files/usr/bin/bash
# restore-android.sh — Full Termux restore from ANDROID backup
set -e

echo "=== ANDROID Termux Full Restore ==="

# 1. Find the latest tarball
TARBALL=$(ls -t termux-backup-*.tar.gz 2>/dev/null | head -1)
if [ -z "$TARBALL" ]; then
  echo "ERROR: No tarball found. Place termux-backup-YYYYMMDD.tar.gz here."
  exit 1
fi

# 2. Extract tarball to home
echo "[1/4] Extracting $TARBALL to home..."
tar xzf "$TARBALL" -C ~
echo "      Done."

# 3. Restore dotfiles
echo "[2/4] Applying dotfiles..."
mkdir -p ~/.termux
termux-reload-settings 2>/dev/null
echo "      Done."

# 4. Clone the home repo and run its restore script
echo "[3/4] Running home repo restore (installs packages + clones repos)..."
if [ ! -d ~/home ]; then
  # Optimized shallow clone: minimize metadata with --single-branch and --no-tags
  git clone --depth 1 --single-branch --no-tags https://github.com/Turbo-the-tech-dev/home.git ~/home
fi
cd ~/home && bash restore.sh
cd ~/ANDROID

# 5. Install Firebase CLI
echo "[4/4] Installing Firebase CLI..."
if ! command -v firebase &> /dev/null; then
  # Optimized npm install: --no-audit, --no-fund, --no-progress, --quiet, and --omit=optional
  # reduces network overhead and processing time in resource-constrained environments.
  npm install -g firebase-tools --no-audit --no-fund --no-progress --quiet --omit=optional 2>/dev/null && echo "      Firebase installed." || echo "      Firebase install failed — run: npm install -g firebase-tools"
else
  echo "      Firebase already installed, skipping."
fi

echo ""
echo "=== Restore complete ==="
echo "Remember to:"
echo "  - gh auth login"
echo "  - Set up SSH keys"
echo "  - Re-add API tokens (.claude, .gemini, .qwen)"
