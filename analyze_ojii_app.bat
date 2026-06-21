@echo off
echo ============================================
echo OJII Subscription App - ADB Analysis Script
echo ============================================
echo.

set OUTPUT_DIR=D:\mobile test\Test case\adb_analysis
mkdir "%OUTPUT_DIR%" 2>nul

echo [1/8] Checking ADB connection...
adb devices > "%OUTPUT_DIR%\01_devices.txt" 2>&1
type "%OUTPUT_DIR%\01_devices.txt"
echo.

echo [2/8] Getting device info...
(
echo === Device Model ===
adb shell getprop ro.product.model
echo === Android Version ===
adb shell getprop ro.build.version.release
echo === SDK Version ===
adb shell getprop ro.build.version.sdk
echo === Screen Resolution ===
adb shell wm size
echo === Screen Density ===
adb shell wm density
) > "%OUTPUT_DIR%\02_device_info.txt" 2>&1
type "%OUTPUT_DIR%\02_device_info.txt"
echo.

echo [3/8] Listing installed packages (OJII related)...
adb shell pm list packages > "%OUTPUT_DIR%\03_all_packages.txt" 2>&1
adb shell pm list packages | findstr /i "ojii oji fashion" > "%OUTPUT_DIR%\03_ojii_packages.txt" 2>&1
echo Found packages:
type "%OUTPUT_DIR%\03_ojii_packages.txt"
echo.

echo [4/8] Getting current foreground activity...
adb shell dumpsys activity activities | findstr "mResumedActivity" > "%OUTPUT_DIR%\04_current_activity.txt" 2>&1
adb shell dumpsys window | findstr "mCurrentFocus" >> "%OUTPUT_DIR%\04_current_activity.txt" 2>&1
type "%OUTPUT_DIR%\04_current_activity.txt"
echo.

echo [5/8] Dumping UI hierarchy (UIAutomator)...
adb shell uiautomator dump /sdcard/ui_dump.xml
adb pull /sdcard/ui_dump.xml "%OUTPUT_DIR%\05_ui_hierarchy.xml"
echo UI hierarchy saved.
echo.

echo [6/8] Taking screenshot of current screen...
adb shell screencap -p /sdcard/screen1.png
adb pull /sdcard/screen1.png "%OUTPUT_DIR%\06_screenshot_current.png"
echo Screenshot saved.
echo.

echo [7/8] Getting app permissions and activities...
for /f "tokens=1,* delims=:" %%a in ('type "%OUTPUT_DIR%\03_ojii_packages.txt"') do (
    set PKG=%%b
)
if defined PKG (
    echo Found package: %PKG%
    adb shell dumpsys package %PKG% > "%OUTPUT_DIR%\07_app_details.txt" 2>&1
    echo App details saved.
) else (
    echo No OJII package found automatically.
    echo Please open the OJII app on your device, then run this command manually:
    echo   adb shell dumpsys window ^| findstr mCurrentFocus
    echo Then run: adb shell dumpsys package [package_name] ^> "%OUTPUT_DIR%\07_app_details.txt"
)
echo.

echo [8/8] Getting all activities for the app...
if defined PKG (
    adb shell cmd package resolve-activity --brief %PKG% > "%OUTPUT_DIR%\08_main_activity.txt" 2>&1
)
echo.

echo ============================================
echo ANALYSIS COMPLETE!
echo Results saved to: %OUTPUT_DIR%
echo ============================================
echo.
echo IMPORTANT: Please open the OJII app on your device
echo and run this script AGAIN to capture the app's UI.
echo.
echo For additional screens, navigate to each screen
echo on your phone, then run these commands:
echo   adb shell uiautomator dump /sdcard/ui_dump.xml
echo   adb pull /sdcard/ui_dump.xml "%OUTPUT_DIR%\screen_NAME.xml"
echo   adb shell screencap -p /sdcard/screen.png
echo   adb pull /sdcard/screen.png "%OUTPUT_DIR%\screen_NAME.png"
echo.
pause
