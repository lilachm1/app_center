@echo off
echo ========================================
echo Running tests on 2 devices in parallel
echo ========================================
echo.
echo Device 1 (UP01240500000018): Shard 1/2
echo Device 2 (M156202305300000013): Shard 2/2
echo.

cd /d "C:\Automation\app_center_and_ account_manager"

:: Start shard 1 on device 1 in background
start "Device1-Shard1" cmd /c "C:\maestro\maestro\bin\maestro.bat test --device UP01240500000018 --shard 1/2 . && echo. && echo [DEVICE 1 COMPLETE] && pause"

:: Start shard 2 on device 2 in background
start "Device2-Shard2" cmd /c "C:\maestro\maestro\bin\maestro.bat test --device M156202305300000013 --shard 2/2 . && echo. && echo [DEVICE 2 COMPLETE] && pause"

echo.
echo Both test runs started in separate windows.
echo Check each window for results.
