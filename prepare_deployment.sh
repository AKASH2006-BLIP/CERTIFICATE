#!/bin/bash

# Certificate Validator - Deployment Preparation Script
# This script prepares your project for deployment

echo "🚀 Certificate Validator - Deployment Preparation"
echo "================================================"

# Check if we're in the right directory
if [ ! -f "app.py" ]; then
    echo "❌ Error: app.py not found. Please run this script from the project root directory."
    exit 1
fi

echo "✅ Found app.py"

# Create necessary deployment files if they don't exist
echo "📝 Creating deployment files..."

# Create Procfile if it doesn't exist
if [ ! -f "Procfile" ]; then
    echo "web: gunicorn app:app" > Procfile
    echo "✅ Created Procfile"
else
    echo "✅ Procfile already exists"
fi

# Create runtime.txt if it doesn't exist
if [ ! -f "runtime.txt" ]; then
    echo "python-3.11.0" > runtime.txt
    echo "✅ Created runtime.txt"
else
    echo "✅ runtime.txt already exists"
fi

# Create .env.example if it doesn't exist
if [ ! -f ".env.example" ]; then
    cat > .env.example << EOF
SECRET_KEY=your-secret-key-here
MONGO_URI=mongodb+srv://username:password@cluster.mongodb.net/
EOF
    echo "✅ Created .env.example"
else
    echo "✅ .env.example already exists"
fi

# Create .gitignore if it doesn't exist
if [ ! -f ".gitignore" ]; then
    cat > .gitignore << EOF
# Python
__pycache__/
*.py[cod]
*$py.class
*.so
.Python
build/
develop-eggs/
dist/
downloads/
eggs/
.eggs/
lib/
lib64/
parts/
sdist/
var/
wheels/
*.egg-info/
.installed.cfg
*.egg

# Virtual Environment
venv/
env/
ENV/

# Environment Variables
.env

# IDE
.vscode/
.idea/
*.swp
*.swo

# OS
.DS_Store
Thumbs.db

# Logs
*.log

# Database
*.db
*.sqlite3

# Temporary files
*.tmp
*.temp
EOF
    echo "✅ Created .gitignore"
else
    echo "✅ .gitignore already exists"
fi

# Check if requirements.txt exists and has all dependencies
if [ -f "requirements.txt" ]; then
    echo "✅ requirements.txt exists"
    
    # Check for essential packages
    if grep -q "Flask" requirements.txt && grep -q "gunicorn" requirements.txt; then
        echo "✅ Essential packages found in requirements.txt"
    else
        echo "⚠️  Warning: Some essential packages might be missing from requirements.txt"
    fi
else
    echo "❌ Error: requirements.txt not found. Please create it with all dependencies."
    exit 1
fi

# Check if frontend files exist
if [ -d "frontend" ]; then
    echo "✅ Frontend directory found"
    
    if [ -f "frontend/index.html" ]; then
        echo "✅ index.html found"
    else
        echo "❌ Error: frontend/index.html not found"
        exit 1
    fi
    
    if [ -f "frontend/style.css" ]; then
        echo "✅ style.css found"
    else
        echo "❌ Error: frontend/style.css not found"
        exit 1
    fi
else
    echo "❌ Error: frontend directory not found"
    exit 1
fi

# Check if logos exist
if [ -f "frontend/certificate-validator-logo.svg" ]; then
    echo "✅ Main logo found"
else
    echo "⚠️  Warning: certificate-validator-logo.svg not found"
fi

if [ -f "frontend/admin-logo.svg" ]; then
    echo "✅ Admin logo found"
else
    echo "⚠️  Warning: admin-logo.svg not found"
fi

echo ""
echo "🎉 Deployment preparation complete!"
echo ""
echo "Next steps:"
echo "1. Set up MongoDB Atlas database"
echo "2. Choose a deployment platform (Heroku, Railway, Render, etc.)"
echo "3. Follow the deployment guide in DEPLOYMENT_GUIDE.md"
echo "4. Set your environment variables (SECRET_KEY, MONGO_URI)"
echo "5. Deploy your application"
echo ""
echo "📖 Read DEPLOYMENT_GUIDE.md for detailed instructions"
echo ""
echo "🔗 Quick links:"
echo "   - Heroku: https://heroku.com"
echo "   - Railway: https://railway.app"
echo "   - Render: https://render.com"
echo "   - MongoDB Atlas: https://mongodb.com/atlas"
echo ""
echo "Good luck with your deployment! 🚀"
