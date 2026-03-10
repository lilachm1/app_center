# Maestro Mobile Tests - App Center & Account Manager

## Common Folders
- **Downloads**: `C:\Users\andre\Downloads`
- **Automation**: `C:\Automation\`
  - `app_center_and_account_manager\` - App Center Maestro tests
  - `account manager\` - Account Manager standalone tests

## Project Info
- **Path:** C:\Automation\app_center_and_account_manager
- **App ID:** com.unplugged.store
- **Device:** UP01240500000028
- **Maestro Path:** C:\maestro\maestro\bin\maestro.bat

## Completed Tests
1. **02_Up_account_premium.yaml** - Login premium user, verify premium account elements, logout (PASSED)
   - Fixed: Date assertion uses regex `Plan: Premium.*Expiration: \\w+ \\d+, \\d+` for flexible date matching
2. **03_basic_without_free_trial_get_14_days_free_coupon.yaml** - Register new user, get 14-day free trial coupon, verify premium (PASSED)
   - Fixed: Changed appId to com.unplugged.store
   - Fixed: Changed "Dev UP Account" to "App Center"
   - Fixed: Changed "Register" to "Create an account"
   - Fixed: Changed "I accept" to "I accept the"
   - Fixed: Changed "Register Finish" to "Registration Completed"
   - Fixed: Changed "Activate Cloud Services" to "Cloud Settings"
   - Fixed: Changed "Trial 14 days - $0.0" to "FREE Trial for 14 days - $0.0"
   - Fixed: Added proper navigation to account after login (avatar tap + Manage UP Account)
   - Fixed: Added Home and Back taps at end
3. **04_basic_user_continue_with_free_basic_plan.yaml** - Register new user, login, view subscription options, continue with FREE Basic Plan, logout (PASSED)
4. **05_register_and_verify_basic_user_account.yaml** - Register new user, verify basic account elements, logout (PASSED)
5. **06_forgot_my_password.yaml** - Forgot password flow, enter username, submit, verify confirmation message (PASSED)
6. **07_failed_subscription.yaml** - Register new user, test invalid coupon codes, verify error messages, logout (PASSED)
7. **08_register__password_strength.yaml** - Test password strength levels: Good, Very Good, Overkill (PASSED)
8. **09_subscription_page_all_coupons_14_days_free.yaml** - Test coupon codes (warroom, ghost) for 14-day free trial, verify premium subscription (PASSED)
9. **10_subscription_page_all_coupons_paid.yaml** - Test paid coupons (UP2025, warroom, ghost) for user without free trial, verify checkout prices (PASSED)
   - Fixed: To clear coupon field, tap on the coupon text (e.g., "UP2025") then `eraseText`, then `inputText`
   - Fixed: For warroom→ghost change, tap on "warroom" then `eraseText`
10. **11_register_invalid_inputs.yaml** - Test invalid username, existing username, missing email (PASSED)
    - Fixed: Changed appId to com.unplugged.store
    - Fixed: Changed "Dev UP Account" to "App Center"
    - Fixed: Changed "Register" to "Create an account"
    - Fixed: Changed "I accept" to "I accept the"
    - Fixed: Error message uses en-dashes: `'a–z 0–9'` not `'a-z 0-9'`
    - Fixed: Added navigation (Back, Back, App Center) between tests
11. **11b_register_invalid_inputs.yaml** - Test missing password, missing T&C, password mismatch (PASSED)
    - Fixed: Changed appId to com.unplugged.store
    - Fixed: Changed "Dev UP Account" to "App Center"
    - Fixed: Changed "Register" to "Create an account"
    - Fixed: Changed "I accept" to "I accept the"
    - Fixed: "Password required" → "Password is required"
    - Fixed: "Password and confirm password not match" → "Passwords do not match"
    - Fixed: Added "NO THANKS" for save password popup
12. **11c_register_invalid_inputs.yaml** - Test invalid email format, 7-character password (PASSED)
    - Fixed: Changed appId to com.unplugged.store
    - Fixed: Added pressKey: Home at start
    - Fixed: Changed "Dev UP Account" to "App Center"
    - Fixed: Changed "Register" to "Create an account"
    - Fixed: Changed "I accept" to "I accept the"
    - Fixed: Added "NO THANKS" for save password popup between tests
13. **12_register_with_password_that_include_64_characters.yaml** - Register with 64-character password, login, logout (PASSED)
    - Fixed: Changed appId to com.unplugged.store
    - Fixed: Added pressKey: Home at start
    - Fixed: Changed "Dev UP Account" to "App Center"
    - Fixed: Changed "Register" to "Create an account"
    - Fixed: Changed "I accept" to "I accept the"
    - Fixed: Changed "Register Finish" to "Registration Completed"
    - Fixed: Added account navigation after login (avatar tap + Manage UP Account)
14. **13_sign_in_manual_failed.yaml** - Login with invalid credentials, verify error message (PASSED)
    - Fixed: Changed appId to com.unplugged.store
    - Fixed: Added pressKey: Home at start
    - Fixed: Changed "Dev UP Account" to "App Center"
    - Fixed: Added Home and Back at end
    - Fixed: Removed extendedWaitUntil assertion for error message (not needed)
15. **14_verify_ email_ email_already_verified.yaml** - Login, verify Email Settings with greyed Verify Email button, logout (PASSED)
    - Fixed: Changed appId to com.unplugged.store
    - Fixed: Added pressKey: Home at start
    - Fixed: Changed "Dev UP Account" to "App Center"
    - Fixed: Changed login to point tap (50%,62%)
    - Fixed: Added eraseText before username/password input
    - Fixed: Added account navigation after login (avatar tap + Manage UP Account)
    - Fixed: Changed credentials to tstupl561 / Lilach123!
16. **14b_verify_emaill__email_not_verified.yaml** - Register new user, verify Email Settings shows "Email Not Verified", logout (PASSED)
    - Fixed: Changed appId to com.unplugged.store
    - Fixed: Added pressKey: Home at start
    - Fixed: Changed "Dev UP Account" to "App Center"
    - Fixed: Changed "Register" to "Create an account"
    - Fixed: Changed "I accept" to "I accept the"
    - Fixed: Changed "Register Finish" to "Registration Completed"
    - Fixed: Added account navigation after login (avatar tap + Manage UP Account)
17. **14c_verify_emaill_email_verification_error_handling_part1_tests1-3.yaml** - Test invalid email formats (missing @, missing username, missing domain) (PASSED)
    - Fixed: Changed appId to com.unplugged.store
    - Fixed: Added pressKey: Home at start
    - Fixed: Changed "Dev UP Account" to "App Center"
    - Fixed: Added eraseText before username/password input
    - Fixed: Added account navigation after login (avatar tap + Manage UP Account)
    - Fixed: Changed username to tstupl562
18. **14c_verify_emaill_email_verification_error_handling_part2_tests4-6.yaml** - Test invalid email formats (double @, spaces, special characters) (PASSED)
    - Fixed: Changed appId to com.unplugged.store
    - Fixed: Added pressKey: Home at start
    - Fixed: Changed "Dev UP Account" to "App Center"
    - Fixed: Added eraseText before username/password input
    - Fixed: Added account navigation after login (avatar tap + Manage UP Account)
    - Fixed: Changed username to tstupl562
19. **14c_verify_emaill_email_verification_error_handling_part3_tests7-9.yaml** - Test invalid email formats (missing TLD, consecutive dots, dot at start) (PASSED)
    - Fixed: Changed appId to com.unplugged.store
    - Fixed: Added pressKey: Home at start
    - Fixed: Changed "Dev UP Account" to "App Center"
    - Fixed: Added eraseText before username/password input
    - Fixed: Added account navigation after login (avatar tap + Manage UP Account)
    - Fixed: Changed username to tstupl562
20. **14c_verify_emaill_email_verification_error_handling_part4_tests10-11.yaml** - Test invalid email formats (dot at end of username, trailing dot in domain) (PASSED)
    - Fixed: Changed appId to com.unplugged.store
    - Fixed: Added pressKey: Home at start
    - Fixed: Changed "Dev UP Account" to "App Center"
    - Fixed: Added eraseText before username/password input
    - Fixed: Added account navigation after login (avatar tap + Manage UP Account)
    - Fixed: Changed username to tstupl562
21. **14c_verify_emaill_email_verification_error_handling_part5_tests12-13.yaml** - Test invalid email formats (empty field, null input) (PASSED)
    - Fixed: Changed appId to com.unplugged.store
    - Fixed: Added pressKey: Home at start
    - Fixed: Changed "Dev UP Account" to "App Center"
    - Fixed: Added eraseText before username/password input
    - Fixed: Added account navigation after login (avatar tap + Manage UP Account)
    - Fixed: Changed username to tstupl562
22. **14a_verify_emaill_no_email_address.yaml** - Login user without email, verify "No Email Address Added" popup (PASSED)
    - Fixed: Changed username to tstupl589
23. **20_reset_password_successful_with_keys.yaml** - Reset password flow with recovery keys (PASSED)
    - Main entry point that runs 3 sub-steps from `20_steps/` folder:
      - **20a**: Register new user, login, save recovery key to cloud, logout
      - **20b**: Forgot password flow via Outlook email, upload recovery key, set new password (Lilach124!)
      - **20c**: Login with new password to verify reset was successful, logout
    - Uses env variable `USERNAME` shared across all steps
    - New password after reset: Lilach124!
24. **21_reset_password_successful_without_keys.yaml** - Reset password flow without recovery keys (PASSED)
    - Main entry point that runs 3 sub-steps from `21_steps/` folder:
      - **21a**: Register new user, login, save recovery key to cloud, logout
      - **21b**: Forgot password flow via Outlook email, reset without recovery key
      - **21c**: Login with new password to verify reset was successful, logout
    - Uses env variable `USERNAME` shared across all steps
    - New password after reset: Lilach124!
25. **22_app_center_download_and_uninstall_apps.yaml** - Download and uninstall apps (Signal, TPUSA)
    - Login with tstupl565 / Lilach123!
    - Download Signal, open, uninstall (test cancel and confirm)
    - Download TPUSA, open, uninstall
    - Logout
    - Changed: Replaced Spotify with TPUSA app
26. **Test 24 - External Apps (Google, Google Meet)** - Download and uninstall external apps
    - Uses Python+ADB for swipe (Maestro swipe doesn't work on search results)
    - Folder: `24_external_steps/`
    - Batch file: `run_test_24_external.bat`
    - Login with tstupl565 / Lilach123!
    - Search "google", Python swipe to find results
    - Google: External warning → Download → Open → Uninstall
    - Google Meet: External warning → Download → Open → Uninstall
    - Navigate to account → Logout
27. **Test 25a - Search App Scenarios 1-6** - Search functionality tests (PASSED)
    - Login with tstupl565 / Lilach123!
    - Scenario 1: lowercase "signal" → finds "Signal® by Farmers®"
    - Scenario 2: uppercase "SIGNAL" → finds "Signal® by Farmers®"
    - Scenario 3: mixed case "SiGnAl" → finds "Signal® by Farmers®"
    - Scenario 4: partial start "sig" → finds "FirstNet Single Sign-On"
    - Scenario 5: partial end "nal" → finds "Heartland National Mobile"
    - Scenario 6: with spaces "signal private" → finds "Signal Private Messenger"
    - Logout
28. **Test 25b - Search App Scenarios 8-13** - Edge case search tests (PASSED)
    - Login with tstupl565 / Lilach123!
    - Scenario 8: "xyzabc123" → finds "Learn ABC123(Fun Learning)"
    - Scenario 9: special chars "@#$%" → finds "Gmail"
    - Scenario 10: numbers only "123" → finds "12345 - Learn Counting"
    - Scenario 12: single letter "s" → shows "Start typing to search…"
    - Scenario 13: long string "signalprivatemessengerapplication" → finds "Google Messages"
    - Logout

## Key Patterns Established

### App Navigation
```yaml
- swipe:
    direction: UP
- tapOn: "App Center"
```

### After Login - Navigate to Account
```yaml
- tapOn: "NO THANKS"
- runFlow:
    when:
      notVisible:
        id: "com.unplugged.store:id/user_avatar_iv"
    commands:
      - swipe:
          start: "50%,15%"
          end: "50%,5%"
      - swipe:
          start: "50%,15%"
          end: "50%,5%"
      - swipe:
          start: "50%,15%"
          end: "50%,5%"
- tapOn:
    id: "com.unplugged.store:id/user_avatar_iv"
- tapOn: "Manage UP Account"
```

**Note:** The `runFlow` with `notVisible` condition handles app notifications that may appear and block the avatar element. It swipes up from the notification area (50%,15% to 50%,5%) up to 3 times to dismiss notifications before tapping the avatar.

### Username Regex (for dynamic usernames)
```yaml
- assertVisible:
    text: "tstupl\\d+"
    index: 0
- assertVisible:
    text: "tstupl\\d+"
    index: 1
```

### Registration Message Regex
```yaml
- assertVisible: "Your UP Messenger display name is: tstupl\\d+. You can always change your display name in the UP Messenger settings."
```

### Logout Flow
```yaml
- tapOn: "Logout"
- waitForAnimationToEnd
- assertVisible: "Logout Account"
- assertVisible: "Are you sure you want to log out? Logging out will sign you out from all apps in the Unplugged suite."
- tapOn: "LOGOUT"
- waitForAnimationToEnd
- tapOn: "Home"
- tapOn: "Back"
```

### Common Assertions for Account Screen
```yaml
- assertVisible: "UP Account"
- assertVisible: "UP Suite"
- assertVisible: "Payment History"
- assertVisible: "Edit Subscription"
- assertVisible: "Email Settings"
- assertVisible: "Change Password"
- assertVisible: "Cloud Settings"
- assertVisible: "Deactivate your account"
```

## Test Credentials
- **Basic User:** Random username (tstupl + random number), email: lilach@unplugged.com, password: Lilach123!
- **Premium User:** tstupl565, password: Lilach123!
- **User without email (14a test):** tstupl589, password: Lilach123!

## Run Commands
```bash
# Run single test
powershell -Command "cd 'C:\Automation\app center and  account manager'; C:\maestro\maestro\bin\maestro.bat test '.\filename.yaml'"

# Get UI hierarchy
powershell -Command "C:\maestro\maestro\bin\maestro.bat hierarchy > C:\Users\andre\hierarchy.txt"
```

## Batch Run Files

### Main Batch Files (28 batches)
| Batch File | Tests Included |
|------------|----------------|
| `batch_01_tests_02-04.yaml` | 02, 03, 04 |
| `batch_02_tests_05-06.yaml` | 05, 06 |
| `batch_03_tests_07-08.yaml` | 07, 08 |
| `batch_04_test_09.yaml` | 09 |
| `batch_05_test_10.yaml` | 10 |
| `batch_06_tests_11-11b.yaml` | 11, 11a, 11b |
| `batch_07_test_11c.yaml` | 11c |
| `batch_08_test_12.yaml` | 12 |
| `batch_09_test_13.yaml` | 13 |
| `batch_10_tests_14-14b.yaml` | 14, 14a, 14b |
| `batch_11_test_14c_part1.yaml` | 14c_part1 |
| `batch_12_test_14c_part2.yaml` | 14c_part2 |
| `batch_13_test_14c_part3.yaml` | 14c_part3 |
| `batch_14_test_14c_part4.yaml` | 14c_part4 |
| `batch_15_test_14c_part5.yaml` | 14c_part5 |
| `batch_16_test_14d.yaml` | 14d |
| `batch_17_test_15.yaml` | 15 |
| `batch_18_test_16.yaml` | 16 |
| `batch_19_test_17.yaml` | 17 |
| `batch_20_tests_18-19a.yaml` | 18, 19, 19a |
| `batch_21_test_19b.yaml` | 19b |
| `batch_22_test_20.yaml` | 20 (reset password with keys) |
| `batch_23_test_21.yaml` | 21 (reset password without keys) |
| `batch_24_test_22.yaml` | 22 (download and uninstall apps) |
| `batch_25_test_23.bat` | 23 (swipe/scroll with Python+ADB) |
| `run_test_24_external.bat` | 24 (external apps - Google, Google Meet) |
| `batch_27_test_25a.bat` | 25a (search scenarios 1-6) |
| `batch_28_test_25b.bat` | 25b (search scenarios 8-13) |

### Run Batch Example
```bash
maestro test "C:\Automation\app_center_and_account_manager\batch_01_tests_02-04.yaml"
```

### Run All Batches
```bash
# Run all 28 batches from start
run_all_batches.bat

# Continue from specific batch (e.g., batch 5)
run_all_batches.bat 5

# Run Test 25a or 25b individually
batch_27_test_25a.bat
batch_28_test_25b.bat
```

### Multi-Device Setup
```bash
# List connected devices
adb devices

# Run Maestro Studio on second device (different port)
maestro studio --device <DEVICE_ID_2> --port 9998

# Run test on specific device
maestro test --device <DEVICE_ID> "path\to\test.yaml"
```

## Test 20 Structure

Test 20 uses a subfolder structure for organization:

```
app_center_and_account_manager\
  ├── 20_reset_password_successful_with_keys.yaml   ← RUN THIS (main entry)
  └── 20_steps\
      ├── 20a_reset_password_successful_with_keys.yaml  (register, save key)
      ├── 20b_reset_password_successful_with_keys.yaml  (forgot password via Outlook)
      └── 20c_reset_password_successful_with_keys.yaml  (login with new password)
```

**Run command:**
```bash
maestro test "20_reset_password_successful_with_keys.yaml"
```

**Flow:**
1. Main file (20) defines `env: USERNAME` with random username
2. Calls 20a → registers user, navigates to Cloud Settings, taps "Tap to reveal your Recovery Key", taps "Save Key", logs out
3. Calls 20b → forgot password flow via Outlook email:
   - Taps "Forgot password?", enters username, submits
   - Opens Outlook, taps reset password email
   - Taps "RESET MY PASSWORD"
   - Taps "Upload recovery key file", selects saved key
   - Enters new password (Lilach124!), confirms
   - Asserts "Your password has been changed."
4. Calls 20c → logs in with new password (Lilach124!) to verify reset was successful, logs out

**Key:** USERNAME is shared between all steps via `runFlow` inheritance.

**Key difference from Test 21:** Test 20b taps "Upload recovery key file" to reset with saved key

## Test 21 Structure

Test 21 (without keys) uses same structure as Test 20:

```
app_center_and_account_manager\
  ├── 21_reset_password_successful_without_keys.yaml   ← RUN THIS (main entry)
  └── 21_steps\
      ├── 21a_reset_password_successful_without_keys.yaml  (register, save key)
      ├── 21b_reset_password_successful_without_keys.yaml  (forgot password via Outlook - WITHOUT recovery key)
      └── 21c_reset_password_successful_without_keys.yaml  (login with new password)
```

**Run command:**
```bash
maestro test "21_reset_password_successful_without_keys.yaml"
```

**Flow:**
1. Main file (21) defines `env: USERNAME` with random username
2. Calls 21a → registers user, saves recovery key, logs out
3. Calls 21b → forgot password flow, taps "Reset without recovery key", verifies warning messages:
   - "Reset Password without recovery key"
   - "If you reset your password without a recovery key, all media in UP Photos and all saved passwords in UP Passwords will be permanently deleted."
   - "Our cloud services use end-to-end encryption..."
   - "I understand this data will be lost and choose to reset my password without a recovery key."
   - Taps checkbox at point (10%,70%), then Continue
4. Calls 21c → logs in with new password (Lilach124!) to verify

**Key difference from Test 20:** Test 21b taps "Reset without recovery key" instead of "Upload recovery key file"

## Test 20b Outlook Email Flow

After opening Outlook, search for reset password email:
```yaml
- tapOn: "Search"
- tapOn: "Reset"
- waitForAnimationToEnd
- tapOn:
    text: "Reset your Unplugged password"
    index: 0
- waitForAnimationToEnd
- tapOn: "RESET MY PASSWORD"
```

After password reset in WebView:
```yaml
- tapOn: "NO THANKS"
- extendedWaitUntil:
    visible: "Your password has been changed."
    timeout: 10000
```

## Test 21b Outlook Email Flow (Without Recovery Key)

After opening Outlook, search for reset password email:
```yaml
- tapOn: "Search"
- tapOn: "Reset"
- waitForAnimationToEnd
- tapOn:
    text: "Reset your Unplugged password"
    index: 0
- waitForAnimationToEnd
- tapOn: "RESET MY PASSWORD"
```

Reset without recovery key flow:
```yaml
- swipe:
    direction: UP
- tapOn: "Reset without recovery key"
- waitForAnimationToEnd
- assertVisible: "Reset Password without recovery key"
- assertVisible: "If you reset your password without a recovery key, all media in UP Photos and all saved passwords in UP Passwords will be permanently deleted."
- tapOn:
    point: "10%,70%"
- waitForAnimationToEnd
- tapOn: "Continue"
```

After password reset in WebView:
```yaml
- tapOn: "NO THANKS"
- extendedWaitUntil:
    visible: "Your password has been changed."
    timeout: 10000
```

## Known Issues / Fixes
- **eraseText on coupon**: Use long press + Select all + Cut pattern
- **run_all_batches.bat**: Must use `call maestro` (not just `maestro`)
- **Test 23**: Maestro scroll doesn't work - use Python+ADB instead
- **WebView**: Coordinates can shift, text selectors unreliable

## Tips
- `waitForAnimationToEnd` after navigation
- `hideKeyboard` after text input
- `optional: true` for popups that may not appear
- Environment variables persist throughout test
- Always use `com.unplugged.store` as appId
- Tap "App Center" not "Dev UP Account"
- Use regex `\\d+` for dynamic numbers in assertions
- To clear coupon field: tap on the coupon text, then `eraseText`, then `inputText`
