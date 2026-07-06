# /pr - Create Pull Request

Create a pull request for the current branch with a generated summary.

## Instructions

1. First, check the current git state:
   - Verify we're not on main/master branch
   - Check for uncommitted changes
   - Get the list of commits since branching from main

2. **Never reuse a branch name from a merged PR.** Pushing to a branch after its PR already merged just updates a stale remote ref, it does not open a new PR, and this has caused repeat confusion before. Before pushing:
   - `git fetch origin main && git rebase origin/main`
   - If this branch previously had a PR that merged, create a fresh branch with a distinct name (e.g. `feat/thing-retries`, not `feat/thing` again)

3. Generate a PR title and description:
   - Analyze the commits and changed files
   - Write a clear, concise title (under 70 chars)
   - Write a summary of what changed and why
   - Include a test plan section

4. Create the PR using GitHub CLI:
   ```bash
   gh pr create --title "title" --body "description"
   ```

5. Report the PR URL when complete

## PR Description Template
```
## Summary
- Brief bullet points of what changed

## Test plan
- How to verify the changes work

Generated with Claude Code
```
