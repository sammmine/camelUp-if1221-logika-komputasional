startGame :-
    write('Masukkan jumlah pemain: '),
    read(InputJumlahPemain),
    (validasiJumlahPemain(InputJumlahPemain) ->
        % Inisialisasi semua pemain
        asserta(jumlahPemain(InputJumlahPemain)),
        asserta(listPemain([])),
        inputNamaPemain(InputJumlahPemain, InputJumlahPemain),

        % Membuat urutan pemain
        listPemain(CurrentListPemain),
        asserta(urutanPemain([])),
        randomizeUrutanPemain(CurrentListPemain, InputJumlahPemain),
        urutanPemain(NewCurrentUrutan),
        write('Urutan Pemain: '), printUrutanPemain(NewCurrentUrutan),

        % Inisialisasi kartu pemain
        nl, nl, write('Setiap pemain mendapatkan 4 kartu, 30 poin dan 1 trap.'), nl, nl,
        initKartuPemain(NewCurrentUrutan),

        % Inisialisai poin pemain
        nl, initPoinPemain(NewCurrentUrutan),

        % Inisialisasi trap pemain
        nl, initTrapPemain(NewCurrentUrutan)
        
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
randomizeUrutanPemain([H|_], 1) :- 
    urutanPemain(OldCurrentUrutan),
    append_tail(OldCurrentUrutan, H, NewCurrentUrutan),
    retract(urutanPemain(OldCurrentUrutan)),
    asserta(urutanPemain(NewCurrentUrutan)), !.

randomizeUrutanPemain(CurrentListPemain, CurrentJumlahPemain):- 
    random(1, CurrentJumlahPemain, Angka),
    rotate(CurrentListPemain, Angka, [HeadRotate|TailRotate]),

    CurrentJumlahPemain1 is CurrentJumlahPemain - 1,

    urutanPemain(OldCurrentUrutan),
    append_tail(OldCurrentUrutan, HeadRotate, NewCurrentUrutan),
    retract(urutanPemain(OldCurrentUrutan)),
    asserta(urutanPemain(NewCurrentUrutan)),

    randomizeUrutanPemain(TailRotate, CurrentJumlahPemain1).


printUrutanPemain([H|[]]) :- write(H), !.
printUrutanPemain([H|T]) :-
    write(H), write(' - '),
    printUrutanPemain(T).


initKartuPemain([H|[]]) :- 
    asserta(kartuPemain(H, [merah, kuning, hijau, biru])), 
    write('Kartu '), write(H), write(' : merah, kuning, hijau, biru.'), nl, !.
initKartuPemain([H|T]) :-
    asserta(kartuPemain(H, [merah, kuning, hijau, biru])),
    write('Kartu '), write(H), write(' : merah, kuning, hijau, biru.'), nl,
    initKartuPemain(T).


initPoinPemain([H|[]]) :- 
    asserta(poinPemain(H, 30)), 
    write('Poin '), write(H), write(' : 30.'), nl, !.
initPoinPemain([H|T]) :-
    asserta(poinPemain(H, 30)),
    write('Poin '), write(H), write(' : 30.'), nl,
    initPoinPemain(T).


initTrapPemain([H|[]]) :-
    asserta(trapPemain(H, 1)),
    write('Trap '), write(H), write(' : 1.'), nl, !.
initTrapPemain([H|T]) :-
    asserta(trapPemain(H, 1)),
    write('Trap '), write(H), write(' : 1.'), nl,
    initTrapPemain(T).