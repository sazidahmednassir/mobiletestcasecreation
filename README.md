# OJII Subscription - Mobile QA Test Repository

This repository contains comprehensive mobile QA test documentation and analysis tools for the **OJII Subscription** mobile application.

## Repository Contents

*   **[OJII_Subscription_QA_TestCases.xlsx](file:///d:/mobile%20test/Test%20case/OJII_Subscription_QA_TestCases.xlsx)**: The complete mobile QA test repository covering 238 structured test cases across 14 modules:
    *   *Summary*: Dynamic dashboard and total count synchronizer.
    *   *Authentication*: OTP verification, registration, and session management scenarios.
    *   *Home & Landing*, *Product Browsing*, *Product Details*, *Subscription Flow*, *Cart Management*, *Wishlist*, *Search*, *Profile & Account*, *Navigation & UI*, *Permissions & Device*, *Offline & Network*, and *WhatsApp & External*.
*   **[adb_analysis/](file:///d:/mobile%20test/Test%20case/adb_analysis/)**: XML hierarchy dumps, screenshots, and package properties extracted from the physical Redmi Note 13 device.
*   **Batch Scripts (`*.bat`)**: Shell scripts automating device screenshot capture, launch, and login sequences.
*   **Skills**: A reusable guide on [mobile_automation_testcases_generation.md](file:///C:/Users/Hi/.gemini/antigravity-ide/skills/mobile_automation_testcases_generation.md) detailing Android ADB analysis and Appium/WebdriverIO Page Object Model integration.

## Usage & Updates

Run `node update_excel.js` to modify or add test cases. Run `node verify_outputs.js` to validate that sheet case counts match the Summary sheet metrics.
