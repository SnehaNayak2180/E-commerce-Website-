@echo off
echo Setting up environment...

REM Set JAVA_HOME to Java 23
set "JAVA_HOME=C:\Program Files\Java\jdk-23"
set "PATH=%JAVA_HOME%\bin;%PATH%"

echo Java Version:
java -version

echo.
echo Starting Spring Boot Application...
echo.

call mvnw.cmd clean spring-boot:run

pause
