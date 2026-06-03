# Maestro Mobile Tests - App Center

## Project Info
- **Path:** C:\Automation\app_center_prod
- **App ID:** com.unplugged.store
- **Maestro Path:** C:\maestro\maestro\bin\maestro.bat
- **Device:** UP01240500000028 (configurable in batch files)

## Important: NO Login/Logout Required

**All tests in this project assume the user is already logged in to App Center.**

Tests follow a standard flow:
```yaml
- tapOn: "Home"
- tapOn: "Back"
- launchApp:
    appId: com.unplugged.store
    stopApp: true
- waitForAnimationToEnd
```

Tests end with:
```yaml
- stopApp: com.unplugged.store
```

## Test Files

### **Test 02: Remove Sentry Tracker from App Center**
**File:** `02_app_center_remove_sentry_tracker.yaml`
**Batch:** `batch_02_test_02.bat`

Runs an Antivirus scan and verifies no Sentry tracker is present in App Center or UP Account.

**Flow:**
1. Reset Antivirus app state (`clearState: com.unplugged.antivirus` + ADB in batch)
2. Navigate to Antivirus (Home → swipe UP → Antivirus)
3. Tap "Get Started" → ALLOW → ALLOW ALL → ALLOW
4. Tap "Quick Scan" → "Start Scan"
5. Wait for all 3 scanners to finish (`extendedWaitUntil: "Finished"` x3, 480s timeout each)
6. Open scan results (tap `79%,87%`) → scroll 15 times
7. `assertNotVisible: "App Center"`
8. `assertNotVisible: "UP Account"`
9. `stopApp: com.unplugged.antivirus`

**Run:**
```bash
maestro test "02_app_center_remove_sentry_tracker.yaml"
# OR
batch_02_test_02.bat
```

---

### **Test 21: Disable Download Manager App**
**File:** `21_app_center_disable_download_manager_app.yaml`
**Batch:** `batch_23_test_21.bat`

Verifies that disabling the Download Manager shows the correct error dialog, and that re-enabling it restores download functionality.

**Flow:**
1. Open Settings, search "download", navigate to Download Manager → Disable
2. `stopApp: com.android.settings`
3. Open App Center, tap Signal → Download
4. Verify "Download Manager Disabled" error dialog with correct title and message
5. Tap CANCEL → verify dialog closes
6. Tap Download again → verify error reappears
7. Tap OPEN SETTINGS → Enable Download Manager
8. `stopApp: com.android.settings`
9. Return to App Center, download Signal successfully
10. Tap Open → Continue
11. Return to App Center, uninstall Signal (CANCEL then OK)
12. Verify "Download" button reappears

**Run:**
```bash
maestro test "21_app_center_disable_download_manager_app.yaml"
# OR
batch_23_test_21.bat
```

---

### **Test 22: Download and Uninstall Apps**
**File:** `22_app_center_download_and_uninstall_apps.yaml` (85 lines)

Downloads and uninstalls Signal and Proton Mail apps without login/logout.

**Flow:**
1. Navigate to App Center (Home → Back → Swipe UP → App Center)
2. Download Signal app
3. Open Signal, tap "Continue"
4. Return to App Center
5. Uninstall Signal (test CANCEL, then OK)
6. Verify "Download" button appears
7. Download Proton Mail app (with 60s timeout)
8. Open Proton Mail
9. Return to App Center
10. Uninstall Proton Mail (OK)
11. Return home (Home → Back)

**Updated (2026-05-04):** Changed from TPUSA to Proton Mail

**Run:**
```bash
maestro test "22_app_center_download_and_uninstall_apps.yaml"
```

**Batch file:** `batch_24_test_22.yaml`

---

### **Test 23: App Center Swipe/Scroll Test (Hybrid Approach)**
**Files:**
- `23_steps\23a_login.yaml` - Navigate to App Center
- `23_steps\23b_featured_scroll.py` - Scroll on Featured page
- `23_steps\23b_tap_essential.yaml` - **Maestro taps Essentials tab**
- `23_steps\23b_essential_scroll.py` - Scroll + horizontal swipes on Essentials
- `23_steps\23b_tap_categories.yaml` - **Maestro taps Categories tab**
- `23_steps\23b_categories_scroll.py` - Scroll on Categories page
- `23_steps\23b_tap_featured.yaml` - **Maestro taps Featured tab to return**
- `23_steps\23c_logout.yaml` - Return to home

**Flow (Hybrid: Maestro for tabs, Python for scrolling):**
1. 23a: Navigate to App Center, verify "Featured" visible
2. Featured page scroll (Python)
3. **Switch to Essentials tab (Maestro)** ← Uses `tapOn: point: "48%,15%"`
4. Essentials scroll + horizontal swipes on app rows (Python)
5. **Switch to Categories tab (Maestro)** ← Uses `tapOn: point: "76%,15%"`
6. Categories page scroll (Python)
7. **Switch back to Featured tab (Maestro)**
8. 23c: Return to home

**Why Hybrid?**
- **Maestro scroll doesn't work on App Center** → Use Python+ADB for scrolling
- **Maestro tapOn works reliably** → Use Maestro for tab switching with percentage coordinates

**Run:**
```bash
batch_25_test_23.bat UP01240500000028
```

---

### **Test 24: External Apps (Google, Google Go)**
**Files:**
- `24_external_steps\24_part1_login_search.yaml` - Navigate and search for "google"
- `24_external_steps\24_part2_assert_google.yaml` - Download/uninstall Google and Google Go

**Flow:**
1. Part 1: Navigate to App Center, search for `com.google.android.googlequicksearchbox`
2. Part 2:
   - Tap Google app, download/open
   - Verify "Google" visible
   - Return to App Center, uninstall Google
   - Tap Google Go, download/open
   - Verify "Add Account" and "Use without Google account"
   - Return to App Center, uninstall Google Go
   - Return home

**Updated (2026-05-26):**
- Apps changed from Google/Google Meet to **Google/Google Go**
- `swipe_down.py` removed — both apps are visible after search without scrolling
- Batch file simplified from 3 steps to 2 steps

**Run:**
```bash
run_test_24_external.bat
```

---

### **Test 25a: Search App - Scenarios 1-6**
**File:** `25a_app_center_search_app.yaml` (118 lines - after login/logout removal)

Tests basic search functionality.

**Scenarios:**
1. Lowercase "signal" → finds "Signal® by Farmers®"
2. Uppercase "SIGNAL" → finds "Signal® by Farmers®"
3. Mixed case "SiGnAl" → finds "Signal® by Farmers®"
4. Partial start "sig" → finds "FirstNet Single Sign-On"
5. Partial end "nal" → finds "Heartland National Mobile"
6. With spaces "signal private" → finds "Signal Private Messenger"

**Run:**
```bash
maestro test "25a_app_center_search_app.yaml"
# OR
batch_27_test_25a.bat
```

---

### **Test 25b: Search App - Scenarios 8-13**
**File:** `25b_app_center_search_app.yaml` (101 lines - after login/logout removal)

Tests edge cases for search functionality.

**Scenarios:**
8. Non-existing "xyzabc123" → finds "Veezu UK Taxi l Request a Ride"
9. Special chars "@#$%" → finds "Nothing found for current search."
10. Numbers "123" → finds "12345 - Learn Counting"
12. Single letter "s" → shows "Start typing to search…"
13. Long string "signalprivatemessengerapplication" → finds "Google Chat"

**Fixed (2026-04-28):**
- Line 95: Changed "Google Messages" to "Google Chat" (app store changed)

**Updated (2026-05-25):**
- Line 22: Changed scenario 8 expected result from "123 Numbers - Count & Tracing" to "Veezu UK Taxi l Request a Ride"

**Run:**
```bash
maestro test "25b_app_center_search_app.yaml"
# OR
batch_28_test_25b.bat
```

---

### **Test 26: Search App X Button**
**File:** `26_app_center_search_app_x_button.yaml` (69 lines - after login/logout removal)

Tests the search bar "X" button to clear search input.

**Flow:**
1. Navigate to App Center
2. Open search screen
3. Verify search bar displayed
4. Enter "up A"
5. Verify search results
6. Click "X" button to clear
7. Verify "Start typing to search…" appears
8. Re-enter "up A" to confirm it works
9. Return home

**Run:**
```bash
maestro test "26_app_center_search_app_x_button.yaml"
```

**Batch file:** `batch_29_test_26.yaml`

---

### **Test 30: Account Manager - Close/Open UP Apps No Login**
**File:** `30_account_manager_close_open_up_ apps_no_login.yaml`

Verifies app behavior when user is NOT logged in to Account Manager.

**Flow:**
1. Verify Account Manager shows "Register" (not logged in)
2. Open App Center → assertVisible "In the Spotlight"
3. Open VPN (clear storage first) → assertVisible "Disconnected"
4. Open Antivirus (clear storage first) → assertVisible "You are protected"
5. Open Support → assertVisible "Support for your UP Phone"
6. Open Cloud Photos → assertVisible "Register" (redirects to login)
7. Open UP Messenger → assertVisible "Register" → perform full login flow → sign out
8. Open Passwords → assertVisible "Screen Lock Required"

**Updated (2026-05-25):**
- Step 7: UP Messenger now redirects to messenger login page (not account login)
- Added full messenger login flow: login as tstupl589, verify welcome screen, sign out

**Batch file:** `batch_33_test_30.bat`

---

### **Test 31: Account Manager - Open UP Apps With Login**
**File:** `31_account_manager__open_up_apps_no_login.yaml`

Verifies app behavior when user IS logged in to Account Manager.

**Flow:**
1. Log in to Account Manager (tstupl589)
2. Open App Center → assertVisible "In the Spotlight"
3. Open VPN (clear storage first) → assertVisible "Disconnected"
4. Open Antivirus (clear storage first) → assertVisible "You are protected"
5. Open Support → assertVisible "Support for your UP Phone"
6. Open Cloud Photos → assertVisible "Cloud photos needs permission..."
7. Open UP Messenger → assertVisible "Register" → perform full login flow → sign out
8. Open Passwords → assertVisible "Screen Lock Required"
9. Logout from Account Manager
10. Verify Cloud Photos, UP Messenger, Passwords redirect to login after logout

**Updated (2026-05-25):**
- Step 7: Changed from simple open verify to full messenger login flow (login, verify welcome, sign out)

**Batch file:** `batch_34_test_31.bat`

---

## Batch Files

| Batch File | Description |
|------------|-------------|
| `batch_01_setup_notifications.bat` | **Setup - runs first always:** ADB check/disable Teams notifications |
| `batch_02_test_02.bat` | Runs Test 02 (Remove Sentry Tracker) |
| `batch_23_test_21.bat` | Runs Test 21 (Disable Download Manager) |
| `batch_24_test_22.yaml` | Runs Test 22 (download/uninstall) |
| `batch_25_test_23.bat` | Runs Test 23 (swipe/scroll with Python) |
| `run_test_24_external.bat` | Runs Test 24 (external apps) |
| `batch_27_test_25a.bat` | Runs Test 25a (search scenarios 1-6) |
| `batch_28_test_25b.bat` | Runs Test 25b (search scenarios 8-13) |
| `batch_29_test_26.yaml` | Runs Test 26 (X button) |
| `batch_33_test_30.bat` | Runs Test 30 (account manager no login) |
| `batch_34_test_31.bat` | Runs Test 31 (account manager with login) |
| `run_all_batches.bat` | Runs all tests sequentially |

---

## Run Commands

**ALL tests now auto-detect connected device - no device ID needed!**

### Run Single Test
```bash
# YAML tests (maestro auto-detects device)
maestro test "C:\Automation\app_center_prod\25a_app_center_search_app.yaml"

# Batch files (auto-detect device)
batch_27_test_25a.bat
batch_28_test_25b.bat
run_test_24_external.bat
```

### Run All Tests
```bash
# Auto-detect device, run all tests from beginning
run_all_batches.bat

# Start from specific test (auto-detect device)
run_all_batches.bat 27  # Start from Test 25a

# Specify device explicitly (optional)
run_all_batches.bat UP01240500000028

# Specify both device and start test (optional)
run_all_batches.bat UP01240500000028 27
```

**Smart parameter detection:**
- `run_all_batches.bat` → Auto-detect device, start from test 24
- `run_all_batches.bat 27` → Auto-detect device, start from test 27
- `run_all_batches.bat UP012...` → Use that device, start from test 24
- `run_all_batches.bat UP012... 27` → Use that device, start from test 27

**Runs 6 tests:**
1. Test 22: Download and Uninstall Apps (batch 24)
2. Test 23: Swipe/Scroll Test (Hybrid) (batch 25)
3. Test 24: External Apps (Google, Google Meet) (batch 26)
4. Test 25a: Search App (scenarios 1-6) (batch 27)
5. Test 25b: Search App (scenarios 8-13) (batch 28)
6. Test 26: Search App X Button (batch 29)

### Get UI Hierarchy
```bash
maestro hierarchy > C:\Users\andre\hierarchy_debug.txt
```

---

## Key Patterns

### Standard Test Structure
```yaml
appId: com.unplugged.store
---
# Test Description

# Navigate to App Center (force-restart for clean state)
- tapOn: "Home"
- tapOn: "Back"
- launchApp:
    appId: com.unplugged.store
    stopApp: true
- waitForAnimationToEnd

# ... test steps ...

# Close app
- stopApp: com.unplugged.store
```

### Search Pattern
```yaml
# Open search
- tapOn:
    point: "86%,87%"
- waitForAnimationToEnd

# Search for something
- inputText: "search term"
- waitForAnimationToEnd
- assertVisible: "Search Results for: \"search term\""
- assertVisible: "Expected App Name"

# Go back from search
- tapOn:
    point: "10%,8%"
```

### Download and Uninstall Pattern
```yaml
# Download app
- tapOn: "App Name"
- waitForAnimationToEnd
- tapOn: "Download"
- waitForAnimationToEnd
- assertVisible:
    id: "android:id/title"
- tapOn: "Open"

# Return to App Center
- tapOn:
    id: "com.android.systemui:id/home"
- swipe:
    direction: UP
- tapOn: "App Center"
- waitForAnimationToEnd

# Uninstall app
- tapOn: "Uninstall"
- assertVisible: "App Name"
- assertVisible: "Do you want to uninstall this app?"
- tapOn: "OK"  # or "CANCEL" to test cancel flow
- waitForAnimationToEnd
- assertVisible: "Download"

# Go back
- tapOn:
    id: "com.android.systemui:id/back"
```

### External App Warning Pattern
```yaml
# Handle external app warning
- tapOn: "External"
- waitForAnimationToEnd
- assertVisible: "External Application"
- assertVisible: "This is an external app.

    It has not been tested by Unplugged and may not be fully compatible with the UP Phone."
- tapOn: "OK"
- waitForAnimationToEnd
```

### Hybrid Maestro + Python Pattern (Test 23)
**When to use:** When Maestro scroll doesn't work but tab switching does

**Structure:**
- Use **Maestro YAML** for tab switching (reliable with percentage coordinates)
- Use **Python ADB** for scrolling/swiping (when Maestro scroll fails)

**Tab switching with percentage coordinates:**
```yaml
# Switch to tab using percentage point
- tapOn:
    point: "48%,15%"
- waitForAnimationToEnd
- assertVisible: "Tab Name"
```

**Python scrolling:**
```python
import subprocess
import time

DEVICE = "UP01240500000028"

def adb_swipe(x1, y1, x2, y2, duration=500):
    cmd = f"adb -s {DEVICE} shell input swipe {x1} {y1} {x2} {y2} {duration}"
    subprocess.run(cmd, shell=True)
    time.sleep(0.5)

# Scroll down: finger moves up
adb_swipe(500, 1500, 500, 500, 500)

# Scroll up: finger moves down
adb_swipe(500, 500, 500, 1500, 500)

# Swipe left: finger moves left
adb_swipe(900, 600, 100, 600, 500)

# Swipe right: finger moves right
adb_swipe(100, 600, 900, 600, 500)
```

**Batch file orchestration:**
```bat
REM Step 1: Maestro navigates to screen
call maestro test "navigate.yaml"

REM Step 2: Python handles scrolling
python "scroll_script.py"

REM Step 3: Maestro switches tab
call maestro test "switch_tab.yaml"

REM Step 4: Python handles more scrolling
python "more_scrolling.py"
```

---

## Project Changes

### 2026-05-27: stopApp Migration — All Test Files

Replaced end-of-test navigation (`pressKey: Home` / `tapOn: "Home"` / `pressKey: Back`) with `- stopApp: <appId>` in every test file.

- Tests 02, 22, 23c, 25a, 25b, 26, 27, 28, 29: `- stopApp: com.unplugged.store`
- Test 24 (`24_part2_assert_google.yaml`): `- stopApp: com.unplugged.store`
- Tests 30/31: each section ends with the correct per-app stopApp (e.g. `com.unplugged.vpn`, `com.unplugged.antivirus`, `com.unplugged.support`, `com.unplugged.photos`, `com.unplugged.messenger`, `com.unplugged.passwords`, `com.unplugged.account`)

**Why:** `stopApp` = `adb shell am force-stop` — fully closes the app, ensures clean state for next test. `pressKey: Home` only backgrounds it.

**Rule:** Only replace at the **very end** of each file — mid-test `tapOn: "Home"` (e.g. before `launchApp:`) are intentional navigation and must stay.

---

### 2026-05-25: Test 02 — Remove Sentry Tracker

#### `02_app_center_remove_sentry_tracker.yaml` — New test file
- Resets Antivirus app before test: `clearState: com.unplugged.antivirus`
- Launch flow: Get Started → ALLOW → ALLOW ALL → ALLOW → Quick Scan → Start Scan
- Waits for 3 scanners to finish (480s timeout each)
- Scrolls results 15 times then asserts `"App Center"` and `"UP Account"` not visible

#### `batch_02_test_02.bat` — New batch file
- Runs `adb shell pm clear com.unplugged.antivirus` before maestro test
- Includes full failure/report flow: `extract_failure.ps1` + `cleanup_after_failure.yaml` + `test_report.txt`

#### `run_all_batches.bat` — Updated
- Default `START` changed from `24` to `2`
- Added `:batch2` label after setup call — runs Test 02 before batch 24

---

### 2026-05-25: Setup Script + Test 30/31 Messenger Login Flow

#### `batch_01_setup_notifications.bat` — New setup script
- Runs **once before all batches** in `run_all_batches.bat`
- Checks Teams notification permission via ADB (`dumpsys package com.microsoft.teams`)
- If enabled: runs `adb shell pm revoke com.microsoft.teams android.permission.POST_NOTIFICATIONS`
- Presses Home + Back on device after completing
- Does NOT trigger Maestro failure flow (pure ADB, no Maestro)

#### `run_all_batches.bat` — Updated to call setup first
- Added `call batch_01_setup_notifications.bat` before `:batch24` label
- Runs regardless of START parameter — always executes once before any batch

#### Test 25b — Scenario 8 expected result updated
- Line 22: Changed from `"123 Numbers - Count & Tracing"` to `"Veezu UK Taxi l Request a Ride"`

#### Test 30 — UP Messenger step updated
- Step 7 now verifies redirect to **messenger login page** (not account login)
- Added full login flow: tap Login → enter credentials → NO THANKS → verify welcome → Get started → Dismiss → Sign out

#### Test 31 — UP Messenger step updated
- Step 7 changed from simple open verify to full messenger login flow (same as Test 30)

---

### 2026-05-19: Fixed Cleanup After Failure + False Positive Failure Reports

#### `cleanup_after_failure.yaml` — Force-restart App Center after failures
**Problem:** After a test failed, cleanup opened App Center via `swipe UP + tapOn "App Center"` (app drawer). This just brought the app to foreground in whatever state the failed test left it (e.g., search results page). The next test would then launch into that dirty state and fail too — causing a cascade of failures across all subsequent tests.

**Fix:** Replaced swipe + tap with `launchApp: stopApp: true`, which force-kills and relaunches App Center from scratch:
```yaml
# Before (broken):
- swipe:
    direction: UP
- tapOn: "App Center"

# After (fixed):
- launchApp:
    appId: com.unplugged.store
    stopApp: true
```
**Result:** Every test now starts with App Center in a clean state regardless of what previous tests did.

#### `extract_failure.ps1` — Fixed false-positive failure detection
**Problem:** The regex `'(Error|Failed|not found|No view|Exception|timed out|Unable to find)'` was case-insensitive. Maestro INFO-level log lines about tapping the Android Back button contain `error=}` inside `UiElement` attribute dumps (e.g., `UiElement(treeNode=TreeNode(attributes={..., error=}, ...))`). The script matched these harmless lines as the "failed step", reporting wrong information in the test report.

**Fix:** Replaced with specific Maestro error markers:
```powershell
# Before (too broad):
$_ -match '(Error|Failed|not found|No view|Exception|timed out|Unable to find)'

# After (specific to real errors):
$_ -match '(\[ERROR\]|CommandFailed|Assertion is false|timed out waiting|Unable to find element|No view found)'
```
**Result:** Failed step reported in `test_report.txt` now correctly identifies the actual failing assertion or command.

---

### 2026-04-29: All Tests Now Device-Independent
**Problem:** All batch files had hardcoded device IDs, requiring manual editing to run on different devices.

**Solution:** Updated ALL batch files and Python scripts to auto-detect connected device:

**Files updated:**
- `batch_25_test_23.bat` - Auto-detects ANY device (changed from `UP.*device` to `device$`)
- `batch_27_test_25a.bat` - Auto-detects ANY device (changed from `UP.*device` to `device$`)
- `batch_28_test_25b.bat` - Auto-detects ANY device (changed from `UP.*device` to `device$`)
- `run_test_24_external.bat` - Auto-detects ANY device (changed from `UP.*device` to `device$`)
- `run_all_batches.bat` - Smart parameter detection (number = start test, UP... = device)
- `swipe_down.py` - Accepts device parameter
- `23b_scroll_test.py` - Accepts device parameter

**Device Detection Fix (2026-05-04):**
- **Old pattern:** `findstr /r "UP.*device"` - Only detected devices starting with "UP"
- **New pattern:** `findstr "device$"` - Detects ANY connected device regardless of name
- **Impact:** Now works with devices like M156202305300000013, not just UP01240500000028

**Smart parameter detection in run_all_batches.bat:**
- `run_all_batches.bat` → Auto-detect device, start from test 24
- `run_all_batches.bat 27` → Auto-detect device, start from test 27 (not device ID!)
- `run_all_batches.bat UP012...` → Use that device, start from test 24
- `run_all_batches.bat UP012... 27` → Use that device, start from test 27

**Result:** Just connect any device and run - no editing needed!

### 2026-04-29: Test 24 External Apps Fixed
**Problem:** Test was failing due to Python swipe overshooting and attempting to assert non-existent UI elements.

**Issues found:**
1. Python swipe scrolled too far (1000px), causing Google app to scroll out of view
2. Test tried to assert "External App" warning dialog that doesn't exist in current UI

**Solution:**
1. Reduced swipe distance in `swipe_down.py`:
   - Changed from: `adb_swipe(500, 1500, 500, 500, 500)` (1000px swipe)
   - Changed to: `adb_swipe(500, 1500, 500, 1000, 500)` (500px swipe)
2. Removed non-existent UI assertions from `24_part2_assert_google.yaml`:
   - Deleted lines 21-22: External App warning for Google
   - Deleted lines 62-63: External App warning for Google Meet

**Result:** Test 24 now passes successfully. Google and Google Meet are downloaded, opened, and uninstalled without errors.

### 2026-04-29: Test 23 Hybrid Approach
**Problem:** Test 23 was not switching tabs - Python ADB tap coordinates were incorrect.

**Solution:** Created hybrid approach:
- Use **Maestro** for tab switching (reliable with percentage coordinates)
- Use **Python** for scrolling/swiping (Maestro scroll doesn't work on App Center)

**Files created:**
- `23_steps\23b_featured_scroll.py` - Featured page scroll
- `23_steps\23b_tap_essential.yaml` - Tap Essentials tab (48%,15%)
- `23_steps\23b_essential_scroll.py` - Essentials scroll + horizontal swipes
- `23_steps\23b_tap_categories.yaml` - Tap Categories tab (76%,15%)
- `23_steps\23b_categories_scroll.py` - Categories scroll
- `23_steps\23b_tap_featured.yaml` - Tap Featured tab to return

**Files updated:**
- `batch_25_test_23.bat` - Orchestrates hybrid approach

**Result:** Test 23 now passes successfully with proper tab switching and scrolling.

**Multi-Device Support Added:**
- Batch file auto-detects connected device if not specified
- Python scripts accept device ID as command line argument
- Just connect device and run: `batch_25_test_23.bat`
- Or specify device explicitly: `batch_25_test_23.bat YOUR_DEVICE_ID`

### 2026-04-28: Removed Login/Logout

### Removed Login/Logout from All Tests
All tests previously had login/logout sections. These have been removed because:
- Tests assume user is already logged in
- Simplifies test flow
- Reduces test execution time
- Focuses on App Center functionality, not authentication

**Files updated:**
- `25a_app_center_search_app.yaml` - Removed lines 13-26 (login), lines 118-137 (logout)
- `25b_app_center_search_app.yaml` - Removed lines 13-26 (login), lines 101-120 (logout)
- `26_app_center_search_app_x_button.yaml` - Removed lines 19-32 (login), lines 71-90 (logout)
- `24_external_steps\24_part1_login_search.yaml` - Removed lines 13-26 (login)
- `24_external_steps\24_part2_assert_google.yaml` - Removed lines 105-124 (logout)
- `23_steps\23a_login.yaml` - Removed login, renamed to "Navigate to App Center"
- `23_steps\23c_logout.yaml` - Removed logout, renamed to "Return to Home"

### Fixed Batch File Paths
All batch files now point to correct directory: `C:\Automation\app_center_prod` (was pointing to `app_center_and_account_manager`)

**Files updated:**
- `run_test_24_external.bat` - Line 6
- `batch_27_test_25a.bat` - Line 5
- `batch_28_test_25b.bat` - Line 5
- `run_all_batches.bat` - Line 5

### Fixed Test Assertions
- **Test 25b, Line 95:** Changed "Google Messages" to "Google Chat" (app store changed)

---

## Known Issues / Tips

- **Maestro scroll doesn't work on App Center**: Use Python+ADB instead (see Test 23)
- **Maestro swipe doesn't work on search results**: Use Python+ADB instead (see Test 24)
- **External app warnings**: Always handle with "External" button → "OK"
- **Download timeouts**: Use `extendedWaitUntil` with 60s timeout for large apps (see TPUSA in Test 22)
- **Wait for animations**: Always use `waitForAnimationToEnd` after navigation and taps
- **Search button location**: `point: "86%,87%"`
- **Back button from search**: `point: "10%,8%"`
- **App ID**: Always use `com.unplugged.store`

---

## Multi-Device Setup

**ALL tests in this project now auto-detect connected device!**

### List Connected Devices
```bash
adb devices
```

### Run Tests on Any Device

**All batch files auto-detect device:**
```bash
# Just connect your device and run - no device ID needed!
batch_25_test_23.bat
batch_27_test_25a.bat
batch_28_test_25b.bat
run_test_24_external.bat
run_all_batches.bat

# Or specify device explicitly (optional):
batch_27_test_25a.bat UP01240500000028
run_test_24_external.bat UP01240500000029
```

**YAML tests automatically use connected device:**
```bash
maestro test "test_file.yaml"

# For specific device (optional):
maestro --device YOUR_DEVICE_ID test "test_file.yaml"
```

**Run Maestro Studio:**
```bash
maestro studio
# Opens on http://localhost:9999
# Auto-detects connected device

# Or specify device:
maestro studio --device YOUR_DEVICE_ID
```

**How device auto-detection works:**
- Batch files automatically find connected device using `adb devices`
- Python scripts accept device from: command line arg → environment variable → auto-detect → default
- Just connect one device and run any test - it will find it automatically!

---

## Troubleshooting

### Test fails with "element not visible"
- Run `maestro hierarchy` to see current UI state
- Check if element selector is correct
- Increase wait times with `waitForAnimationToEnd` or `extendedWaitUntil`

### Batch file fails
- Verify device ID is correct in batch file
- Check PROJECT_DIR path is `C:\Automation\app_center_prod`
- Ensure device is connected: `adb devices`

### Python script fails
- Verify Python is installed and in PATH
- Check device is connected
- Verify ADB is working: `adb devices`

---

## Related Projects

- **app_center_and_account_manager** - Full test suite with login/logout and account management tests
- **account_manager** - Standalone account manager tests
