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
:- dynamic(trapPemain/2).
:- dynamic(papanInvestasi/2).
:- dynamic(trap/3).
:- dynamic(posisi/3).
:- dynamic(pilihanKartuPemain/2).

% next_turn
:- dynamic(giliran/1).

% investasi
:- dynamic(invest_unta/2).