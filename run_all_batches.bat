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
echo [1/28] Running batch_01_tests_02-04...
call maestro --device %DEVICE% test "%PROJECT_DIR%\batch_01_tests_02-04.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch2
if %START% gtr 2 goto :batch%START%
echo.
echo [2/28] Running batch_02_tests_05-06...
call maestro --device %DEVICE% test "%PROJECT_DIR%\batch_02_tests_05-06.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch3
if %START% gtr 3 goto :batch%START%
echo.
echo [3/28] Running batch_03_tests_07-08...
call maestro --device %DEVICE% test "%PROJECT_DIR%\batch_03_tests_07-08.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch4
if %START% gtr 4 goto :batch%START%
echo.
echo [4/28] Running batch_04_test_09...
call maestro --device %DEVICE% test "%PROJECT_DIR%\batch_04_test_09.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch5
if %START% gtr 5 goto :batch%START%
echo.
echo [5/28] Running batch_05_test_10...
call maestro --device %DEVICE% test "%PROJECT_DIR%\batch_05_test_10.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch6
if %START% gtr 6 goto :batch%START%
echo.
echo [6/28] Running batch_06_tests_11-11b...
call maestro --device %DEVICE% test "%PROJECT_DIR%\batch_06_tests_11-11b.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch7
if %START% gtr 7 goto :batch%START%
echo.
echo [7/28] Running batch_07_test_11c...
call maestro --device %DEVICE% test "%PROJECT_DIR%\batch_07_test_11c.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch8
if %START% gtr 8 goto :batch%START%
echo.
echo [8/28] Running batch_08_test_12...
call maestro --device %DEVICE% test "%PROJECT_DIR%\batch_08_test_12.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch9
if %START% gtr 9 goto :batch%START%
echo.
echo [9/28] Running batch_09_test_13...
call maestro --device %DEVICE% test "%PROJECT_DIR%\batch_09_test_13.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch10
if %START% gtr 10 goto :batch%START%
echo.
echo [10/28] Running batch_10_tests_14-14b...
call maestro --device %DEVICE% test "%PROJECT_DIR%\batch_10_tests_14-14b.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch11
if %START% gtr 11 goto :batch%START%
echo.
echo [11/28] Running batch_11_test_14c_part1...
call maestro --device %DEVICE% test "%PROJECT_DIR%\batch_11_test_14c_part1.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch12
if %START% gtr 12 goto :batch%START%
echo.
echo [12/28] Running batch_12_test_14c_part2...
call maestro --device %DEVICE% test "%PROJECT_DIR%\batch_12_test_14c_part2.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch13
if %START% gtr 13 goto :batch%START%
echo.
echo [13/28] Running batch_13_test_14c_part3...
call maestro --device %DEVICE% test "%PROJECT_DIR%\batch_13_test_14c_part3.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch14
if %START% gtr 14 goto :batch%START%
echo.
echo [14/28] Running batch_14_test_14c_part4...
call maestro --device %DEVICE% test "%PROJECT_DIR%\batch_14_test_14c_part4.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch15
if %START% gtr 15 goto :batch%START%
echo.
echo [15/28] Running batch_15_test_14c_part5...
call maestro --device %DEVICE% test "%PROJECT_DIR%\batch_15_test_14c_part5.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch16
if %START% gtr 16 goto :batch%START%
echo.
echo [16/28] Running batch_16_test_14d...
call maestro --device %DEVICE% test "%PROJECT_DIR%\batch_16_test_14d.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch17
if %START% gtr 17 goto :batch%START%
echo.
echo [17/28] Running batch_17_test_15...
call maestro --device %DEVICE% test "%PROJECT_DIR%\batch_17_test_15.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch18
if %START% gtr 18 goto :batch%START%
echo.
echo [18/28] Running batch_18_test_16...
call maestro --device %DEVICE% test "%PROJECT_DIR%\batch_18_test_16.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch19
if %START% gtr 19 goto :batch%START%
echo.
echo [19/28] Running batch_19_test_17...
call maestro --device %DEVICE% test "%PROJECT_DIR%\batch_19_test_17.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch20
if %START% gtr 20 goto :batch%START%
echo.
echo [20/28] Running batch_20_tests_18-19a...
call maestro --device %DEVICE% test "%PROJECT_DIR%\batch_20_tests_18-19a.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch21
if %START% gtr 21 goto :batch%START%
echo.
echo [21/28] Running batch_21_test_19b...
call maestro --device %DEVICE% test "%PROJECT_DIR%\batch_21_test_19b.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch22
if %START% gtr 22 goto :batch%START%
echo.
echo [22/28] Running batch_22_test_20 (reset password with keys)...
call maestro --device %DEVICE% test "%PROJECT_DIR%\batch_22_test_20.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch23
if %START% gtr 23 goto :batch%START%
echo.
echo [23/28] Running batch_23_test_21 (reset password without keys)...
call maestro --device %DEVICE% test "%PROJECT_DIR%\batch_23_test_21.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch24
if %START% gtr 24 goto :batch%START%
echo.
echo [24/28] Running batch_24_test_22 (download and uninstall apps)...
call maestro --device %DEVICE% test "%PROJECT_DIR%\batch_24_test_22.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch25
echo.
echo [25/28] Running batch_25_test_23 (swipe/scroll test with ADB)...
call "%PROJECT_DIR%\batch_25_test_23.bat" %DEVICE%
if %ERRORLEVEL% neq 0 goto :failed

:batch26
echo.
echo [26/28] Running batch_26_test_24 (external apps - Google, Google Meet)...
call powershell -Command "& '%PROJECT_DIR%\run_test_24_external.bat'"
if %ERRORLEVEL% neq 0 goto :failed

:batch27
if %START% gtr 27 goto :batch%START%
echo.
echo [27/28] Running batch_27_test_25a (search app scenarios 1-6)...
call maestro --device %DEVICE% test "%PROJECT_DIR%\25a_app_center_search_app.yaml"
if %ERRORLEVEL% neq 0 goto :failed

:batch28
echo.
echo [28/28] Running batch_28_test_25b (search app scenarios 8-13)...
call maestro --device %DEVICE% test "%PROJECT_DIR%\25b_app_center_search_app.yaml"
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
