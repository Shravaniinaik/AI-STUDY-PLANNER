# 🚀 QUICK START GUIDE

Get your StudyPlanner running in 5 minutes!

## For Windows Users

### Option 1: Automated Setup (Recommended)
1. Double-click `setup.bat`
2. Wait for installation to complete
3. Run: `python manage.py createsuperuser`
4. Run: `python manage.py runserver`
5. Open: http://127.0.0.1:8000

### Option 2: Manual Setup
```cmd
# 1. Create virtual environment
python -m venv venv

# 2. Activate it
venv\Scripts\activate

# 3. Install packages
pip install -r requirements.txt

# 4. Setup database
python manage.py makemigrations
python manage.py migrate

# 5. Create admin user
python manage.py createsuperuser

# 6. Run server
python manage.py runserver
```

## For Mac/Linux Users

### Option 1: Automated Setup (Recommended)
```bash
# Make script executable
chmod +x setup.sh

# Run setup
./setup.sh

# Create admin user
python manage.py createsuperuser

# Run server
python manage.py runserver
```

### Option 2: Manual Setup
```bash
# 1. Create virtual environment
python3 -m venv venv

# 2. Activate it
source venv/bin/activate

# 3. Install packages
pip install -r requirements.txt

# 4. Setup database
python manage.py makemigrations
python manage.py migrate

# 5. Create admin user
python manage.py createsuperuser

# 6. Run server
python manage.py runserver
```

## First Time Using the App

1. **Open Browser**: Go to http://127.0.0.1:8000

2. **Sign Up**:
   - Click "Get Started" or "Sign Up"
   - Fill in your details
   - Create account

3. **Add Sample Data** (Optional):
   - Go to http://127.0.0.1:8000/admin
   - Login with superuser credentials
   - Add courses and categories

4. **Create Your First Study Plan**:
   - Go to "Study Planner"
   - Add subjects (with difficulty and credits)
   - Create a study plan
   - View your AI-generated schedule!

## Key URLs

- **Home**: http://127.0.0.1:8000/
- **Admin**: http://127.0.0.1:8000/admin/
- **Dashboard**: http://127.0.0.1:8000/accounts/dashboard/
- **Courses**: http://127.0.0.1:8000/courses/
- **Study Planner**: http://127.0.0.1:8000/planner/

## Features to Try

1. ✅ Create an account
2. ✅ Add 3-4 subjects (e.g., DSA, DBMS, OS, CN)
3. ✅ Create a study plan with an upcoming exam date
4. ✅ View the AI-generated smart schedule
5. ✅ Log a study session
6. ✅ Check your analytics
7. ✅ Browse and enroll in a course
8. ✅ Track your course progress

## Troubleshooting

**"Module not found" error?**
```bash
# Make sure virtual environment is activated
# Windows: venv\Scripts\activate
# Mac/Linux: source venv/bin/activate

# Reinstall packages
pip install -r requirements.txt
```

**Database errors?**
```bash
# Reset database
rm db.sqlite3  # or delete db.sqlite3 file manually
python manage.py migrate
```

**Port already in use?**
```bash
# Use different port
python manage.py runserver 8080
```

## Need Help?

- Read the full [README.md](README.md) for detailed documentation
- Check Django docs: https://docs.djangoproject.com/
- Check NumPy docs: https://numpy.org/doc/
- Check Pandas docs: https://pandas.pydata.org/docs/

## What's Next?

After basic setup:
1. Explore all features
2. Customize the CSS theme
3. Add more courses via admin panel
4. Configure email settings
5. Deploy to production (see README.md)

---

**Happy Learning! 📚🚀**
