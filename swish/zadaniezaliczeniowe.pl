%najpierw musze przenie dane i zrobi baze wiedzy w języku prolog, więc przenosze przedmioty, cele, wagi i przejścia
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

%wypisze wszystkie pokoje nieodwiedzone, nie ma więc tutaj hola. za pomocą pracy z listą będę coś kombinować
nieodwiedzone(['punkt kontrolny', 'sklepik z komiksami', 'szatnia bohaterow',
    'laboratorium wynalazcow', 'sala tronowa', 'zbrojownia rycerzy',
    'grobowiec faraona', 'katakumby cieni', 'komnata mocy',
    'galeria portretow', 'stacja kosmiczna', 'mordor',
    'dziedziniec tytanow', 'komnata tajemnic', 'ogrod marzen',
    'archiwum zwojow', 'biblioteka zakletych ksiag']).

%umożliwiamyy przejścia z powrotem, bez nich agent nie zwiedzi wszystkiego
sasiad(A, B) :- przejscie(A, B).
sasiad(A, B) :- przejscie(B, A).

%usun usuwa element z listy. Dzięki temu agent w jednym obchodzie nie wchodzi drugi raz jako do nowego do odwiedzonego pokoju; może do niego tylko wrócić
usun(X, [X|Reszta], Reszta).    %X jest pierwszy: usuwamy go              
usun(X, [Y|Lista], [Y|Reszta]) :-     %inaczej zostawiamy Y i szukamy dalj         
    usun(X, Lista, Reszta).        

%funkcja zwiedzaj będzie odpowiadała za zwiedzanie
%stan = [Pokoje do odwiedzenia, Rzeczy do zabrania, Plecak, Sila]

zwiedzaj(Pokoj, [Pokoje, Rzeczy, Plecak, Sila], Wynik) :-
    sasiad(Pokoj, N),  % Pokoj to aktualny pokój (na początku hol), N to pokój sąsiedni
    usun(N, Pokoje, Pokoje2),  %udaje się tylko, gdy N nie był odwiedzony; usuwamy N z listy
    !,  %zatwierdzamy wybór sąsiada
    write([ide_z, Pokoj, do, N]), nl, %nl to "new line" o niej przeczytałem na stronie "https://www.swi-prolog.org/pldoc/man?predicate=nl/0"
    odloz(N, [Pokoje2, Rzeczy, Plecak, Sila], Stan1),
    podnies(N, Stan1, Stan2),
    zwiedzaj(N, Stan2, Stan3),
    write([wracam_z, N, do, Pokoj]), nl,
    odloz(Pokoj, Stan3, Stan4),
    zwiedzaj(Pokoj, Stan4, Wynik).

zwiedzaj(_, Stan, Stan).   %brak nowych sąsiadów: koniec przeszukiwania z tego pokoju

%podnosimy przedmioty
podnies(Pokoj, [Pokoje, Rzeczy, Plecak, Sila], Wynik) :-
    przedmiot(Pokoj, P),
    usun(P, Rzeczy, Rzeczy2),
    ciezar(P, Waga),
    Waga =< Sila,    %czy agent udźwignie przedmiot
    !, % zatwierdzamy wybór przedmiotu
    Sila2 is Sila - Waga, %koregujemy siłe po usunięciu przedmiota
    write([podnosze, P, w, Pokoj]), nl,
    podnies(Pokoj, [Pokoje, Rzeczy2, [P|Plecak], Sila2], Wynik).

podnies(_, Stan, Stan).   %nie ma już czego podnieść

%trorzymy nową liste do kolejnych manipulacji
do_przeniesienia(['wlocznia longinusa w pokrowcu',
    'wilgotny recznik autostopowicza', 'behelit', 'rdzen s2',
    'maska majory', 'kostka rubika z usterka', 'jedyny pierscien',
    'lalka annabelle w sweterku', 'koc w kratke z fredzlami',
    'ksiega przeznaczenia']).

odloz(Pokoj, [Pokoje, Rzeczy, Plecak, Sila], Wynik) :-
    usun(P, Plecak, Plecak2), %odloz P z plecaka zeby otrzymać plecak2 bez tego przedmiotu
    miejsce_docelowe(Pokoj, P), %robimy to tylko jeśli jesteśmy w miejscu docelowym tego przedmiotu 
    !,
    ciezar(P, Waga),
    Sila2 is Sila + Waga, %koregujemy siłe
    write([odkladam, P, w, Pokoj]), nl, %zapisujemy
    odloz(Pokoj, [Pokoje, Rzeczy, Plecak2, Sila2], Wynik).

odloz(_, Stan, Stan).

za_ciezki(Udzwig) :-  % sprawdza, czy jakiś przedmiot jest cięższy niż udźwig
    ciezar(_, Waga),
    Waga > Udzwig.

szukaj(_, Udzwig) :-
    za_ciezki(Udzwig),
    !,
    write([brak_rozwiazania]), nl. %opcja brak rozwiązania

szukaj(Start, Udzwig) :-
    do_przeniesienia(Rzeczy),
    pracuj(Start, [[], Rzeczy, [], Udzwig]).

pracuj(_, [_, [], [], _]) :- !.    %nic do zabrania ipusty plecak:koniec

pracuj(Start, Stan) :-   %definiujemy prace poprzez obchód i sprawdz
    obchod(Start, Stan, NowyStan),
    sprawdz(Start, Stan, NowyStan).

%jeden obchód muzeum
obchod(Start, [_, Rzeczy, Plecak, Sila], Wynik) :-   %żeby obchodzić pokoje mamy mieć w liście nieodwiedzone. podnosimy i odkładamy przedmioty, zwiedzamy dalej
    nieodwiedzone(Pokoje),
    odloz(Start, [Pokoje, Rzeczy, Plecak, Sila], Stan1),
    podnies(Start, Stan1, Stan2),
    zwiedzaj(Start, Stan2, Wynik).

sprawdz(_, [_, R, P, _], [_, R, P, _]) :-
    !,
    write([brak_rozwiazania]), nl. %jeżeli plecak i lista rzeczy do zabrania się nie zmieniły, nie ma rozwiązania

sprawdz(Start, _, NowyStan) :-
    pracuj(Start, NowyStan).  %jeżeli nastąpiła to kontynuujemy
