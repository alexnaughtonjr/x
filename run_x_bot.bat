@echo off
REM ================================
REM Selenium X Poster - Batch Runner
REM ================================

REM Change to project directory
cd /d "%~dp0"

REM Optional: activate virtual environment
if exist "venv\Scripts\activate.bat" (
    call venv\Scripts\activate.bat
) else (
    echo Virtual environment not found.
    pause
    exit /b 1
)

REM Set environment variables (recommended)
REM DO NOT hardcode credentials in Python
set X_USERNAME=your_username_here
set X_PASSWORD=your_password_here

REM Optional: message to post
set X_POST_TEXT=Hello from Selenium automation!

REM Run the Selenium script
python post_to_x.py

REM Capture exit code
if %ERRORLEVEL% NEQ 0 (
    echo Script failed with error code %ERRORLEVEL%
) else (
    echo Script completed successfully
)

pause