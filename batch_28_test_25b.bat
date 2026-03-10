@echo off
setlocal

set DEVICE=UP01240500000028
set PROJECT_DIR=C:\Automation\app_center_and_account_manager

echo ==========================================
echo Running Test 25b - Search App Scenarios 8-13
echo Device: %DEVICE%
echo ==========================================

call maestro --device %DEVICE% test "%PROJECT_DIR%\25b_app_center_search_app.yaml"
if %ERRORLEVEL% neq 0 goto :failed

echo.
echo ==========================================
echo TEST 25b PASSED!
echo ==========================================
pause
exit /b 0

:failed
echo.
echo ==========================================
echo TEST FAILED!
echo ==========================================
pause
exit /b 1
