@echo off
echo ============================================
echo OJII App - LOGIN + AUTHENTICATED SCREEN CAPTURE
echo ============================================

set OUT=D:\mobile test\Test case\adb_analysis\auth_screens
set PKG=com.ojii.subscription
mkdir "%OUT%" 2>nul

echo [1] Launching app fresh...
adb shell am force-stop %PKG%
timeout /t 2 /nobreak >nul
adb shell am start -n %PKG%/.MainActivity
timeout /t 6 /nobreak >nul

echo [2] Capturing HOME (not logged in)...
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\00_home_noauth.png"
adb shell uiautomator dump /sdcard/dump.xml
adb pull /sdcard/dump.xml "%OUT%\00_home_noauth.xml"

echo [3] Tapping PROFILE tab (5th icon ~929,2246)...
adb shell input tap 929 2246
timeout /t 4 /nobreak >nul
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\01_profile_noauth.png"
adb shell uiautomator dump /sdcard/dump.xml
adb pull /sdcard/dump.xml "%OUT%\01_profile_noauth.xml"

echo [4] Tapping LOGIN NOW button (~350,920)...
adb shell input tap 350 920
timeout /t 5 /nobreak >nul
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\02_login_screen.png"
adb shell uiautomator dump /sdcard/dump.xml
adb pull /sdcard/dump.xml "%OUT%\02_login_screen.xml"

echo [5] Scroll down a bit to see login form...
adb shell input swipe 540 1500 540 900 400
timeout /t 2 /nobreak >nul
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\03_login_form.png"
adb shell uiautomator dump /sdcard/dump.xml
adb pull /sdcard/dump.xml "%OUT%\03_login_form.xml"

echo [6] Another capture of login screen area...
adb shell input swipe 540 900 540 1500 400
timeout /t 2 /nobreak >nul
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\04_login_top.png"
adb shell uiautomator dump /sdcard/dump.xml
adb pull /sdcard/dump.xml "%OUT%\04_login_top.xml"

echo ============================================
echo STEP 1 COMPLETE - Login screen captured
echo Now analyzing UI to find input fields...
echo ============================================
pause
