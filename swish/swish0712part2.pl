ma_pióra(pingwin).
ma_skrzydła(pingwin).
niesie_jaja(pingwin).

je_mięso(gepard).
ma_łapy(gepard).
pije_mleko(gepard).


ssak(X) :- ma_łapy(X), pije_mleko(X).
ptak(X) :- niesie_jaja(X), ma_skrzydła(X).
drapieznik(X) :- je_mięso(X), ma_łapy(X).

jest_to(X, gepard) :- ssak(X), drapieznik(X).
jest_to(X, pingwin) :- ptak(X), ma_pióra(X).
