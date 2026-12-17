@echo off
title Suite Financiera BEL - Sincronizando PostgreSQL
echo ===================================================
echo   SUITE FINANCIERA BEL - ACTUALIZACION DE DATOS SQL
echo ===================================================
echo.
cd /d "%~dp0"
python actualizar_datos.py
echo.
if %ERRORLEVEL% EQU 0 (
    echo Sincronizacion exitosa. Ya puede recargar index.html en su navegador.
) else (
    echo Ocurrio un error al conectar con PostgreSQL. Revise conexion.py o la red.
)
pause
