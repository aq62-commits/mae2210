pdf:
	cd docs && latexmk -pdf -interaction=nonstopmode solution.tex
clean:
	cd docs && latexmk -c
calc:
	python3 src/calc.py
