%robie baze wiedzy dla programu

przedmiot('punkt kontrolny', 'wlocznia longinusa w pokrowcu').
przedmiot('sklepik z komiksami', 'wilgotny recznik autostopowicza').
przedmiot('szatnia bohaterow', 'behelit').
przedmiot('laboratorium wynalazcow', 'rdzen s2').
przedmiot('komnata mocy', 'maska majory').
przedmiot('stacja kosmiczna', 'kostka rubika z usterka').
przedmiot('zbrojownia rycerzy', 'jedyny pierscien').
przedmiot('katakumby cieni', 'lalka annabelle w sweterku').
przedmiot('ogrod marzen', 'koc w kratke z fredzlami').
przedmiot('biblioteka zakletych ksiag', 'ksiega przeznaczenia').
przedmiot('galeria portretow', 'czapka niewidka z pomponem').
przedmiot('archiwum zwojow', 'klucz do nieznanych drzwi').

miejsce_docelowe('mordor', 'wlocznia longinusa w pokrowcu').
miejsce_docelowe('komnata mocy', 'wilgotny recznik autostopowicza').
miejsce_docelowe('dziedziniec tytanow', 'behelit').
miejsce_docelowe('stacja kosmiczna', 'rdzen s2').
miejsce_docelowe('zbrojownia rycerzy', 'maska majory').
miejsce_docelowe('grobowiec faraona', 'kostka rubika z usterka').
miejsce_docelowe('mordor', 'jedyny pierscien').
miejsce_docelowe('grobowiec faraona', 'lalka annabelle w sweterku').
miejsce_docelowe('komnata tajemnic', 'koc w kratke z fredzlami').
miejsce_docelowe('komnata tajemnic', 'ksiega przeznaczenia').
miejsce_docelowe('archiwum zwojow', 'klucz do nieznanych drzwi').
miejsce_docelowe('galeria portretow', 'czapka niewidka z pomponem').

ciezar('wlocznia longinusa w pokrowcu', 2).
ciezar('wilgotny recznik autostopowicza', 5).
ciezar('behelit', 2).
ciezar('rdzen s2', 8).
ciezar('maska majory', 3).
ciezar('czapka niewidka z pomponem', 3).
ciezar('kostka rubika z usterka', 2).
ciezar('jedyny pierscien', 1).
ciezar('lalka annabelle w sweterku', 2).
ciezar('koc w kratke z fredzlami', 6).
ciezar('klucz do nieznanych drzwi', 4).
ciezar('ksiega przeznaczenia', 1).

przejscie('hol', 'punkt kontrolny').
przejscie('punkt kontrolny', 'sklepik z komiksami').
przejscie('hol', 'szatnia bohaterow').
przejscie('szatnia bohaterow', 'laboratorium wynalazcow').
przejscie('hol', 'sala tronowa').
przejscie('sala tronowa', 'zbrojownia rycerzy').
przejscie('sala tronowa', 'grobowiec faraona').
przejscie('grobowiec faraona', 'katakumby cieni').
przejscie('hol', 'komnata mocy').
przejscie('hol', 'stacja kosmiczna').
przejscie('komnata mocy', 'galeria portretow').
przejscie('komnata mocy', 'stacja kosmiczna').
przejscie('komnata mocy', 'mordor').
przejscie('komnata mocy', 'dziedziniec tytanow').
przejscie('stacja kosmiczna', 'dziedziniec tytanow').
przejscie('mordor', 'komnata tajemnic').
przejscie('dziedziniec tytanow', 'komnata tajemnic').
przejscie('komnata tajemnic', 'ogrod marzen').
przejscie('komnata tajemnic', 'archiwum zwojow').
przejscie('ogrod marzen', 'archiwum zwojow').
przejscie('archiwum zwojow', 'biblioteka zakletych ksiag').

%listaa pokoji nieodwiedzonych dla umożliwienia przemieszczenia się
nieodwiedzone(['punkt kontrolny', 'sklepik z komiksami', 'szatnia bohaterow',
    'laboratorium wynalazcow', 'sala tronowa', 'zbrojownia rycerzy',
    'grobowiec faraona', 'katakumby cieni', 'komnata mocy',
    'galeria portretow', 'stacja kosmiczna', 'mordor',
    'dziedziniec tytanow', 'komnata tajemnic', 'ogrod marzen',
    'archiwum zwojow', 'biblioteka zakletych ksiag']).

%umożliwiam chodzenie w obie strony czyli możliwość powrotu
sasiad(A, B) :- przejscie(A, B).
sasiad(A, B) :- przejscie(B, A).

%jezeli X jest pierwszym elementem w liście to usuwamy X, jeżeli nie to szukamy X w ogonie i usuwamy. funkcja usun jest potrebna dla umożliwienia chodzenia
usun(X, [X|Reszta], Reszta).                  
usun(X, [Y|Lista], [Y|Reszta]) :-             
    usun(X, Lista, Reszta).        

%warunek zwiedzaj umożliwia zwiedzanie. jeżeli przy zapytaniu wpiszemy "nieodwiedzone(A), zwiedzaj(hol, A, Wynik)." to agent odwiedzi wszystkie pokoje w kolejności zapisywania, również nie będzie robić
%nie istniających przejść dlatego że wszystkie możliwe przejścia zapisane w bazie wiedzy
zwiedzaj(Pokoj, Lista, Wynik) :-
    sasiad(Pokoj, Nastepny),
    usun(Nastepny, Lista, Lista2), 
    !,   %nie wracamy                                     
    write([ide_z, Pokoj, do, Nastepny]), nl, %nl oznacza "new line" przeczytałęm o tym na stronie "https://www.swi-prolog.org/pldoc/doc_for?object=nl/0"
    zwiedzaj(Nastepny, Lista2, Lista3),
    write([wracam_z, Nastepny, do, Pokoj]), nl,
    zwiedzaj(Pokoj, Lista3, Wynik).
zwiedzaj(_, Lista, Lista).
%po sprawdzeniu otrzymamy ścieżke według której agent chodził

%wypisze wszystkie przedmioty w jedną liste
do_przeniesienia(['wlocznia longinusa w pokrowcu',
    'wilgotny recznik autostopowicza', 'behelit', 'rdzen s2',
    'maska majory', 'kostka rubika z usterka', 'jedyny pierscien',
    'lalka annabelle w sweterku', 'koc w kratke z fredzlami',
    'ksiega przeznaczenia']).

odloz(Pokoj, [Pokoje, Rzeczy, Plecak, Sila], Wynik) :-
    usun(P, Plecak, Plecak2), %usuwamy przemiot z plecaka funkcje usun definiowałem wcześniej
    miejsce_docelowe(Pokoj, P), %musi to być takie P które jest przedmiotem w punkcie docelowym
    !, %nie wracamy
    ciezar(P, Waga),
    Sila2 is Sila + Waga, %koregujemy sile
    write([odkladam, P, w, Pokoj]), nl, %zapisujemy
    odloz(Pokoj, [Pokoje, Rzeczy, Plecak2, Sila2], Wynik).

odloz(_, Stan, Stan).
%wszystko działa (na razie XD)

%definiujemy za ciężki zeby warunek udzwig miał sens
za_ciezki(Udzwig) :-
    ciezar(_, Waga),
    Waga > Udzwig. %jeżeli waga jest większa od udzwiga to przedmiot jest za ciezki
szukaj(_, Udzwig) :-
    za_ciezki(Udzwig),
    !,
    write([brak_rozwiazania]), nl. %dodajemy opcja braku rozwiązania

szukaj(Start, Udzwig) :-
    do_przeniesienia(Rzeczy),
    pracuj(Start, [[], Rzeczy, [], Udzwig]).

pracuj(_, [_, [], [], _]) :- !.  %stan końcowy kiedy nie zostało rzeczy i plecak jest pusty

pracuj(Start, Stan) :-      %definiujemy funkcje pracuj jako obchody i sprawdzenia
    obchod(Start, Stan, NowyStan),
    sprawdz(Start, Stan, NowyStan).

obchod(Start, [_, Rzeczy, Plecak, Sila], Wynik) :-  %obchodzimy pokoje dopoki mamy nieodwiedzone, odkładamy i podnosimy przednioty i zwiedzamy muzeum
    nieodwiedzone(Pokoje),
    odloz(Start, [Pokoje, Rzeczy, Plecak, Sila], Stan1),
    podnies(Start, Stan1, Stan2),
    zwiedzaj(Start, Stan2, Wynik).

sprawdz(_, [_, R, P, _], [_, R, P, _]) :-
    !,
    write([brak_rozwiazania]), nl.  %jezeli plecak nie zmienił sie to pracujemy

sprawdz(Start, _, NowyStan) :-
    pracuj(Start, NowyStan). %i na odwrót, jezeli nadeszła zmiana to kontynuujemy
