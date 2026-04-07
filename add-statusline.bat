@echo off
setlocal

set "SCRIPT_DIR=%~dp0"
set "SETTINGS_DIR=%SCRIPT_DIR%.claude"
set "SETTINGS_FILE=%SETTINGS_DIR%\settings.json"

if not exist "%SETTINGS_DIR%" mkdir "%SETTINGS_DIR%"

set "PYTHON="
where python3 >nul 2>&1 && set "PYTHON=python3"
if not defined PYTHON (
    where python >nul 2>&1 && set "PYTHON=python"
)
if not defined PYTHON (
    echo Error: python is required but not found. >&2
    exit /b 1
)

%PYTHON% "%SCRIPT_DIR%_statusline_helper.py" "%SETTINGS_FILE%"

endlocal
