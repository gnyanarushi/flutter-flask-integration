# Full-Stack Flutter + Flask Application

This project is a complete full-stack application with:  
- Flutter frontend (`backend_connecting_application`) for mobile, web, and desktop  
- Flask backend (`flask_api`) serving as the API  

The Flutter app is the client-side interface, while the Flask app provides server-side logic and data. Together they enable seamless end-to-end functionality.  

---

## Features

- Cross-platform Flutter app (Android, iOS, Web, Windows, macOS, Linux)  
- Connects to a Flask REST API backend  
- Organized architecture with features, widgets, and repositories  
- Lightweight backend built using Python Flask  
- Easy to extend (add new endpoints, UI modules, or data sources)  


---

## Getting Started

### Prerequisites

- **Frontend (Flutter)**  
  - Install [Flutter SDK](https://flutter.dev/docs/get-started/install)  
  - Set up an editor (VS Code / Android Studio)  

- **Backend (Flask)**  
  - Install [Python 3.9+](https://www.python.org/)  
  - Install pip and virtualenv  

---

### Setup Instructions

#### Backend (Flask API)

```bash
# Navigate to backend folder
cd flask_api

# Create virtual environment
python -m venv venv

# Activate it
# On Linux/macOS
source venv/bin/activate
# On Windows
venv\Scripts\activate

# Install dependencies
pip install -r requirements.txt

# Run Flask app
python app.py
