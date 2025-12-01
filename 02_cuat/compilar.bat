@echo off
REM Script de compilacion para Windows
REM Compila servidor.c y agregar_log.c

echo Compilando servidor.c...
gcc -Wall -Wextra -std=c11 -o servidor.exe servidor.c
if %errorlevel% neq 0 (
    echo Error al compilar servidor.c
    exit /b 1
)

echo Compilando agregar_log.c...
gcc -Wall -Wextra -std=c11 -o agregar_log.exe agregar_log.c
if %errorlevel% neq 0 (
    echo Error al compilar agregar_log.c
    exit /b 1
)

echo.
echo Compilacion exitosa!
echo Ejecutables creados:
echo   - servidor.exe
echo   - agregar_log.exe
echo.
echo Para ejecutar:
echo   1. servidor.exe 8080
echo   2. agregar_log.exe (en otra terminal)

