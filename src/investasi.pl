papanInvestasi(merah, []).
papanInvestasi(biru, []).
papanInvestasi(kuning, []).
papanInvestasi(hijau, []).


add_to_Papan(Unta, Pemain) :- retract(papanInvestasi(Unta, List)), 
                              append(List, [Pemain], NewList),
                              write(NewList),nl,
                              assertz(papanInvestasi(Unta, NewList)).

search(Pemain, [], 0).
search(Pemain, [Pemain|List], 1) :- !.
search(Pemain, [_|List], Found) :- search(Pemain, List, Found).  

validation(Unta, Pemain, List, IsValid) :- search(Pemain, List, Found),IsValid is Found, !.

write_out_Papan(Unta ,List, Idx) :- format('Papan investasi unta ~w saat ini: ',[Unta]),nl,
                                    write('+---------------------+'),nl,
                                    write('|   INVESTASI UNTA    |'),nl,
                                    write('+---------------------+'),nl,
                                    write_out_PapanMember(List,Idx), nl.

write_out_PapanMember([], 1) :- write('Belum ada investasi'), !, nl.

write_out_PapanMember([X|Tail], Idx) :- write(Idx), write('. '), write(X), NewIdx is Idx+1,
                                        write_out_PapanMember(Tail, NewIdx).
write_out_PapanMember([], _) :- nl.

remove_Element(_, [], Result).
remove_Element(Element, [Element | Tail], Result) :- remove_Element(Element, Tail, Result).                           
remove_Element(Element, [X | Tail], Result) :- append_tail(Result, X, NewResult),
                                               remove_Element(Element, Tail, NewResult).
                                         

invest_Succeed(CurrPemain, Unta, List) :- add_to_Papan(Unta, CurrPemain),
                                          kartuPemain(Pemain, ListKartu),
                                          remove_Element(Unta, ListKartu, ResultKartu),
                                          retract(pilihanKartuPemain(Pemain, ListPilihan)),
                                          append_tail(ListPilihan, X, NewListPilihan),
                                          assertz(pilihanKartuPemain(Pemain, NewListPilihan)),
                                          retract(kartuPemain(Pemain, ListKartu)),
                                          assertz(kartuPemain(Pemain, ResultKartu)),
                                          papanInvestasi(Unta, NewList),
                                          format('Investasi berhasil! ~w telah berinvestasi pada unta ~w',[CurrPemain, Unta]),nl,
                                          format('~w masuk ke daftar investasi unta ~w',[CurrPemain, Unta]),nl,
                                          write_out_Papan(Unta, NewList, 1).

invest_Failed(CurrPemain, Unta, List) :-  format('Gagal! ~w sudah berinvestasi pada unta ~w sebelumnya.',[CurrPemain, Unta]),nl,
                                          write_out_Papan(Unta ,List, 1).

investasi :- write('Pilih warna unta untuk investasi (merah, kuning, hijau, biru): '),
             read(Unta),nl,
             pemain(CurrPemain),
             papanInvestasi(Unta, List),
             validation(Unta,Pemain, List, IsValid),
             (
                IsValid =:= 1 ->
                invest_Failed(CurrPemain, Unta, List)
                ;
                IsValid =:= 0 ->
                invest_Succeed(CurrPemain, Unta, List)
             ).

papan_investasi :- papanInvestasi(merah, ListM),
                   papanInvestasi(kuning, ListK),
                   papanInvestasi(hijau, ListH),
                   papanInvestasi(biru, ListB),
                   write_out_Papan(merah, ListM, 1),
                   write_out_Papan(kuning, ListK, 1),
                   write_out_Papan(hijau, ListH, 1),
                   write_out_Papan(biru, ListB, 1).


reset_papan :- retractall(papan_investasi(_,_)),
               assertz(papan_investasi(merah,[])),
               assertz(papan_investasi(kuning,[])),
               assertz(papan_investasi(hijau,[])),
               assertz(papan_investasi(biru,[])),
               assertz(papan_investasi(putih,[])).
