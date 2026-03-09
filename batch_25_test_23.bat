@echo off
REM Batch 23: Test 23 - App Center Swipe/Scroll Test
REM Requires Python + ADB since Maestro scroll doesn't work on App Center
REM
REM Steps:
REM 23a - Login to App Center
REM 23b - Python ADB scroll test (Featured, Essential Apps, Categories)
REM 23c - Logout

set DEVICE=%1
if "%DEVICE%"=="" set DEVICE=UP01240500000028
set PROJECT_DIR=%~dp0

echo Running Test 23: App Center Swipe/Scroll Test

REM Step 23a: Login
call maestro --device %DEVICE% test "%PROJECT_DIR%23_steps\23a_login.yaml"
if %ERRORLEVEL% neq 0 exit /b 1

REM Step 23b: Python ADB scroll test
python "%PROJECT_DIR%23_steps\23b_scroll_test.py"
if %ERRORLEVEL% neq 0 exit /b 1

REM Step 23c: Logout
call maestro --device %DEVICE% test "%PROJECT_DIR%23_steps\23c_logout.yaml"
if %ERRORLEVEL% neq 0 exit /b 1

exit /b 0
