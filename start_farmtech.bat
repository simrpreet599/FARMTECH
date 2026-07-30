@echo off
title FarmTech - Rice Disease Detection

echo Killing existing servers...
for /f "tokens=5" %%a in ('netstat -aon ^| find ":8080"') do taskkill /f /pid %%a 2>nul
for /f "tokens=5" %%a in ('netstat -aon ^| find ":8000"') do taskkill /f /pid %%a 2>nul

echo Starting Flask API...
cd C:\Users\YourUsername\FarmTech
call .venv311\Scripts\activate
start /b python app.py

echo Waiting for model to load...
timeout /t 8 /nobreak

echo Starting website server...
cd C:\Users\YourUsername\FarmTech\build-a-professional-rice-leaf-disease
start /b python -m http.server 8000

echo Waiting for server...
timeout /t 2 /nobreak

echo Opening website...
start chrome http://localhost:8000

echo FarmTech is running!
echo Press Ctrl+C to stop
pause