@echo off
setlocal
REM Batch 23: Test 23 - App Center Swipe/Scroll Test
REM Requires Python + ADB since Maestro scroll doesn't work on App Center

SET "PROJECT_DIR=C:\Automation\app_center_prod"
SET "REPORT_FILE=%PROJECT_DIR%\test_report.txt"
SET "LOG_BASE=C:\Users\LilachMor\.maestro\tests"

set DEVICE=%1
if not "%DEVICE%"=="" goto :start_test

REM Auto-detect device
echo No device specified, auto-detecting...
for /f "tokens=1" %%D in ('adb devices ^| findstr "device$"') do (
    set DEVICE=%%D
    goto :device_found
)

if "%DEVICE%"=="" (
    echo ERROR: No device found. Please connect a device.
    ENDLOCAL & EXIT /B 1
)

:device_found
echo Found device: %DEVICE%

:start_test
echo Running Test 23: App Center Swipe/Scroll Test

SET "FAILED_YAML=%PROJECT_DIR%\23_steps\23a_login.yaml"

REM Step 23a: Login to App Center
call maestro --device %DEVICE% test "%PROJECT_DIR%\23_steps\23a_login.yaml"
if %ERRORLEVEL% neq 0 goto :test23_failed

REM Featured page scroll
python "%PROJECT_DIR%\23_steps\23b_featured_scroll.py" %DEVICE%
if %ERRORLEVEL% neq 0 (
    SET "FAILED_YAML=Python featured scroll"
    goto :test23_failed
)

REM Switch to Essential Apps tab
SET "FAILED_YAML=%PROJECT_DIR%\23_steps\23b_tap_essential.yaml"
call maestro --device %DEVICE% test "%PROJECT_DIR%\23_steps\23b_tap_essential.yaml"
if %ERRORLEVEL% neq 0 goto :test23_failed

REM Essential Apps scroll + swipes
python "%PROJECT_DIR%\23_steps\23b_essential_scroll.py" %DEVICE%
if %ERRORLEVEL% neq 0 (
    SET "FAILED_YAML=Python essential scroll"
    goto :test23_failed
)

REM Switch to Categories tab
SET "FAILED_YAML=%PROJECT_DIR%\23_steps\23b_tap_categories.yaml"
call maestro --device %DEVICE% test "%PROJECT_DIR%\23_steps\23b_tap_categories.yaml"
if %ERRORLEVEL% neq 0 goto :test23_failed

REM Categories page scroll
python "%PROJECT_DIR%\23_steps\23b_categories_scroll.py" %DEVICE%
if %ERRORLEVEL% neq 0 (
    SET "FAILED_YAML=Python categories scroll"
    goto :test23_failed
)

REM Switch back to Featured tab
SET "FAILED_YAML=%PROJECT_DIR%\23_steps\23b_tap_featured.yaml"
call maestro --device %DEVICE% test "%PROJECT_DIR%\23_steps\23b_tap_featured.yaml"
if %ERRORLEVEL% neq 0 goto :test23_failed

REM Step 23c: Logout
SET "FAILED_YAML=%PROJECT_DIR%\23_steps\23c_logout.yaml"
call maestro --device %DEVICE% test "%PROJECT_DIR%\23_steps\23c_logout.yaml"
if %ERRORLEVEL% neq 0 goto :test23_failed

echo PASSED  Test 23 - App Center Swipe/Scroll >> "%REPORT_FILE%"
echo.
echo ==========================================
echo TEST 23 PASSED. Current report:
type "%REPORT_FILE%"
echo ==========================================
ENDLOCAL & EXIT /B 0

:test23_failed
echo FAILED  Test 23 - App Center Swipe/Scroll >> "%REPORT_FILE%"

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
echo TEST 23 FAILED. Current report:
type "%REPORT_FILE%"
echo ==========================================
ENDLOCAL & EXIT /B 1
