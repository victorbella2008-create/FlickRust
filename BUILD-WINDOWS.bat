@echo off
setlocal
cd /d "%~dp0"
call npm --prefix home ci || exit /b 1
call npm --prefix home run build || exit /b 1
cargo build --manifest-path home\Cargo.toml --release --locked || exit /b 1
echo Built home\target\release\flick-home.exe
