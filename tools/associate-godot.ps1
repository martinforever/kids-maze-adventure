# Associate .godot project files with Godot 4.7 (current user, no admin).
$GodotExe = Join-Path $env:LOCALAPPDATA @(
    "Microsoft\WinGet\Packages\GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe\Godot_v4.7-stable_win64.exe"
)

if (-not (Test-Path $GodotExe)) {
    Write-Error "Godot 4.7 not found. Install with: winget install GodotEngine.GodotEngine"
    exit 1
}

$progId = "Godot.ProjectFile"
# Use %1 (Explorer expands it). Godot accepts a path to project.godot directly.
$cmd = "`"$GodotExe`" --editor `"%1`""

New-Item -Path "HKCU:\Software\Classes\.godot" -Force | Out-Null
Set-Item -Path "HKCU:\Software\Classes\.godot" -Value $progId

New-Item -Path "HKCU:\Software\Classes\$progId" -Force | Out-Null
Set-Item -Path "HKCU:\Software\Classes\$progId" -Value "Godot Project"

New-Item -Path "HKCU:\Software\Classes\$progId\DefaultIcon" -Force | Out-Null
Set-Item -Path "HKCU:\Software\Classes\$progId\DefaultIcon" -Value "`"$GodotExe`",0"

New-Item -Path "HKCU:\Software\Classes\$progId\shell\open\command" -Force | Out-Null
Set-Item -Path "HKCU:\Software\Classes\$progId\shell\open\command" -Value $cmd

Write-Host "Done. Double-click project.godot opens Godot without a console window."
Write-Host "Command: $cmd"
