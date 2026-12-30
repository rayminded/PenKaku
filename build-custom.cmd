@echo off
setlocal
cd /d "%~dp0"
set CARGO_PROFILE_RELEASE_LTO=false
set CARGO_PROFILE_RELEASE_CODEGEN_UNITS=16
cargo build --locked --release -p penkaku-gui
if errorlevel 1 goto failed
copy /y "target\release\penkaku.exe" "penkaku-custom.exe" >nul
if errorlevel 1 goto failed
echo Built penkaku-custom.exe
pause
exit /b 0
:failed
echo Build failed. Check Rust 1.98+ MSVC, Visual Studio C++ and Windows SDK.
pause
exit /b 1
