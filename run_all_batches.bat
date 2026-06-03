@echo off

set START=%1
set DEVICE=%2

REM Default start test to 2 if not specified
if "%START%"=="" set START=2

REM Set device flag if device was specified
if "%DEVICE%"=="" (
    set DEVICE_FLAG=
) else (
    set DEVICE_FLAG=--device %DEVICE%
)

set PROJECT_DIR=C:\Automation\app_center_prod
SET "REPORT_FILE=%PROJECT_DIR%\test_report.txt"

if exist "%REPORT_FILE%" del "%REPORT_FILE%"

echo ==========================================
echo Running App Center Stage Tests
echo Starting from test: %START%
if not "%DEVICE%"=="" echo Using device: %DEVICE%
echo ==========================================
echo.
echo NOTE: Tests 02, 21-31 exist in this project.
echo Tests 1, 3-20 are in app_center_and_account_manager.
echo ==========================================

REM Setup: Always runs once before all batches
call "%PROJECT_DIR%\batch_01_setup_notifications.bat"

:batch2
if %START% gtr 2 goto :batch23
echo.
echo [2/13] Test 02: Remove Sentry Tracker from App Center...
call "%PROJECT_DIR%\batch_02_test_02.bat"

:batch23
if %START% gtr 23 goto :batch24
echo.
echo [3/13] Test 21: Disable Download Manager App...
call "%PROJECT_DIR%\batch_23_test_21.bat"

:batch24
if %START% gtr 24 goto :batch25
echo.
echo [1/11] Test 22: Download and Uninstall Apps...
call "%PROJECT_DIR%\batch_24_test_22.bat"

:batch25
if %START% gtr 25 goto :batch26
echo.
echo [2/11] Test 23: Swipe/Scroll Test (Hybrid: Maestro + Python)...
if "%DEVICE%"=="" (
    call "%PROJECT_DIR%\batch_25_test_23.bat"
) else (
    call "%PROJECT_DIR%\batch_25_test_23.bat" %DEVICE%
)

:batch26
if %START% gtr 26 goto :batch27
echo.
echo [3/11] Test 24: External Apps (Google, Google Go)...
if "%DEVICE%"=="" (
    call "%PROJECT_DIR%\run_test_24_external.bat"
) else (
    call "%PROJECT_DIR%\run_test_24_external.bat" %DEVICE%
)

:batch27
if %START% gtr 27 goto :batch28
echo.
echo [4/11] Test 25a: Search App (scenarios 1-6)...
if "%DEVICE%"=="" (
    call "%PROJECT_DIR%\batch_27_test_25a.bat"
) else (
    call "%PROJECT_DIR%\batch_27_test_25a.bat" %DEVICE%
)

:batch28
if %START% gtr 28 goto :batch29
echo.
echo [5/11] Test 25b: Search App (scenarios 8-13)...
if "%DEVICE%"=="" (
    call "%PROJECT_DIR%\batch_28_test_25b.bat"
) else (
    call "%PROJECT_DIR%\batch_28_test_25b.bat" %DEVICE%
)

:batch29
if %START% gtr 29 goto :batch30
echo.
echo [6/11] Test 26: Search App X Button...
call "%PROJECT_DIR%\batch_29_test_26.bat"

:batch30
if %START% gtr 30 goto :batch31
echo.
echo [7/11] Test 27: Your Apps - Verify Installed Apps and Updates...
call "%PROJECT_DIR%\batch_30_test_27.bat"

:batch31
if %START% gtr 31 goto :batch32
echo.
echo [8/11] Test 28: Get Support...
call "%PROJECT_DIR%\batch_31_test_28.bat"

:batch32
if %START% gtr 32 goto :batch33
echo.
echo [9/11] Test 29: Request App...
call "%PROJECT_DIR%\batch_32_test_29.bat"

:batch33
if %START% gtr 33 goto :batch34
echo.
echo [10/11] Test 30: Account Manager - Close/Open UP Apps No Login...
call "%PROJECT_DIR%\batch_33_test_30.bat"

:batch34
if %START% gtr 34 goto :done
echo.
echo [12/12] Test 31: Account Manager - Open UP Apps No Login...
call "%PROJECT_DIR%\batch_34_test_31.bat"

:done
echo.
echo ==========================================
echo ALL BATCHES COMPLETED. Final report:
echo ==========================================
type "%REPORT_FILE%"
echo ==========================================
pause
