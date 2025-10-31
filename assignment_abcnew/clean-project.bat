@echo off
echo =====================================================
echo CLEANING ABC NEWS PROJECT
echo =====================================================

echo.
echo Cleaning target directory...
if exist target rmdir /s /q target

echo.
echo Cleaning Eclipse workspace...
if exist .metadata rmdir /s /q .metadata

echo.
echo Cleaning compiled classes...
if exist build rmdir /s /q build

echo.
echo =====================================================
echo PROJECT CLEANED!
echo =====================================================
echo.
echo Now you can:
echo 1. Refresh project in Eclipse
echo 2. Clean and rebuild in Eclipse
echo 3. Redeploy to Tomcat
echo.
pause