@echo off
echo ========================================
echo Building for Production Deployment
echo ========================================
echo.

REM Set JAVA_HOME to Java 23
set "JAVA_HOME=C:\Program Files\Java\jdk-23"
set "PATH=%JAVA_HOME%\bin;%PATH%"

echo Java Version:
java -version
echo.

echo Cleaning previous builds...
call mvnw.cmd clean

echo.
echo Building application (skipping tests)...
call mvnw.cmd package -DskipTests -Pprod

echo.
if %ERRORLEVEL% EQU 0 (
    echo ========================================
    echo BUILD SUCCESSFUL!
    echo ========================================
    echo.
    echo JAR file created at: target\Shopping_Cart-0.0.1-SNAPSHOT.jar
    echo.
    echo Next steps:
    echo 1. Setup Neon PostgreSQL database
    echo 2. Configure environment variables
    echo 3. Deploy to your platform
    echo.
    echo See DEPLOYMENT.md for detailed instructions
    echo.
) else (
    echo ========================================
    echo BUILD FAILED!
    echo ========================================
    echo Please check the error messages above
    echo.
)

pause
