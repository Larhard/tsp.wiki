PANDOCOPTS = -V geometry:margin=1in

all: doc.pdf

doc.pdf: Home.md Moduły.md
	pandoc $(PANDOCOPTS) -o $@ $^

clean:
	$(RM) *.pdf

.PHONY: clean
