install:
	pip install --upgrade pip &&\
		pip install -r requirements.txt
test:
	python3 -m pytest -vv testpytest.py
format:
	black *.py
lint:
	pylint --disable=R,C testlint.py
all: install lint test
