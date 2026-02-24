@echo off
echo ==========================================
echo Running All Maestro Tests (02 - 14c)
echo ==========================================
echo.

cd /d "C:\Automation\app center and  account manager"

echo [Test 02] Up Account Premium
maestro test "02_Up_account_premium.yaml"
if %ERRORLEVEL% NEQ 0 echo Test 02 FAILED

echo [Test 03] Basic Without Free Trial Get 14 Days Free Coupon
maestro test "03_basic_without_free_trial_get_14_days_free_coupon.yaml"
if %ERRORLEVEL% NEQ 0 echo Test 03 FAILED

echo [Test 04] Basic User Continue With Free Basic Plan
maestro test "04_basic_user_continue_with_free_basic_plan.yaml"
if %ERRORLEVEL% NEQ 0 echo Test 04 FAILED

echo [Test 05] Register And Verify Basic User Account
maestro test "05_register_and_verify_basic_user_account.yaml"
if %ERRORLEVEL% NEQ 0 echo Test 05 FAILED

echo [Test 06] Forgot My Password
maestro test "06_forgot_my_password.yaml"
if %ERRORLEVEL% NEQ 0 echo Test 06 FAILED

echo [Test 07] Failed Subscription
maestro test "07_failed_subscription.yaml"
if %ERRORLEVEL% NEQ 0 echo Test 07 FAILED

echo [Test 08] Register Password Strength
maestro test "08_register__password_strength.yaml"
if %ERRORLEVEL% NEQ 0 echo Test 08 FAILED

echo [Test 09] Subscription Page All Coupons 14 Days Free
maestro test "09_subscription_page_all_coupons_14_days_free.yaml"
if %ERRORLEVEL% NEQ 0 echo Test 09 FAILED

echo [Test 10] Subscription Page All Coupons Paid
maestro test "10_subscription_page_all_coupons_paid.yaml"
if %ERRORLEVEL% NEQ 0 echo Test 10 FAILED

echo [Test 11] Register Invalid Inputs
maestro test "11_register_invalid_inputs.yaml"
if %ERRORLEVEL% NEQ 0 echo Test 11 FAILED

echo [Test 11a] Register Invalid Inputs Part A
maestro test "11a_register_invalid_inputs.yaml"
if %ERRORLEVEL% NEQ 0 echo Test 11a FAILED

echo [Test 11b] Register Invalid Inputs Part B
maestro test "11b_register_invalid_inputs.yaml"
if %ERRORLEVEL% NEQ 0 echo Test 11b FAILED

echo [Test 11c] Register Invalid Inputs Part C
maestro test "11c_register_invalid_inputs.yaml"
if %ERRORLEVEL% NEQ 0 echo Test 11c FAILED

echo [Test 12] Register With Password 64 Characters
maestro test "12_register_with_password_that_include_64_characters.yaml"
if %ERRORLEVEL% NEQ 0 echo Test 12 FAILED

echo [Test 13] Sign In Manual Failed
maestro test "13_sign_in_manual_failed.yaml"
if %ERRORLEVEL% NEQ 0 echo Test 13 FAILED

echo [Test 14] Verify Email Already Verified
maestro test "14_verify_ email_ email_already_verified.yaml"
if %ERRORLEVEL% NEQ 0 echo Test 14 FAILED

echo [Test 14a] Verify Email No Email Address
maestro test "14a_verify_emaill_no_email_address.yaml"
if %ERRORLEVEL% NEQ 0 echo Test 14a FAILED

echo [Test 14b] Verify Email Not Verified
maestro test "14b_verify_emaill__email_not_verified.yaml"
if %ERRORLEVEL% NEQ 0 echo Test 14b FAILED

echo [Test 14c Part 1] Email Verification Error Handling Tests 1-3
maestro test "14c_verify_emaill_email_verification_error_handling_part1_tests1-3.yaml"
if %ERRORLEVEL% NEQ 0 echo Test 14c Part 1 FAILED

echo [Test 14c Part 2] Email Verification Error Handling Tests 4-6
maestro test "14c_verify_emaill_email_verification_error_handling_part2_tests4-6.yaml"
if %ERRORLEVEL% NEQ 0 echo Test 14c Part 2 FAILED

echo [Test 14c Part 3] Email Verification Error Handling Tests 7-9
maestro test "14c_verify_emaill_email_verification_error_handling_part3_tests7-9.yaml"
if %ERRORLEVEL% NEQ 0 echo Test 14c Part 3 FAILED

echo [Test 14c Part 4] Email Verification Error Handling Tests 10-11
maestro test "14c_verify_emaill_email_verification_error_handling_part4_tests10-11.yaml"
if %ERRORLEVEL% NEQ 0 echo Test 14c Part 4 FAILED

echo [Test 14c Part 5] Email Verification Error Handling Tests 12-13
maestro test "14c_verify_emaill_email_verification_error_handling_part5_tests12-13.yaml"
if %ERRORLEVEL% NEQ 0 echo Test 14c Part 5 FAILED

echo.
echo ==========================================
echo All Tests Completed!
echo ==========================================
pause
