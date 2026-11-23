@echo off
echo ========================================================
echo Generation de l'application Android (Fichier APK pour telephone)
echo ========================================================
flutter build apk --debug
echo.
echo Le fichier APK est genere dans :
echo build\app\outputs\flutter-apk\app-debug.apk
echo Vous pouvez copier ce fichier directement sur votre telephone pour l'installer !
pause
