% Fakta-fakta awal
:- dynamic(trapPemain/2).    % trapPemain(Petak, Pemain)
:- dynamic(trap/3).          % trap(Petak, Jenis, Pemain)
:- dynamic(posisi_unta/2).   % posisi_unta(Warna, Posisi)
:- dynamic(poin_pemain/2).   % poin_pemain(Pemain, Poin)
:- dynamic(sisa_trap/2).     % sisa_trap(Pemain, Jumlah)
:- dynamic(giliran/1).       % giliran(Pemain)

% % Inisialisasi pemain dan unta
% inisialisasi_pemain(Pemain) :-
%     assertz(poin_pemain(Pemain, 0)),
%     assertz(sisa_trap(Pemain, 1)).  % Setiap pemain memiliki 1 trap awal

% inisialisasi_unta(Warna) :-
%     assertz(posisi_unta(Warna, [1, 0])).  % Semua unta mulai di posisi 1 dengan ketinggian 0

% % Set giliran pemain
% set_giliran(Pemain) :-
%     retractall(giliran(_)),
%     assertz(giliran(Pemain)).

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
    retract(trapPemain(Petak, Pemain)),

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

% Pasang trap
pasangTrap :-
    giliran(Pemain),
    sisa_trap(Pemain, Sisa),
    Sisa > 0,
    write('Masukkan kode petak: '), read(Petak),
    number(Petak),
    (   Petak =< 16, Petak > 1 ->
        write('Masukkan jenis trap (maju/mundur): '), read(Jenis),
        validasiTrap(Petak, Pemain, HasilValidasi),
        (   HasilValidasi = sukses ->
            retract(sisa_trap(Pemain, Sisa)),
            SisaBaru is Sisa - 1,
            assertz(sisa_trap(Pemain, SisaBaru)),
            assertz(trap(Petak, Jenis, Pemain)),
            assertz(trapPemain(Petak, Pemain)),
            write('Trap berhasil dipasang. Unta yang mendarat pada petak tersebut akan '), write(Jenis), write(' 1 petak.\n'),
            write(Pemain), write(' akan mendapatkan 10 poin ketika ada unta yang mendarat di petak tersebut.\n'),
            write('Sisa trap '), write(Pemain), write(': '), write(SisaBaru), write('.\n')
        ;   write('Trap gagal dipasang.\nPastikan tidak ada 2 trap di petak yang bertetangga.\n'),
            write('Sisa trap '), write(Pemain), write(': '), write(Sisa), write('.\n')
        )
    ;   write('Petak tidak valid. Masukkan petak antara 2 dan 16.\n'),
        write('Sisa trap '), write(Pemain), write(': '), write(Sisa), write('.\n')
    ).
