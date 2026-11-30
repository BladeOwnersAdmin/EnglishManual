@echo off
setlocal
title Electronic Technical Manual

pushd "%~dp0"
if errorlevel 1 goto nofolder
if not exist "serve.py" goto nofile

rem Find a Python that really runs (the Microsoft Store placeholder fails this test)
set "TEST=import sys; sys.exit(sys.version_info < (3, 7))"
set "PY="

py -3 -c "%TEST%" >nul 2>nul && set "PY=py -3"
if defined PY goto run

python -c "%TEST%" >nul 2>nul && set "PY=python"
if defined PY goto run

python3 -c "%TEST%" >nul 2>nul && set "PY=python3"
if defined PY goto run

echo.
echo Python 3.7 or later is required, and was not found on this computer.
echo.
echo 1. Install it from https://www.python.org/downloads/
echo 2. Tick "Add python.exe to PATH" during the installation.
echo 3. Run this file again.
echo.
pause
exit /b 1

:run
%PY% serve.py
set "RC=%errorlevel%"
if "%RC%"=="0" exit /b 0
echo.
echo The manual stopped. Exit code: %RC%
echo If there is an error message above, it shows the reason.
echo.
pause
exit /b %RC%

:nofile
echo.
echo serve.py was not found next to this file.
echo If you opened this from inside a zip, extract the whole folder first.
echo.
pause
exit /b 1

:nofolder
echo.
echo Could not open the manual's folder:
echo "%~dp0"
echo.
pause
exit /b 1
