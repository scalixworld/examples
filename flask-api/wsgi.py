from flask import Flask, jsonify

app = Flask(__name__)

@app.get("/health")
def health():
    return jsonify(status="ok", runtime="flask")

@app.get("/")
def root():
    return jsonify(message="Hello from Flask on Scalix Run")
