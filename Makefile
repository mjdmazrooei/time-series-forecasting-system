SHELL := /bin/bash
PY := python

.PHONY: help data features train backtest evaluate monitor api test clean

help:
	@echo "Targets:"
	@echo "  make data      - Build dataset (public download or synthetic fallback)"
	@echo "  make features  - Build leakage-safe features"
	@echo "  make train     - Train model + register artifacts"
	@echo "  make backtest  - Walk-forward backtesting"
	@echo "  make evaluate  - Evaluation report + plots"
	@echo "  make monitor   - Drift + error monitoring reports"
	@echo "  make api       - Run FastAPI server"
	@echo "  make test      - Run unit tests"
	@echo "  make clean     - Remove artifacts (processed data, models, reports)"

data:
	$(PY) scripts/build_dataset.py

features:
	$(PY) scripts/build_features.py

train:
	$(PY) scripts/train.py

backtest:
	$(PY) scripts/backtest.py

evaluate:
	$(PY) scripts/evaluate.py

monitor:
	$(PY) scripts/monitor.py

api:
	uvicorn api.app:app --reload --host 127.0.0.1 --port 8000

test:
	pytest -q

clean:
	rm -rf data/processed/* models/* reports/*
	@echo "Cleaned."
