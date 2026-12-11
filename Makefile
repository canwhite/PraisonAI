.PHONY: install build dashboard

BOOTSTRAP_PYTHON ?= $(shell command -v python3.12 || command -v python3.13 || command -v python3.14 || command -v python3.11 || command -v python3.10 || command -v python3)
VENV := .venv
PYTHON := $(VENV)/bin/python
PIP := $(PYTHON) -m pip

install: $(VENV)/bin/activate
	$(PIP) install --upgrade pip
	$(PIP) install -e "./src/praisonai[dashboard]" build

$(VENV)/bin/activate:
	$(BOOTSTRAP_PYTHON) -m venv $(VENV)

build: install
	$(PYTHON) -m build --wheel --outdir dist ./src/praisonai

dashboard: install
	$(PYTHON) -m praisonai dashboard
