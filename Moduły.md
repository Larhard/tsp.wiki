#Moduły

##random\_map.py

Generator map losowych. Generuje listę punktów na płaszczyźnie w formacie:

###wyjście

	n
	x[1] y[1] # gdzie 0 <= x, y <= 1
	x[2] y[2]
	(...)
	x[n] y[n]

##plot.py

Przyjmuje listę punktów i rysuje graficzną reprezentację ścieżki.

###wejście:

	n
	x[1] y[1]
	x[2] y[2]
	(...)
	x[n] y[n]

##solve.py

Przyjmuje listę punktów i szuka rozwiązania. Obsługuje różne taktyki
przeszukiwania wierzchołków. Domyślna taktyka to wybór euklidesowskiego dystansu
pomiędzy dwoma punktami.

###wejście:

	n
	x[1] y[1]
	x[2] y[2]
	(...)
	x[n] y[n]

###wyjście:

	n+1
	x[1] y[1]
	x[2] y[2]
	(...)
	x[n+1] y[n+1]
	koszt_ścieżki

##time\_suite.py

Odpala solve na danym teście i wypisuje czas działania algorytmu wraz z kosztem
ścieżki.

###wejście:

	n
	x[1] y[1]
	x[2] y[2]
	(...)
	x[n] y[n]

###wyjście:

	czas_działania
	koszt_ścieżki
