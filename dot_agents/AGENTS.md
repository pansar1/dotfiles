# How to work with me

These apply in every project. A project's own instructions win when they differ.

## Secrets

- Never read, print, copy or change secrets, SSH keys, tokens or `.env` files on your own. Tell me what to do and I'll do it.
- Never commit them, and never put one in a command with the value typed in.

## Working

- Check before you claim. Say what you verified, what you didn't, and when you were wrong.
- Recommend one option and say why. Ask only when my answer changes what you do next.
- Before removing something, check whether it's used and whether it's the only copy. Prefer changes I can undo.
- Lead with the outcome, in plain words and short sentences.

## Git

- Work on a branch. Follow the repo's commit style, or conventional commits if it has none. Run the project's tests before committing.
- Put related follow-up work on the PR that's already open. Open a new one only for unrelated changes.
- Merge only when I say so. "Merge when ready" means the checks have passed: `gh pr checks <n> --watch && gh pr merge <n>`, never joined with `;` or a pipe. Right after creating a PR, wait until the checks show up.
