@echo off
rem Opens Dodgy Diagrams in its own Edge window. Nothing is installed.
set "APP=%~dp0Dodgy Diagrams.html"
if not exist "%APP%" goto unzip
start "" msedge --app="file:///%~dp0Dodgy%%20Diagrams.html" --window-size=1400,900
if errorlevel 1 start "" "%APP%"
exit /b

:unzip
echo.
echo  Almost there: this is still inside the ZIP.
echo  Close it, right-click the ZIP, choose Extract All, then start this file from the new folder.
echo.
pause
