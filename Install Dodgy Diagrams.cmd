@echo off
rem Creates "Dodgy Diagrams" shortcuts on your Desktop and in the Start menu.
rem Run once (double-click). It opens Dodgy Diagrams; then right-click its icon on the taskbar and choose "Pin to taskbar".
rem (Pinning the open window, not the Start menu entry, keeps one taskbar icon instead of two.)
rem Old "Visual Notes" shortcuts (the app's name before v0.14.0) are removed, because the file they opened no longer exists.
rem Nothing is installed: the shortcut just opens Dodgy Diagrams.html in a slim Edge app window.

set "VN_HTML=%~dp0Dodgy Diagrams.html"
set "VN_ICON=%~dp0Dodgy Diagrams.ico"

powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$edge = (Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\App Paths\msedge.exe' -ErrorAction SilentlyContinue).'(default)';" ^
  "if (-not $edge) { $edge = (Get-ItemProperty 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\App Paths\msedge.exe' -ErrorAction SilentlyContinue).'(default)' };" ^
  "if (-not $edge) { foreach ($p in @(\"${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe\", \"$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe\")) { if (Test-Path $p) { $edge = $p; break } } };" ^
  "if (-not $edge) { Write-Host 'Could not find Microsoft Edge.'; exit 1 };" ^
  "$url = ([System.Uri]$env:VN_HTML).AbsoluteUri;" ^
  "$sh = New-Object -ComObject WScript.Shell;" ^
  "$targets = @([Environment]::GetFolderPath('Desktop'), (Join-Path ([Environment]::GetFolderPath('Programs')) ''));" ^
  "foreach ($dir in $targets) { $old = Join-Path $dir 'Visual Notes.lnk'; if (Test-Path -LiteralPath $old) { Remove-Item -LiteralPath $old -Force; Write-Host ('Removed the old Visual Notes shortcut from ' + $dir) } };" ^
  "foreach ($dir in $targets) { $lnk = $sh.CreateShortcut((Join-Path $dir 'Dodgy Diagrams.lnk')); $lnk.TargetPath = $edge; $lnk.Arguments = '--app=\"' + $url + '\" --window-size=1400,900'; $lnk.IconLocation = $env:VN_ICON + ',0'; $lnk.WorkingDirectory = (Split-Path $env:VN_HTML); $lnk.Description = 'Dodgy Diagrams'; $lnk.Save() };" ^
  "Write-Host 'Done. Dodgy Diagrams is on your Desktop and in the Start menu.'; Write-Host 'Opening Dodgy Diagrams now.'; Start-Process -FilePath $edge -ArgumentList ('--app=\"' + $url + '\" --window-size=1400,900');" ^
  "Write-Host ''; Write-Host 'To keep ONE taskbar icon:'; Write-Host ' 1. If an old Visual Notes or Dodgy Diagrams icon is pinned, right-click it > Unpin from taskbar.'; Write-Host ' 2. Right-click the Dodgy Diagrams icon of the window that just opened > Pin to taskbar.'"

echo.
pause
