all:
	@echo "nothing is done when 'all' is done, try make help"
help:	## show this help
	@fgrep -h "##" $(MAKEFILE_LIST) | fgrep -v fgrep | sed -e 's/\\$$//' | sed -e 's/##//'

VENV := $(shell if [ -z "${VENV}" ] ; then echo /local/venvs/pysftpsync ; else echo ${VENV} ; fi)
PYPIF := $(shell if [ -z "${PYPIF}" ] ; then echo /tools/pip_repo/pysftpsync ; else echo ${PYPIF} ; fi)
vPYPIF := $(shell if [ -z "${PYPIF}" ] ; then echo /tools/pip_repo/pysftpsync ; else echo ${PYPIF} ; fi)

.PHONY: venv
venv: ## create a virtualenv and install dependencies
venv:
	virtualenv $(VENV)
	$(VENV)/bin/pip install --no-cache-dir -r requirements.txt -r requirements-dev.txt

.PHONY: qa
qa:	## launch QA tests
	$(VENV)/bin/flake8 src
	$(VENV)/bin/pytest src/
	$(VENV)/bin/coverage run --source=src/ -m pytest src/
	$(VENV)/bin/coverage html
	$(VENV)/bin/coverage report
	$(VENV)/bin/mypy src

.PHONY: pytest
pytest:	## launch tests
	$(VENV)/bin/pytest src/

.PHONY: mypy
mypy:	## launch QA tests mypy only
	$(VENV)/bin/mypy src

.PHONY: build
build: export PYPIF=$(vPYPIF)
build:	## builds a python package
	$(VENV)/bin/python -m build -o $(PYPIF)
