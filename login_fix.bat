@echo off
echo ============================================
echo OJII App - FIX LOGIN
echo ============================================

set OUT=D:\mobile test\Test case\adb_analysis\auth_screens
set PKG=com.ojii.subscription

echo [1] Force stop and restart app...
adb shell am force-stop %PKG%
timeout /t 2 /nobreak >nul
adb shell am start -n %PKG%/.MainActivity
timeout /t 6 /nobreak >nul

echo [2] Go to Profile tab...
adb shell input tap 929 2246
timeout /t 4 /nobreak >nul

echo [3] Tap Login Now at (540, 1408)...
adb shell input tap 540 1408
timeout /t 5 /nobreak >nul

echo [4] Tap Email field at (540, 754)...
adb shell input tap 540 754
timeout /t 2 /nobreak >nul

echo [5] Type email address...
adb shell input text "akash.ru.37"
timeout /t 1 /nobreak >nul
adb shell input keyevent 77
timeout /t 1 /nobreak >nul
adb shell input text "gmail.com"
timeout /t 1 /nobreak >nul

echo [6] Hide keyboard...
adb shell input keyevent 4
timeout /t 2 /nobreak >nul

echo [7] Tap Password field at (540, 954)...
adb shell input tap 540 954
timeout /t 2 /nobreak >nul

echo [8] Type password...
adb shell input text "Cse12345"
timeout /t 1 /nobreak >nul
adb shell input keyevent 77
timeout /t 1 /nobreak >nul

echo [9] Capture filled form...
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\07_login_filled.png"

echo [10] Hide keyboard and tap Login...
adb shell input keyevent 4
timeout /t 1 /nobreak >nul
adb shell input tap 540 1251
timeout /t 8 /nobreak >nul

echo [11] Capture post-login...
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\08_post_login.png"
adb shell uiautomator dump /sdcard/dump.xml
adb pull /sdcard/dump.xml "%OUT%\08_post_login.xml"

echo [12] Go to Profile...
adb shell input tap 929 2246
timeout /t 4 /nobreak >nul
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\09_profile_auth.png"
adb shell uiautomator dump /sdcard/dump.xml
adb pull /sdcard/dump.xml "%OUT%\09_profile_auth.xml"

echo [13] Scroll Profile down...
adb shell input swipe 540 1800 540 400 600
timeout /t 2 /nobreak >nul
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\10_profile_scroll.png"
adb shell uiautomator dump /sdcard/dump.xml
adb pull /sdcard/dump.xml "%OUT%\10_profile_scroll.xml"

echo [14] Scroll Profile more...
adb shell input swipe 540 1800 540 400 600
timeout /t 2 /nobreak >nul
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\10b_profile_scroll2.png"
adb shell uiautomator dump /sdcard/dump.xml
adb pull /sdcard/dump.xml "%OUT%\10b_profile_scroll2.xml"

echo [15] Go to Wishlist...
adb shell input tap 715 2246
timeout /t 4 /nobreak >nul
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\11_wishlist_auth.png"
adb shell uiautomator dump /sdcard/dump.xml
adb pull /sdcard/dump.xml "%OUT%\11_wishlist_auth.xml"

echo [16] Go to Cart...
adb shell input tap 540 2136
timeout /t 4 /nobreak >nul
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\12_cart_auth.png"
adb shell uiautomator dump /sdcard/dump.xml
adb pull /sdcard/dump.xml "%OUT%\12_cart_auth.xml"

echo [17] Go back, tap Home, tap a product...
adb shell input keyevent 4
timeout /t 2 /nobreak >nul
adb shell input tap 151 2246
timeout /t 3 /nobreak >nul
adb shell input swipe 540 1800 540 400 600
timeout /t 2 /nobreak >nul
adb shell input tap 282 1510
timeout /t 4 /nobreak >nul
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\13_product_auth.png"
adb shell uiautomator dump /sdcard/dump.xml
adb pull /sdcard/dump.xml "%OUT%\13_product_auth.xml"

echo [18] Scroll product detail...
adb shell input swipe 540 1800 540 400 600
timeout /t 2 /nobreak >nul
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\14_product_scroll.png"
adb shell input swipe 540 1800 540 400 600
timeout /t 2 /nobreak >nul
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\14b_product_scroll2.png"

echo ============================================
echo DONE! Check auth_screens folder.
echo ============================================
pause
