# AI Company Operating System

A production-oriented starter for an AI-powered business operating system.

## Architecture
- FastAPI backend
- PostgreSQL
- Redis
- Next.js frontend
- Tailwind CSS

## Run backend
```bash
cd backend
python -m venv venv
source venv/bin/activate
pip install -r requirements.txt
uvicorn app.main:app --reload --host 0.0.0.0 --port 8000