@echo off
setlocal
cd /d "%~dp0"
call BUILD-RELEASE.bat || exit /b 1
call BUILD-INSTALLER.bat || exit /b 1
echo Release assets: Flick.exe Flick.sig Flick-Setup.exe
