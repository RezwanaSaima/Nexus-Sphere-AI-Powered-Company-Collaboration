# Nexus Sphere: AI-Powered Company Collaboration

A Streamlit web app for evaluating and managing partnerships between companies.

**Live demo:** https://nexus-sphere-production.up.railway.app

## Features

- Company profiles, with stock data from Yahoo Finance
- Partnership analysis wizard and ML-based success prediction (XGBoost)
- Multi-agent analysis (AutoGen) and sustainability (ESG) review using Google Gemini
- Retrieval-augmented (RAG) knowledge base (LangChain, ChromaDB, sentence-transformers)
- Portfolio manager, contracts and a simple blockchain ledger

AI features need a Google Gemini API key.

## Run locally

Requires Python 3.12.

```bash
python -m venv .venv
.venv\Scripts\activate          # macOS/Linux: source .venv/bin/activate
pip install -r requirements.txt
cp .env.example .env             # then add your GEMINI_API_KEY
streamlit run main.py
```

## Configuration

| Variable | Purpose |
| --- | --- |
| `GEMINI_API_KEY` | Required for AI features |
| `GEMINI_MODEL` | Optional, defaults to `gemini-3.5-flash-lite` |
| `DATA_DIR` | Optional folder for persistent data on a server |

## Deployment

The included `Dockerfile` builds the app for Railway or any container host.
