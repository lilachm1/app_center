# Maestro Mobile Tests - App Center & Account Manager

## Project Info
- **Path:** C:\Automation\app center and account manager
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
   - Fixed: Use `doubleTapOn` + `tapOn: "DELETE"` to clear coupon field instead of `eraseText`
   - Fixed: Second coupon change uses `doubleTapOn: "warroom"` (not UP2025)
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

## Notes
- Always use `com.unplugged.store` as appId (not com.unplugged.account.dev)
- Tap "App Center" not "Dev UP Account"
- Use regex `\\d+` for dynamic numbers in assertions
- Cloud sync popup may not always appear - handle accordingly
- To clear coupon field: use `doubleTapOn: "TEXT"` then `tapOn: "DELETE"` (eraseText doesn't work)
