# Dotfiles

The setup of my Macs as code, managed with chezmoi. The repo is public: no secrets, work details or private data. See `README.md` for the layout.

## Making changes

- Every difference between the repo and the Mac is a decision: add it here or remove it there. `scripts/dot plan` (alias `dotplan`) lists them without changing anything; `scripts/dot apply` (alias `dotapply`) fixes what the repo can fix and reports ok, changed and failed.
- Edit files here, not in the home folder. Preview with `chezmoi diff`, then run `dotapply`.
- chezmoi doesn't delete files. After removing one here, remove it from the Mac too.
- Languages and dev tools go in `dot_config/mise/config.toml.tmpl`, apps and system tools in `Brewfile.tmpl`. Don't install anything globally by hand.
- Templates must render for both `work` and `personal` machines, and on Linux, where CI runs shellcheck.
- Anything that needs a click or a sign-in goes in the README's new Mac checklist.

## Good to know

- mise, npm and pnpm skip versions newer than 7 days. Don't work around that without asking.
- `rm` is an alias for `trash`, `cat` for `bat` and `ls` for `eza`. Use `/bin/ls` and the like when you need standard output.
- I'm learning the terminal. Show the command you'd use with a short comment, and suggest an alias or a modern alternative when it helps.
