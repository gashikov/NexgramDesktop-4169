@echo off
setlocal
if "%~1"=="" (echo Usage: nexgram-icons.cmd C:\path\N.png & exit /b 1)
set "SRC=%~f1"
if not exist "%SRC%" (echo Input PNG not found & exit /b 1)
cd /d "%~dp0.."
where magick >nul 2>&1 || (echo ImageMagick magick.exe not found & exit /b 1)
magick "%SRC%" -resize 16x16^! "Telegram\Resources\art\icon16.png"
if errorlevel 1 exit /b 1
magick "%SRC%" -resize 32x32^! "Telegram\Resources\art\icon16@2x.png"
if errorlevel 1 exit /b 1
magick "%SRC%" -resize 32x32^! "Telegram\Resources\art\icon32.png"
if errorlevel 1 exit /b 1
magick "%SRC%" -resize 64x64^! "Telegram\Resources\art\icon32@2x.png"
if errorlevel 1 exit /b 1
magick "%SRC%" -resize 48x48^! "Telegram\Resources\art\icon48.png"
if errorlevel 1 exit /b 1
magick "%SRC%" -resize 96x96^! "Telegram\Resources\art\icon48@2x.png"
if errorlevel 1 exit /b 1
magick "%SRC%" -resize 64x64^! "Telegram\Resources\art\icon64.png"
if errorlevel 1 exit /b 1
magick "%SRC%" -resize 128x128^! "Telegram\Resources\art\icon64@2x.png"
if errorlevel 1 exit /b 1
magick "%SRC%" -resize 128x128^! "Telegram\Resources\art\icon128.png"
if errorlevel 1 exit /b 1
magick "%SRC%" -resize 256x256^! "Telegram\Resources\art\icon128@2x.png"
if errorlevel 1 exit /b 1
magick "%SRC%" -resize 256x256^! "Telegram\Resources\art\icon256.png"
if errorlevel 1 exit /b 1
magick "%SRC%" -resize 512x512^! "Telegram\Resources\art\icon256@2x.png"
if errorlevel 1 exit /b 1
magick "%SRC%" -resize 512x512^! "Telegram\Resources\art\icon512.png"
if errorlevel 1 exit /b 1
magick "%SRC%" -resize 1024x1024^! "Telegram\Resources\art\icon512@2x.png"
if errorlevel 1 exit /b 1
magick "%SRC%" -resize 256x256^! "Telegram\Resources\art\logo_256.png"
if errorlevel 1 exit /b 1
magick "%SRC%" -resize 256x256^! "Telegram\Resources\art\logo_256_no_margin.png"
if errorlevel 1 exit /b 1
magick "%SRC%" -resize 256x256^! "Telegram\Resources\art\iconbig_green.png"
if errorlevel 1 exit /b 1
magick "%SRC%" -resize 1024x1024^! "Telegram\Resources\art\icon_green.png"
if errorlevel 1 exit /b 1
magick "%SRC%" -resize 1024x1024^! "Telegram\Resources\art\icon_round512@2x.png"
if errorlevel 1 exit /b 1
magick "%SRC%" -define icon:auto-resize=256,128,64,48,32,24,16 "Telegram\Resources\art\icon256.ico"
if errorlevel 1 exit /b 1
copy /Y "Telegram\Resources\art\icon256.ico" "Telegram\Resources\art\ayu\default\app_icon.ico" >nul
if errorlevel 1 exit /b 1
echo Raster icons updated. Replace the SVG artwork separately.
endlocal
