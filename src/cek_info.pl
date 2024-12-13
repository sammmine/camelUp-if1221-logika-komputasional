cek_info :-
    write('Masukkan nama pemain: '),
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
    
    ; nl, write('Maaf, nama pemain tersebut tidak ditemukan...'), nl,
    write('Silakan input nama pemain kembali.'), nl, nl,
    cek_info
    ).