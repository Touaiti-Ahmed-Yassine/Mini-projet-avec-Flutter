@echo off
echo === contacts_app : installation des dependances ===
echo.
echo Etape 1 : flutter pub get (packages sqflite, provider, http...)
call flutter pub get
echo.
echo Etape 2 : verification du projet
call flutter analyze
echo.
echo === Termine. Lance maintenant : flutter run ===
pause
