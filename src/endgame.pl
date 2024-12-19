
compute_PoinAkhir(_, _, []) :- !.
compute_PoinAkhir(Pemain, UrutanPilih, [Unta|Tail]) :- (
                                                        UrutanPilih = 1 ->
                                                        leaderboard_Unta(List),
                                                        find_in_Leaderboard(Unta, List, Rank),
                                                        (
                                                          Rank = 1 ->
                                                            add_poinPemain(Pemain, 50),
                                                         ;
                                                          Rank = 2 -> 
                                                            add_poinPemain(Pemain, 30),
                                                         ;
                                                          Rank = 3 ; Rank = 4 ->
                                                            add_poinPemain(Pemain, 20)
                                                        ),
                                                        ;
                                                         UrutanPilih = 2 -> 
                                                          add_poinPemain(Pemain, 10),
                                                        ;
                                                         UrutanPilih = 3 ->
                                                          add_poinPemain(Pemain, 5)
                                                       ),
                                                       NextUrutan is UrutanPilih + 1,
                                                       compute_PoinAkhir(Pemain, NextUrutan, Tail).

add_poinPemain(Pemain, Poin) :- retract(poinPemain(Pemain, PoinPemain)), PoinPemain1 is PoinPemain + Poin,
                                asserta(poinPemain(Pemain, PoinPemain1)).

reset_poinPemain(Pemain) :- poinPemain(Pemain, 0).

leaderboard_Unta([]).

find_in_Leaderboard(Unta, [Unta|_], Rank) :- !. 
find_in_Leaderboard(Unta, [_|Tail], Rank) :- Rank1 is Rank + 1, find_in_Leaderboard(Unta, Tail, Rank1).

add_to_UntaRank(6) :- !.
add_to_UntaRank(Height) :- posisi(Unta, _, Height), retract(leaderboard_Unta(List)) 
                           asserta(leaderboard_Unta([Unta|List])), Height1 is Height + 1,
                           add_to_UntaRank(Height1).

set_UntaRank(1) :- !.
set_UntaRank(X) :- 
                   (
                    posisi(_, X ,_) -> 
                    add_to_UntaRank(0),
                   ),
                   X1 is X - 1,
                   set_UntaRank(X1).

max_Score(_, 0).

find_Winner([Pemain|Tail]) :- set_UntaRank(16),
                              pilihanKartuPemain(Pemain, ListKartu),
                              compute_PoinAkhir(Pemain, 1, ListKartu),
                              poinPemain(Pemain, PoinAkhir),
                              max_Score(_,MaxScore),
                              (
                                  PoinAkhir > MaxScore ->
                                  retract(max_Score(Pemain0,Score)),
                                  asserta(max_Score(Pemain, PoinAkhir)),
                              ),
                              find_Winner(Tail).

endGame :-
    (
        is_endgame -> 
            nl, write('GAME OVER.....'), nl,
            listPemain(List),
            find_Winner(List),
            max_Score(Pemain, Score),
            format('SELAMAT, ~w MENANG DENGAN ~w POIN!!!',[Pemain, Score])
        ;
        nl, write('₊✩‧₊˚౨ৎ˚₊✩‧₊'), nl, nl,
        write('Permainan Belum Berakhir...'), nl,
        write('Silakan Selesaikan Permainan Terlebih Dahulu!'), nl,
        nl, write('₊✩‧₊˚౨ৎ˚₊✩‧₊'), nl
    ).

