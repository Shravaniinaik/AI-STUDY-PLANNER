#!/bin/bash

echo "=================================="
echo "StudyPlanner Setup Script"
echo "=================================="
echo ""

# Check Python version
echo "Checking Python version..."
python3 --version

echo ""
echo "Step 1: Creating virtual environment..."
python3 -m venv venv

echo ""
echo "Step 2: Activating virtual environment..."
source venv/bin/activate

echo ""
echo "Step 3: Installing dependencies..."
pip install --upgrade pip
pip install -r requirements.txt

echo ""
echo "Step 4: Running database migrations..."
python manage.py makemigrations
python manage.py migrate

echo ""
echo "Step 5: Creating necessary directories..."
mkdir -p media/profile_pics
mkdir -p media/course_images
mkdir -p staticfiles

echo ""
echo "=================================="
echo "Setup Complete!"
echo "=================================="
echo ""
echo "Next steps:"
echo "1. Create a superuser: python manage.py createsuperuser"
echo "2. Run the server: python manage.py runserver"
echo "3. Open http://127.0.0.1:8000 in your browser"
echo ""
echo "To activate virtual environment in future:"
echo "  - On Linux/Mac: source venv/bin/activate"
echo "  - On Windows: venv\\Scripts\\activate"
echo ""
