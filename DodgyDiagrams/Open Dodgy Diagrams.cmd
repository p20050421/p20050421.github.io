@echo off
rem Opens Dodgy Diagrams in a slim Edge app window (no install needed).
start "" msedge --app="file:///%~dp0Dodgy%%20Diagrams.html" --window-size=1400,900
