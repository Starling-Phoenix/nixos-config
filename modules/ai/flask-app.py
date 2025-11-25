from flask import Flask, request, jsonify
import requests

app = Flask(__name__)

OLLAMA_API_URL = "http://ollama-container:11434"

@app.route("/")
def home():
    return "<h1>Welcome to Ollama Web UI</h1><p>Use `/generate` endpoint to interact.</p>"

@app.route("/generate", methods=["POST"])
def generate():
    data = request.json
    prompt = data.get("prompt", "Hello, Ollama!")
    
    response = requests.post(f"{OLLAMA_API_URL}/api/generate", json={"prompt": prompt})
    return jsonify(response.json())

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)

