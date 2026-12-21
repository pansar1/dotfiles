# dotfiles

Modern dotfiles managed with [chezmoi](https://www.chezmoi.io/).

## Features

- **One-liner bootstrap** - Set up a new machine with a single command
- **Multi-platform support** - Templates for macOS (Intel/ARM) and Linux
- **Modern tools** - mise, antidote, zoxide, atuin, starship, git-delta
- **Topic-based organization** - Modular configuration by topic
- **Automated setup** - Scripts run automatically on new machines

## Quick Start

### Bootstrap (New Machine)

```bash
sh -c "$(curl -fsLS get.chezmoi.io)" -- init --apply --source="$HOME/.dotfiles" pansar1
```

This single command will:
1. Install chezmoi
2. Clone this dotfiles repository
3. Install Homebrew (if needed)
4. Install all packages from Brewfile
5. Install mise and all runtimes (Node.js, Python, Go)
6. Set up ZSH and antidote plugins
7. Apply all dotfiles to your home directory
8. Set macOS preferences (Dock, Finder, keyboard, trackpad, firewall)

Done in 5-10 minutes! 🚀

### New Mac Checklist

The scripts handle the rest; these steps need a click, a password or a sign-in.

**In the setup assistant**
- [ ] Language English (US), region Sweden, keyboard Swedish Pro
- [ ] Turn on FileVault and Touch ID, leave Siri off

**Before the bootstrap**
- [ ] Sign in to the App Store (needed for Mela)

**After the bootstrap**
- [ ] Log out and in, so the keyboard and trackpad settings take effect
- [ ] Run `dotapply`, then work through what it leaves for you to decide

**Accounts**
- [ ] Bitwarden first, since the other logins are in it
- [ ] Tailscale, Mullvad and Claude
- [ ] VS Code: sign in and turn on Settings Sync
- [ ] SSH: create a key (see [Security Defaults](#security-defaults)), run `gh auth login`, then `gh ssh-key add ~/.ssh/id_ed25519.pub`

**Apps**
- [ ] Raycast: import the settings export from Bitwarden, or set the hotkey to Cmd-Space and install the extensions `dotplan` lists
- [ ] Install the Ecosia browser from ecosia.org (not in Homebrew)

**System Settings**
- [ ] Desktop & Dock: default web browser Zen
- [ ] Lock Screen: require the password immediately
- [ ] General > Login Items: Bitwarden, Raycast, LuLu and Hidden Bar
- [ ] General > Login Items & Extensions: allow the LuLu and Tailscale extensions
- [ ] Privacy & Security > Accessibility: Raycast and Mos
- [ ] Privacy & Security > Screen Recording: Shottr
- [ ] Menu bar icons, displays and wallpaper

### Keeping the Mac in Code

Like Terraform: the repo is the desired state, and every difference is a decision.

1. `dotplan` lists what differs: files, packages, apps, macOS preferences, Raycast extensions, AI setup and startup items. It changes nothing.
2. `dotapply` shows the same plan, asks for a `yes`, fixes each item and checks again:

   ```
   Apply: 190 ok, 2 changed, 1 failed, 0 skipped, 1 for you to decide.
   ```

   - **changed**: fixed, and confirmed by the second check
   - **failed**: the command failed, or the item still differs afterwards. The error is shown, and the next `dotapply` tries again
   - **skipped**: a file edited on this Mac that you chose to keep
   - **for you to decide**: extra on this Mac, or something a script can't install. Add it to the repo or remove it from the Mac

`dotapply` installs what's missing but never uninstalls. Unlike `chezmoi apply`, it also restores packages and macOS preferences that changed after they were set. `dotapply --yes` doesn't ask, and skips files edited on this Mac.

### Daily Usage

```bash
# Edit a dotfile
chezmoi edit ~/.zshrc

# See what changed
chezmoi diff

# Apply changes
chezmoi apply

# Update from git
chezmoi update

# Commit and push changes
cd $(chezmoi source-path)
git add .
git commit -m "Update dotfiles"
git push
```

## Structure

```
~/.dotfiles/
├── dot_zshrc.tmpl              # ZSH config (templated for multi-platform)
├── dot_gitconfig               # Git config
├── dot_config/                 # XDG config files
│   ├── mise/config.toml.tmpl        # Runtime version manager
│   ├── starship.toml           # Prompt configuration
│   ├── kitty/                  # Terminal
│   ├── atuin/config.toml       # Shell history, with filters for credentials
│   └── bat/config              # Better cat config
├── dot_agents/                 # AI instructions (AGENTS.md) and skills, shared by all tools
├── dot_claude/                 # Claude permissions, plus links to dot_agents
├── dot_copilot/                # Copilot instructions, built from dot_agents
├── topics/                     # Topic-based configs (sourced by zshrc)
│   ├── zsh/                    # ZSH plugins, aliases, functions
│   └── tools/                  # Tool-specific configs (zoxide)
├── run_once_before_*.sh        # Run once before applying files
├── run_onchange_after_*.sh     # Run when file changes
└── Brewfile.tmpl               # Homebrew packages
```

## Tools Included

- **[mise](https://mise.jdx.dev/)** - Runtime version manager (Node, Python, Go, etc.)
- **[antidote](https://getantidote.github.io/)** - ZSH plugin manager
- **[starship](https://starship.rs/)** - Modern shell prompt
- **[zoxide](https://github.com/ajeetdsouza/zoxide)** - Smart cd command
- **[atuin](https://atuin.sh/)** - Magical shell history
- **[delta](https://github.com/dandavison/delta)** - Better git diffs
- **[bat](https://github.com/sharkdp/bat)** - Better cat with syntax highlighting
- **[eza](https://github.com/eza-community/eza)** - Modern ls replacement
- **[ripgrep](https://github.com/BurntSushi/ripgrep)** - Fast grep
- **[fd](https://github.com/sharkdp/fd)** - Fast find

## Manual Setup (Advanced)

If you prefer to set up manually:

```bash
# Install chezmoi
brew install chezmoi

# Initialize with your dotfiles
chezmoi init https://github.com/pansar1/dotfiles.git

# Review what will be changed
chezmoi diff

# Apply the dotfiles
chezmoi apply
```

## Secret Scanning

A pre-commit hook in `.githooks/` runs [gitleaks](https://github.com/gitleaks/gitleaks) on staged changes and blocks the commit if it finds a secret. `chezmoi apply` enables it. To enable it by hand:

```bash
git config core.hooksPath .githooks
```

## macOS Preferences

`run_onchange_after_configure-macos.sh.tmpl` sets them. It runs again when the file changes, so add a setting there to keep it on every Mac. To find the key behind a setting:

```bash
# Save all settings, change one in System Settings, then compare
defaults read > before.txt
defaults read > after.txt
diff before.txt after.txt
```

## AI Assistants

`dot_agents` is the only place to edit. Claude Code follows links from `~/.claude`. Copilot reads `~/.agents/skills` itself and gets the instructions in `~/.copilot/instructions`, built from the same file.

- **Change the instructions**: edit `dot_agents/AGENTS.md`, then `chezmoi apply`.
- **Add a skill**: only after you've explained the same thing to an assistant a few times. Put it in `dot_agents/skills/<name>/SKILL.md`, then link it for Claude:
  ```bash
  mkdir -p dot_claude/skills
  echo "../../.agents/skills/<name>" > dot_claude/skills/symlink_<name>
  ```
- **Remove a skill**: delete both, run `chezmoi apply`, then delete what `dotplan` lists as extra. chezmoi doesn't delete files on its own.

`dotplan` also lists subagents, MCP servers and plugins that were added outside this repo. Every skill and plugin is listed to the assistant in each session, so keep the ones you use.

## Security Defaults

- **Release delay**: mise, npm and pnpm skip versions published in the last 7 days, since bad releases are usually pulled by then. For an urgent fix, skip the delay for one command: `npm install --min-release-age=0 <package>`, `pnpm add --config.minimumReleaseAge=0 <package>` or `mise upgrade --minimum-release-age 0s <tool>`.
- **SSH**: key passphrases are kept in the macOS Keychain. Create a key with a passphrase (`ssh-keygen -t ed25519`), then run `ssh-add --apple-use-keychain ~/.ssh/id_ed25519` once.
- **sudo**: Touch ID is enabled in `/etc/pam.d/sudo_local`.

## Customization

### Machine-Specific Config

Edit `.chezmoi.toml.tmpl` to add machine-specific variables:

```toml
[data]
    name = "pansar1"
    email = "7646436+pansar1@users.noreply.github.com"
{{- if eq .chezmoi.hostname "work-mac" }}
    email = "work@company.com"
{{- end }}
```

Then use in templates:

```bash
# In dot_gitconfig.tmpl
[user]
    name = {{ .name }}
    email = {{ .email }}
```

### Adding New Dotfiles

```bash
# Add a file to chezmoi
chezmoi add ~/.config/nvim/init.vim

# Add a template (for platform-specific content)
chezmoi add --template ~/.config/some-tool/config
```

## Topics

Configuration is organized by topic for modularity:

- **zsh/** - Shell configuration, aliases, functions, plugins
- **mise/** - Runtime version manager aliases
- **rust/** - Rust version helper
- **tools/** - Individual tool configurations (zoxide, atuin, etc.)

## License

MIT

## Credits

Built with [chezmoi](https://www.chezmoi.io/) - Manage your dotfiles across multiple diverse machines, securely.
