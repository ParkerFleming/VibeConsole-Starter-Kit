"""
VibeConsole Starter Kit - API Application
A simple Flask application for learning backend CLI commands
"""

from flask import Flask, jsonify
import os

app = Flask(__name__)

@app.route('/')
def home():
    return jsonify({
        'message': 'Welcome to VibeConsole Starter Kit API!',
        'status': 'running',
        'endpoints': ['/health', '/data']
    })

@app.route('/health')
def health():
    return jsonify({'status': 'healthy'})

@app.route('/data')
def data():
    return jsonify({
        'users': [
            {'id': 1, 'name': 'Alice'},
            {'id': 2, 'name': 'Bob'}
        ]
    })

if __name__ == '__main__':
    port = int(os.environ.get('PORT', 5000))
    app.run(host='0.0.0.0', port=port, debug=True)
