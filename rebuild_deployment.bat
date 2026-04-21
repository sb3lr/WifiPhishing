@echo off
setlocal enabledelayedexpansion

:: هذا السكربت وظيفته أتمتة عملية "حقن" صفحات التصيد داخل برنامج MyPublicWiFi
:: يقوم بنسخ الملفات المعدلة من مجلد المشروع إلى المجلدات الحقيقية للبرنامج على مستوى النظام

echo ===================================================
echo [!] MyPublicWiFi Global Patch - Total Rebuild
echo ===================================================

:: 1. التحقق من صلاحيات المسؤول (Administrator)
:: لأن تعديل الملفات في Program Files يتطلب صلاحيات كاملة
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo [ERROR] يرجى تشغيل السكربت كمسؤول (Run as Administrator)!
    echo انقر بالزر الأيمن على الملف واختر 'Run as Administrator'.
    pause
    exit /b 1
)

:: 2. تحديد المسارات (Paths)
:: SOURCE_DIR: هو مجلد المشروع الحالي الذي يحتوي على login.html و success.html
:: TARGET_BASE: هو المجلد الذي يستخدمه برنامج MyPublicWiFi لعرض الصفحات للضحايا
set "SOURCE_DIR=%~dp0fixed_web"
set "TARGET_BASE=C:\Program Files (x86)\MyPublicWiFi\Web"

:: التأكد من أن البرنامج مثبت في المسار الصحيح
if not exist "%TARGET_BASE%" (
    echo [ERROR] لم يتم العثور على مسار برنامج MyPublicWiFi في: %TARGET_BASE%
    pause
    exit /b 1
)

echo [+] Patching Root Folder...
:: نسخ الملفات إلى المجلد الرئيسي للويب في البرنامج
copy /Y "%SOURCE_DIR%\login.html" "%TARGET_BASE%\login.html" >nul
copy /Y "%SOURCE_DIR%\success.html" "%TARGET_BASE%\success.html" >nul

echo [+] Patching ALL Language Subfolders...
:: برنامج MyPublicWiFi يحتوي على مجلدات فرعية لكل لغة (ar, en, fr, إلخ)
:: هذا الجزء يقوم بالمرور على كل المجلدات واستبدال الصفحات فيها لضمان ظهور الفخ مهما كانت لغة جهاز الضحية
for /D %%D in ("%TARGET_BASE%\*") do (
    echo [>] Patching Folder: %%~nxD
    copy /Y "%SOURCE_DIR%\login.html" "%%D\login.html" >nul
    copy /Y "%SOURCE_DIR%\success.html" "%%D\success.html" >nul
)

echo [+] Patching Preview Folders...
:: استبدال الصفحات في مجلدات المعاينة أيضاً (Preview) لضمان الشمولية
if exist "%TARGET_BASE%\preview" (
    for /D %%D in ("%TARGET_BASE%\preview\*") do (
        echo [>] Patching Preview Folder: %%~nxD
        copy /Y "%SOURCE_DIR%\login.html" "%%D\login.html" >nul
        copy /Y "%SOURCE_DIR%\success.html" "%%D\success.html" >nul
    )
)

echo.
echo ===================================================
echo [SUCCESS] تم الانتهاء من نشر الملفات بنجاح!
echo [!] يرجى إعادة تشغيل برنامج MyPublicWiFi لتفعيل التغييرات.
echo ===================================================
echo.
pause
