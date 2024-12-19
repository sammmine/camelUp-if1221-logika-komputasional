next_turn :-
    ( giliran(Pemain) -> 
        nl, write('Hmm... Sepertinya Kamu Belum Jalan, '), write(Pemain), write('...'), nl, 
        belum_jalan_menu
        
        ; 

        % Ganti ke pemain selanjutnya
        urutanPemain(UrutanPemain),

        % Init pemain selanjutnya dan rotate urutan pemain
        rotate(UrutanPemain, 1, UrutanPemainBaru),
        [PemainBerikutnya|_] = UrutanPemainBaru,
        asserta(giliran(PemainBerikutnya)),
        retract(urutanPemain(UrutanPemain)),
        asserta(urutanPemain(UrutanPemainBaru)),

        % Play
        nl, write('₊✩‧₊˚౨ৎ˚₊✩‧₊'), nl, nl,
        write('Hey, '), write(PemainBerikutnya), write('!'), nl,
        main_menu
    ).