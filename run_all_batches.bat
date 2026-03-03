@echo off
setlocal

set DEVICE=UP01240500000028
set PROJECT_DIR=C:\Automation\app_center_and_account_manager
set START=%1
if "%START%"=="" set START=1

echo ==========================================
echo Running Maestro Test Batches (starting from %START%)
echo Device: %DEVICE%
echo ==========================================

if %START% gtr 1 goto :batch%START%

:batch1
echo.
echo [1/17] Running batch_01_tests_02-04...
call maestro --device %DEVICE% test "%PROJECT_DIR%\batch_01_tests_02-04.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch2
if %START% gtr 2 goto :batch%START%
echo.
echo [2/17] Running batch_02_tests_05-06...
call maestro --device %DEVICE% test "%PROJECT_DIR%\batch_02_tests_05-06.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch3
if %START% gtr 3 goto :batch%START%
echo.
echo [3/17] Running batch_03_tests_07-08...
call maestro --device %DEVICE% test "%PROJECT_DIR%\batch_03_tests_07-08.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch4
if %START% gtr 4 goto :batch%START%
echo.
echo [4/17] Running batch_04_test_09...
call maestro --device %DEVICE% test "%PROJECT_DIR%\batch_04_test_09.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch5
if %START% gtr 5 goto :batch%START%
echo.
echo [5/17] Running batch_05_test_10...
call maestro --device %DEVICE% test "%PROJECT_DIR%\batch_05_test_10.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch6
if %START% gtr 6 goto :batch%START%
echo.
echo [6/17] Running batch_06_tests_11-11b...
call maestro --device %DEVICE% test "%PROJECT_DIR%\batch_06_tests_11-11b.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch7
if %START% gtr 7 goto :batch%START%
echo.
echo [7/17] Running batch_07_tests_11c-13...
call maestro --device %DEVICE% test "%PROJECT_DIR%\batch_07_tests_11c-13.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch8
if %START% gtr 8 goto :batch%START%
echo.
echo [8/17] Running batch_08_tests_14-14b...
call maestro --device %DEVICE% test "%PROJECT_DIR%\batch_08_tests_14-14b.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch9
if %START% gtr 9 goto :batch%START%
echo.
echo [9/17] Running batch_09_tests_14c_parts1-3...
call maestro --device %DEVICE% test "%PROJECT_DIR%\batch_09_tests_14c_parts1-3.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch10
if %START% gtr 10 goto :batch%START%
echo.
echo [10/17] Running batch_10_test_14c_part4...
call maestro --device %DEVICE% test "%PROJECT_DIR%\batch_10_test_14c_part4.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch11
if %START% gtr 11 goto :batch%START%
echo.
echo [11/17] Running batch_11_test_14c_part5...
call maestro --device %DEVICE% test "%PROJECT_DIR%\batch_11_test_14c_part5.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch12
if %START% gtr 12 goto :batch%START%
echo.
echo [12/17] Running batch_12_test_14d...
call maestro --device %DEVICE% test "%PROJECT_DIR%\batch_12_test_14d.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch13
if %START% gtr 13 goto :batch%START%
echo.
echo [13/17] Running batch_13_tests_15-17...
call maestro --device %DEVICE% test "%PROJECT_DIR%\batch_13_tests_15-17.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch14
if %START% gtr 14 goto :batch%START%
echo.
echo [14/17] Running batch_14_tests_18-19a...
call maestro --device %DEVICE% test "%PROJECT_DIR%\batch_14_tests_18-19a.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch15
if %START% gtr 15 goto :batch%START%
echo.
echo [15/17] Running batch_15_test_19b...
call maestro --device %DEVICE% test "%PROJECT_DIR%\batch_15_test_19b.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch16
if %START% gtr 16 goto :batch%START%
echo.
echo [16/17] Running batch_16_test_20 (reset password with keys)...
call maestro --device %DEVICE% test "%PROJECT_DIR%\batch_16_test_20.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch17
echo.
echo [17/17] Running batch_17_test_21 (reset password without keys)...
call maestro --device %DEVICE% test "%PROJECT_DIR%\batch_17_test_21.yaml"
if %ERRORLEVEL% neq 0 goto :failed

echo.
echo ==========================================
echo ALL BATCHES PASSED!
echo ==========================================
pause
exit /b 0

:failed
echo.
echo ==========================================
echo TEST FAILED! Stopping execution.
echo ==========================================
pause
exit /b 1
