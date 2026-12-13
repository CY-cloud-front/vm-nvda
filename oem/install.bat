@echo off
rem Runs once, at the end of the automatic Windows install.
rem Downloads NVDA and installs it silently.

set NVDA_VERSION=2026.3.2
set NVDA_URL=https://download.nvaccess.org/releases/%NVDA_VERSION%/nvda_%NVDA_VERSION%.exe

curl.exe -L -o "%TEMP%\nvda.exe" "%NVDA_URL%"
"%TEMP%\nvda.exe" --install-silent
del "%TEMP%\nvda.exe"

rem Desktop shortcuts to the demo sites, for every user.
copy /Y "%~dp0*.url" "C:\Users\Public\Desktop\"
