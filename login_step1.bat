@echo off
echo ============================================
echo OJII App - LOGIN STEP 1: Open Login Screen
echo ============================================

set OUT=D:\mobile test\Test case\adb_analysis\auth_screens
set PKG=com.ojii.subscription

echo [1] Tapping Login Now button at (540, 1408)...
adb shell input tap 540 1408
timeout /t 5 /nobreak >nul

echo [2] Capturing login screen...
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\05_login_page.png"
adb shell uiautomator dump /sdcard/dump.xml
adb pull /sdcard/dump.xml "%OUT%\05_login_page.xml"

echo [3] Scrolling down to see full login form...
adb shell input swipe 540 1800 540 800 500
timeout /t 2 /nobreak >nul
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\06_login_page_scroll.png"
adb shell uiautomator dump /sdcard/dump.xml
adb pull /sdcard/dump.xml "%OUT%\06_login_page_scroll.xml"

echo ============================================
echo Login screen captured! Check the screenshots.
echo ============================================
pause
