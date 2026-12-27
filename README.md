# Flick Home preview

Use BUILD-WINDOWS.bat from a Windows x64 machine with the Rust MSVC toolchain, C++ build tools and Windows SDK, Node.js with npm, and WebView2. The first build fetches locked build dependencies. The executable embeds the frontend, Inter and Barlow Condensed. No development server is required.

The root crate is the Rust library. src/session.rs owns capture orchestration and emits notices. home/src/ binds the core to Tauri 2, the Windows clipboard, the tray, and scoped local media access. home/main.tsx, style.css and effects.tsx implement Home.

Open Home alongside classic Flick for library-only review. Exit classic Flick from its tray before launching Home for capture. Ctrl+K opens commands including Reduce motion, Refresh library and Exit Flick. Minimise and Close release the window to the tray. Motion is enabled by default in this preview. A game from the configured list can send an unfocused Home to the tray. Reopen it via the lime icon.

The app reads existing Flick settings and clips. Favourites rename real files. Preview copies go to %LOCALAPPDATA%\Flick\Preview, independent of the recording storage limit. Optional games.json beside settings.json maps filenames without the Fav- prefix to game names. Older untagged clips appear under My clips. The preview uses verified FFmpeg to make H.264 viewing copies, leaving source quality unchanged. Use Share to copy an original or open it externally.

This is the Home checkpoint. Edit currently offers quick trim. The timeline, settings deck and onboarding are pending review. Keep the previous installed version for configuration. The main branch preserves the old native interface. Do not distribute this preview as an update.
