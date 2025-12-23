# Time-Series Forecasting System (End-to-End, GitHub-Ready)

A portfolio-grade **time-series forecasting** project that goes beyond “fit a model”:
- Dataset build (public dataset download **or** synthetic fallback)
- Leakage-safe feature engineering (lags + rolling stats with strict shifting)
- Walk-forward backtesting (time-series CV)
- Baselines + ML forecasting model
- Prediction intervals (quantile regression: P10 / P50 / P90)
- Monitoring (drift + error health checks) + retraining hook
- FastAPI inference service + Docker + CI tests

**Default task**: forecast hourly demand (think: energy load / traffic / usage).

---

## Quickstart

### 1) Setup
```bash
python -m venv .venv
source .venv/bin/activate  # Windows: .venv\Scripts\activate
pip install -r requirements.txt
```

### 2) Build dataset
```bash
make data
```

### 3) Build features + train
```bash
make features
make train
```

### 4) Backtest + evaluate
```bash
make backtest
make evaluate
```

### 5) Monitoring report
```bash
make monitor
```

### 6) Run API
```bash
make api
# open http://127.0.0.1:8000/docs
```

---

## Why this is “system-level” forecasting
- **Time-aware splitting** (no random split)
- **Leakage protection**: rolling stats are shifted to exclude the current timestamp
- **Model registry**: versioned artifacts + schema + metrics + model card
- **Uncertainty**: prediction intervals via quantile regression
- **Monitoring**: input drift (PSI/KS) + error trend + alert-ready metrics

---

## Repo Structure
```
.
├── api/                          # FastAPI inference service
├── data/
│   ├── raw/                      # downloaded or generated
│   └── processed/                # cleaned series + train/test splits
├── models/                       # versioned models (registry)
├── reports/                      # backtest, eval, monitoring outputs
├── schemas/                      # data contracts
├── src/tsforecast/
│   ├── config.py
│   ├── data.py                   # download + synthetic fallback
│   ├── features.py               # leakage-safe features
│   ├── modeling.py               # training + registry
│   ├── backtesting.py            # walk-forward CV
│   ├── metrics.py
│   └── monitoring.py             # drift + error health
├── scripts/                      # CLI entrypoints
├── Dockerfile
├── docker-compose.yml
├── Makefile
└── tests/
```

---

## License
MIT
