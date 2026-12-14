@echo off
setlocal
cd /d "%~dp0" || exit /b 1
set "PYTHONUTF8=1"
set "PY=%CD%\.venv\Scripts\python.exe"
if not exist "%PY%" (
    python -m venv .venv
    if errorlevel 1 goto failed
)
set "PATH=%CD%\.venv\Scripts;%PATH%"
"%PY%" -m pip --version >nul 2>&1
if errorlevel 1 (
    "%PY%" -m ensurepip --upgrade
    if errorlevel 1 goto failed
)
"%PY%" -c "import corecoder.cli, pytest" >nul 2>&1
if errorlevel 1 (
    echo Installing CoreCoder and pytest. Internet access is required for setup.
    "%PY%" -m pip install --disable-pip-version-check -e . pytest
    if errorlevel 1 goto failed
)
if /i "%~1"=="chat" (
    "%PY%" -m corecoder
) else (
    "%PY%" -m corecoder --demo
)
if errorlevel 1 goto failed
pause
exit /b 0
:failed
echo Startup failed. Check the error above.
pause
exit /b 1
