buat_tuple([], []).
buat_tuple([Warna | TailWarna], [Tuple | TailTuple]) :-
    posisi_unta(Warna, Posisi),
    ketinggian(Warna, Ketinggian),
    Tuple = (Warna, Posisi, Ketinggian),
    buat_tuple(TailWarna, TailTuple).

kumpulkan_warna(WarnaList) :-
    kumpulkan_warna_helper(WarnaList, []).

kumpulkan_warna_helper(Result, Acc) :-
    posisi_unta(Warna, _),
    \+ member(Warna, Acc),
    !,
    kumpulkan_warna_helper(Result, [Warna | Acc]).
kumpulkan_warna_helper(Result, Result).

unsorted_winner(TupleList) :-
    kumpulkan_warna(WarnaList),
    buat_tuple(WarnaList, TupleList).

max_element([X], X).
max_element([(W1, P1, K1), (W2, P2, K2) | Tail], Max) :-
    (P1 < P2 ; (P1 = P2, K1 < K2)),
    max_element([(W2, P2, K2) | Tail], Max).
max_element([(W1, P1, K1), (W2, P2, K2) | Tail], Max) :-
    (P1 > P2 ; (P1 = P2, K1 >= K2)),
    max_element([(W1, P1, K1) | Tail], Max).

sort_winner([], []).
sort_winner(Unsorted, [Max | SortedTail]) :-
    max_element(Unsorted, Max),
    remove_element(Unsorted, Max, Rest),
    sort_winner(Rest, SortedTail).

hitung_investasi(WarnaUntaMenang) :-
    invest_unta(WarnaUntaMenang, ListNamaPemain),
    beri_poin_pemain(ListNamaPemain, 1).

beri_poin_pemain([], _).
beri_poin_pemain([Nama | Tail], Posisi) :-
    poin_tambahan(Posisi, Poin),
    (poinPemain(Nama, PoinLama) ->
        PoinBaru is PoinLama + Poin,
        retract(poinPemain(Nama, PoinLama)),
        assertz(poinPemain(Nama, PoinBaru))
    ;
        assertz(poinPemain(Nama, Poin))
    ),
    PosisiBaru is Posisi + 1,
    beri_poin_pemain(Tail, PosisiBaru).

poin_tambahan(1, 50).
poin_tambahan(2, 30).
poin_tambahan(3, 20).
poin_tambahan(4, 20).

sort_pemain_berdasarkan_poin(SortedPemain) :-
    findall((Nama, Poin), poinPemain(Nama, Poin), SemuaPemain),
    sort_poin_desc(SemuaPemain, SortedPemain).

sort_poin_desc([], []).
sort_poin_desc(Unsorted, [Max | SortedTail]) :-
    max_poin(Unsorted, Max),
    remove_element(Unsorted, Max, Rest),
    sort_poin_desc(Rest, SortedTail).

max_poin([X], X).
max_poin([(N1, P1), (N2, P2) | Tail], Max) :-
    (P1 >= P2 -> max_poin([(N1, P1) | Tail], Max)
    ; max_poin([(N2, P2) | Tail], Max)).

endGame :- 
    unsorted_winner(Unsorted),
    sort_winner(Unsorted, [(WarnaMenang, PosisiMenang, KetinggianMenang) | _]),
    nl, write('₊✩‧₊˚౨ৎ˚₊✩‧₊'), nl
    nl, write('----- GAME OVER -----'), nl, nl,
    write('Unta pemenangnya adalah: '), nl,
    write('Warna: '), write(WarnaMenang), nl,
    write('Posisi: '), write(PosisiMenang), nl,
    write('Ketinggian: '), write(KetinggianMenang), nl,
    hitung_investasi(WarnaMenang),
    sort_pemain_berdasarkan_poin([PemenangPemain | Tail]),
    write('Peringkat Pertama: '), nl,
    write(PemenangPemain), nl,
    retractall(_),
    nl, write(' --- SELAMAT UNTUK PEMENANG DAN PARA PEMAIN ---'), nl,
    nl, write('₊✩‧₊˚౨ৎ˚₊✩‧₊').