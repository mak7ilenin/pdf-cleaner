@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

REM === Set your Ghostscript path here ===
set "GS=C:\Program Files\gs\gs10.07.0\bin\gswin64c.exe"

if not exist "%GS%" (
    echo Ghostscript not found:
    echo %GS%
    pause
    exit /b 1
)

if not exist "out" mkdir "out"
if not exist "temp" mkdir "temp"

for %%F in (*.pdf) do (
    echo Processing: %%F

    del /q "temp\cover.pdf" 2>nul
    del /q "temp\body.pdf" 2>nul
    del /q "temp\merged.pdf" 2>nul

    REM ===== 1) First page (cover / design-heavy page) =====
    REM Logic:
    REM - normalize
    REM - threshold 80%%
    REM - negate
    REM Converts white text on colored background
    REM into black text on white background
    magick -density 300 "%%F[0]" ^
        -colorspace Gray ^
        -normalize ^
        -threshold 80%% ^
        -negate ^
        -compress Group4 ^
        "temp\cover.pdf"

    REM ===== 2) Remaining pages =====
    REM Optimized for text readability and toner saving
    magick -density 300 "%%F[1-9999]" ^
        -colorspace Gray ^
        -normalize ^
        -brightness-contrast 10x25 ^
        -white-threshold 88%% ^
        -compress Group4 ^
        "temp\body.pdf" 2>nul

    REM ===== 3) Merge back into single PDF =====
    if exist "temp\body.pdf" (
        "%GS%" ^
          -q -dNOPAUSE -dBATCH -dSAFER ^
          -sDEVICE=pdfwrite ^
          -dAutoRotatePages=/None ^
          -sOutputFile="out\%%~nF_clean.pdf" ^
          "temp\cover.pdf" "temp\body.pdf"
    ) else (
        copy /y "temp\cover.pdf" "out\%%~nF_clean.pdf" >nul
    )
)

echo Done.
pause