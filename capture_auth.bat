@echo off
echo ============================================
echo OJII App - CAPTURE ALL AUTHENTICATED SCREENS
echo ============================================

set OUT=D:\mobile test\Test case\adb_analysis\auth_screens
set PKG=com.ojii.subscription
mkdir "%OUT%" 2>nul

echo [1] Capture current screen...
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\A01_current.png"
adb shell uiautomator dump /sdcard/dump.xml
adb pull /sdcard/dump.xml "%OUT%\A01_current.xml"

echo [2] Go to HOME tab...
adb shell input tap 151 2246
timeout /t 4 /nobreak >nul
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\A02_home_auth.png"
adb shell uiautomator dump /sdcard/dump.xml
adb pull /sdcard/dump.xml "%OUT%\A02_home_auth.xml"

echo [3] Home scroll down...
adb shell input swipe 540 1800 540 400 600
timeout /t 2 /nobreak >nul
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\A03_home_scroll.png"

echo [4] Go to PROFILE tab...
adb shell input tap 929 2246
timeout /t 4 /nobreak >nul
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\A04_profile_auth.png"
adb shell uiautomator dump /sdcard/dump.xml
adb pull /sdcard/dump.xml "%OUT%\A04_profile_auth.xml"

echo [5] Profile scroll down...
adb shell input swipe 540 1800 540 400 600
timeout /t 2 /nobreak >nul
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\A05_profile_scroll.png"
adb shell uiautomator dump /sdcard/dump.xml
adb pull /sdcard/dump.xml "%OUT%\A05_profile_scroll.xml"

echo [6] Profile scroll more...
adb shell input swipe 540 1800 540 400 600
timeout /t 2 /nobreak >nul
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\A06_profile_scroll2.png"
adb shell uiautomator dump /sdcard/dump.xml
adb pull /sdcard/dump.xml "%OUT%\A06_profile_scroll2.xml"

echo [7] Go to WISHLIST tab...
adb shell input tap 715 2246
timeout /t 4 /nobreak >nul
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\A07_wishlist_auth.png"
adb shell uiautomator dump /sdcard/dump.xml
adb pull /sdcard/dump.xml "%OUT%\A07_wishlist_auth.xml"

echo [8] Go to CART...
adb shell input tap 540 2136
timeout /t 4 /nobreak >nul
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\A08_cart_auth.png"
adb shell uiautomator dump /sdcard/dump.xml
adb pull /sdcard/dump.xml "%OUT%\A08_cart_auth.xml"

echo [9] Go back, Home, tap product...
adb shell input keyevent 4
timeout /t 2 /nobreak >nul
adb shell input tap 151 2246
timeout /t 3 /nobreak >nul
adb shell input swipe 540 1800 540 400 600
timeout /t 2 /nobreak >nul
adb shell input tap 282 1510
timeout /t 5 /nobreak >nul
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\A09_product_auth.png"
adb shell uiautomator dump /sdcard/dump.xml
adb pull /sdcard/dump.xml "%OUT%\A09_product_auth.xml"

echo [10] Product scroll...
adb shell input swipe 540 1800 540 400 600
timeout /t 2 /nobreak >nul
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\A10_product_scroll.png"
adb shell uiautomator dump /sdcard/dump.xml
adb pull /sdcard/dump.xml "%OUT%\A10_product_scroll.xml"

echo [11] Product scroll more...
adb shell input swipe 540 1800 540 400 600
timeout /t 2 /nobreak >nul
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\A11_product_scroll2.png"

echo [12] Go back, go to Categories...
adb shell input keyevent 4
timeout /t 2 /nobreak >nul
adb shell input tap 365 2246
timeout /t 4 /nobreak >nul
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\A12_categories_auth.png"
adb shell uiautomator dump /sdcard/dump.xml
adb pull /sdcard/dump.xml "%OUT%\A12_categories_auth.xml"

echo [13] Tap Search bar...
adb shell input tap 540 120
timeout /t 3 /nobreak >nul
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\A13_search_auth.png"
adb shell uiautomator dump /sdcard/dump.xml
adb pull /sdcard/dump.xml "%OUT%\A13_search_auth.xml"

echo [14] Go back...
adb shell input keyevent 4
timeout /t 2 /nobreak >nul

echo [15] Go to Profile, look for My Orders...
adb shell input tap 929 2246
timeout /t 3 /nobreak >nul
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\A14_profile_top.png"
adb shell uiautomator dump /sdcard/dump.xml
adb pull /sdcard/dump.xml "%OUT%\A14_profile_top.xml"

echo ============================================
echo AUTHENTICATED CAPTURE COMPLETE!
echo ============================================
pause
