cek_info :-
    (
        game_in_progress ->
            nl, write('Masukkan nama pemain: '),
            read(NamaPemain),
            listPemain(CurrentListPemain),
            (isInList(NamaPemain, CurrentListPemain) -> 
                write('Nama pemain: '), write(NamaPemain), nl,
                write('Poin: '), 
                    poinPemain(NamaPemain, X), write(X), nl,
                write('Kartu: '),
                    kartuPemain(NamaPemain, Y), write(Y), nl,
                write('Trap: '),
                    trapPemain(NamaPemain, Z), write(Z), nl
            
            ; nl, write('₊✩‧₊˚౨ৎ˚₊✩‧₊'), nl, write('Maaf, nama pemain tersebut tidak ditemukan...'), 
            nl, write('Silakan input nama pemain kembali.'), nl, write('₊✩‧₊˚౨ৎ˚₊✩‧₊'), nl,
            cek_info
            )

        ;

        nl, write('₊✩‧₊˚౨ৎ˚₊✩‧₊'), nl, nl,
        write('Permainan Belum Dimulai...'), nl,
        write('Silakan Lakukan Command startGame Terlebih Dahulu!'), nl,
        nl, write('₊✩‧₊˚౨ৎ˚₊✩‧₊'), nl
        
    ).