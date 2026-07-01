@echo off
setlocal
set "GODOT=%LOCALAPPDATA%\Microsoft\WinGet\Packages\GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe\Godot_v4.7-stable_win64.exe"
if not exist "%GODOT%" (
    echo Godot 4.7 not found. Run: winget install GodotEngine.GodotEngine
    pause
    exit /b 1
)
start "" "%GODOT%" --editor "%~1"
