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
:- dynamic(ketinggian_unta/2).

% Inisialisasi posisi unta di garis awal dan ketinggian unta di posisi awal
inisialisasi :-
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
    retract(posisi_unta(Warna, PosisiLama)),
    asserta(posisi_unta(Warna, PosisiBaru)),

    % Mengatur ketinggian berdasarkan posisi unta
    update_ketinggian(Warna, PosisiBaru).

% Memperbarui ketinggian unta yang baru bergerak
atur_tumpukan(Warna, Langkah) :- 
    posisi_unta(Warna, PosisiAwal),
    (   Warna = putih -> 
        PosisiBaru is PosisiAwal - Langkah
    ;   
        PosisiBaru is PosisiAwal + Langkah
    ),

    % Unta yang berada di atas unta yang bergerak
    findall(Unta, (posisi_unta(Unta, PosisiAwal), Unta \= Warna), UntaDiAtas),

    % Pindahkan unta yang bergerak
    retract(posisi_unta(Warna, PosisiAwal)),
    asserta(posisi_unta(Warna, PosisiBaru)),

    % Pindahkan unta yang berada di atasnya
    pindahkan_tumpukan(UntaDiAtas, PosisiBaru),

    % Update ketinggian unta yang baru bergerak
    retract(ketinggian_unta(Warna, _)),
    findall(Unta, posisi_unta(Unta, PosisiBaru), UntaDiPosisiBaru), % Temukan semua unta di posisi yang baru
    length(UntaDiPosisiBaru, NewKetinggian), % Hitung jumlah unta di posisi yang baru
    assertz(ketinggian_unta(Warna, NewKetinggian)),

    % Update ketinggian unta-unta yang berada di atasnya
    update_ketinggian(UntaDiAtas, PosisiBaru).

% Memindahkan tumpukan unta ke posisi baru
pindahkan_tumpukan([], _).
pindahkan_tumpukan([Unta|UntaLain], PosisiBaru) :-
    retract(posisi_unta(Unta, _)),
    asserta(posisi_unta(Unta, PosisiBaru)),
    pindahkan_tumpukan(UntaLain, PosisiBaru).

% Fungsi untuk memperbarui ketinggian unta
update_ketinggian(Warna, PosisiBaru) :-
    % Menemukan unta yang berada di posisi yang lebih tinggi
    findall(Unta, (posisi_unta(Unta, Posisi), Posisi > PosisiBaru), UntaDiAtas),
    length(UntaDiAtas, Ketinggian),
    NewKetinggian is Ketinggian + 1, % Jika ada unta di atasnya, ketinggiannya bertambah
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

% Jalankan unta dan tambahkan poin
jalankanUnta_main :-
    write('Dadu dikocok...'), nl,
    acak_dadu_warna(Warna),
    acak_dadu_angka(Langkah),
    write('Dadu Angka: '), write(Langkah), nl,
    write('Dadu Warna: '), write(Warna), nl,
    pindah_unta(Warna, Langkah),
    write('Unta '), write(Warna),
    write(' bergerak sebanyak '), write(Langkah), write(' langkah...').

% Predikat untuk memulai permainan
jalankanUnta :-
    inisialisasi,
    jalankanUnta_main.
