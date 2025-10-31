@echo off
echo =====================================================
echo ABC NEWS - BUILD SCRIPT
echo =====================================================

echo.
echo 1. Cleaning project...
call mvn clean

echo.
echo 2. Compiling project...
call mvn compile

echo.
echo 3. Testing database connection...
call mvn exec:java -Dexec.mainClass="com.abcnews.util.DatabaseTest"

echo.
echo 4. Building WAR file...
call mvn package

echo.
echo =====================================================
echo BUILD COMPLETED!
echo =====================================================
echo.
echo WAR file location: target/assignment_abcnew-0.0.1-SNAPSHOT.war
echo.
echo To deploy:
echo 1. Copy WAR file to Tomcat webapps folder
echo 2. Start Tomcat
echo 3. Access: http://localhost:8080/assignment_abcnew
echo.
echo Demo accounts:
echo Admin: admin/admin123
echo Reporter: reporter1/reporter123
echo =====================================================

pause