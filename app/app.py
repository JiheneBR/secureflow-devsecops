
from flask import Flask, jsonify

app = Flask(__name__)


@app.route("/", methods=["GET"])
def home():
    return jsonify({
        "message": "Welcome to SecureFlow API",
        "status": "running"
    })


@app.route("/health", methods=["GET"])
def health():
    return jsonify({
        "status": "healthy"
    })


@app.route("/api/info", methods=["GET"])
def info():
    return jsonify({
        "application": "SecureFlow API",
        "version": "1.0.0",
        "description": "A DevSecOps learning project"
    })


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
