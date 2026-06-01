@echo off
setlocal
REM Test 24: Download and Uninstall External Apps
REM Uses Python + ADB for swipe since Maestro scroll doesn't work on search results

SET "PROJECT_DIR=C:\Automation\app_center_prod"
SET "REPORT_FILE=%PROJECT_DIR%\test_report.txt"
SET "LOG_BASE=C:\Users\LilachMor\.maestro\tests"

REM Auto-detect device or use provided argument
if "%1"=="" (
    for /f "tokens=1" %%D in ('adb devices ^| findstr "device$"') do set DEVICE=%%D
) else (
    set DEVICE=%1
)
if "%DEVICE%"=="" (
    echo ERROR: No device found. Please connect a device.
    ENDLOCAL & EXIT /B 1
)

echo ==========================================
echo Test 24: External Apps - Login and Search
echo Device: %DEVICE%
echo ==========================================

SET "FAILED_YAML=%PROJECT_DIR%\24_external_steps\24_part1_login_search.yaml"

echo [1/2] Running Part 1 - Login and search for Google...
call maestro --device %DEVICE% test "%PROJECT_DIR%\24_external_steps\24_part1_login_search.yaml"
if %ERRORLEVEL% neq 0 goto :test24_failed

echo [2/2] Running Part 2 - Assert Google visible...
SET "FAILED_YAML=%PROJECT_DIR%\24_external_steps\24_part2_assert_google.yaml"
call maestro --device %DEVICE% test "%PROJECT_DIR%\24_external_steps\24_part2_assert_google.yaml"
if %ERRORLEVEL% neq 0 goto :test24_failed

echo PASSED  Test 24 - External Apps >> "%REPORT_FILE%"
echo.
echo ==========================================
echo TEST 24 PASSED. Current report:
type "%REPORT_FILE%"
echo ==========================================
ENDLOCAL & EXIT /B 0

:test24_failed
echo FAILED  Test 24 - External Apps >> "%REPORT_FILE%"

FOR /F "delims=" %%D IN ('dir /b /ad /o-d "%LOG_BASE%"') DO (
    SET "LATEST_LOG_DIR=%%D"
    GOTO :found_log
)
:found_log

IF EXIST "%FAILED_YAML%" (
    powershell -ExecutionPolicy Bypass -File "%PROJECT_DIR%\extract_failure.ps1" ^
        -LogFile "%LOG_BASE%\%LATEST_LOG_DIR%\maestro.log" ^
        -YamlFile "%FAILED_YAML%" ^
        -ReportFile "%REPORT_FILE%"
)

call maestro test "%PROJECT_DIR%\cleanup_after_failure.yaml"

echo.
echo ==========================================
echo TEST 24 FAILED. Current report:
type "%REPORT_FILE%"
echo ==========================================
ENDLOCAL & EXIT /B 1
