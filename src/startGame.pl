startGame :-
    write('Masukkan jumlah pemain: '),
    read(InputJumlahPemain),
    (validasiJumlahPemain(InputJumlahPemain) ->
        asserta(jumlahPemain(InputJumlahPemain)),
        asserta(listPemain([])),
        inputNamaPemain(InputJumlahPemain, InputJumlahPemain)
    ; startGame
    ).


validasiJumlahPemain(X) :-
    X > 1,
    X < 5.


inputNamaPemain(0, Jumlah) :- !.
inputNamaPemain(Count, Jumlah) :-
    PrintNomor is Jumlah - Count + 1,
    write('Masukkan nama pemain '), write(PrintNomor), write(': '), read(Pemain),
    listPemain(OldListPemain),
    append_tail(OldListPemain, Pemain, Result),
    retract(listPemain(OldListPemain)),
    asserta(listPemain(Result)),
    Count1 is Count - 1,
    inputNamaPemain(Count1, Jumlah).

/* Algoritma Randomize Urutan Pemain:
1. Ambil list pemain
2. Rotate list pemain sejumlah hasil angka random_between
3. Ambil head dan append ke list urutan pemain
4. Randomize, dan rotate lagi, sampai list pemain kosong */

