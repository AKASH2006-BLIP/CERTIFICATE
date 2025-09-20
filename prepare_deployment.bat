@echo off
REM Certificate Validator - Deployment Preparation Script (Windows)
REM This script prepares your project for deployment

echo 🚀 Certificate Validator - Deployment Preparation
echo ================================================

REM Check if we're in the right directory
if not exist "app.py" (
    echo ❌ Error: app.py not found. Please run this script from the project root directory.
    pause
    exit /b 1
)

echo ✅ Found app.py

REM Create necessary deployment files if they don't exist
echo 📝 Creating deployment files...

REM Create Procfile if it doesn't exist
if not exist "Procfile" (
    echo web: gunicorn app:app > Procfile
    echo ✅ Created Procfile
) else (
    echo ✅ Procfile already exists
)

REM Create runtime.txt if it doesn't exist
if not exist "runtime.txt" (
    echo python-3.11.0 > runtime.txt
    echo ✅ Created runtime.txt
) else (
    echo ✅ runtime.txt already exists
)

REM Create .env.example if it doesn't exist
if not exist ".env.example" (
    (
        echo SECRET_KEY=your-secret-key-here
        echo MONGO_URI=mongodb+srv://username:password@cluster.mongodb.net/
    ) > .env.example
    echo ✅ Created .env.example
) else (
    echo ✅ .env.example already exists
)

REM Create .gitignore if it doesn't exist
if not exist ".gitignore" (
    (
        echo # Python
        echo __pycache__/
        echo *.py[cod]
        echo *$py.class
        echo *.so
        echo .Python
        echo build/
        echo develop-eggs/
        echo dist/
        echo downloads/
        echo eggs/
        echo .eggs/
        echo lib/
        echo lib64/
        echo parts/
        echo sdist/
        echo var/
        echo wheels/
        echo *.egg-info/
        echo .installed.cfg
        echo *.egg
        echo.
        echo # Virtual Environment
        echo venv/
        echo env/
        echo ENV/
        echo.
        echo # Environment Variables
        echo .env
        echo.
        echo # IDE
        echo .vscode/
        echo .idea/
        echo *.swp
        echo *.swo
        echo.
        echo # OS
        echo .DS_Store
        echo Thumbs.db
        echo.
        echo # Logs
        echo *.log
        echo.
        echo # Database
        echo *.db
        echo *.sqlite3
        echo.
        echo # Temporary files
        echo *.tmp
        echo *.temp
    ) > .gitignore
    echo ✅ Created .gitignore
) else (
    echo ✅ .gitignore already exists
)

REM Check if requirements.txt exists
if exist "requirements.txt" (
    echo ✅ requirements.txt exists
) else (
    echo ❌ Error: requirements.txt not found. Please create it with all dependencies.
    pause
    exit /b 1
)

REM Check if frontend files exist
if exist "frontend" (
    echo ✅ Frontend directory found
    
    if exist "frontend\index.html" (
        echo ✅ index.html found
    ) else (
        echo ❌ Error: frontend\index.html not found
        pause
        exit /b 1
    )
    
    if exist "frontend\style.css" (
        echo ✅ style.css found
    ) else (
        echo ❌ Error: frontend\style.css not found
        pause
        exit /b 1
    )
) else (
    echo ❌ Error: frontend directory not found
    pause
    exit /b 1
)

REM Check if logos exist
if exist "frontend\certificate-validator-logo.svg" (
    echo ✅ Main logo found
) else (
    echo ⚠️  Warning: certificate-validator-logo.svg not found
)

if exist "frontend\admin-logo.svg" (
    echo ✅ Admin logo found
) else (
    echo ⚠️  Warning: admin-logo.svg not found
)

echo.
echo 🎉 Deployment preparation complete!
echo.
echo Next steps:
echo 1. Set up MongoDB Atlas database
echo 2. Choose a deployment platform (Heroku, Railway, Render, etc.)
echo 3. Follow the deployment guide in DEPLOYMENT_GUIDE.md
echo 4. Set your environment variables (SECRET_KEY, MONGO_URI)
echo 5. Deploy your application
echo.
echo 📖 Read DEPLOYMENT_GUIDE.md for detailed instructions
echo.
echo 🔗 Quick links:
echo    - Heroku: https://heroku.com
echo    - Railway: https://railway.app
echo    - Render: https://render.com
echo    - MongoDB Atlas: https://mongodb.com/atlas
echo.
echo Good luck with your deployment! 🚀
pause
