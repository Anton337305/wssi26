klasyfikuj(Liczba, ujemna) :- Liczba < 0, 1.
klasyfikuj(Liczba, zero) :- Liczba =:= 0, 1.
klasyfikuj(Liczba, dodatnia) :- Liczba > 0, 1.

usun_pierwszy(_, [], []).
usun_pierwszy(E, [E|T], T).
usun_pierwszy(E, [H|T], Wynik) :-
    usun_pierwszy(E, T, WynikOgona),
    Wynik = [H|WynikOgona].

statystyki_drzewa(stala(_), 1, 1).
statystyki_drzewa(plus(A, B), Ilelisci, Ilewezlow) :-
    statystyki_drzewa(A, IlelisciA, IlewezlowA),
    statystyki_drzewa(B, IlelisciB, IlewezlowB),
    Ilelisci is IlelisciA + IlelisciB,
    Ilewezlow is IlewezlowA + IlewezlowB + 1.

statystyki_drzewa(minus(A, B), Ilelisci, Ilewezlow) :-
    statystyki_drzewa(A, IlelisciA, IlewezlowA),
    statystyki_drzewa(B, IlelisciB, IlewezlowB),
    Ilelisci is IlelisciA + IlelisciB,
    Ilewezlow is IlewezlowA + IlewezlowB + 1.

statystyki_drzewa(razy(A, B), Ilelisci, Ilewezlow) :-
    statystyki_drzewa(A, IlelisciA, IlewezlowA),
    statystyki_drzewa(B, IlelisciB, IlewezlowB),
    Ilelisci is IlelisciA + IlelisciB,
    Ilewezlow is IlewezlowA + IlewezlowB + 1.

statystyki_drzewa(dziel(A, B), Ilelisci, Ilewezlow) :-
    statystyki_drzewa(A, IlelisciA, IlewezlowA),
    statystyki_drzewa(B, IlelisciB, IlewezlowB),
    Ilelisci is IlelisciA + IlelisciB,
    Ilewezlow is IlewezlowA + IlewezlowB + 1.
    
    oblicz(stala(X), X).
oblicz(plus(A, B), WynikA) :-
   oblicz(A, WynikA),
   oblicz(B, WynikB),
   Wynik is WynikA + WynikB.
   oblicz(stala(X), X).
   oblicz(minus(A, B), WynikA) :-
   oblicz(A, WynikA),
   oblicz(B, WynikB),
   Wynik is WynikA - WynikB.
   oblicz(razy(A, B), WynikA) :-
   oblicz(A, WynikA),
   oblicz(B, WynikB),
   Wynik is WynikA * WynikB.
   oblicz(dziel(A, B), WynikA) :-
   oblicz(A, WynikA),
   oblicz(B, WynikB),
   Wynik is WynikA / WynikB.
   
stopien_wyjsciowy(W, N) :-
    setof(X, krawedz(W, X), Sasiedzi),
    length(Sasiedzi, N).
stopien_wyjsciowy(_, 0).

stopien_wejsciowy(W, N) :-
    setof(X, krawedz(X, W), Poprzednicy),
    length(Poprzednicy, N).
stopien_wejsciowy(_, 0).

sciezka_bez(Start, Cel, Zakazany, Trasa) :-
    Start \= Zakazany,
    Cel \= Zakazany,
    sciezka_bez_rek(Start, Cel, Zakazany, [Start], OdwroconaTrasa),
    reverse(OdwroconaTrasa, Trasa).

sciezka_bez_rek(Cel, Cel, _, Trasa, Trasa).

sciezka_bez_rek(Aktualny, Cel, Zakazany, Odwiedzone, Trasa) :-
    krawedz(Aktualny, Nastepny),
    Nastepny \= Zakazany,
    \+ member(Nastepny, Odwiedzone),
    sciezka_bez_rek(Nastepny, Cel, Zakazany, [Nastepny|Odwiedzone], Trasa).
    sciezka_przez(Start, Cel, Posredni, Trasa) :-
    sciezka_od_do(Start, Posredni, [Start], Czesc1Odwrocona, _),
    sciezka_od_do(Posredni, Cel, [Posredni|Czesc1Odwrocona], Czesc2Odwrocona, _),
    reverse(Czesc1Odwrocona, Czesc1),
    reverse(Czesc2Odwrocona, Czesc2Odwrocona),
    append(Czesc1, Czesc2Odwrocona, Trasa).

sciezka_od_do(Cel, Cel, Odwiedzone, [Cel], Odwiedzone).

sciezka_od_do(Aktualny, Cel, Odwiedzone, [Aktualny|Reszta], OdwiedzoneKoncowe) :-
    Aktualny \= Cel,
    krawedz(Aktualny, Nastepny),
    \+ member(Nastepny, Odwiedzone),
    sciezka_od_do(Nastepny, Cel, [Nastepny|Odwiedzone], Reszta, OdwiedzoneKoncowe).

najtansza_sciezka(Start, Cel, Trasa, Koszt) :-
    findall(
        sciezka(KosztSciezki, TrasaSciezki),
        prosta_sciezka_z_kosztem(Start, Cel, [Start], TrasaSciezki, KosztSciezki),
        Sciezki
    ),
    Sciezki \= [],
    najmniejszy_koszt(Sciezki, sciezka(Koszt, Trasa)).

prosta_sciezka_z_kosztem(Cel, Cel, TrasaOdwrocona, Trasa, 0) :-
    reverse(TrasaOdwrocona, Trasa).
    prosta_sciezka_z_kosztem(Aktualny, Cel, Odwiedzone, Trasa, Koszt) :-
    Aktualny \= Cel,
    krawedz(Aktualny, Nastepny, KosztKrawedzi),
    \+ member(Nastepny, Odwiedzone),
    prosta_sciezka_z_kosztem(
        Nastepny,
        Cel,
        [Nastepny|Odwiedzone],
        TrasaOdwrocona,
        KosztReszty
    ),
    Koszt is KosztKrawedzi + KosztReszty,
     reverse([Aktualny|Odwiedzone], Trasa).
   
    


