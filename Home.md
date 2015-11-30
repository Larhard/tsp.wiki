![](tsp_15.png)~

#Problem

Mamy n punktów na płaszczyźnie. Chcemy znaleźć minimalny pod względem długości
cykl przechodzący przez wszystkie wierzchołki.

#Idea

Zastosujemy tutaj algorytm A\*. Będziemy na kolejkę priorytetową wrzucali pary
w postaci:

	(oczekiwana_długość_ścieżki, ścieżka_dotychczasowa)

W pierwszym podejściu będziemy szukali cyklu o minimalnej długości w sposób
zachłanny. Mając już znalezioną ścieżkę znajdziemy wierzchołek najmniej oddalony
od końca naszej ścieżki.

W drugim podejściu zastosujemy heurystykę do wyboru najlepszego wierzchołka
polegającą na znalezieniu sumy długości krawędzi minimalnego drzewa
rozpinającego na nieodwiedzonych wierzchołkach i dodania jej do naszego
potencjalnego kosztu nowej ścieżki.

Cykl, który znajdziemy będzie optymalny. Różnica w działaniu tych dwu
podejść będzie zauważalna w czasie działania.

#Wyniki

Dzięki tej optymalizacji zaobserwowano znaczny wzrost prędkości:

liczba wierzchołków | średni czas bez optymalizacji | średni czas z optymalizacją
--------------------|-------------------------------|----------------------------
1                   | 0:00:00.000054                | 0:00:00.000052
2                   | 0:00:00.000072                | 0:00:00.000078
3                   | 0:00:00.000111                | 0:00:00.000131
4                   | 0:00:00.000250                | 0:00:00.000320
5                   | 0:00:00.000819                | 0:00:00.001027
6                   | 0:00:00.003751                | 0:00:00.003516
7                   | 0:00:00.015061                | 0:00:00.009526
8                   | 0:00:00.069704                | 0:00:00.031118
9                   | 0:00:00.380258                | 0:00:00.129120
10                  | 0:00:01.415846                | 0:00:00.257894
11                  | 0:00:08.059838                | 0:00:01.165372
12                  | 0:00:43.686969                | 0:00:02.872634
13                  | długo                         | 0:00:05.233327
14                  | niemiłosiernie długo          | 0:00:43.018384

![](https://raw.githubusercontent.com/wiki/Larhard/tsp/tsp_15.png)
