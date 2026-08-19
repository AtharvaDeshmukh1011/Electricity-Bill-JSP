@echo off
set "JAVA_HOME=C:\Program Files\Eclipse Adoptium\jdk-21.0.12.8-hotspot"
set "CATALINA_HOME=C:\mysql-data\apache-tomcat-10.1.57"
call "%CATALINA_HOME%\bin\catalina.bat" stop
