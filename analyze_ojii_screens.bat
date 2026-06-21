@echo off
echo ============================================
echo OJII App - Multi-Screen Analysis
echo ============================================

set OUTPUT_DIR=D:\mobile test\Test case\adb_analysis
set PKG=com.ojii.subscription

echo [1] Launching OJII Subscription app...
adb shell am start -n %PKG%/.MainActivity
timeout /t 5 /nobreak >nul

echo [2] Capturing Screen 1 - Launch/Splash/Home...
adb shell uiautomator dump /sdcard/screen1.xml
adb pull /sdcard/screen1.xml "%OUTPUT_DIR%\screen1_launch.xml"
adb shell screencap -p /sdcard/s1.png
adb pull /sdcard/s1.png "%OUTPUT_DIR%\screen1_launch.png"
echo Screen 1 captured.
timeout /t 3 /nobreak >nul

echo [3] Getting app package details...
adb shell dumpsys package %PKG% > "%OUTPUT_DIR%\app_full_details.txt"

echo [4] Getting all activities, services, receivers...
adb shell dumpsys package %PKG% | findstr "Activity" > "%OUTPUT_DIR%\app_activities.txt"
adb shell dumpsys package %PKG% | findstr "permission" > "%OUTPUT_DIR%\app_permissions.txt"

echo [5] Capturing current activity after launch...
adb shell dumpsys activity activities | findstr "mResumedActivity" > "%OUTPUT_DIR%\current_activity.txt"
adb shell dumpsys window | findstr "mCurrentFocus" >> "%OUTPUT_DIR%\current_activity.txt"
type "%OUTPUT_DIR%\current_activity.txt"

echo [6] Dumping current screen UI again...
adb shell uiautomator dump /sdcard/screen2.xml
adb pull /sdcard/screen2.xml "%OUTPUT_DIR%\screen2_current.xml"
adb shell screencap -p /sdcard/s2.png
adb pull /sdcard/s2.png "%OUTPUT_DIR%\screen2_current.png"

echo [7] Trying to find bottom nav or menu items...
adb shell uiautomator dump /sdcard/nav.xml
adb pull /sdcard/nav.xml "%OUTPUT_DIR%\nav_elements.xml"

echo [8] Scrolling down to see more content...
adb shell input swipe 540 1800 540 600 500
timeout /t 2 /nobreak >nul
adb shell uiautomator dump /sdcard/screen3.xml
adb pull /sdcard/screen3.xml "%OUTPUT_DIR%\screen3_scrolled.xml"
adb shell screencap -p /sdcard/s3.png
adb pull /sdcard/s3.png "%OUTPUT_DIR%\screen3_scrolled.png"

echo [9] Scrolling down again...
adb shell input swipe 540 1800 540 600 500
timeout /t 2 /nobreak >nul
adb shell uiautomator dump /sdcard/screen4.xml
adb pull /sdcard/screen4.xml "%OUTPUT_DIR%\screen4_scrolled2.xml"
adb shell screencap -p /sdcard/s4.png
adb pull /sdcard/s4.png "%OUTPUT_DIR%\screen4_scrolled2.png"

echo [10] Pressing back to check navigation...
adb shell input keyevent 4
timeout /t 2 /nobreak >nul
adb shell uiautomator dump /sdcard/screen5.xml
adb pull /sdcard/screen5.xml "%OUTPUT_DIR%\screen5_back.xml"
adb shell screencap -p /sdcard/s5.png
adb pull /sdcard/s5.png "%OUTPUT_DIR%\screen5_back.png"

echo [11] Getting WebView URLs if any...
adb shell dumpsys webviewupdate > "%OUTPUT_DIR%\webview_info.txt"

echo [12] Getting app memory and performance info...
adb shell dumpsys meminfo %PKG% > "%OUTPUT_DIR%\app_memory.txt"

echo ============================================
echo MULTI-SCREEN ANALYSIS COMPLETE!
echo Results in: %OUTPUT_DIR%
echo ============================================
pause
