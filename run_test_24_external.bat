@echo off
REM Test 24: Download and Uninstall External Apps
REM Uses Python + ADB for swipe since Maestro scroll doesn't work on search results

set DEVICE=UP01240500000028
set PROJECT_DIR=C:\Automation\app_center_and_account_manager

echo ==========================================
echo Test 24: External Apps - Login and Search
echo ==========================================

echo [1/3] Running Part 1 - Login and search for Google...
call maestro --device %DEVICE% test "%PROJECT_DIR%\24_external_steps\24_part1_login_search.yaml"
if %ERRORLEVEL% neq 0 (
    echo FAILED at Part 1
    exit /b 1
)

echo [2/3] Running Python - Swipe down to find Google...
python "%PROJECT_DIR%\24_external_steps\swipe_down.py"
if %ERRORLEVEL% neq 0 (
    echo FAILED at Python swipe
    exit /b 1
)

echo [3/3] Running Part 2 - Assert Google visible...
call maestro --device %DEVICE% test "%PROJECT_DIR%\24_external_steps\24_part2_assert_google.yaml"
if %ERRORLEVEL% neq 0 (
    echo FAILED at Part 2
    exit /b 1
)

echo.
echo ==========================================
echo TEST 24 EXTERNAL - PASSED
echo ==========================================
