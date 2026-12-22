---
name: Do not commit/push without permission
description: Always let the user check changes locally before committing and pushing to GitHub
type: feedback
originSessionId: 1e48194d-0dec-4d49-a994-16830b4eb208
---
Do not commit and push changes without explicit permission from the user.

**Why:** The user wants to preview changes locally before they go live on GitHub Pages. Pushing untested changes to production is frustrating.

**How to apply:** After making code changes, open the file locally for preview. Wait for the user to confirm before running `git commit` and `git push`.
