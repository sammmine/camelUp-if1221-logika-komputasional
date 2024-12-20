% invest_unta(Warna, [Nama Pemain])

investasi :-
    (
        game_in_progress -> 
            (
                giliran(Pemain) ->
                    write('Pilih Warna Unta Untuk Diinvestasi = '),
                    read(WarnaUnta), nl,
                    ( % Error handling kalau masukan salah
                        isInList(WarnaUnta, [merah, kuning, hijau, biru]) ->
                            giliran(CurrentPemain),
                            kartuPemain(CurrentPemain, ListKartuPemain),
                            ( % Cek apakah pemain udah pernah investasi warna unta tersebut
                                isInList(WarnaUnta, ListKartuPemain) ->
                                    % Masukkan Nama Pemain Ke List Investasi
                                    invest_unta(WarnaUnta, ListPemain),
                                    append_tail(ListPemain, CurrentPemain, NewListPemain),
                                    retract(invest_unta(WarnaUnta, ListPemain)),
                                    asserta(invest_unta(WarnaUnta, NewListPemain)),
                                    format('Investasi berhasil! ~w telah berinvestasi pada unta ~w',[Pemain, WarnaUnta]),nl,
                                    format('~w masuk ke daftar investasi unta ~w',[Pemain, WarnaUnta]),nl,
                                    write_out_Papan(WarnaUnta, NewListPemain, 1),

                                    % Kurangi Kartu Pemain
                                    remove_element(ListKartuPemain, WarnaUnta, NewListKartuPemain),
                                    retract(kartuPemain(CurrentPemain, ListKartuPemain)),
                                    asserta(kartuPemain(CurrentPemain, NewListKartuPemain)),

                                    retract(giliran(CurrentPemain))
                                ;
                                nl, write('₊✩‧₊˚౨ৎ˚₊✩‧₊'), nl, nl,
                                write('Sepertinya kamu sudah menginvestasikan unta warna '), write(WarnaUnta), write('!'), nl,
                                write('Silakan pilih warna unta lainnya!'), nl,
                                nl, write('₊✩‧₊˚౨ৎ˚₊✩‧₊'), nl, nl,
                                investasi
                            )
                        ;
                        nl, write('₊✩‧₊˚౨ৎ˚₊✩‧₊'), nl, nl,
                        write('Warna unta yang kamu masukkan salah!'), nl,
                        write('Silakan masukkan warna unta yang benar!'), nl,
                        nl, write('₊✩‧₊˚౨ৎ˚₊✩‧₊'), nl, nl,
                        investasi
                    )
                ;
                nl, write('₊✩‧₊˚౨ৎ˚₊✩‧₊'), nl, nl,
                write('Silakan Berganti Pemain Terlebih Dahulu Dengan Melakukan Command next_turn.'), nl,
                nl, write('₊✩‧₊˚౨ৎ˚₊✩‧₊'), nl
            )
        ;
        nl, write('₊✩‧₊˚౨ৎ˚₊✩‧₊'), nl, nl,
        write('Permainan Belum Dimulai...'), nl,
        write('Silakan Lakukan Command startGame Terlebih Dahulu!'), nl,
        nl, write('₊✩‧₊˚౨ৎ˚₊✩‧₊'), nl
    ).

papan_investasi :- 
    (
        game_in_progress ->
            invest_unta(merah, ListMerah),
            invest_unta(kuning, ListKuning),
            invest_unta(hijau, ListHijau),
            invest_unta(biru, ListBiru),

            write('+---------------------+'),nl,
            write('|      ONTA-ONTA      |'),nl,
            write('|    INVEST BOARD     |'),nl,
            write('+---------------------+'),nl,

            write('+---------------------+'),nl,
            write('|     UNTA MERAH      |'),nl,
            write('+---------------------+'),nl,
            write_out_PapanMember(ListMerah,1),

            write('+---------------------+'),nl,
            write('|     UNTA HIJAU      |'),nl,
            write('+---------------------+'),nl,
            write_out_PapanMember(ListHijau,1),

            write('+---------------------+'),nl,
            write('|     UNTA KUNING     |'),nl,
            write('+---------------------+'),nl,
            write_out_PapanMember(ListKuning,1),

            write('+---------------------+'),nl,
            write('|      UNTA BIRU      |'),nl,
            write('+---------------------+'),nl,
            write_out_PapanMember(ListBiru,1)
        ;
        nl, write('₊✩‧₊˚౨ৎ˚₊✩‧₊'), nl, nl,
        write('Permainan Belum Dimulai...'), nl,
        write('Silakan Lakukan Command startGame Terlebih Dahulu!'), nl,
        nl, write('₊✩‧₊˚౨ৎ˚₊✩‧₊'), nl
    ).

write_out_Papan(Unta ,List, Idx) :- format('Papan investasi unta ~w saat ini: ',[Unta]),nl,
                                    write('+---------------------+'),nl,
                                    write('|   INVESTASI UNTA    |'),nl,
                                    write('+---------------------+'),nl,
                                    write_out_PapanMember(List,Idx), nl.

write_out_PapanMember([], 1) :- write('Belum ada investasi'), !, nl.
write_out_PapanMember([X|Tail], Idx) :- write(Idx), write('. '), write(X), nl, NewIdx is Idx+1,
                                        write_out_PapanMember(Tail, NewIdx).
write_out_PapanMember([], _) :- nl.
