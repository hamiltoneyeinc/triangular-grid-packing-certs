LATEX  := pdflatex -interaction=nonstopmode -halt-on-error
BIBTEX := bibtex

.PHONY: all clean

all: main.pdf

figures/fig1_periodic_witnesses.pdf figures/fig2_certificates.pdf: make_figures.py
	cd .. && python3 paper/make_figures.py

main.pdf: main.tex references.bib figures/fig1_periodic_witnesses.pdf figures/fig2_certificates.pdf
	$(LATEX) main.tex
	$(BIBTEX) main
	$(LATEX) main.tex
	$(LATEX) main.tex
	$(LATEX) main.tex

clean:
	rm -f main.aux main.bbl main.blg main.log main.out main.fls main.fdb_latexmk main.synctex.gz
