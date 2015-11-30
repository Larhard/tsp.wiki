#Idea

Ideą tego projektu było przetestowanie sprawności algorytmu A\* do rozwiązania
problemu komiwojażera na płaszczyźnie.

Domyślnie szukamy najkrótszej ścieżki szacując koszt za pomocą sumy długości
krawędzi dotychczasowych ścieżki + odległość pomiędzy ostatnim wierzchołkiem a
kolejnym, którego jeszcze nie dodaliśmy. Optymalizacją było dodanie
heurystycznej strategii, która do kosztu dorzucała jeszcze sumę długości ścieżek
minimalnego drzewa rozpinającego na pozostałych wierzchołkach.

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
14                  | jeszcze dłużej                | 0:00:43.018384

![](https://raw.githubusercontent.com/wiki/Larhard/tsp/tsp_15.png)
