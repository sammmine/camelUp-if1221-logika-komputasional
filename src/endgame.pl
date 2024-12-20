buat_tuple([], []).
buat_tuple([Warna | TailWarna], [Tuple | TailTuple]) :-
    posisi_unta(Warna, Posisi),
    ketinggian_unta(Warna, Ketinggian),
    Tuple = (Warna, Posisi, Ketinggian),
    buat_tuple(TailWarna, TailTuple).

kumpulkan_warna(WarnaList) :-
    kumpulkan_warna_helper(WarnaList, []).

kumpulkan_warna_helper(Result, Acc) :-
    posisi_unta(Warna, _),
    \+ member(Warna, Acc), \+ (Warna \= putih),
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

extract_warna_unta([], []) :- !.
extract_warna_unta([(Warna,_,_)|Tail], [Warna | TailWarna]) :-
  extract_warna_unta(Tail, TailWarna).

hitung_investasi([], 5) :- !.
hitung_investasi([H|Tail], Urutan) :-
  Urutan < 4,
  invest_unta(H,ListPemain),
  beri_poin_pemain(ListPemain, Urutan, 1),
  U2 is Urutan + 1,
  hitung_investasi(Tail, U2).

beri_poin_pemain([],_,_) :- !.
beri_poin_pemain([Pemain|Tail],UrutanUnta,UrutanPemain) :-
  (
    UrutanUnta = 1 ->
      (
        UrutanPemain = 1 -> add_poin(Pemain, 50), U2 is UrutanPemain + 1, beri_poin_pemain(Tail, U2);
        UrutanPemain = 2 -> add_poin(Pemain, 30), U2 is UrutanPemain + 1, beri_poin_pemain(Tail, U2);
        UrutanPemain = 3 -> add_poin(Pemain, 20), U2 is UrutanPemain + 1, beri_poin_pemain(Tail, U2);
        UrutanPemain = 4 -> add_poin(Pemain, 20), U2 is UrutanPemain + 1, !
      )
    ;
    UrutanUnta = 2 ->
      (
        UrutanPemain = 1 -> add_poin(Pemain, 10), U2 is UrutanPemain + 1, beri_poin_pemain(Tail, U2);
        UrutanPemain = 2 -> add_poin(Pemain, 10), U2 is UrutanPemain + 1, beri_poin_pemain(Tail, U2);
        UrutanPemain = 3 -> add_poin(Pemain, 10), U2 is UrutanPemain + 1, beri_poin_pemain(Tail, U2);
        UrutanPemain = 4 -> add_poin(Pemain, 10), U2 is UrutanPemain + 1, !
      )
    ;
    UrutanUnta = 3 ->
      (
        UrutanPemain = 1 -> add_poin(Pemain, 5), U2 is UrutanPemain + 1, beri_poin_pemain(Tail, U2);
        UrutanPemain = 2 -> add_poin(Pemain, 5), U2 is UrutanPemain + 1, beri_poin_pemain(Tail, U2);
        UrutanPemain = 3 -> add_poin(Pemain, 5), U2 is UrutanPemain + 1, beri_poin_pemain(Tail, U2);
        UrutanPemain = 4 -> add_poin(Pemain, 5), U2 is UrutanPemain + 1, !
      )
  ).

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
    sort_winner(Unsorted, Sorted),
    extract_warna_unta(Sorted, UrutanMenangUnta),
    hitung_investasi(UrutanMenangUnta, 1),
    nl, write('₊✩‧₊˚౨ৎ˚₊✩‧₊'), nl,
    nl, write('----- GAME OVER -----'), nl, nl,
    write('Unta pemenangnya adalah: '), nl,
    write('Warna: '), write(WarnaMenang), nl,
    sort_pemain_berdasarkan_poin([PemenangPemain | Tail]),
    write('Peringkat Pertama: '), nl,
    write(PemenangPemain), nl,
    retractall(_),
    nl, write(' --- SELAMAT UNTUK PEMENANG DAN PARA PEMAIN ---'), nl,
    nl, write('₊✩‧₊˚౨ৎ˚₊✩‧₊').