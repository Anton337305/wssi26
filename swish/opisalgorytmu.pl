Opis algorytmu przemieszczania się agenta:
 
Agent przeszukuje muzeum w głąb (DFS). Zaczyna w holu, idzie do pierwszego
nieodwiedzonego sąsiedniego pokoju i powtarza to samo stamtąd. Gdy nie ma
nieodwiedzonych sąsiadów, wraca do poprzedniego pokoju i sprawdza pozostałe
przejscia.
 
Agent pamięta listę nieodwiedzonych pokoi. Przed wejsciem do pokoju usuwa go
z tej listy, dlatego w jednym obchodzie nie krązy w kółko.
 
Po wejsciu do pokoju agent najpierw odkłada przedmioty, których to miejsce
docelowe, a potem podnosi te, ktore moze udzwignąć. Po powrocie z sżsiedniego
pokoju ponownie próbuje odłozyć przedmioty.
 
Jeden obchód moze nie wystarczyc, więc obchody są powtarzane. Praca kończy się,
gdy nie ma nic do zabrania i plecak jest pusty. Jeżeli cały obchód niczego nie
zmienił, program wypisuje [brak_rozwiazania]. Liczba przedmiotow jest skończona,
więc program zawsze się zatrzymuje.
