@echo off
echo ======================================================
echo Iniciando Microservicios Backend - Junta de Vecinos
echo ======================================================

start "Usuarios Service (8083)" cmd /k "%~dp0run_usuarios.bat"
start "Reservas Service (8081)" cmd /k "%~dp0run_reservas.bat"
start "Finanzas Service (8082)" cmd /k "%~dp0run_finanzas.bat"

echo.
echo Los 3 microservicios se estan iniciando en ventanas independientes.
echo.
