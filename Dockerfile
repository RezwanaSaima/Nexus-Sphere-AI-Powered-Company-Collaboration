FROM python:3.12-slim
WORKDIR /app

# xgboost needs the OpenMP runtime
RUN apt-get update && apt-get install -y --no-install-recommends libgomp1 && rm -rf /var/lib/apt/lists/*

# CPU-only PyTorch keeps the image far smaller than the default GPU build
RUN pip install --no-cache-dir torch --index-url https://download.pytorch.org/whl/cpu
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

# Use the app's own tab icon and title while the page is still loading
RUN d=$(python -c "import streamlit, os; print(os.path.dirname(streamlit.__file__))")/static \
    && cp assets/icon.png "$d/favicon.png" \
    && sed -i -e 's#<title>Streamlit</title>#<title>Nexus Sphere</title>#' \
              -e 's#</head>#<style>[data-testid="stToolbar"] [data-testid="stStatusWidget"],[data-testid="stStatusWidget"],[data-testid="stMainMenu"],[data-testid="stAppDeployButton"],[data-testid="stDecoration"]{display:none !important}</style></head>#' \
              "$d/index.html"

# Railway provides PORT
CMD ["sh", "-c", "streamlit run main.py --server.address 0.0.0.0 --server.port ${PORT:-8501} --server.headless true --browser.gatherUsageStats false"]
