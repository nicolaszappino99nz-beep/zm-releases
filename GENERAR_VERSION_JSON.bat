@echo off
REM === Genera version.json firmado para publicar una actualizacion de ZMCUMMNS_COMP ===
cd /d "%~dp0"
setlocal

set "PY="
py -3 --version >nul 2>&1 && set "PY=py -3"
if not defined PY python --version >nul 2>&1 && set "PY=python"
if not defined PY (
    echo No se encontro Python. Instalalo desde https://www.python.org/downloads/ ^(tilda "Add python.exe to PATH"^).
    pause
    exit /b 1
)

%PY% -m pip install --disable-pip-version-check cryptography >nul 2>&1

echo.
echo ========= Publicar actualizacion de ZMCUMMNS_COMP =========
echo.
set "VER="
set /p "VER=1) Version nueva (ej: 2.3.1): "
echo.
set "URL="
set /p "URL=2) URL publica del .exe (ej: https://academiazmelectronica.com/zm/ZMCUMMNS_COMP_2.3.1.exe): "
echo.
echo 3) Arrastra aca el .exe nuevo y apreta Enter:
set "EXE="
set /p "EXE="
set "EXE=%EXE:"=%"
echo.
%PY% firmar_update.py "%VER%" "%URL%" "%EXE%"
echo.
echo Si se creo "version.json", subilo a tu web JUNTO con el .exe nuevo.
pause
