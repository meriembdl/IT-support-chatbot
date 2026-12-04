from flask import Flask, render_template, request, jsonify
from chatbot import get_answer

app = Flask(__name__, template_folder="interface", static_folder="interface", static_url_path="")

@app.route("/")
def home():
    return render_template("ITsupport.html")

@app.route("/chat", methods=["POST"])
def chat():
    data = request.get_json(silent=True) or {}
    message = data.get("message", "").strip()
    if not message:
        return jsonify({"reply": "Please type a question 🙂"})
    return jsonify({"reply": get_answer(message)})

if __name__ == "__main__":
    app.run(debug=True)