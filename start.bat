@echo off
echo ========================================
echo Iniciando React Native Android
echo ========================================

echo.
echo [1/4] Reiniciando ADB...
adb kill-server
timeout /t 2 /nobreak >nul
adb start-server

echo.
echo [2/4] Abriendo emulador...
start "" "C:\Users\Usuario\AppData\Local\Android\Sdk\emulator\emulator.exe" -avd Pixel_XL_Pro_API_34 -gpu swiftshader_indirect

echo.
echo [3/4] Esperando 60 segundos...
timeout /t 60 /nobreak

echo.
echo [4/4] Compilando e instalando app...
call npx react-native run-android

pause