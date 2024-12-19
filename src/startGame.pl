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

        nl, nl, write('Setiap pemain mendapatkan 4 kartu, 30 poin dan 1 trap.'), nl, nl,

        % Inisialisasi kartu pemain
        initKartuPemain(NewCurrentUrutan),

        % Inisialisai poin pemain
        nl, initPoinPemain(NewCurrentUrutan),

        % Inisialisasi trap pemain
        nl, initTrapPemain(NewCurrentUrutan),

        inisialisasi_jalankan_unta
        
    ; nl, write('Maaf, untuk bermain Camel POP! Anda butuh 2 sampai 4 pemain!'), nl,
    write('Silakan input jumlah pemain kembali.'), nl, nl,
    startGame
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


initKartuPemain([]).
initKartuPemain([H|T]) :-
    asserta(kartuPemain(H, [merah, kuning, hijau, biru])),
    write('Kartu '), write(H), write(' : merah, kuning, hijau, biru.'), nl,
    initKartuPemain(T).


initTrapPemain([]).
initTrapPemain([H|T]) :-
    Trap is 1,
    asserta(trapPemain(H, 1)),
    write('Trap '), write(H), write(' : '), write(Trap), nl,
    initTrapPemain(T).


initPoinPemain([]).
initPoinPemain([H|T]) :-
    Poin is 30,
    asserta(poinPemain(H, Poin)),
    write('Poin '), write(H), write(' : '), write(Poin), nl,
    initPoinPemain(T).