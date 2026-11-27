.DELETE_ON_ERROR:
.PHONY: card proof

card: card.pdf

card.pdf: card.html
	weasyprint "$<" "$@"

proof:
	aspell --lang=en --mode=html list < card.html
