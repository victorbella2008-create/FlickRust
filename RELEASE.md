# Flick v0.19.0 — Updater reliability

- Update installation now runs in a separate process and waits for Flick to exit before replacing the executable.
- Failed launches trigger an attempted rollback.
- Detailed diagnostics are written to `%LOCALAPPDATA%\Flick\update.log`.
- Existing signed-release verification is unchanged.

Older versions may need a one-time manual update. This source revision requires a Windows build and update test before publication.
