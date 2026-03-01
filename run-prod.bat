@echo off
echo ========================================
echo Running in PRODUCTION mode with Neon DB
echo ========================================
echo.

REM Set JAVA_HOME to Java 23
set "JAVA_HOME=C:\Program Files\Java\jdk-23"
set "PATH=%JAVA_HOME%\bin;%PATH%"

REM Set Neon Database Configuration Directly
set "SPRING_PROFILES_ACTIVE=prod"
set "DATABASE_URL=jdbc:postgresql://ep-flat-field-ai5zu3ey-pooler.c-4.us-east-1.aws.neon.tech/neondb?sslmode=require"
set "DATABASE_USERNAME=neondb_owner"
set "DATABASE_PASSWORD=npg_AOncW47hdVFX"

echo.
echo Configuration:
echo Profile: %SPRING_PROFILES_ACTIVE%
echo Database: Neon PostgreSQL
echo Host: ep-flat-field-ai5zu3ey-pooler.c-4.us-east-1.aws.neon.tech
echo.
echo Starting application...
echo.

call mvnw.cmd spring-boot:run -Dspring-boot.run.profiles=prod

pause
