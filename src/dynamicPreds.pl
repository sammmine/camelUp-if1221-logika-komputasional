% Dynamic Predicates

% startGame
:- dynamic(game_in_progress/0).
:- dynamic(jumlahPemain/1).
:- dynamic(pemain/1).
:- dynamic(listPemain/1).
:- dynamic(urutanPemain/1).
:- dynamic(sudahKeluar/1).
:- dynamic(kartuPemain/2).
:- dynamic(poinPemain/2).
:- dynamic(papanInvestasi/2).
:- dynamic(trap/3).          % trap(Petak, Jenis, Pemain)
:- dynamic(posisi_unta/2).   % posisi_unta(Warna, Posisi)
:- dynamic(ketinggian_unta/2). % ketinggian_unta(Warna, Ketinggian)
:- dynamic(pilihanKartuPemain/2).
% next_turn
:- dynamic(giliran/1).
% investasi
:- dynamic(invest_unta/2).
:- dynamic(unta/1).
:- dynamic(isEndgame/0).
