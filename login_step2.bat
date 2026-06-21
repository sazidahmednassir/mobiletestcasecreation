@echo off
echo ============================================
echo OJII App - LOGIN WITH CREDENTIALS
echo ============================================

set OUT=D:\mobile test\Test case\adb_analysis\auth_screens
set PKG=com.ojii.subscription

echo [1] Tapping Email field at (540, 754)...
adb shell input tap 540 754
timeout /t 2 /nobreak >nul

echo [2] Entering email...
adb shell input text "akash.ru.37"
adb shell input keyevent 77
adb shell input text "gmail.com"
timeout /t 1 /nobreak >nul

echo [3] Tapping Password field at (540, 954)...
adb shell input tap 540 954
timeout /t 2 /nobreak >nul

echo [4] Entering password...
adb shell input text "Cse12345"
adb shell input keyevent 77
timeout /t 1 /nobreak >nul

echo [5] Capture login form filled...
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\07_login_filled.png"
adb shell uiautomator dump /sdcard/dump.xml
adb pull /sdcard/dump.xml "%OUT%\07_login_filled.xml"

echo [6] Tapping Login button at (540, 1251)...
adb shell input tap 540 1251
timeout /t 8 /nobreak >nul

echo [7] Capture post-login screen...
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\08_post_login.png"
adb shell uiautomator dump /sdcard/dump.xml
adb pull /sdcard/dump.xml "%OUT%\08_post_login.xml"

echo [8] Navigate to Profile tab...
adb shell input tap 929 2246
timeout /t 4 /nobreak >nul
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\09_profile_auth.png"
adb shell uiautomator dump /sdcard/dump.xml
adb pull /sdcard/dump.xml "%OUT%\09_profile_auth.xml"

echo [9] Profile scroll down...
adb shell input swipe 540 1800 540 400 600
timeout /t 2 /nobreak >nul
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\10_profile_scroll.png"
adb shell uiautomator dump /sdcard/dump.xml
adb pull /sdcard/dump.xml "%OUT%\10_profile_scroll.xml"

echo [10] Navigate to Wishlist tab...
adb shell input tap 715 2246
timeout /t 4 /nobreak >nul
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\11_wishlist_auth.png"
adb shell uiautomator dump /sdcard/dump.xml
adb pull /sdcard/dump.xml "%OUT%\11_wishlist_auth.xml"

echo [11] Navigate to Cart...
adb shell input tap 540 2136
timeout /t 4 /nobreak >nul
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\12_cart_auth.png"
adb shell uiautomator dump /sdcard/dump.xml
adb pull /sdcard/dump.xml "%OUT%\12_cart_auth.xml"

echo [12] Go back to Home...
adb shell input keyevent 4
timeout /t 2 /nobreak >nul
adb shell input tap 151 2246
timeout /t 3 /nobreak >nul

echo [13] Tap on a product to add to cart...
adb shell input swipe 540 1800 540 400 600
timeout /t 2 /nobreak >nul
adb shell input tap 282 1510
timeout /t 4 /nobreak >nul
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\13_product_auth.png"
adb shell uiautomator dump /sdcard/dump.xml
adb pull /sdcard/dump.xml "%OUT%\13_product_auth.xml"

echo [14] Product detail scroll...
adb shell input swipe 540 1800 540 400 600
timeout /t 2 /nobreak >nul
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\14_product_scroll_auth.png"

echo [15] Tap Ojii It Now button...
adb shell input swipe 540 400 540 1800 400
timeout /t 1 /nobreak >nul
adb shell input tap 540 1950
timeout /t 5 /nobreak >nul
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\15_subscribe_auth.png"
adb shell uiautomator dump /sdcard/dump.xml
adb pull /sdcard/dump.xml "%OUT%\15_subscribe_auth.xml"

echo [16] Check if subscription page loaded, scroll...
adb shell input swipe 540 1800 540 400 600
timeout /t 2 /nobreak >nul
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\16_subscribe_scroll.png"
adb shell uiautomator dump /sdcard/dump.xml
adb pull /sdcard/dump.xml "%OUT%\16_subscribe_scroll.xml"

echo [17] Go back to home...
adb shell input keyevent 4
timeout /t 2 /nobreak >nul
adb shell input keyevent 4
timeout /t 2 /nobreak >nul

echo [18] Navigate to Profile to find logout...
adb shell input tap 929 2246
timeout /t 3 /nobreak >nul
adb shell input swipe 540 1800 540 400 600
timeout /t 2 /nobreak >nul
adb shell input swipe 540 1800 540 400 600
timeout /t 2 /nobreak >nul
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\17_profile_bottom.png"
adb shell uiautomator dump /sdcard/dump.xml
adb pull /sdcard/dump.xml "%OUT%\17_profile_bottom.xml"

echo ============================================
echo LOGIN + CAPTURE COMPLETE!
echo ============================================
pause
