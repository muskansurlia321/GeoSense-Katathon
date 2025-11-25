@echo off
REM Setup script for GeoSense project (Windows)

echo Setting up GeoSense project...

REM Backend setup
echo Setting up backend...
cd backend
python -m venv venv
call venv\Scripts\activate.bat
pip install -r requirements.txt
cd ..

REM Frontend setup
echo Setting up frontend...
cd frontend
call npm install
cd ..

echo Setup complete!

