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
    \+ member(Warna, Acc), (Warna \= putih),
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

hitung_investasi(_, 4) :- !.
hitung_investasi([H|Tail], UrutanUnta) :-
  UrutanUnta < 4,
  invest_unta(H,ListPemain),
  beri_poin_pemain(ListPemain, UrutanUnta, 1),
  U2 is UrutanUnta + 1,
  hitung_investasi(Tail, U2).

add_poin(Pemain, Tambahan) :-
  poinPemain(Pemain,X),
  X2 is X + Tambahan,
  retract(poinPemain(Pemain,X)),
  asserta(poinPemain(Pemain,X2)).

beri_poin_pemain([],_,_) :- !.
beri_poin_pemain([Pemain|Tail],UrutanUnta,UrutanPemain) :-
  (
    UrutanUnta = 1 ->
      (
        UrutanPemain = 1 -> add_poin(Pemain, 50), U2 is UrutanPemain + 1,
        nl, write(Pemain), write(' mendapatkan bonus 50 poin dari investasi unta juara ke-'), write(UrutanUnta), nl,
        beri_poin_pemain(Tail, UrutanUnta, U2);
        UrutanPemain = 2 -> add_poin(Pemain, 30), U2 is UrutanPemain + 1, 
        nl, write(Pemain), write(' mendapatkan bonus 30 poin dari investasi unta juara ke-'), write(UrutanUnta), nl,
        beri_poin_pemain(Tail, UrutanUnta, U2);
        UrutanPemain = 3 -> add_poin(Pemain, 20), U2 is UrutanPemain + 1,
        nl, write(Pemain), write(' mendapatkan bonus 20 poin dari investasi unta juara ke-'), write(UrutanUnta), nl,
        beri_poin_pemain(Tail, UrutanUnta, U2);
        UrutanPemain = 4 -> add_poin(Pemain, 20), U2 is UrutanPemain + 1, 
        nl, write(Pemain), write(' mendapatkan bonus 20 poin dari investasi unta juara ke-'), write(UrutanUnta), nl, !
      )
    ;
    UrutanUnta = 2 ->
      (
        UrutanPemain = 1 -> add_poin(Pemain, 10), U2 is UrutanPemain + 1, beri_poin_pemain(Tail, UrutanUnta, U2),
        nl, write(Pemain), write(' mendapatkan bonus 10 poin dari investasi unta juara ke-'), write(UrutanUnta), nl;
        UrutanPemain = 2 -> add_poin(Pemain, 10), U2 is UrutanPemain + 1, beri_poin_pemain(Tail, UrutanUnta,U2),
        nl, write(Pemain), write(' mendapatkan bonus 10 poin dari investasi unta juara ke-'), write(UrutanUnta), nl;
        UrutanPemain = 3 -> add_poin(Pemain, 10), U2 is UrutanPemain + 1, beri_poin_pemain(Tail, UrutanUnta, U2),
        nl, write(Pemain), write(' mendapatkan bonus 10 poin dari investasi unta juara ke-'), write(UrutanUnta), nl;
        UrutanPemain = 4 -> add_poin(Pemain, 10), U2 is UrutanPemain + 1,
        nl, write(Pemain), write(' mendapatkan bonus 10 poin dari investasi unta juara ke-'), write(UrutanUnta), nl, !
      )
    ;
    UrutanUnta = 3 ->
      (
        UrutanPemain = 1 -> add_poin(Pemain, 5), U2 is UrutanPemain + 1, beri_poin_pemain(Tail, UrutanUnta, U2),
        nl, write(Pemain), write(' mendapatkan bonus 5 poin dari investasi unta juara ke-'), write(UrutanUnta), nl;
        UrutanPemain = 2 -> add_poin(Pemain, 5), U2 is UrutanPemain + 1, beri_poin_pemain(Tail, UrutanUnta, U2),
        nl, write(Pemain), write(' mendapatkan bonus 5 poin dari investasi unta juara ke-'), write(UrutanUnta), nl;
        UrutanPemain = 3 -> add_poin(Pemain, 5), U2 is UrutanPemain + 1, beri_poin_pemain(Tail, UrutanUnta, U2),
        nl, write(Pemain), write(' mendapatkan bonus 5 poin dari investasi unta juara ke-'), write(UrutanUnta), nl;
        UrutanPemain = 4 -> add_poin(Pemain, 5), U2 is UrutanPemain + 1,
        nl, write(Pemain), write(' mendapatkan bonus 5 poin dari investasi unta juara ke-'), write(UrutanUnta), nl, !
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
  (isEndgame ->
    (unsorted_winner(Unsorted),
    sort_winner(Unsorted, [(WarnaMenang, PosisiMenang, KetinggianMenang) | _]),
    sort_winner(Unsorted, Sorted), 
    extract_warna_unta(Sorted, UrutanMenangUnta), 
    hitung_investasi(UrutanMenangUnta, 1), 
    nl, write('₊✩‧₊˚౨ৎ˚₊✩‧₊'), nl,
    nl, write('----- GAME OVER -----'), nl, nl,
    write('Unta pemenangnya adalah warna: '), write(WarnaMenang), nl,
    sort_pemain_berdasarkan_poin(UrutanMenangPemain), nl,
    write('LEADERBOARD'), nl,
    printKemenangan(UrutanMenangPemain, 1),
    retract(game_in_progress), retract(isEndgame),
    nl, write(' --- SELAMAT UNTUK PEMENANG DAN PARA PEMAIN ---'), nl,
    nl, write('₊✩‧₊˚౨ৎ˚₊✩‧₊'));
  write('Mau ngapain hayoo'), nl
  ).

  printKemenangan([],_) :- !.
  printKemenangan([(Nama, Poin)|Rest], UrutanMenang) :-
    write(UrutanMenang), write('. '), write('Nama: '),write(Nama), write('   Poin: '), write(Poin), nl,
    U2 is UrutanMenang + 1, printKemenangan(Rest, U2).