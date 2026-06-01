@echo off
echo ====================================
echo Running Test 27: Your Apps
echo ====================================

SET "REPORT_FILE=%~dp0test_report.txt"
SET "YAML_FILE=%~dp027_app_center_your_apps.yaml"
SET "LOG_BASE=C:\Users\LilachMor\.maestro\tests"

maestro test "%YAML_FILE%"

IF %ERRORLEVEL% NEQ 0 (
    echo FAILED  Test 27 - Your Apps >> "%REPORT_FILE%"

    FOR /F "delims=" %%D IN ('dir /b /ad /o-d "%LOG_BASE%"') DO (
        SET "LATEST_LOG_DIR=%%D"
        GOTO :found_log
    )
    :found_log

    powershell -ExecutionPolicy Bypass -File "%~dp0extract_failure.ps1" ^
        -LogFile "%LOG_BASE%\%LATEST_LOG_DIR%\maestro.log" ^
        -YamlFile "%YAML_FILE%" ^
        -ReportFile "%REPORT_FILE%"

    maestro test "%~dp0cleanup_after_failure.yaml"
) ELSE (
    echo PASSED  Test 27 - Your Apps >> "%REPORT_FILE%"
)

echo.
echo ====================================
echo Test 27 completed. Current report:
echo ====================================
type "%REPORT_FILE%"
echo ====================================
echo.
