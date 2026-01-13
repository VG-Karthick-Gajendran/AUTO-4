@echo off
setlocal enabledelayedexpansion

:: ============================================================
:: CONFIGURATION
:: ============================================================
:: Mode: 1 = Run only Robot tests, 2 = Run Robot + Excel + DB
set mode=2

:: Base filename for reports (no spaces)
set filename=AutomationResults-19Nov

:: ============================================================
:: PATHS
:: ============================================================
:: Folder of this script
set BASE_DIR=%~dp0

:: Go one level up to parent folder
cd /d "%BASE_DIR%"
cd ..
set PARENT_DIR=%cd%

:: Subfolders
set REPORT_DIR=%PARENT_DIR%\reports\%filename%
set SCRIPT_PATH=%PARENT_DIR%\Library\Dashboard_Libraries\VLMS_sample.py

:: Table name for PostgreSQL
set TABLE_NAME=VLMS_4.2_HF43_19-11-2025

:: Output Excel filename
set OUTPUT_XLSX=%filename%.xlsx

:: ============================================================
:: RUN ROBOT FRAMEWORK TESTS
:: ============================================================
echo.
echo ===========================
echo Running Robot Framework tests...
echo ===========================

:: Run Robot tests here (modify your test suite as needed)
robot -d VLMS_4.2.4_HF-43_21Nov/Admin -e Sanity -i Regression -i Admin_Test VLMS4.2.SP4_Regression

echo.
echo ✅ Robot tests completed.
echo Report folder: %REPORT_DIR%

:: ============================================================
:: CHECK MODE
:: ============================================================
if "%mode%"=="1" (
    echo.
    echo ✅ Skipping Excel/DB generation.
    goto end
)

:: ============================================================
:: RUN PYTHON SCRIPT: Generate Excel & Push to DB
:: ============================================================
echo.
echo Generating Excel and pushing results to DB...
python "%SCRIPT_PATH%" "%REPORT_DIR%" "%OUTPUT_XLSX%" "%TABLE_NAME%"

:end
echo.
echo ✅ All operations completed successfully.