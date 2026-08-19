@echo off
REM Copies your edited source files (ElectricityBillApp\) into the running Tomcat's webapps\ROOT.
REM Run this after editing any .jsp/.jspf/.css file, then just refresh the browser (no restart needed).
robocopy "ElectricityBillApp" "C:\mysql-data\apache-tomcat-10.1.57\webapps\ROOT" /E /XO
echo Done. Refresh http://localhost:8080/ in your browser.
