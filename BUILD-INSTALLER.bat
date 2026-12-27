@echo off
setlocal
cd /d "%~dp0"
if not exist Flick.exe exit /b 1
cargo build --manifest-path setup\Cargo.toml --release || exit /b 1
copy /y Flick.exe setup\target\release\flick.exe || exit /b 1
setup\target\release\flick-pack.exe setup\target\release\flick-setup.exe Flick-Setup.exe || exit /b 1
echo Built Flick-Setup.exe
