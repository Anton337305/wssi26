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
   
    


