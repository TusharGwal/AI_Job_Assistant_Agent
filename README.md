# AI Job Assistant Agent

AI based job application assistant with a React frontend, FastAPI backend, PostgreSQL + pgvector, and a Chrome extension.
This project is a part of AI Engineer internship at Project Management Accelerator.

## Features

* Generate tailored CVs from job descriptions.
* Auto-fill job application fields (name, email, phone, resume upload).  (need fixing)
* Resume ↔ JD match score with highlights.
* Local LLM answers for application questions (Ollama / LM Studio).
* Resume builder with export to PDF.
* Cover letter generation (template or LLM-enhanced).
* Job tracker (board + list view, drag-and-drop).
* Extension auto-tracking on supported sites. (need fixing)

## Architecture

* **Backend**: FastAPI + PostgreSQL (pgvector), SentenceTransformer embeddings, LLM integration.
* **Frontend**: React (login, dashboard, resume builder, cover letters, job tracker).
* **Extension**: Autofill, JD parsing, match widget, popup.

## Quick Start

### 1. Database

```sql
CREATE DATABASE ai_job_assistant;
\c ai_job_assistant;
CREATE EXTENSION IF NOT EXISTS vector;
```

### 2. Backend

```bash
cd backend
python3 -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt
uvicorn app:app --reload --port 8000
```

Env vars:

* `PGHOST=localhost`, `PGPORT=5432/5433`, `PGUSER=postgres`, `PGPASSWORD=postgres`, `PGDATABASE=ai_job_assistant`
* `JWT_KEY=dev-secret`, `LLM_PROVIDER=ollama|lmstudio`, `LLM_MODEL=llama3.1:8b`

### 3. Local LLM

* **Ollama**: `ollama pull llama3.1:8b`
* **LM Studio**: run server → `http://localhost:1234/v1`

### 4. Frontend

```bash
cd frontend
npm install
npm start
```

Runs at `http://localhost:3000`

### 5. Chrome Extension

* Go to `chrome://extensions` → Enable Dev Mode → Load unpacked → select repo folder. (need more work)

Please note: 
Due to permission issue parsing resume, i had uploaded backend and database image to docker. You can run it directly too and full discloure i have taken some of the code reference from online resources.
