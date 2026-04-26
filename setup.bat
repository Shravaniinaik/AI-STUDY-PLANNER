@echo off
echo ==================================
echo StudyPlanner Setup Script
echo ==================================
echo.

echo Checking Python version...
python --version

echo.
echo Step 1: Creating virtual environment...
python -m venv venv

echo.
echo Step 2: Activating virtual environment...
call venv\Scripts\activate

echo.
echo Step 3: Installing dependencies...
python -m pip install --upgrade pip
pip install -r requirements.txt

echo.
echo Step 4: Running database migrations...
python manage.py makemigrations
python manage.py migrate

echo.
echo Step 5: Creating necessary directories...
if not exist "media\profile_pics" mkdir media\profile_pics
if not exist "media\course_images" mkdir media\course_images
if not exist "staticfiles" mkdir staticfiles

echo.
echo ==================================
echo Setup Complete!
echo ==================================
echo.
echo Next steps:
echo 1. Create a superuser: python manage.py createsuperuser
echo 2. Run the server: python manage.py runserver
echo 3. Open http://127.0.0.1:8000 in your browser
echo.
echo To activate virtual environment in future:
echo   venv\Scripts\activate
echo.
pause
