next_turn :-
    % Init pemain sekarang 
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
    nl, nl, write('Your choice, '), write(PemainSekarang), write('... Pick carefully = '), read(InputChoice), nl,
    (
        InputChoice = 1 -> write('investasi');
        InputChoice = 2 -> write('jalankanUnta');
        InputChoice = 3 -> write('pasangTrap');

        nl, write('Invalid input!'), next_turn
    ),
    
    % Init pemain selanjutnya dan rotate urutan pemain
    rotate(UrutanPemain, 1, UrutanPemainBaru),
    [PemainBerikutnya|_] = UrutanPemainBaru,
    retract(urutanPemain(UrutanPemain)),
    asserta(urutanPemain(UrutanPemainBaru)),
    retract(giliran(PemainSekarang)),
    asserta(giliran(PemainBerikutnya)).