@echo off
setlocal

SET "PROJECT_DIR=C:\Automation\app_center_prod"
SET "REPORT_FILE=%PROJECT_DIR%\test_report.txt"
SET "LOG_BASE=C:\Users\LilachMor\.maestro\tests"

if "%1"=="" (
    for /f "tokens=1" %%D in ('adb devices ^| findstr "device$"') do set DEVICE=%%D
) else (
    set DEVICE=%1
)

echo ==========================================
echo Running Test 25b - Search App Scenarios 8-13
echo Device: %DEVICE%
echo ==========================================

SET "YAML_FILE=%PROJECT_DIR%\25b_app_center_search_app.yaml"

call maestro --device %DEVICE% test "%YAML_FILE%"
SET "TEST_EXIT=%ERRORLEVEL%"

IF "%TEST_EXIT%"=="0" (
    echo PASSED  Test 25b - Search App Scenarios 8-13 >> "%REPORT_FILE%"
    GOTO :show_report
)

echo FAILED  Test 25b - Search App Scenarios 8-13 >> "%REPORT_FILE%"

FOR /F "delims=" %%D IN ('dir /b /ad /o-d "%LOG_BASE%"') DO (
    SET "LATEST_LOG_DIR=%%D"
    GOTO :found_log
)
:found_log
powershell -ExecutionPolicy Bypass -File "%PROJECT_DIR%\extract_failure.ps1" ^
    -LogFile "%LOG_BASE%\%LATEST_LOG_DIR%\maestro.log" ^
    -YamlFile "%YAML_FILE%" ^
    -ReportFile "%REPORT_FILE%"
call maestro test "%PROJECT_DIR%\cleanup_after_failure.yaml"

:show_report
echo.
echo ==========================================
echo TEST 25b completed. Current report:
type "%REPORT_FILE%"
echo ==========================================
ENDLOCAL & EXIT /B %TEST_EXIT%
