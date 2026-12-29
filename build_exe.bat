@echo off
rem ============================================================================
rem  Builds f5overlay.exe (no Python needed to RUN the result). Build it on Windows.
rem  Works with any installed Python 3.9+: it fetches its own Python 3.13 (via uv) into build_venv for the build.
rem  Result: dist_exe\f5overlay.exe   -> one file; it creates its f5_overlay.ini next to itself.
rem  Your f5_overlay.ini is NOT copied: it can hold your login. Copy it over yourself if you want your settings.
rem ============================================================================
setlocal
cd /d "%~dp0"
set "PY0=py"
where py >nul 2>nul || set "PY0=python"
echo [1/3] preparing an isolated build environment...
%PY0% -m pip install --user --quiet uv || goto :fail
%PY0% -m uv venv "%~dp0build_venv" --python 3.13 --clear || goto :fail
set "PY=%~dp0build_venv\Scripts\python.exe"
%PY0% -m uv pip install --python "%PY%" pyinstaller numpy || goto :fail
echo [2/3] building the exe (takes a few minutes)...
set PYTHONDONTWRITEBYTECODE=1
"%PY%" -m PyInstaller --noconfirm --clean --onefile --console --name f5overlay --distpath "%~dp0dist_exe" --workpath "%~dp0build_tmp" --specpath "%~dp0build_tmp" "%~dp0f5_overlay.py" || goto :fail
echo [3/3] cleaning up...
rmdir /S /Q build_tmp 2>nul
rmdir /S /Q build_venv 2>nul
echo.
echo Done:  dist_exe\f5overlay.exe
pause
exit /b 0
:fail
echo.
echo BUILD FAILED - see the messages above.
pause
exit /b 1
