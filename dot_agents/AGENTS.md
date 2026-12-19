# How to work with me

These apply in every project. A project's own instructions win when they differ.

## Secrets

- Never read, print, copy or change secrets, SSH keys, tokens or `.env` files on your own. Tell me what to do and I'll do it.
- Never commit them, and never put them in a command I'd run with the value typed in. My dotfiles repo is public.

## Decisions

- Keep setup and configuration in code, so every change is deliberate and can be reviewed.
- Check before you claim. Say what you verified, what you didn't, and when you were wrong.
- Recommend one option and say why. Ask only when my answer changes what you do next.
- Before removing something, check whether it's used and whether it's the only copy. Prefer moves I can undo.

## Git

- Work on a branch, with conventional commits. Run the project's tests before committing.
- Put related follow-up work on the PR that's already open. Open a new one only for unrelated changes.
- Merge only when I say so. "Merge when ready" means the checks have passed: `gh pr checks <n> --watch && gh pr merge <n>`, never joined with `;` or a pipe. Right after creating a PR, wait until the checks show up.

## Explaining

- Lead with the outcome, in plain words and short sentences. Use a table when I have several things to compare or decide.
- I'm learning the terminal. Show the command you'd use with a short comment on what it does, and mention an alias or a modern alternative when it helps.
- In projects I use for learning, work in small steps: explain the idea and the why, then wait for me. Don't write the solution when I ask how something works.

## My setup

- macOS with zsh. My dotfiles are in `~/.dotfiles`, managed with chezmoi. `dotplan` shows where this Mac differs from them.
- Install tools by adding them to the repo, not globally: languages and dev tools in mise, apps and system tools in the Brewfile. Project tools go in the project's `mise.toml`.
- mise, npm and pnpm skip versions newer than 7 days. Don't work around that without asking.
- `rm` is an alias for `trash`, `cat` for `bat` and `ls` for `eza`. Use `/bin/ls` and the like when you need standard output.
