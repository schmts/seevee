@echo off
echo --------------------------------------------
echo   Creating Flask CV Bootstrap project tree
echo --------------------------------------------

REM Create main folder
mkdir cv_bootstrap
cd cv_bootstrap

REM Create Python source files
echo from flask import Flask, render_template > app.py
echo from cv_data import cv >> app.py
echo. >> app.py
echo app = Flask(__name__) >> app.py
echo. >> app.py
echo @app.route("/") >> app.py
echo def show_cv(): >> app.py
echo ^    return render_template("cv.html", cv=cv) >> app.py
echo. >> app.py
echo if __name__ == "__main__": >> app.py
echo ^    app.run(debug=True) >> app.py

REM Create data file
echo cv = { > cv_data.py
echo     "name": "Tjasa Zagogen", >> cv_data.py
echo     "address": "Cesta II. grupe odredov 27a, 1000 Ljubljana", >> cv_data.py
echo     "phone": "040 860 309", >> cv_data.py
echo     "email": "zagozen.tjasa@gmail.com", >> cv_data.py
echo     "dob": "2. december 1991", >> cv_data.py
echo     "desired_area": "Marketing", >> cv_data.py
echo     "experiences": [], >> cv_data.py
echo     "education": [], >> cv_data.py
echo     "skills": {"languages": {}, "digital": []} >> cv_data.py
echo } >> cv_data.py

REM Create folder structure
mkdir templates
mkdir templates\partials
mkdir static
mkdir static\css
mkdir static\img

REM Create base template
echo ^<!doctype html^> > templates\base.html
echo ^<html lang="sl"^> >> templates\base.html
echo ^<head^> >> templates\base.html
echo ^    ^<meta charset="utf-8"^> >> templates\base.html
echo ^    ^<meta name="viewport" content="width=device-width, initial-scale=1"^> >> templates\base.html
echo ^    ^<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet"^> >> templates\base.html
echo ^    ^<link rel="stylesheet" href="^{{ url_for('static', filename='css/styles.css') }}^"^> >> templates\base.html
echo ^</head^> >> templates\base.html
echo ^<body class="bg-light"^> >> templates\base.html
echo ^    ^<div class="container mt-4"^> >> templates\base.html
echo ^        ^{% block content %}{% endblock %} >> templates\base.html
echo ^    ^</div^> >> templates\base.html
echo ^</body^> >> templates\base.html
echo ^</html^> >> templates\base.html

REM Create CV template
echo {% extends "base.html" %} > templates\cv.html
echo {% block content %} >> templates\cv.html
echo ^<h1^>{{ cv.name }}^</h1^> >> templates\cv.html
echo ^<p^>{{ cv.address }}^</p^> >> templates\cv.html
echo ^<p^>{{ cv.email }} – {{ cv.phone }}^</p^> >> templates\cv.html
echo {% endblock %} >> templates\cv.html

REM CSS
echo body { font-family: Arial, sans-serif; } > static\css\styles.css

echo --------------------------------------------
echo   Project structure created successfully!
echo --------------------------------------------
pause
