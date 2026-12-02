---
name: review-gameplay
description: Check gameplay logic for actionable bugs
agent: agent
argument-hint: file or behavior to review
---

Review the gameplay file or behavior specified by the user.
If none is specified, review the game's main entry point.

Check:
- Movement and combat.
- Coin collection and floor progression.
- Healing limits.
- Game-over and restart behavior.

Read the relevant code before making claims.
Do not modify files.

For each bug, provide:
1. File and line reference.
2. Steps to reproduce.
3. Expected versus actual behavior.
4. Suggested fix.

If no bugs are found, say so and list anything you could
not verify. Do not claim to have run tests unless you did.