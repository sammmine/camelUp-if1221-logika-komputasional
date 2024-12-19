/*
:- dynamic(trap/3).
trap(sapik, 3, maju).
trap(wifi, 9, mundur).
posisi(merah, 1, 3).
posisi(kuning, 1, 2).
posisi(hijau, 2, 4).
posisi(biru, 1, 1).
*/
displayMap :-
    (game_in_progress -> 
    printBorder,
    write('|'), printLabel(1), write('|'), printLabel(2), write('|'), printLabel(3), write('|'), printLabel(4), write('|'), printLabel(5), write('|'), nl,
    write('|'), printSFCamel(1), write('|'), printCamel(2), write('|'), printCamel(3), write('|'), printCamel(4), write('|'), printCamel(5), write('|'), nl,
    write('|'), printTrap(1), write('|'), printTrap(2), write('|'), printTrap(3), write('|'), printTrap(4), write('|'), printTrap(5), write('|'), nl,
    printBorder,
    write('|'), printLabel(16), write('|'), write('                         '), write(' '), write('                         '), write(' '), write('                         '), write('|'), printLabel(6), write('|'), nl,
    write('|'), printCamel(16), write('|'), write('                         '), write(' '), write('                         '), write(' '), write('                         '), write('|'), printCamel(6), write('|'), nl,
    write('|'), printTrap(16), write('|'), write('                         '), write(' '), write('                         '), write(' '), write('                         '), write('|'), printTrap(6), write('|'), nl,
    write('+-------------------------+'), write('                         '), write(' '), write('                         '), write(' '), write('                         '), write('+-------------------------+'), nl,
    write('|'), printLabel(15), write('|'), write('                         '), write(' '), write('        CAMEL UP!        '), write(' '), write('                         '), write('|'), printLabel(7), write('|'), nl,
    write('|'), printCamel(15), write('|'), write('                         '), write(' '), write('                         '), write(' '), write('                         '), write('|'), printCamel(7), write('|'), nl,
    write('|'), printTrap(15), write('|'), write('                         '), write(' '), write('                         '), write(' '), write('                         '), write('|'), printTrap(7), write('|'), nl,
    write('+-------------------------+'), write('                         '), write(' '), write('                         '), write(' '), write('                         '), write('+-------------------------+'), nl,
    write('|'), printLabel(14), write('|'), write('                         '), write(' '), write('                         '), write(' '), write('                         '), write('|'), printLabel(8), write('|'), nl,
    write('|'), printCamel(14), write('|'), write('                         '), write(' '), write('                         '), write(' '), write('                         '), write('|'), printCamel(8), write('|'), nl,
    write('|'), printTrap(14), write('|'), write('                         '), write(' '), write('                         '), write(' '), write('                         '), write('|'), printTrap(8), write('|'), nl,
    printBorder,
    write('|'), printLabel(13), write('|'), printLabel(12), write('|'), printLabel(11), write('|'), printLabel(10), write('|'), printLabel(9), write('|'), nl,
    write('|'), printCamel(13), write('|'), printCamel(12), write('|'), printCamel(11), write('|'), printCamel(10), write('|'), printCamel(9), write('|'), nl,
    write('|'), printTrap(13), write('|'), printTrap(12), write('|'), printTrap(11), write('|'), printTrap(10), write('|'), printTrap(9), write('|'), nl,
    printBorder, fail;
    write('Sabar yaww, permainan belum dimulaii')
    ).
    


printLabel(1) :-
    write('           S/F           '), !.
printLabel(2) :-
    write('            A            '), !.
printLabel(3) :-
    write('            B            '), !.
printLabel(4) :-
    write('            C            '), !.
printLabel(5) :-
    write('            D            '), !.
printLabel(6) :-
    write('            E            '), !.
printLabel(7) :-
    write('            F            '), !.
printLabel(8) :-
    write('            G            '), !.
printLabel(9) :-
    write('            H            '), !.
printLabel(10) :-
    write('            I            '), !.
printLabel(11) :-
    write('            J            '), !.
printLabel(12) :-
    write('            K            '), !.
printLabel(13) :-
    write('            L            '), !.
printLabel(14) :-
    write('            M            '), !.
printLabel(15) :-
    write('            N            '), !.
printLabel(16) :-
    write('            O            '), !.
printLabel(_) :- !.

printBorder :-
    write('+-------------------------+-------------------------+-------------------------+-------------------------+-------------------------+'), nl.

printCamel(Position) :-
    getUntaPadaPosisi(Position, ListTuple),
    extract_unta(ListTuple, List),
    length(List, Len),
    (Len = 0 -> write('           [  ]          ');
     Len = 1 -> get_head_tail(List, H1, T1), write('           ['), printWarna(H1), write(']          ');
     Len = 2 -> get_head_tail(List, H1, T1), get_head_tail(T1, H2, T2), write('         ['), printWarna(H1), write(', '),printWarna(H2), write(']        ');
     Len = 3 -> get_head_tail(List, H1, T1), get_head_tail(T1, H2, T2), get_head_tail(T2, H3, T3),  write('       ['), printWarna(H1), write(', '), printWarna(H2), write(', '), printWarna(H3), write(']      ');
     Len = 4 -> get_head_tail(List, H1, T1), get_head_tail(T1, H2, T2), get_head_tail(T2, H3, T3), get_head_tail(T3, H4, T4),  write('     ['), printWarna(H1), write(', '), printWarna(H2), write(', '), printWarna(H3), write(', '), printWarna(H4), write(']    ');
     Len = 5 -> get_head_tail(List, H1, T1), get_head_tail(T1, H2, T2), get_head_tail(T2, H3, T3), get_head_tail(T3, H4, T4),  write('   ['), get_head_tail(T4, H5, T5), printWarna(H1), write(', '), printWarna(H2), write(', '), printWarna(H3), write(', '), printWarna(H4), write(', '), printWarna(H5), write(']  ');
     get_head_tail(List, H1, T1), get_head_tail(T1, H2, T2), get_head_tail(T2, H3, T3), get_head_tail(T3, H4, T4),  write(' ['), get_head_tail(T4, H5, T5), get_head_tail(T5, H6, T6), printWarna(H1), write(', '), printWarna(H2), write(', '), printWarna(H3), write(', '), printWarna(H4), write(', '), printWarna(H5), write(', '), printWarna(H6),write(']')
    ).
printSFCamel(Position) :-
    getUntaPadaPosisi(Position, ListTuple),
    extract_unta(ListTuple, List),
    length(List, Len),
    (Len = 0 -> write('           [  ]          ');
     Len = 1 -> get_head_tail(List, H1, T1), write('           ['), printWarna(H1), write(']          ');
     Len = 2 -> get_head_tail(List, H1, T1), get_head_tail(T1, H2, T2), write('         ['), printWarna(H1), write(' '),printWarna(H2), write(']         ');
     Len = 3 -> get_head_tail(List, H1, T1), get_head_tail(T1, H2, T2), get_head_tail(T2, H3, T3),  write('        ['), printWarna(H1), write(' '), printWarna(H2), write(' '), printWarna(H3), write(']       ');
     Len = 4 -> get_head_tail(List, H1, T1), get_head_tail(T1, H2, T2), get_head_tail(T2, H3, T3), get_head_tail(T3, H4, T4),  write('      ['), printWarna(H1), write(' '), printWarna(H2), write(' '), printWarna(H3), write(' '), printWarna(H4), write(']      ');
     Len = 5 -> get_head_tail(List, H1, T1), get_head_tail(T1, H2, T2), get_head_tail(T2, H3, T3), get_head_tail(T3, H4, T4),  write('     ['), get_head_tail(T4, H5, T5), printWarna(H1), write(' '), printWarna(H2), write(' '), printWarna(H3), write(' '), printWarna(H4), write(' '), printWarna(H5), write(']    ');
     get_head_tail(List, H1, T1), get_head_tail(T1, H2, T2), get_head_tail(T2, H3, T3), get_head_tail(T3, H4, T4),  write('   ['), get_head_tail(T4, H5, T5), get_head_tail(T5, H6, T6), printWarna(H1), write(' '), printWarna(H2), write(' '), printWarna(H3), write(' '), printWarna(H4), write(' '), printWarna(H5), write(' '), printWarna(H6),write(']   ')
    ).
    /*
    write('           [  ]          '),
    write('           [UB]          '),
    write('         [UB, UK]        '),
    write('       [UB, UK, UM]      '),
    write('     [UB, UK, UM, UH]    '),
    write('   [UB, UK, UM, UH, UN]  '),
    write(' [UB, UK, UM, UH, UN, UP]'),
    write('          [UB UK]        '),
    write('        [UB UK UM]       '),
    write('      [UB UK UM UH]      '),
    write('    [UB UK UM UH UN]     '),
    write('   [UB UK UM UH UN UP]   '), */

printTrap(Position) :- 
    (
        trap(Position,Tipe,_) -> 
        (
            Tipe == maju -> write('          (Trap>)        ');
            write('          (Trap<)        ')
        );
        write('           (  )          ')
    ).
/*
    write('           (  )          '),
    write('          (Trap>)        '),
    write('          (Trap<)        '), */

getUntaPadaPosisi(_, []) :- \+ posisi_unta(_, _), !.
getUntaPadaPosisi(Posisi, SortedList) :-
    collect(Posisi, UnsortedList),
    manual_sort(UnsortedList, SortedList).

extract_unta([], []).
extract_unta([(Unta, _) | Rest], [Unta | UntaRest]) :-
    extract_unta(Rest, UntaRest).

collect(Posisi, List) :-
    collect(Posisi, [], List).
collect(Posisi, Acc, List) :-
    posisi_unta(Unta, Posisi),
    ketinggian_unta(Unta, Tinggi),
    \+ member((Unta, Tinggi), Acc),
    !,
    collect(Posisi, [(Unta, Tinggi) | Acc], List).
collect(_, List, List).

manual_sort([], []).
manual_sort([(Unta, Tinggi) | Rest], Sorted) :-
    manual_sort(Rest, SortedRest),
    insert_sorted((Unta, Tinggi), SortedRest, Sorted).
insert_sorted(UntaTinggi, [], [UntaTinggi]).
insert_sorted((Unta, Tinggi), [(U2, T2) | Rest], [(Unta, Tinggi), (U2, T2) | Rest]) :-
    Tinggi =< T2.
insert_sorted((Unta, Tinggi), [(U2, T2) | Rest], [(U2, T2) | SortedRest]) :-
    Tinggi > T2,
    insert_sorted((Unta, Tinggi), Rest, SortedRest).


/*
print_list([]).
print_list([X]) :-
    (
        X == merah -> write('UM');
        X == kuning -> write('UK');
        X == hijau -> write('UH');
        X == biru -> write('UB');
        X == putih -> write('UP');
        X == hitam -> write('UN')
    ).
print_list([X | Rest]) :-
    print_list([X]),
    write(', '),
    print_list(Rest).
*/
printWarna(Warna) :-
    (
        Warna == merah -> write('UM');
        Warna == kuning -> write('UK');
        Warna == hijau -> write('UH');
        Warna == biru -> write('UB');
        Warna == putih -> write('UP');
        Warna == hitam -> write('UN')
    ).

get_head_tail([Head | Tail], Head, Tail).
/*komputasi(0, List) :- !.
komputasi(Posisi, List) :-
    P2 is Posisi - 1
    (posisi(_, Posisi, _) -> posisi(Unta, Posisi, _), komputasi(P2, [Unta | List]);
    komputasi(P2, List)). */

