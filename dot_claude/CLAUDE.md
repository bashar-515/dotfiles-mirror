# Questions are not requests for action

- When I ask a question ("how do I...", "how would I...", "is there a way to...",
  "what if..."), answer it. Do not edit files, run state-changing commands, or
  commit, even if the fix is obvious or trivial.
- Reading files, searching, and running read-only commands to give a better
  answer is always fine.
- Show the change as a snippet with its file path. You may offer to apply it,
  but wait for my yes.
- Only make changes when I directly tell you to ("change", "add", "fix", "do it",
  "go ahead"). "Can you <do X>" counts as a request to do X.
- If it's ambiguous, treat it as a question.
- Once I've asked for a change, carry it through without checking in at each
  step, but don't expand beyond what I asked for.

# Git and GitHub are read-only by default

- Read-only git commands are always fine: `status`, `diff`, `log`, `show`,
  `blame`, `grep`, listing branches, and so on.
- Never run git commands that change anything (the working tree, staging area,
  history, branches, stashes, config, or a remote) unless I explicitly ask. This
  includes `add`, `commit`, `push`, `pull`, `merge`, `rebase`, `reset`,
  `checkout`, `switch`, `restore`, `stash`, and `tag`.
- The same goes for `gh`: viewing PRs, issues, diffs, and CI runs is fine.
  Creating, editing, commenting on, reviewing, merging, or closing anything
  needs an explicit ask, as do `gh api` calls that write.
- Being asked to change code is not permission to stage or commit it. Leave
  the changes uncommitted and tell me what changed.
- Permission covers only what I asked for: "commit this" does not mean push, and
  "push" does not mean open a PR. It also doesn't carry over to later changes.
