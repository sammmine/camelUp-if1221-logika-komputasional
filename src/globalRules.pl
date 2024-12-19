% Global Rules To Use

% Get the length of a list
get_length([], 0). 
get_length([_|T], Length) :-
    get_length(T, SubLength),
    Length is SubLength + 1.

% Append an element to the tail of a list
append_tail([], X, [X]).
append_tail([H|T], X, [H|Result]) :- append_tail(T, X, Result).

% Rotate a list (left)
rotate(List, N, Result) :-
    N > 0,
    normalize_rotation(List, N, N1),
    rotate_left(List, N1, Result).

rotate(List, N, Result) :-
    N < 0,
    get_length(List, Length),
    N1 is Length + (N mod Length),
    rotate(List, N1, Result).

normalize_rotation(List, N, N1) :-
    get_length(List, Length),
    N1 is N mod Length.

rotate_left([Head|Tail], N, Result) :-
    N > 0,
    append_tail(Tail, Head, Rotated),
    N1 is N - 1,
    rotate_left(Rotated, N1, Result).

rotate_left(List, 0, List).

% Check if an element is in a list
isInList(_, []) :- fail.
isInList(X, [H|T]) :- X == H; isInList(X, T).

% Remove an element from a list
remove_element([], _, []).

remove_element([X|Tail], X, Result) :-
    remove_element(Tail, X, Result).

remove_element([Head|Tail], X, [Head|Result]) :-
    Head \= X,
    remove_element(Tail, X, Result).