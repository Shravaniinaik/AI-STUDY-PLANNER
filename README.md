# 📚 StudyPlanner - Smart B.Tech Study Companion

A comprehensive Django-based web application for B.Tech students to create smart study plans, track progress, and access educational courses. This project integrates NumPy and Pandas for intelligent study schedule generation and analytics.

## ✨ Features

### 🎯 Smart Study Planner
- **AI-Powered Scheduling**: Uses NumPy and Pandas to create optimized study schedules
- **Subject Management**: Add subjects with difficulty levels, credits, and custom colors
- **Intelligent Time Allocation**: Automatically distributes study hours based on:
  - Subject difficulty (Easy, Medium, Hard)
  - Credit hours
  - Days until exam
  - Daily available study time
- **Study Session Tracking**: Log study sessions with duration, topics, and productivity ratings
- **Progress Analytics**: View detailed statistics and trends using Pandas DataFrames

### 📚 Course Management
- **Comprehensive Course Catalog**: Browse B.Tech courses by category, level, and rating
- **Enrollment System**: Easy enrollment process with checkout page
- **Course Learning Interface**: Access modules, lessons, and track progress
- **Reviews & Ratings**: Rate and review courses
- **Progress Tracking**: Monitor completion percentage for each course

### 📊 Analytics Dashboard
- **Study Statistics**: Total study hours, average session length, productivity ratings
- **Subject-wise Analysis**: Time spent per subject using Pandas groupby operations
- **Weekly Trends**: Visual representation of study patterns
- **Study Streaks**: Track consecutive days of studying
- **Performance Metrics**: Powered by NumPy statistical functions

### 👤 User Management
- **Secure Authentication**: Login, signup, and logout functionality
- **User Profiles**: Customizable profiles with college, branch, year info
- **Profile Pictures**: Upload and manage profile pictures
- **Study Goals**: Set and track personal study goals

## 🎨 Design Features

- **Modern Purple Gradient Theme**: Unique, attractive design with purple gradient accents
- **Responsive Layout**: Works seamlessly on desktop, tablet, and mobile
- **Smooth Animations**: Fade-in effects and hover transitions
- **Card-Based UI**: Clean, modern card layouts for content organization
- **Color-Coded Elements**: Visual indicators for different content types
- **Professional Typography**: Clean, readable fonts with proper hierarchy

## 🛠️ Technology Stack

- **Backend**: Django 5.0.1
- **Database**: SQLite (default, easily switchable to PostgreSQL/MySQL)
- **Data Analysis**: NumPy 1.26.3, Pandas 2.1.4
- **Image Handling**: Pillow 10.2.0
- **Frontend**: HTML5, CSS3 (Custom modern design)
- **Python**: 3.8+

## 📋 Prerequisites

- Python 3.8 or higher
- pip (Python package installer)
- Virtual environment (recommended)

## 🚀 Installation & Setup

### Step 1: Clone or Extract the Project

```bash
# If you received a zip file, extract it
# Navigate to the project directory
cd study_planner_project
```

### Step 2: Create a Virtual Environment

**On Windows:**
```bash
python -m venv venv
venv\Scripts\activate
```

**On macOS/Linux:**
```bash
python3 -m venv venv
source venv/bin/activate
```

### Step 3: Install Dependencies

```bash
pip install -r requirements.txt
```

This will install:
- Django 5.0.1
- NumPy 1.26.3
- Pandas 2.1.4
- Pillow 10.2.0
- And other necessary packages

### Step 4: Run Database Migrations

```bash
python manage.py makemigrations
python manage.py migrate
```

This creates all necessary database tables for:
- User accounts
- Study plans and subjects
- Study sessions
- Courses and enrollments
- Reviews and progress tracking

### Step 5: Create a Superuser (Admin Account)

```bash
python manage.py createsuperuser
```

Follow the prompts to create an admin account. You'll use this to:
- Access the Django admin panel at `/admin/`
- Add sample courses
- Manage users and content

### Step 6: Create Static and Media Directories

```bash
# On Windows:
mkdir staticfiles
mkdir media\profile_pics
mkdir media\course_images

# On macOS/Linux:
mkdir -p staticfiles
mkdir -p media/profile_pics
mkdir -p media/course_images
```

### Step 7: Collect Static Files (Optional)

```bash
python manage.py collectstatic --noinput
```

### Step 8: Run the Development Server

```bash
python manage.py runserver
```

The application will be available at: **http://127.0.0.1:8000/**

## 📖 Using the Application

### First-Time Setup

1. **Open your browser** and go to `http://127.0.0.1:8000/`

2. **Sign Up**:
   - Click "Get Started" or "Sign Up"
   - Fill in your details (username, email, college, branch, year)
   - Create your account

3. **Access Admin Panel** (Optional):
   - Go to `http://127.0.0.1:8000/admin/`
   - Login with your superuser credentials
   - Add sample courses, categories, and course content

### Creating a Smart Study Plan

1. **Add Subjects**:
   - Go to Study Planner → Manage Subjects
   - Add your subjects with:
     - Name (e.g., "Data Structures")
     - Code (e.g., "CS201")
     - Difficulty level (Easy/Medium/Hard)
     - Credits
     - Color for visual identification

2. **Create Study Plan**:
   - Click "Create Study Plan"
   - Enter:
     - Plan title
     - Description
     - Select subjects
     - Daily study hours available
     - Exam date
   - The system will generate an optimized schedule using NumPy/Pandas!

3. **View Your Smart Schedule**:
   - See hour allocation per subject
   - View daily breakdown
   - Track progress

### Logging Study Sessions

1. Go to "Log Study Session"
2. Enter:
   - Subject name
   - Date
   - Duration (minutes)
   - Topics covered
   - Productivity rating (1-5 stars)
3. System automatically updates analytics

### Exploring Courses

1. **Browse Courses**:
   - Navigate to "Courses"
   - Filter by category, level, or search
   - Sort by popularity, rating, or price

2. **Enroll in a Course**:
   - Click on a course
   - View details, modules, and reviews
   - Click "Enroll Now"
   - Complete checkout process

3. **Learn from Course**:
   - Access enrolled courses from "My Courses"
   - Navigate through modules and lessons
   - Mark lessons as complete
   - Track overall progress

### Viewing Analytics

1. Go to "Study Analytics" from the dashboard
2. View:
   - Total study hours
   - Average session length
   - Subject-wise breakdown (powered by Pandas)
   - Weekly trends
   - Productivity patterns
   - Study streak

## 🗂️ Project Structure

```
study_planner_project/
│
├── study_planner/          # Main project settings
│   ├── __init__.py
│   ├── settings.py         # Django settings
│   ├── urls.py            # Main URL configuration
│   ├── wsgi.py
│   └── asgi.py
│
├── accounts/              # User authentication & profiles
│   ├── models.py          # User, UserProfile models
│   ├── views.py           # Auth views
│   ├── forms.py           # Signup, Login forms
│   ├── urls.py
│   └── admin.py
│
├── planner/               # Smart study planner
│   ├── models.py          # Subject, StudyPlan, StudySession
│   ├── views.py           # NumPy/Pandas analytics
│   ├── forms.py
│   ├── urls.py
│   └── admin.py
│
├── courses/               # Course management
│   ├── models.py          # Course, Module, Lesson, Enrollment
│   ├── views.py           # Course browsing & learning
│   ├── forms.py
│   ├── urls.py
│   └── admin.py
│
├── templates/             # HTML templates
│   ├── base.html          # Base template
│   ├── home.html
│   ├── accounts/          # Auth templates
│   ├── planner/           # Planner templates
│   └── courses/           # Course templates
│
├── static/                # Static files
│   ├── css/
│   │   └── style.css      # Modern purple theme
│   ├── js/
│   └── images/
│
├── media/                 # User uploads
│   ├── profile_pics/
│   └── course_images/
│
├── manage.py              # Django management script
├── requirements.txt       # Python dependencies
└── README.md             # This file
```

## 🎓 How NumPy & Pandas are Used

### In Study Plan Generation (`planner/models.py`):

```python
# Calculate normalized weights using NumPy
weights = np.array([difficulty_weights[s.difficulty] for s in subjects])
credits = np.array([s.credits for s in subjects])
combined_weights = weights * credits
normalized_weights = combined_weights / np.sum(combined_weights)

# Allocate hours using weighted distribution
total_hours = self.daily_study_hours * days_until_exam
hours_per_subject = normalized_weights * total_hours

# Create DataFrame for scheduling
df = pd.DataFrame(schedule_data)
```

### In Analytics (`planner/views.py`):

```python
# Create DataFrame from study sessions
df = pd.DataFrame(sessions_data)
df['duration_hours'] = df['duration_minutes'] / 60

# Statistical analysis
total_hours = df['duration_hours'].sum()
avg_session = df['duration_hours'].mean()

# Groupby operations
subject_stats = df.groupby('subject').agg({
    'duration_hours': 'sum',
    'productivity_rating': 'mean'
})

# Time-based analysis
df['week'] = df['date'].dt.isocalendar().week
weekly_hours = df.groupby('week')['duration_hours'].sum()
```

## 🔧 Customization

### Changing Theme Colors

Edit `static/css/style.css` and modify the CSS variables:

```css
:root {
    --primary-color: #6366f1;     /* Main purple */
    --secondary-color: #ec4899;   /* Pink accent */
    --accent-color: #f59e0b;      /* Orange */
    /* ... modify as needed */
}
```

### Adding More Courses

1. Login to admin panel: `/admin/`
2. Add Categories
3. Add Courses with:
   - Title, description, instructor
   - Level, duration, pricing
   - Thumbnail image
4. Add Course Modules
5. Add Lessons to modules

### Configuring Email (Optional)

In `study_planner/settings.py`:

```python
EMAIL_BACKEND = 'django.core.mail.backends.smtp.EmailBackend'
EMAIL_HOST = 'smtp.gmail.com'
EMAIL_PORT = 587
EMAIL_USE_TLS = True
EMAIL_HOST_USER = 'your-email@gmail.com'
EMAIL_HOST_PASSWORD = 'your-app-password'
```

### Using PostgreSQL Instead of SQLite

1. Install psycopg2: `pip install psycopg2-binary`
2. Update DATABASES in settings.py:

```python
DATABASES = {
    'default': {
        'ENGINE': 'django.db.backends.postgresql',
        'NAME': 'studyplanner_db',
        'USER': 'your_username',
        'PASSWORD': 'your_password',
        'HOST': 'localhost',
        'PORT': '5432',
    }
}
```

## 📱 Features by Page

### Home Page (`/`)
- Hero section with call-to-action
- Feature highlights
- Popular courses preview
- How it works section

### Dashboard (`/accounts/dashboard/`)
- Study statistics cards
- Quick action buttons
- Recent study plans
- Enrolled courses with progress
- Recent study sessions table

### Study Planner (`/planner/`)
- Create and manage study plans
- Add/edit subjects
- View optimized schedules
- Log study sessions
- View analytics with charts

### Courses (`/courses/`)
- Browse all courses
- Filter and search
- Course details with modules
- Enrollment and checkout
- Learning interface
- Progress tracking

## 🐛 Troubleshooting

### Import Errors
```bash
# Make sure virtual environment is activated
# Windows: venv\Scripts\activate
# Mac/Linux: source venv/bin/activate

# Reinstall requirements
pip install -r requirements.txt
```

### Database Errors
```bash
# Delete database and recreate
rm db.sqlite3
python manage.py migrate
python manage.py createsuperuser
```

### Static Files Not Loading
```bash
python manage.py collectstatic --noinput
# Make sure DEBUG = True in settings.py for development
```

### Port Already in Use
```bash
# Use a different port
python manage.py runserver 8080
```

## 📊 Sample Data

To add sample data:

1. Run the server
2. Access admin panel: `/admin/`
3. Create categories (e.g., "Computer Science", "Electronics")
4. Add courses with modules and lessons
5. Or use Django management commands (create custom if needed)

## 🔒 Security Notes

- **SECRET_KEY**: Change the SECRET_KEY in settings.py for production
- **DEBUG**: Set `DEBUG = False` in production
- **ALLOWED_HOSTS**: Update ALLOWED_HOSTS for production deployment
- **Database**: Use PostgreSQL/MySQL in production
- **Media Files**: Use cloud storage (AWS S3) for production

## 🚀 Deployment

For production deployment:

1. Set environment variables
2. Configure production database
3. Set up static file serving (Nginx/Apache)
4. Use Gunicorn/uWSGI
5. Configure HTTPS
6. Set up monitoring

## 📞 Support

For issues or questions:
- Check the Django documentation: https://docs.djangoproject.com/
- NumPy docs: https://numpy.org/doc/
- Pandas docs: https://pandas.pydata.org/docs/

## 📄 License

This project is created for educational purposes.

## 🎉 Enjoy!

You now have a fully functional, beautiful study planner application with smart scheduling powered by NumPy and Pandas! Start planning your studies smartly and ace your B.Tech exams! 🚀📚

---

**Made with ❤️ for B.Tech Students**
