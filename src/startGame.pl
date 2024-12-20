startGame :-
    (
        game_in_progress -> 
            nl, write('₊✩‧₊˚౨ৎ˚₊✩‧₊'), nl,
            write('Permainan Sudah Dimulai!'), nl,
            write('Silakan Selesaikan Permainan Terlebih Dahulu!'), nl,
            write('₊✩‧₊˚౨ৎ˚₊✩‧₊'), nl
        
        ;

        nl, write('SELAMAT DATANG DI GAME CAMEL UP!'), nl, nl,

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
            nl, write('Urutan Pemain: '), printUrutanPemain(NewCurrentUrutan),

            nl, nl, write('Setiap pemain mendapatkan 4 kartu, 30 poin dan 1 trap.'), nl, nl,

            % Inisialisasi kartu pemain
            initKartuPemain(NewCurrentUrutan),

            % Inisialisasi investasi
            asserta(invest_unta(merah, [])),
            asserta(invest_unta(kuning, [])),
            asserta(invest_unta(hijau, [])),
            asserta(invest_unta(biru, [])),

            % Inisialisai poin pemain
            nl, initPoinPemain(NewCurrentUrutan),

            % Inisialisasi trap pemain
            nl, initTrapPemain(NewCurrentUrutan),

            % Inisialisasi posisi unta
            inisialisasi_jalankan_unta,

            % Start the game
            nl, nl, write('₊✩‧₊˚౨ৎ˚₊✩‧₊'), nl, nl,
            nl, write('GAME SIAP DIMULAI!'), nl,

            % Init pemain pertama 
            urutanPemain(UrutanPemain),
            [PemainSekarang|_] = UrutanPemain,
            asserta(giliran(PemainSekarang)),

            % Play, untuk pemain pertama
            
            write('Hey, '), write(PemainSekarang), write('!'),
            asserta(game_in_progress),
            main_menu
            
        ; 
        retractall(pemain(_)),
        retractall(listPemain(_)),
        retractall(urutanPemain(_)),
        nl, write('₊✩‧₊˚౨ৎ˚₊✩‧₊'), nl, write('Maaf, untuk bermain Camel POP! Anda butuh 2 sampai 4 pemain!'), nl, 
        write('Silakan input jumlah pemain kembali.'), nl, write('₊✩‧₊˚౨ৎ˚₊✩‧₊'), nl,
        startGame
        )  
            
    ).


main_menu :- 
        nl, write('Giliran Kamu Sekarang! Selamat Bermain!'), nl,
        nl, write('Kamu Dapat Menjalankan Command Berikut: '),
        nl, write('1. investasi       --> Investasi Pada Satu Unta'),
        nl, write('2. jalankanUnta    --> Jalankan Satu Unta'),
        nl, write('3. pasangTrap      --> Pasang Trap Pada Petak'),
        nl, write('4. cek_info        --> Melihat Detail Tiap Pemain'),
        nl, write('5. displayMap      --> Melihat Board Permainan'),
        nl, write('6. papan_investasi --> Melihat Papan Investasi Untuk Semua Unta').


belum_jalan_menu :-
        nl, write('Kamu Dapat Menjalankan Command Berikut: '),
        nl, write('1. investasi       --> Investasi Pada Satu Unta'),
        nl, write('2. jalankanUnta    --> Jalankan Satu Unta'),
        nl, write('3. pasangTrap      --> Pasang Trap Pada Petak').


validasiJumlahPemain(X) :-
    X > 1,
    X < 5.


inputNamaPemain(0, Jumlah) :- !.
inputNamaPemain(Count, Jumlah) :-
    PrintNomor is Jumlah - Count + 1,
    write('Masukkan nama pemain '), write(PrintNomor), write(': '), read(Pemain),
    (
        \+ pemain(Pemain) -> 
            asserta(pemain(Pemain)),
            listPemain(OldListPemain),
            append_tail(OldListPemain, Pemain, Result),
            retract(listPemain(OldListPemain)),
            asserta(listPemain(Result)),
            Count1 is Count - 1,
            inputNamaPemain(Count1, Jumlah)
        ;
        nl, write('₊✩‧₊˚౨ৎ˚₊✩‧₊'),
        nl, write('Nama pemain sudah ada!'),
        nl, write('₊✩‧₊˚౨ৎ˚₊✩‧₊'), nl, nl,
        inputNamaPemain(Count, Jumlah)
    ).


/* Algoritma Randomize Urutan Pemain:
1. Ambil list pemain
2. Rotate list pemain sejumlah hasil angka random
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