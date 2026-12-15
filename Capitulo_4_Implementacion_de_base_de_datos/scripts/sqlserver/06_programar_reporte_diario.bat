@echo off
REM ============================================================================
REM PROYECTO: AgriTech (AgroProyecciones)
REM ARCHIVO:  06_programar_reporte_diario.bat
REM DESCRIPCION: Ejecuta el proceso diario de la base AgriTechDB:
REM   1. dbo.sp_Generar_Alertas_Programadas (partos proximos, actividades
REM      vencidas y ciclos atrasados)
REM   2. dbo.sp_Generar_Reporte_Diario (resumen por empresa en Reporte_Diario)
REM
REM SQL Server Express no incluye SQL Server Agent, por eso el proceso se
REM programa con el Programador de tareas de Windows. Para crear la tarea
REM (todos los dias a las 06:00), ejecutar una vez en una consola:
REM
REM   schtasks /Create /SC DAILY /ST 06:00 /TN "AgriTech_ReporteDiario" /TR "\"RUTA_COMPLETA\06_programar_reporte_diario.bat\""
REM
REM Para probarla sin esperar:   schtasks /Run /TN "AgriTech_ReporteDiario"
REM Para eliminarla:             schtasks /Delete /TN "AgriTech_ReporteDiario" /F
REM
REM Cambiar SERVIDOR si la instancia no es la predeterminada (por ejemplo,
REM localhost\SQLEXPRESS).
REM ============================================================================

set SERVIDOR=localhost
set BASE=AgriTechDB
set CARPETA_LOG=%~dp0logs

if not exist "%CARPETA_LOG%" mkdir "%CARPETA_LOG%"

for /f %%i in ('powershell -NoProfile -Command "Get-Date -Format yyyy-MM-dd"') do set FECHA=%%i

sqlcmd -S %SERVIDOR% -E -d %BASE% -b -I -W ^
  -Q "EXEC dbo.sp_Generar_Alertas_Programadas; EXEC dbo.sp_Generar_Reporte_Diario;" ^
  -o "%CARPETA_LOG%\reporte_%FECHA%.log"

if errorlevel 1 (
    echo [%FECHA%] ERROR al generar el reporte diario. Revisar %CARPETA_LOG%\reporte_%FECHA%.log
    exit /b 1
)

echo [%FECHA%] Reporte diario generado. Detalle en %CARPETA_LOG%\reporte_%FECHA%.log
exit /b 0
