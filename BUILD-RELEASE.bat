@echo off
setlocal
cd /d "%~dp0"
call BUILD-WINDOWS.bat || exit /b 1
copy /y home\target\release\flick-home.exe Flick.exe || exit /b 1
cargo run --locked --release --example sign -- Flick.exe || exit /b 1
echo Upload Flick.exe and Flick.sig to GitHub release v0.20.0.
