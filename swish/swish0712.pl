rodzic(jan, anna).
rodzic(jan, piotr).
rodzic(anna, katarzyna).
rodzic(anna, tomasz).
rodzic(piotr, marek).

kobieta(anna).
kobieta(katarzyna).
mezczyzna(jan).
mezczyzna(piotr).
mezczyzna(tomasz).
mezczyzna(marek).

matka(X, Y) :- rodzic(X, Y), kobieta(X).
ojciec(X, Y) :- rodzic(X, Y), mezczyzna(X).
dziadek(X, Z) :- ojciec(X, Y), rodzic(Y, Z).
rodzenstwo(X, Y) :- rodzic(Z, X), rodzic(Z, Y), X \= Y.
kuzyn(X, Y) :- rodzic(R1, X), rodzic(R2, Y), rodzenstwo(R1, R2).


lata(orzeł).
lata(_) :- fail.
ma_skrzydła(orzeł).
ma_skrzydła(kura).
ptak(X) :- lata(X), ma_skrzydła(X).

fakt(rozrusznik_nie_kreci).
fakt(swiatla_slabe).
fakt(brak_korozji_klem).
regula(niskie_napiecie_akumulatora, [rozrusznik_nie_kreci, swiatla_slabe]).
regula(akumulator_rozladowany, [niskie_napiecie_akumulatora, brak_korozji_klem]).
regula(wymagane_ladowanie, [akumulator_rozladowany]).
