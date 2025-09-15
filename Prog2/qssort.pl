read_input(File, N, Lista) :-
    open(File, read, Stream),
    read_line(Stream, N),
    read_line(Stream, Lista).

read_line(Stream, L) :-
    read_line_to_codes(Stream, Line),
    atom_codes(Atom, Line),
    atomic_list_concat(Atoms, ' ', Atom),
    maplist(atom_number, Atoms, L).

/* check if a list is sorted */
isSorted([]).
isSorted([_]).
isSorted([A1,A2|T]):-
    A1=<A2,
    isSorted([A2|T]).

isEmpty(List):-
    List = [].

isEven(Len,X):-
        X is Len mod 2.


final(state(Queue,Stack)):-
    isEmpty(Stack),
    isSorted(Queue).

nextS(Qold,[H|_],Qnew):-
    append([Qold,[H]],Qnew).

help(Move,Move).

aux(state([H1|T1],[H2|T2]),Move):-
    (H1 =:= H2 -> help(Move,'Q')).

move(state([H|T],Sold),'Q',I,NewI,state(T,[H|Sold])):-
    NewI is I+1.


move(state(Qold,[H|T]),'S',I,I,state(Qnew,T)):-
    nextS(Qold,[H|T],Qnew).

solve(State,_,_,[]):-
    final(State).


solve(State,Len,I,[Move|Answer]):-
    isEven(Len,0),
    X is Len div 2 ,
    ((I=:= X) ->help(Move,'S'),move(State,Move,I,I,State1),
    solve(State1,Len,I,Answer)
    ;
    (aux(State,Move) ->
    move(State,Move,I,NewI,State1),
    solve(State1,Len,NewI,Answer)
    ;
    move(State,Move,I,NewI,State1),
    solve(State1,Len,NewI,Answer)
    )
    ).

solve(Lista,Answer):-
    length(Answer,Len),
    solve(state(Lista,[]),Len,0,Answer).

check_empty([],['e','m','p','t','y']).

not_empty(Answer1,Answer1).



qssort(File,Answer):-
    read_input(File,N,Lista),
    solve(Lista,Answer1), !,
    (length(Answer1,0)->check_empty(Answer1,Answer2)
    ;
    not_empty(Answer1,Answer2))
    ,atomics_to_string(Answer2,Answer).
