@echo off
echo ============================================
echo OJII App - FULL APP ANALYSIS (All Screens)
echo ============================================

set OUT=D:\mobile test\Test case\adb_analysis\screens
set PKG=com.ojii.subscription
mkdir "%OUT%" 2>nul

echo [1] Launching app fresh...
adb shell am force-stop %PKG%
timeout /t 2 /nobreak >nul
adb shell am start -n %PKG%/.MainActivity
timeout /t 6 /nobreak >nul

echo [2] HOME SCREEN (Top)...
adb shell uiautomator dump /sdcard/dump.xml
adb pull /sdcard/dump.xml "%OUT%\01_home_top.xml"
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\01_home_top.png"

echo [3] HOME SCREEN (Scrolled - Products)...
adb shell input swipe 540 1800 540 400 600
timeout /t 2 /nobreak >nul
adb shell uiautomator dump /sdcard/dump.xml
adb pull /sdcard/dump.xml "%OUT%\02_home_products.xml"
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\02_home_products.png"

echo [4] HOME SCREEN (Scrolled More)...
adb shell input swipe 540 1800 540 400 600
timeout /t 2 /nobreak >nul
adb shell uiautomator dump /sdcard/dump.xml
adb pull /sdcard/dump.xml "%OUT%\03_home_scroll2.xml"
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\03_home_scroll2.png"

echo [5] HOME SCREEN (Scrolled Bottom)...
adb shell input swipe 540 1800 540 400 600
timeout /t 2 /nobreak >nul
adb shell uiautomator dump /sdcard/dump.xml
adb pull /sdcard/dump.xml "%OUT%\04_home_bottom.xml"
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\04_home_bottom.png"

echo [6] Scroll to absolute bottom...
adb shell input swipe 540 1800 540 400 600
timeout /t 2 /nobreak >nul
adb shell input swipe 540 1800 540 400 600
timeout /t 2 /nobreak >nul
adb shell uiautomator dump /sdcard/dump.xml
adb pull /sdcard/dump.xml "%OUT%\05_home_footer.xml"
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\05_home_footer.png"

echo [7] Scroll back to top...
adb shell input swipe 540 400 540 1800 300
timeout /t 1 /nobreak >nul
adb shell input swipe 540 400 540 1800 300
timeout /t 1 /nobreak >nul
adb shell input swipe 540 400 540 1800 300
timeout /t 1 /nobreak >nul
adb shell input swipe 540 400 540 1800 300
timeout /t 1 /nobreak >nul
adb shell input swipe 540 400 540 1800 300
timeout /t 2 /nobreak >nul

echo [8] TAP CATEGORIES (Bottom Nav - 2nd icon ~258,2246)...
adb shell input tap 365 2246
timeout /t 4 /nobreak >nul
adb shell uiautomator dump /sdcard/dump.xml
adb pull /sdcard/dump.xml "%OUT%\06_categories.xml"
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\06_categories.png"

echo [9] CATEGORIES - Scroll down...
adb shell input swipe 540 1800 540 400 600
timeout /t 2 /nobreak >nul
adb shell uiautomator dump /sdcard/dump.xml
adb pull /sdcard/dump.xml "%OUT%\07_categories_scroll.xml"
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\07_categories_scroll.png"

echo [10] TAP WISHLIST (Bottom Nav - 4th icon ~715,2246)...
adb shell input tap 715 2246
timeout /t 4 /nobreak >nul
adb shell uiautomator dump /sdcard/dump.xml
adb pull /sdcard/dump.xml "%OUT%\08_wishlist.xml"
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\08_wishlist.png"

echo [11] TAP PROFILE/ACCOUNT (Bottom Nav - 5th icon ~929,2246)...
adb shell input tap 929 2246
timeout /t 4 /nobreak >nul
adb shell uiautomator dump /sdcard/dump.xml
adb pull /sdcard/dump.xml "%OUT%\09_profile.xml"
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\09_profile.png"

echo [12] PROFILE - Scroll down to see more options...
adb shell input swipe 540 1800 540 400 600
timeout /t 2 /nobreak >nul
adb shell uiautomator dump /sdcard/dump.xml
adb pull /sdcard/dump.xml "%OUT%\10_profile_scroll.xml"
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\10_profile_scroll.png"

echo [13] TAP CART (Bottom Nav - center icon ~540,2136)...
adb shell input tap 540 2136
timeout /t 4 /nobreak >nul
adb shell uiautomator dump /sdcard/dump.xml
adb pull /sdcard/dump.xml "%OUT%\11_cart.xml"
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\11_cart.png"

echo [14] Go back to HOME...
adb shell input tap 151 2246
timeout /t 3 /nobreak >nul

echo [15] TAP SEARCH BAR...
adb shell input tap 540 120
timeout /t 3 /nobreak >nul
adb shell uiautomator dump /sdcard/dump.xml
adb pull /sdcard/dump.xml "%OUT%\12_search.xml"
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\12_search.png"

echo [16] Go back...
adb shell input keyevent 4
timeout /t 2 /nobreak >nul

echo [17] TAP FIRST PRODUCT (Ojii It Now button)...
adb shell input swipe 540 1800 540 400 600
timeout /t 2 /nobreak >nul
adb shell input tap 282 1510
timeout /t 4 /nobreak >nul
adb shell uiautomator dump /sdcard/dump.xml
adb pull /sdcard/dump.xml "%OUT%\13_product_detail.xml"
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\13_product_detail.png"

echo [18] PRODUCT DETAIL - Scroll down...
adb shell input swipe 540 1800 540 400 600
timeout /t 2 /nobreak >nul
adb shell uiautomator dump /sdcard/dump.xml
adb pull /sdcard/dump.xml "%OUT%\14_product_detail_scroll.xml"
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\14_product_detail_scroll.png"

echo [19] PRODUCT DETAIL - Scroll more...
adb shell input swipe 540 1800 540 400 600
timeout /t 2 /nobreak >nul
adb shell uiautomator dump /sdcard/dump.xml
adb pull /sdcard/dump.xml "%OUT%\15_product_detail_scroll2.xml"
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\15_product_detail_scroll2.png"

echo [20] TAP SUBSCRIBE NOW if visible...
adb shell input swipe 540 1800 540 400 600
timeout /t 2 /nobreak >nul
adb shell uiautomator dump /sdcard/dump.xml
adb pull /sdcard/dump.xml "%OUT%\16_product_bottom.xml"
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\16_product_bottom.png"

echo [21] Go back to home...
adb shell input keyevent 4
timeout /t 2 /nobreak >nul
adb shell input keyevent 4
timeout /t 2 /nobreak >nul

echo [22] TAP SUBSCRIBE NOW on banner...
adb shell input tap 540 1350
timeout /t 4 /nobreak >nul
adb shell uiautomator dump /sdcard/dump.xml
adb pull /sdcard/dump.xml "%OUT%\17_subscribe_flow.xml"
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\17_subscribe_flow.png"

echo [23] Go back...
adb shell input keyevent 4
timeout /t 2 /nobreak >nul

echo [24] TAP WHATSAPP BUTTON if visible...
adb shell input tap 980 1870
timeout /t 3 /nobreak >nul
adb shell uiautomator dump /sdcard/dump.xml
adb pull /sdcard/dump.xml "%OUT%\18_whatsapp.xml"
adb shell screencap -p /sdcard/s.png
adb pull /sdcard/s.png "%OUT%\18_whatsapp.png"
adb shell input keyevent 4
timeout /t 2 /nobreak >nul

echo ============================================
echo FULL ANALYSIS COMPLETE! %date% %time%
echo Total screens captured in: %OUT%
echo ============================================
pause
