@echo off
REM Starts the standalone MySQL instance used by the Electricity Bill app.
REM Data directory: C:\mysql-data   |   Port: 3307   |   user: billapp / billapp123
"C:\Program Files\MySQL\MySQL Server 8.4\bin\mysqld.exe" --datadir="C:\mysql-data" --basedir="C:\Program Files\MySQL\MySQL Server 8.4" --port=3307 --socket="C:\mysql-data\mysql.sock"
