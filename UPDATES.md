# Flick 0.18.0 updates

From 0.14.0, publish the signed release first. In Flick, click Check again and then Update now. Save any replay you want to keep first.

Flick checks GitHub at startup. Click the version button to check again. Update now downloads the signed build, finishes active capture and waits for trimming before restarting. Save any wanted replay first. An incomplete download or invalid signature cancels the update. Flick keeps the previous executable at %LOCALAPPDATA%\Flick\Flick-previous.exe. On an early launch failure it attempts to restore the previous file. Relaunch manually if needed.

## Publishing

1. For this build upload the supplied Flick.exe and Flick.sig as separate assets on https://github.com/victorbella2008-create/FlickRust/releases/new with tag v0.18.0. Mark it latest and stable. The old Rust tag is treated as older.
2. For the next release edit the package version in Cargo.toml, for example to 0.18.1. From this source folder run cargo build --release to refresh Cargo.lock, then BUILD-WINDOWS.bat and cargo run --locked --release --example sign -- Flick.exe.
3. Upload the newly matched pair with the tag printed by the signer. Keep the repository and releases public. Never reuse a version for different bytes. Only sign trusted builds. The signature authenticates the exact file and tag inside Flick. It is separate from Windows Authenticode.

The raw private signing key is in %LOCALAPPDATA%\FlickReleaseKeys\FlickRust-v1.key on the original Windows account. Store an encrypted backup offline. Never publish it or put it in source control. Losing it requires a manual reinstall to trust a new key. Keep src/release.pub in the source package.



## v0.18.0 migration
Run BUILD-RELEASE.bat on the original Windows build machine with the existing signing key. Test a manual installation and an update from this build to a later signed test release before publishing. Older updaters cannot be repaired retroactively. The helper waits up to 60 seconds for the old process, retries replacement, and logs failures in update.log. A failed installation can require manually restarting Flick or restoring Flick-previous.exe. Temporary update directories may remain after failures.
