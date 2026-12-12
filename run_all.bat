@echo off
REM ==================================================================
REM  Relief Convoy - builds the database, loads the sample data,
REM  runs the 12 queries and the constraint tests, saves all outputs.
REM  Usage:  run_all.bat                 (uses .\SQLEXPRESS)
REM          run_all.bat localhost       (default SQL Server instance)
REM ==================================================================
cd /d "%~dp0"
set SERVER=%~1
if "%SERVER%"=="" set SERVER=.\SQLEXPRESS
if not exist outputs mkdir outputs

echo [1/4] Creating database ReliefConvoy on %SERVER% ...
sqlcmd -S %SERVER% -E -b -I -i sql\01_schema.sql -o outputs\01_schema_log.txt || goto :fail
echo [2/4] Loading sample data ...
sqlcmd -S %SERVER% -E -b -I -W -i sql\02_sample_data.sql -o outputs\02_load_log.txt || goto :fail
echo [3/4] Running queries ...
sqlcmd -S %SERVER% -E -b -I -s "|" -W -i sql\03_queries.sql -o outputs\03_query_results.txt || goto :fail
echo [4/4] Running constraint tests ...
sqlcmd -S %SERVER% -E -I -i sql\04_constraint_tests.sql -o outputs\04_constraint_tests.txt || goto :fail

echo.
echo Done. Results are in the outputs folder.
exit /b 0

:fail
echo.
echo FAILED - open the last log file in the outputs folder to see the error.
exit /b 1
