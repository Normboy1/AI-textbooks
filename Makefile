LATEXMK=latexmk
LATEXMK_FLAGS=-pdf -interaction=nonstopmode -halt-on-error

BOOKS=math_textbook physics_textbook computation_textbook

.PHONY: all math physics computation clean

all: $(BOOKS)

math:
	$(LATEXMK) $(LATEXMK_FLAGS) math_textbook.tex

physics:
	$(LATEXMK) $(LATEXMK_FLAGS) physics_textbook.tex

computation:
	$(LATEXMK) $(LATEXMK_FLAGS) computation_textbook.tex

$(BOOKS):
	$(LATEXMK) $(LATEXMK_FLAGS) $@.tex

clean:
	$(LATEXMK) -C
	rm -f *.bbl *.bcf *.run.xml *.blg
