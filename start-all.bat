@echo off
REM One-click demo starter: starts MySQL, starts Tomcat, opens the app in your browser.
REM Just double-click this file before your demo.

echo Starting MySQL...
start "MySQL" "C:\Program Files\MySQL\MySQL Server 8.4\bin\mysqld.exe" --datadir="C:\mysql-data" --basedir="C:\Program Files\MySQL\MySQL Server 8.4" --port=3307 --socket="C:\mysql-data\mysql.sock"

timeout /t 5 /nobreak >nul

echo Starting Tomcat...
set "JAVA_HOME=C:\Program Files\Eclipse Adoptium\jdk-21.0.12.8-hotspot"
set "CATALINA_HOME=C:\mysql-data\apache-tomcat-10.1.57"
start "Tomcat" cmd /k "%CATALINA_HOME%\bin\catalina.bat" run

timeout /t 8 /nobreak >nul

echo Opening browser...
start "" "http://localhost:8080/"

echo.
echo Done. Two windows are now open (MySQL and Tomcat) - leave them running during your demo.
echo Close them (or just close this terminal window) when you're finished.
pause
