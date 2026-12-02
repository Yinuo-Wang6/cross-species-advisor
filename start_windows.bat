@echo off
setlocal
cd /d "%~dp0"
if errorlevel 1 goto failed
set "PYTHONUTF8=1"
if not exist ".venv\Scripts\python.exe" (
  py -3.11 -m venv .venv
  if errorlevel 1 goto failed
)
".venv\Scripts\python.exe" -c "import streamlit, pandas, numpy, sklearn, joblib, openpyxl" >nul 2>nul
if errorlevel 1 (
  ".venv\Scripts\python.exe" -m pip install -r requirements.txt
  if errorlevel 1 goto failed
)
".venv\Scripts\python.exe" -m streamlit run app.py --server.address 127.0.0.1 --server.headless true --browser.gatherUsageStats false
if errorlevel 1 goto failed
exit /b 0

:failed
echo Startup failed. Check the error above and confirm that Python 3.11 is installed.
pause
exit /b 1
