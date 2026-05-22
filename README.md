# dotfiles

Ubuntu 24.04 WSL2 dev environment. Bootstrap once, repeatable across machines.

---

## WSL Setup (one-time per machine)

**Step 1 — Install WSL2:**
```powershell
wsl --install -d Ubuntu-24.04
```

**Step 2 — Clone repo (inside WSL, to Linux filesystem):**
```bash
git clone https://github.com/jak-devstack/dotfiles ~/dotfiles
```

**Step 3 — Copy WSL configs and restart:**
```bash
# Inside WSL:
sudo cp ~/dotfiles/wsl/wsl.conf /etc/wsl.conf
```
```powershell
# In Windows — copy .wslconfig to Windows user profile:
Copy-Item "\\wsl`$\Ubuntu-24.04\home\jak\dotfiles\wsl\.wslconfig" $env:USERPROFILE\.wslconfig
wsl --shutdown
```

> Tune `memory` and `processors` in `.wslconfig` for this machine, then reopen WSL.

**Step 4 — Run bootstrap:**
```bash
cd ~/dotfiles
./bootstrap.sh
```

**Step 5 — Per-machine setup:**
```bash
# Git identity — write directly to ~/.gitconfig.local (gitignored, not tracked)
cat >> ~/.gitconfig.local << 'EOF'
[user]
    name = Jak
    email = your@email.com
EOF
ssh-keygen -t ed25519 -C "machine-name"
cat ~/.ssh/id_ed25519.pub   # add to GitHub → Settings → SSH Keys
gh auth login
gh extension install github/gh-copilot
exec zsh
```

---

## Per-machine checklist

- [ ] `wsl.conf` copied to `/etc/wsl.conf` and `wsl --shutdown` run
- [ ] `.wslconfig` copied to `%USERPROFILE%\.wslconfig` (tune memory/processors)
- [ ] `bootstrap.sh` run to completion
- [ ] git identity set (`user.name`, `user.email`)
- [ ] SSH key generated and added to GitHub
- [ ] `gh auth login` done, Copilot extension installed
- [ ] Code path: default is `~/code/` — if different, create `~/.zshrc.local` with your path

---

## Updating

Pull latest and re-run bootstrap — it's idempotent:
```bash
cd ~/dotfiles && git pull && ./bootstrap.sh
```

---

## Gotchas

- **AI tools must run from Linux filesystem** (`~/code/`). Do NOT clone repos to `/mnt/c/` — file watchers and permissions break.
- **Docker**: not in bootstrap. Use Docker Desktop on Windows with WSL2 backend enabled.
- **fdfind**: Ubuntu names the binary `fdfind`, aliased to `fd` in dotfiles.
- **Code path**: different on each machine? Add `export CODE_DIR=/your/path` to `~/.zshrc.local` (gitignored).
