
/*
* A predicate that reads the input from File and returns it in
* the last three arguments: N->cities, K->amaksia and InitCars.
* Example:
*
* ?- read_input('c1.txt', N, K, C).
* N = 10,
* K = 3,
* C = [1, 3, 1, 3, 1, 3, 3, 2, 2|...].
*/
read_input(File, N, K, Lista) :-
    open(File, read, Stream),
    read_line(Stream, [N, K]),
    read_line(Stream, Lista).

read_line(Stream, L) :-
    read_line_to_codes(Stream, Line),
    atom_codes(Atom, Line),
    atomic_list_concat(Atoms,' ', Atom),
    maplist(atom_number, Atoms, L).

cities(_,_,N,N,Acc,Cities):-
  !,reverse(Acc,Cities).

cities([H],Freq,Counter,N,Acc,Cities):-
  (H =:= Counter -> NewCounter is Counter+1, cities([H],1,NewCounter,N,[Freq|Acc],Cities)
  ;
  NewCounter is Counter+1, cities([H],1,NewCounter,N,[0|Acc],Cities)
  ).

cities([H1,H2|T],Freq,Counter,N,Acc,Cities):-
  ((\+(H1 =:= Counter)) -> NewCounter is Counter+1, cities([H1,H2|T],1,NewCounter,N,[0|Acc],Cities)
   ; ((H1 =:= H2) -> NewFreq is Freq+1, cities([H2|T],NewFreq,Counter,N,Acc,Cities)
      ; NewCounter is Counter+1, cities([H2|T],1,NewCounter,N,[Freq|Acc],Cities)
     )
  ).

fstatezero([],_,X,Y,X,Y).

fstatezero([H|T],N,MaxC,SumC,Max,Sum):-
((H =:= 0) -> fstatezero(T,N,MaxC,SumC,Max,Sum)
; NewSumC is SumC + N - H,
  NewMaxC is max(MaxC,N-H),
  fstatezero(T,N,NewMaxC,NewSumC,Max,Sum)
).

initialize(Max,Sum,MinSum,MinCity):-
  ( (Max=<Sum-Max+1)-> MinSum = Sum, MinCity = 0
  ; MinSum = 0, MinCity = 0
  ).

initializeindex([H|_], Maxindex):-
  (H =:= 0 -> Maxindex = 1
  ;
  Maxindex = 0
  ).


dropthehead([_|T], T).

aux([],_,_,_,_,_,_,_,_,_,MinSum,MinCity,MinSum,MinCity).

aux([HCities|TCities], [HCars|TCars], [HConstCars|T], Max, Sum, Maxindex, N, K, Length, Fstate, MinSum, MinCity, X, Y):-
  NewSum is Sum + K - N*HCities,
  ( (HCities =:= 0) -> NewMax is Max + 1,
    ( ( (NewMax=<NewSum-NewMax+1),((NewSum<MinSum);((NewSum=:=MinSum),(Fstate<MinCity)))) -> NewFstate is Fstate+1,aux(TCities,[HCars|TCars],[HConstCars|T],NewMax,NewSum,Maxindex,N,K,Length,NewFstate,NewSum,Fstate,X,Y)
    ; NewFstate is Fstate+1,aux(TCities, [HCars|TCars], [HConstCars|T], NewMax, NewSum, Maxindex, N, K, Length, NewFstate, MinSum, MinCity, X, Y)  )

  ; ((Maxindex =:= Length-1)-> NewMaxindex = 0, ((HConstCars =< Fstate) -> NewMax is Fstate-HConstCars; NewMax is N-HConstCars+Fstate),
   (((NewMax=<NewSum-NewMax+1),((NewSum<MinSum);((NewSum=:=MinSum),(Fstate<MinCity)))) -> NewFstate is Fstate+1,aux(TCities,[HConstCars|T],[HConstCars|T],NewMax,NewSum,NewMaxindex,N,K,Length,NewFstate,NewSum,Fstate,X,Y)
  ;  NewFstate is Fstate+1,aux(TCities, [HConstCars|T], [HConstCars|T], NewMax, NewSum, NewMaxindex, N, K, Length, NewFstate, MinSum, MinCity, X, Y))

  ; NewMaxindex is Maxindex+1, dropthehead([HCars|TCars], [H2Cars|_]), ((H2Cars =< Fstate) -> NewMax is Fstate-H2Cars; NewMax is N-H2Cars+Fstate),
   (((NewMax=<NewSum-NewMax+1),((NewSum<MinSum);((NewSum=:=MinSum),(Fstate<MinCity)))) -> NewFstate is Fstate+1,aux(TCities,TCars,[HConstCars|T],NewMax,NewSum,NewMaxindex,N,K,Length,NewFstate,NewSum,Fstate,X,Y)
  ;  NewFstate is Fstate+1, aux(TCities, TCars, [HConstCars|T], NewMax, NewSum, NewMaxindex, N, K, Length, NewFstate, MinSum, MinCity, X, Y))
   )
).



round(File,M,C):-
    read_input(File,N,K,Init),
    sort(Init,Cars),
    length(Cars,Length),
    msort(Init,InitCars),
    cities(InitCars,1,0,N,[],Cities1),
    fstatezero(Init,N,0,0,Max,Sum),
    initialize(Max,Sum,MinSum,MinCity),
    initializeindex(Cars,Maxindex),
    dropthehead(Cities1,Cities),
    (Maxindex =:=1 ->dropthehead(Cars,Cars1),aux(Cities,Cars1,Cars,Max,Sum,Maxindex,N,K,Length,1,MinSum,MinCity,M,C)
    ; aux(Cities,Cars,Cars,Max,Sum,Maxindex,N,K,Length,1,MinSum,MinCity,M,C)
    ).
