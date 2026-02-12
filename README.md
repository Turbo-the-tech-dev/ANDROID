# ANDROID

Private Termux (Android) full environment backup.

## Contents

| File | Description |
|------|-------------|
| `termux-backup-YYYYMMDD.tar.gz` | Compressed tarball of key configs, ELECTRICIAN data, SNEAKY prompts, dotfiles |
| `restore-android.sh` | Full restore script |

## What's in the tarball

- `.bashrc`, `.gitconfig`, `.termux/` — shell + terminal config
- `ELECTRICIAN/` — EBOOKS (137 topics), career paths, Python tools, calculators
- `DEV/SNEAKY/` — prompt engineering knowledge base
- `dotfiles/`, `home/`, `txtfiles/` — backup repos and Claude responses

## Restore after factory reset

```bash
pkg install git gh tar
gh auth login
git clone https://github.com/Turbo-the-tech-dev/ANDROID.git
cd ANDROID
bash restore-android.sh
```
