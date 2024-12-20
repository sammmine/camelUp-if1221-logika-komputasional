% Validasi pemasangan trap
validasiTrap(Petak, Pemain, sukses) :-
    \+ trap_sebelah(Petak),  % Tidak ada trap di petak tetangga
    \+ posisi_unta(_, Petak), % Tidak ada unta di petak tersebut
    \+ trap(Petak, _, _),  % Tidak ada trap di petak tersebut
    !.
validasiTrap(_, _, gagal).

% Memeriksa apakah ada trap di petak sebelahnya
trap_sebelah(Petak) :-
    TrapSebelah1 is Petak - 1,
    TrapSebelah2 is Petak + 1,
    (trap(TrapSebelah1, _, _) ; trap(TrapSebelah2, _, _)).

% Fungsi setelah pemasangan trap
setelah_pasang_trap(Warna, Pemain, Petak) :-
    trap(Petak, Jenis, Pemain),
    poin_pemain(Pemain, PoinLama),
    PoinBaru is PoinLama + 10,
    retract(poin_pemain(Pemain, PoinLama)),
    assertz(poin_pemain(Pemain, PoinBaru)),

    % Menghapus trap setelah digunakan
    retract(trap(Petak, Jenis, Pemain)),

    % Jika pemain memilih trap maju
    (   Jenis = maju ->
        posisi_unta(Warna, PosisiAwal),
        PosisiBaru is PosisiAwal + 1,
        retract(posisi_unta(Warna, PosisiAwal)),
        assertz(posisi_unta(Warna, PosisiBaru))
    ;   
    % Jika pemain memilih trap mundur
        Jenis = mundur ->
        posisi_unta(Warna, PosisiAwal),
        PosisiBaru is PosisiAwal - 1,
        retract(posisi_unta(Warna, PosisiAwal)),
        assertz(posisi_unta(Warna, PosisiBaru))
    ),
    write('Unta '), write(Warna), write(' terkena trap dan bergerak ke petak '), write(PosisiBaru), write('.\n').

% Predikat untuk memindahkan unta, memeriksa efek trap
pindah_unta(Warna, Langkah) :-
    posisi_unta(Warna, PosisiAwal),
    PosisiBaru is PosisiAwal + Langkah,
    (   trap(PosisiBaru, _, Pemain) ->
        setelah_pasang_trap(Warna, Pemain, PosisiBaru)
    ;   retract(posisi_unta(Warna, PosisiAwal)),
        assertz(posisi_unta(Warna, PosisiBaru)),
        write('Unta '), write(Warna), write(' berpindah ke petak '), write(PosisiBaru), write('.\n')
    ).

input_petak_trap(Petak) :-
write('Masukkan kode petak (3-16): '), read(Petak1),
(
    \+ number(Petak1) ->
        nl, nl, write('Masukan tidak valid!'), nl, nl,
        input_petak_trap(Petak);
    Petak1 =< 16, Petak1 > 2 ->
        Petak is Petak1;
        nl, nl, write('Masukan tidak valid!'), nl, nl,
        input_petak_trap(Petak)
).

input_jenis_trap(Jenis) :-
write('Masukkan jenis Trap (maju/mundur): '), read(Jenis1),
(
    Jenis1 == maju ->
        Jenis = Jenis1;
    Jenis1 == mundur ->
        Jenis = Jenis1;
    nl, nl, write('Masukan tidak valid!'), nl, nl,
    input_jenis_trap(Jenis)
).

pasangTrap :-
(
    game_in_progress ->
    (
        giliran(Pemain) ->
        (
            \+ trap(_,_,Pemain) ->
            input_petak_trap(Petak), Petak1 is Petak - 1, Petak2 is Petak + 1,
            (   
                posisi_unta(_, Petak) ->
                write('Gagal memasang trap karena terdapat unta pada petak'), nl, fail;
                (\+(trap(Petak, _, _)), \+(trap(Petak1, _, _)), \+(trap(Petak2, _, _))) ->
                    input_jenis_trap(Jenis),
                    assertz(trap(Petak, Jenis, Pemain)),
                    write('Trap berhasil dipasang. Unta yang mendarat pada petak tersebut akan '),
                    write(Jenis),
                    write(' 1 petak.'), nl,
                    write(Pemain), write(' akan mendapatkan 10 poin ketika ada unta yang mendarat di petak tersebut'), nl,
                    write('Sisa trap '), write(Pemain), write(': 0'), nl;
                write('Gagal memasang trap karena terdapat trap lain di dekat petak'), nl, fail
            );
            write('Kamu udah masang trapp, jadi gabisa pasang lagii'), nl
        ), retract(giliran(Pemain));
        nl, write('₊✩‧₊˚౨ৎ˚₊✩‧₊'), nl, nl,
        write('Silakan Berganti Pemain Terlebih Dahulu Dengan Melakukan Command next_turn.'), nl,
        nl, write('₊✩‧₊˚౨ৎ˚₊✩‧₊'), nl
    );
    nl, write('₊✩‧₊˚౨ৎ˚₊✩‧₊'), nl, nl,
    write('Permainan Belum Dimulai...'), nl,
    write('Silakan Lakukan Command startGame Terlebih Dahulu!'), nl,
    nl, write('₊✩‧₊˚౨ৎ˚₊✩‧₊'), nl
).