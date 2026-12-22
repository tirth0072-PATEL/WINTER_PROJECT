# How to run Waste2Worth AI on your laptop

## Easiest (Windows)
1. Install **Python 3.10+** (tick "Add Python to PATH") and **Node.js 18+**.
2. Unzip this folder.
3. Double-click **START_WINDOWS.bat**. Wait 3-5 minutes the first time.
4. Browser opens at http://localhost:5173

## Mac / Linux
    chmod +x start_mac_linux.sh && ./start_mac_linux.sh      (then open http://localhost:5173)

## Manual (any OS) - two terminals in this folder
Terminal 1 (backend):
    python -m venv .venv
    .venv\Scripts\activate          (Mac/Linux: source .venv/bin/activate)
    pip install -r requirements.txt
    uvicorn backend.app.main:app --port 8000

Terminal 2 (frontend):
    cd frontend
    npm install
    npm run dev

## Login
Use the **Demo Roles** button (top right) - Administrator / Waste Supplier / Material Buyer.
Or sign in: admin@waste2worth.org / AdminPassword123!

## What was fixed in this version
- ML model files were saved with a different scikit-learn version, so the AI Benchmark failed
  (the "error" status). Models are re-trained and now AUTO re-train on startup if they ever mismatch.
- requirements.txt: added upper version limits so a future library update can't break the project.
- Added missing __init__.py package files (backend, api, core, routers, schemas, ml).
- Navbar overflowed the screen (user menu cut off) for admin login and on phones/laptops - fixed.
- Docker: frontend container could not reach the backend API - fixed (vite preview proxy).
- Added START_WINDOWS.bat / start_mac_linux.sh one-click starters.
- Result: all 14 tests pass, frontend builds with 0 TypeScript errors, 0 console/network errors.
