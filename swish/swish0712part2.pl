ma_pióra(pingwin).
ma_skrzydła(pingwin).
niesie_jaja(pingwin).

je_mięso(gepard).
je_mięso(tygrys).
ma_łapy(gepard).
ma_łapy(tygrys).
pije_mleko(gepard).
pije_mleko(tygrys).
ma_czarne_pasy(tygrys).
ma_czarne_plamy(gepard).

ssak(X) :- ma_łapy(X), pije_mleko(X).
ptak(X) :- niesie_jaja(X), ma_skrzydła(X).
drapieznik(X) :- je_mięso(X), ma_łapy(X).

jest_to(X, gepard) :- ssak(X), drapieznik(X), ma_czarne_plamy(X).
jest_to(X, pingwin) :- ptak(X), ma_pióra(X).
jest_to(X, tygrys) :- ssak(X), drapieznik(X), ma_czarne_pasy(X).

