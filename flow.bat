```bat
@echo off
setlocal
pushd "%~dp0" || exit /b 1
title Motor Insurance Analytics Project Structure

set "PROJECT=%~dp0motor_insurance_analytics"

echo Creating Motor Insurance Analytics project...

if not exist "%PROJECT%" mkdir "%PROJECT%"
if not exist "%PROJECT%\data" mkdir "%PROJECT%\data"
if not exist "%PROJECT%\data\raw" mkdir "%PROJECT%\data\raw"
if not exist "%PROJECT%\data\cleaned" mkdir "%PROJECT%\data\cleaned"
if not exist "%PROJECT%\notebooks" mkdir "%PROJECT%\notebooks"
if not exist "%PROJECT%\src" mkdir "%PROJECT%\src"
if not exist "%PROJECT%\app" mkdir "%PROJECT%\app"
if not exist "%PROJECT%\reports" mkdir "%PROJECT%\reports"
if not exist "%PROJECT%\tests" mkdir "%PROJECT%\tests"
if not exist "%PROJECT%\logs" mkdir "%PROJECT%\logs"

REM Source Python files
type nul > "%PROJECT%\src\__init__.py"
type nul > "%PROJECT%\src\data_loader.py"
type nul > "%PROJECT%\src\validation.py"
type nul > "%PROJECT%\src\data_cleaner.py"
type nul > "%PROJECT%\src\insurance_analysis.py"
type nul > "%PROJECT%\src\visualization.py"
type nul > "%PROJECT%\src\insights.py"
type nul > "%PROJECT%\src\logger.py"

REM Streamlit application
type nul > "%PROJECT%\app\streamlit_app.py"

REM Business report
type nul > "%PROJECT%\reports\business_report.md"

REM Pytest files
type nul > "%PROJECT%\tests\test_pipeline.py"
type nul > "%PROJECT%\tests\test_analysis.py"
type nul > "%PROJECT%\tests\test_validation.py"

REM Root-level files
type nul > "%PROJECT%\run_pipeline.py"
type nul > "%PROJECT%\requirements.txt"
type nul > "%PROJECT%\Dockerfile"
type nul > "%PROJECT%\.dockerignore"
type nul > "%PROJECT%\.gitignore"
type nul > "%PROJECT%\README.md"

echo.
echo Project structure created successfully!
echo.
echo Next steps:
echo 1. Add the five CSV files to data\raw.
echo 2. Create insurance_analysis.ipynb in notebooks.
echo 3. Implement the required Python functions.
echo 4. Add dependencies to requirements.txt.
echo.
tree "%PROJECT%" /F
pause
endlocal
```