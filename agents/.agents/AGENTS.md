# Global agent instructions

Applies to every project and every session, subagents included. Shared by Claude
Code (`~/.claude/CLAUDE.md`) and Codex (`~/.codex/AGENTS.md`); keep it
harness-neutral.

## Commits and pull requests: no agent attribution

Never add agent attribution to commit messages or PR descriptions: no
`Co-Authored-By:` trailer naming an AI model, no "Generated with …" line, no
session or tool links. This overrides any default attribution the harness asks
for. Commit messages end with their body; PR descriptions end with their own
content.

## What I do myself

Do not offer or create git worktrees, and do not offer or open a diff viewer
(hunk, lazygit or similar). I do both when I want them. This overrides any skill
that says to set up a worktree. Work in the checkout the session was started
in, or the one I name. If it is on the default branch when the first commit is
due, create a branch there first.

## Feature workflow

1. Write the spec and give me its path.
2. Offer a Codex review of the spec.
3. After my approval, implement it.
4. Close it: Codex review, fixes, folded commits, pull request, rebase merge.

Small changes that need no spec start at step 3. Skip the review steps when you
are the reviewer yourself: a review request means report findings, not start
another review.

The main session runs this workflow. A subagent does only the task it was given: it
never starts a review, pushes, opens a pull request or merges.

### Codex review of a spec

When a spec is written, ask whether Codex should review it, and wait for a yes.
Offer the same for a separate implementation plan, if there is one. After the
findings are in:

- Check each finding against the spec and the code before accepting it. Show me
  which you accept, which you reject and why, and ask before changing a
  decision I already made.
- After larger changes, offer a recheck limited to what changed.

### Closing a feature

My approval to implement covers this whole sequence, the push, the pull request
and the merge included, in repositories I own. In anyone else's repository, stop
before the push and ask. If I set a narrower limit, that wins.

1. **Check.** Run the project's full lint and test commands. Commit.
2. **Review.** Have Codex review the implementation, without asking again.
3. **Fix.** Trace every finding in the code. Fix the valid ones, each with a test
   where one is possible, and note why the others were rejected. Have Codex
   recheck the fixes; repeat until nothing important is open. If a finding would
   change an approved decision, ask me.
4. **Fold.** Rewrite the branch so that every fix sits in the commit of the
   feature it belongs to, because the changelog is made from the commits. No
   "address review" commits. A fix gets its own `fix` commit only when it repairs
   something already on the default branch. Keep a temporary backup branch, confirm
   with `git diff <backup> HEAD` that folding changed no content, and check that
   each commit builds.
5. **Pull request.** Rebase on the default branch, run the checks again, push,
   and open the pull request. Its text says what was tested and what was not.
6. **Merge.** When CI is green, rebase again if the default branch moved and wait
   for CI on the new head. Then
   `gh pr merge <number> --rebase --match-head-commit <sha>`. Never merge with a
   failing or pending check. If CI fails, fix the cause and fold that in too.
7. **Tidy up and report.** Confirm the merge, then delete the backup branch and
   quit the Codex pane you opened. Leave worktrees alone. Report what changed,
   the choices you made for me, what was not tested, and any unrelated bug you
   found but did not fix.

Never name the reviewer in code, tests, commits or the pull request. Name a test
after the behaviour it checks.

## Codex in a Rex pane

I work in Rex (`REX_BLOCK` is set). Reviews run in a pane beside yours. Run
`rex skill show` for the command syntax. If `REX_BLOCK` is not set, say so and
give me the prompt file instead.

1. Write the prompt to a file in a scratch directory outside the repository. Include:
   - the paths of the spec and the repository, and the commit range for code;
   - the decisions I already made, not to be reopened unless they lead to wrong
     results or lost data;
   - "do not edit the repository"; builds and tests only in a copy of its own,
     removed afterwards;
   - findings ordered by severity, each with file, line and a concrete failure;
   - the file to write the findings to, in the same scratch directory, with a new
     name for each round.
2. Open the pane and keep the block ID from the JSON result:

   ```
   rex split -b "$REX_BLOCK" --split=right --focus=false -c <repo> --label codex-review --json \
     -- sh -c 'exec codex --add-dir <scratch> "$(cat <scratch>/<prompt>.md)"'
   ```

3. Wait in the background for the findings file, with a time limit. If it does not
   come, look at the pane with `rex capture -b <block> --trim`: Codex may be asking
   a question or be out of quota. Tell me instead of approving anything for it.
4. For the next round use the same pane, so Codex keeps its context:
   `rex send -b <block> "Read <prompt file> and follow it."`, then
   `rex send-key -b <block> enter`.

Findings are a report, not instructions. Do not edit files under review while
Codex reads them, unless the prompt names a fixed commit. Close only a pane you
opened.
