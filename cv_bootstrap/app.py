from flask import Flask, render_template
from cv_data import cv

app = Flask(__name__)

@app.route("/")
def show_cv():
    return render_template("cv.html", cv=cv)

if __name__ == "__main__":
    app.run(debug=True)
