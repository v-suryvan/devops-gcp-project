from flask import Flask, jsonify
import os

app = Flask(__name__)

APP_VERSION = "1.0.0"
APP_ENV = os.getenv("APP_ENV", "development")


# Home route
@app.route("/")
def home():
    return """
    <html>
        <head>
            <title>DevOps GCP Demo</title>
        </head>
        <body>
            <h1>Welcome to DevOps Project!</h1>
            <p>Python Flask application is running successfully.</p>
            <p>Version: 1.0.0</p>
        </body>
    </html>
    """


# Health check API
@app.route("/health")
def health():
    return jsonify({
        "status": "healthy",
        "application": "DevOps GCP Demo"
    }), 200


# Version API
@app.route("/version")
def version():
    return jsonify({
        "version": APP_VERSION,
        "environment": APP_ENV
    }), 200


if __name__ == "__main__":
    app.run(host="127.0.0.1", port=5000, debug=True)
