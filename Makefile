.PHONY: all cie edexcel clean

LATEXMK = latexmk
LATEXMK_FLAGS = -xelatex -interaction=nonstopmode -halt-on-error

all: cie edexcel

cie:
	cd cie && $(LATEXMK) $(LATEXMK_FLAGS) main.tex

edexcel:
	cd edexcel && $(LATEXMK) $(LATEXMK_FLAGS) main.tex

clean:
	cd cie && $(LATEXMK) -C main.tex
	cd edexcel && $(LATEXMK) -C main.tex
