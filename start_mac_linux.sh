#!/usr/bin/env bash
cd "$(dirname "$0")"
python3 -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt
uvicorn backend.app.main:app --port 8000 &
cd frontend && [ -d node_modules ] || npm install
npm run dev
