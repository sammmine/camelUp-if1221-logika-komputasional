game_in_progress :-
    % Init pemain sekarang bermain game
    urutanPemain(UrutanPemain),
    [PemainSekarang|_] = UrutanPemain,
    asserta(giliran(PemainSekarang)),

    % Play
    nl, nl, write('₊✩‧₊˚౨ৎ˚₊✩‧₊'), nl, nl,
    write('Hey, '), write(PemainSekarang), write('!'), nl,
    write('Giliran Kamu Sekarang! Selamat Bermain!'), nl,
    nl, write('Pilih apa yang ingin kamu lakukan kali ini: '),
    nl, write('1. INVESTASI'),
    nl, write('2. JALANKAN UNTA'),
    nl, write('3. PASANG TRAP'),
    nl, write('4. CEK INFO PEMAIN'),
    nl, write('5. LIHAT MAP'),
    nl, write('6. LIHAT PAPAN INVESTASI'),
    nl, nl, write('Your choice, '), write(PemainSekarang), write('... Pick carefully = '), read(InputChoice), nl,
    (
        % InputChoice = 1 -> investasi;
        % InputChoice = 2 -> jalankanUnta;
        % InputChoice = 3 -> pasangTrap;
        InputChoice = 4 -> cek_info;
        % InputChoice = 5 -> lihatMap;
        % InputChoice = 6 -> lihatPapanInvestasi;

        nl, write('Invalid input!'), nl, game_in_progress
    ),
    
    % Init pemain selanjutnya
    rotate(UrutanPemain, 1, UrutanPemainBaru),
    [PemainBerikutnya|_] = UrutanPemainBaru,
    retract(urutanPemain(UrutanPemain)),
    asserta(urutanPemain(UrutanPemainBaru)),
    retract(giliran(PemainSekarang)),
    asserta(giliran(PemainBerikutnya)),
    nl, write('next pemain = '), write(PemainBerikutnya).