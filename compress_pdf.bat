@echo off
REM PDF Compressor Script using Ghostscript
REM Author: Enya Elvis

REM Check if input and output are provided
if "%~1"=="" (
    echo ❌ Please provide the input PDF file path.
    echo Example: compress_pdf.bat input.pdf output.pdf
    exit /b
)

if "%~2"=="" (
    echo ❌ Please provide the output PDF file path.
    echo Example: compress_pdf.bat input.pdf output.pdf
    exit /b
)

REM Run Ghostscript compression
gswin32c ^
  -sDEVICE=pdfwrite ^
  -dCompatibilityLevel=1.4 ^
  -dPDFSETTINGS=/screen ^
  -dDownsampleColorImages=true ^
  -dColorImageResolution=90 ^
  -dDownsampleGrayImages=true ^
  -dGrayImageResolution=90 ^
  -dDownsampleMonoImages=true ^
  -dMonoImageResolution=90 ^
  -dNOPAUSE -dQUIET -dBATCH ^
  -sOutputFile="%~2" "%~1"

echo ✅ Compression complete! Output saved as %~2
