#!/bin/bash

apt update -y

# Install packages
apt install -y python3 python3-pip nodejs npm git

# Create app directories
mkdir -p /home/ubuntu/backend
mkdir -p /home/ubuntu/frontend

# -------------------------
# Flask Backend
# -------------------------

cat > /home/ubuntu/backend/app.py <<EOF
from flask import Flask

app = Flask(__name__)

@app.route('/')
def home():
    return {"message": "Flask Backend Running Successfully!"}

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)
EOF

pip3 install flask

# -------------------------
# Express Frontend
# -------------------------

cat > /home/ubuntu/frontend/package.json <<EOF
{
  "name": "express-frontend",
  "version": "1.0.0",
  "main": "server.js",
  "dependencies": {
    "express": "^4.18.2"
  }
}
EOF

cat > /home/ubuntu/frontend/server.js <<EOF
const express = require('express');
const app = express();

app.get('/', (req, res) => {
    res.send('Express Frontend Running Successfully!');
});

app.listen(3000, '0.0.0.0', () => {
    console.log('Frontend running on port 3000');
});
EOF

cd /home/ubuntu/frontend
npm install

# -------------------------
# Systemd for Flask
# -------------------------

cat > /etc/systemd/system/flask.service <<EOF
[Unit]
Description=Flask Backend
After=network.target

[Service]
User=ubuntu
WorkingDirectory=/home/ubuntu/backend
ExecStart=/usr/bin/python3 /home/ubuntu/backend/app.py
Restart=always

[Install]
WantedBy=multi-user.target
EOF

# -------------------------
# Systemd for Express
# -------------------------

cat > /etc/systemd/system/express.service <<EOF
[Unit]
Description=Express Frontend
After=network.target

[Service]
User=ubuntu
WorkingDirectory=/home/ubuntu/frontend
ExecStart=/usr/bin/node /home/ubuntu/frontend/server.js
Restart=always

[Install]
WantedBy=multi-user.target
EOF

# Start services
systemctl daemon-reload
systemctl enable flask
systemctl enable express

systemctl start flask
systemctl start express