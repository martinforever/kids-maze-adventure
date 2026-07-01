$GodotExe = Join-Path $env:LOCALAPPDATA "Microsoft\WinGet\Packages\GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe\Godot_v4.7-stable_win64.exe"
$ProjectRoot = Split-Path $PSScriptRoot -Parent

if (-not (Test-Path $GodotExe)) {
    Write-Error "Godot 4.7 not found. Install with: winget install GodotEngine.GodotEngine"
    exit 1
}

& $GodotExe --path $ProjectRoot --editor
