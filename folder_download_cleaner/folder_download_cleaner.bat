@echo off
title Downloads Folder Cleaner

REM --- Script will run inside the Downloads folder ---
cd /d "%userprofile%\Downloads"

echo Creating folders...
if not exist 01_Images mkdir 01_Images
if not exist 02_Videos mkdir 02_Videos
if not exist 03_Documents mkdir 03_Documents
if not exist 04_Music mkdir 04_Music
if not exist 05_Archives mkdir 05_Archives
if not exist 06_Programs mkdir 06_Programs
if not exist 07_Others mkdir 07_Others

echo Sorting files...

REM --- Move Image Files ---
move *.jpg 01_Images\ > nul 2>&1
move *.jpeg 01_Images\ > nul 2>&1
move *.png 01_Images\ > nul 2>&1
move *.gif 01_Images\ > nul 2>&1
move *.webp 01_Images\ > nul 2>&1

REM --- Move Video Files ---
move *.mp4 02_Videos\ > nul 2>&1
move *.mov 02_Videos\ > nul 2>&1
move *.avi 02_Videos\ > nul 2>&1

REM --- Move Document Files ---
move *.pdf 03_Documents\ > nul 2>&1
move *.docx 03_Documents\ > nul 2>&1
move *.xlsx 03_Documents\ > nul 2>&1
move *.pptx 03_Documents\ > nul 2>&1
move *.txt 03_Documents\ > nul 2>&1

REM --- Move Music Files ---
move *.mp3 04_Music\ > nul 2>&1
move *.wav 04_Music\ > nul 2>&1

REM --- Move Compressed/Archive Files ---
move *.zip 05_Archives\ > nul 2>&1
move *.rar 05_Archives\ > nul 2>&1
move *.7z 05_Archives\ > nul 2>&1

REM --- Move Program Installers ---
move *.exe 06_Programs\ > nul 2>&1
move *.msi 06_Programs\ > nul 2>&1

echo.
echo All files have been sorted!
pause