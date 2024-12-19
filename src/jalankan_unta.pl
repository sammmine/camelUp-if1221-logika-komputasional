% Fakta-fakta awal
warna_unta([merah, biru, hijau, kuning, putih]).
petak_awal(1).
poin_awal(30).

% Predikat untuk menjalankan dadu warna dan angka
:- dynamic(dadu_warna_keluar/1).
dadu_warna_keluar([]).

% Fungsi untuk memilih elemen acak dari daftar
pilih_acak(List, Elemen) :-
    length(List, Panjang),
    Panjang > 0,
    random(0, Panjang, Indeks),
    nth0(Indeks, List, Elemen). % Indeks dimulai dari 0

% Check if an element is in a list
isInList(_, []) :- fail.
isInList(X, [H|T]) :- X == H; isInList(X, T).

% Immplementasi hapus list
hapus_elemen([], _, []).
hapus_elemen([H|T], RemoveList, Result) :-
    isInList(H, RemoveList),
    hapus_elemen(T, RemoveList, Result).
hapus_elemen([H|T], RemoveList, [H|Result]) :-
    \+ isInList(H, RemoveList),
    hapus_elemen(T, RemoveList, Result).

% Fungsi untuk mengacak dadu warna
acak_dadu_warna(Warna) :-
    warna_unta(WarnaTersedia),
    dadu_warna_keluar(WarnaKeluar),
    hapus_elemen(WarnaTersedia, WarnaKeluar, SisaWarna),
    (   SisaWarna = [] -> % Jika semua warna sudah keluar, reset daftar
        retractall(dadu_warna_keluar(_)),
        assertz(dadu_warna_keluar([])),
        acak_dadu_warna(Warna)
    ;   pilih_acak(SisaWarna, Warna),
        retract(dadu_warna_keluar(WarnaKeluar)),
        assertz(dadu_warna_keluar([Warna|WarnaKeluar]))
    ).

% Fungsi untuk mengacak dadu angka
acak_dadu_angka(Angka) :-
    random(1, 7, Angka).

% Predikat untuk menggerakkan unta
:- dynamic(posisi_unta/2).


% Inisialisasi posisi unta di garis awal dan ketinggian unta di posisi awal
inisialisasi_jalankan_unta :-
    warna_unta(WarnaUnta),
    inisialisasi_unta(WarnaUnta).

inisialisasi_unta([]).
inisialisasi_unta([Warna|T]) :-
    assertz(posisi_unta(Warna, 1)), % Semua unta mulai di posisi 1
    assertz(ketinggian_unta(Warna, 0)), % Semua unta mulai dengan ketinggian 0
    inisialisasi_unta(T).

% Fungsi untuk memindahkan unta hanya jika warna yang sama keluar
pindah_unta(Warna, Langkah) :- 
    posisi_unta(Warna, PosisiLama),
    (   Warna = putih -> 
        PosisiBaru is PosisiLama - Langkah  % Unta putih bergerak mundur
    ;   
        PosisiBaru is PosisiLama + Langkah   % Unta lain bergerak maju
    ),
    pindah_unta_helper(Warna,PosisiBaru).

pindah_unta_helper(Warna,PosisiBaru) :-
    retract(posisi_unta(Warna, PosisiLama)),
    asserta(posisi_unta(Warna, PosisiBaru)),
    update_ketinggian(Warna, PosisiBaru).

% Menggerakkan tumpukan unta
atur_tumpukan(Warna, Langkah) :- 
    posisi_unta(Warna, PosisiAwal),
    (   Warna = putih ->
        (
            PosisiAwal = 2 -> PosisiBaru1 is 2;
            PosisiAwal = 1 -> PosisiBaru1 is (PosisiAwal + 16 - Langkah);
            (PosisiAwal - Langkah) =< 1 -> PosisiBaru1 is 2;
            PosisiBaru1 is PosisiAwal - Langkah
        )
    ;   
        PosisiBaru1 is PosisiAwal + Langkah
    ),
    (
        trap(PosisiBaru1, Jenis, Pemilik) ->
            (
                Jenis == maju ->
                    PosisiBaru is PosisiBaru1 + 1;
                Jenis == mundur ->
                    PosisiBaru is PosisiBaru1 - 1
            ), update_poin_dari_jalankan_unta(Pemilik), retract(trap(PosisiBaru1, Jenis, Pemilik)),
            write('Unta '), write(Warna), write(' menginjak Trap milik '), write(Pemilik), write(' sehingga bergerak '),
            write(Jenis), write(' 1 langkah!'), nl,
            write(Pemilik), write(' mendapatkan tambahan 10 poin!'), nl;
        PosisiBaru is PosisiBaru1
    ),

    % Unta yang berada di atas unta yang bergerak
    findall(Unta, (posisi_unta(Unta, PosisiAwal), Unta \= Warna, 
    ketinggian_unta(Warna, K1), ketinggian_unta(Unta, K2),
    K1 < K2), UntaDiAtas),
    % Pindahkan unta yang bergerak
    pindah_unta_helper(Warna, PosisiBaru),
    % Pindahkan unta yang berada di atasnya
    pindahkan_tumpukan(UntaDiAtas, PosisiBaru),
    % Update ketinggian unta yang baru bergerak
    retract(ketinggian_unta(Warna, _)),
    findall(Unta, posisi_unta(Unta, PosisiBaru), UntaDiPosisiBaru), % Temukan semua unta di posisi yang baru
    length(UntaDiPosisiBaru, NewKetinggian), % Hitung jumlah unta di posisi yang baru
    assertz(ketinggian_unta(Warna, NewKetinggian)).

    

% Memindahkan tumpukan unta ke posisi baru
pindahkan_tumpukan([], _) :- !.
pindahkan_tumpukan([Unta|UntaLain], PosisiBaru) :-
    pindah_unta_helper(Unta, PosisiBaru),
    pindahkan_tumpukan(UntaLain, PosisiBaru).

% Fungsi untuk memperbarui ketinggian unta
update_ketinggian(Warna, PosisiBaru) :-
    % Menemukan unta yang berada di posisi yang lebih tinggi
    findall(Unta, (posisi_unta(Unta, PosisiBaru)), UntaDiAtas),
    length(UntaDiAtas, Ketinggian),
    NewKetinggian is Ketinggian - 1, % Jika ada unta di atasnya, ketinggiannya bertambah
    retract(ketinggian_unta(Warna, _)),
    assertz(ketinggian_unta(Warna, NewKetinggian)).

% Menampilkan posisi akhir dan ketinggian unta (buat debugging)
cekPosisiKetinggian :-
    write('Posisi dan ketinggian unta akhir:'), nl,
    warna_unta(WarnaUnta),
    forall(member(Warna, WarnaUnta),
           (   posisi_unta(Warna, Posisi),
               ketinggian_unta(Warna, NewKetinggian),
               format('Unta ~w: Posisi = ~w, Ketinggian = ~w~n', [Warna, Posisi, NewKetinggian]))).

update_poin_dari_jalankan_unta(Pemain) :-
    poinPemain(Pemain, PoinAwal),
    PoinAkhir is PoinAwal + 10,
    retract(poinPemain(Pemain, PoinAwal)),
    asserta(poinPemain(Pemain,PoinAkhir)).

% Jalankan unta dan tambahkan poin
jalankanUnta :-
    (
    game_in_progress ->
    (
        giliran(Pemain) ->
            (write('Dadu dikocok...'), nl,
            acak_dadu_warna(Warna),
            acak_dadu_angka(Langkah),
            write('Dadu Angka: '), write(Langkah), nl,
            write('Dadu Warna: '), write(Warna), nl,
            write('Unta '), write(Warna),
            write(' bergerak sebanyak '), write(Langkah), write(' langkah...'),
            atur_tumpukan(Warna, Langkah),
            update_poin_dari_jalankan_unta(Pemain),
            retract(giliran(Pemain))),
            
            posisi_unta(Warna, Hasil),
            (
                Hasil > 16 ->
                    asserta(isEndgame), endGame.
            )
        ;
        write('Gantian dulu yaa mainnyaa :D'), nl
    );
    write('Sabar yaww, permainan belum dimulaii'), nl
    ).
    