/*
 * A predicate that reads the input from File and returns it in
 * the last three arguments: N->days, K->nosokomeia and C.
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
    atomic_list_concat(Atoms, ' ', Atom),
    maplist(atom_number, Atoms, L).



/*
 *prefix sum list calculator 
 */    
pref(Xs,Ys):-
    pref(Xs,[],0,Y),
    reverse(Y,Ys).   

pref([],Y,_,Y).

pref([H|T],Rs,A,Y):-
    A1 is A+H,    
    pref(T,[A1|Rs],A1,Y).

/*
 *kanoume epi -1 kathe stoixeio tis input listas kai afairesi tou hospitals apo kathe stoixeio tis input listas
 */
minus(Xs,K,Ys):-
    minus(Xs,[],K,Y),
    reverse(Y,Ys).

minus([],Y,_,Y).

minus([H|T],Rs,K,Y):-
    NewH is -H-K,
    minus(T,[NewH|Rs],K,Y).


/*
 *Lmin constructor
 *
*/
lmin(Presumlist,Lmin):-
    lmin(Presumlist,[],0,0,L),
    reverse(L,Lmin).

lmin([],L,_,_,L).

lmin([H|T],Rs,I,Min,L):-
    (I =:= 0 -> NewI is 1 , lmin(T,[H|Rs],NewI,H,L)
    ; I > 0, NewMin is min(H,Min),
      lmin(T,[NewMin|Rs],I,NewMin,L)
    ).

/*
 *Rmax constructor
 *
*/

rmax(Presumlist,Rmax):-
	reverse(Presumlist,Helplist),
	rmax(Helplist,[],0,0,Rmax).

rmax([],Rmax,_,_,Rmax).

rmax([H|T],Rs,I,Max,Rmax):-
	(I =:= 0 -> NewI is 1 , rmax(T,[H|Rs],NewI,H,Rmax)
    	; I > 0, NewMax is max(H,Max),
      	rmax(T,[NewMax|Rs],I,NewMax,Rmax)
    	).	

/*
 *kolpaki
 *
 */

help(Presumlist,Length):-
	help(Presumlist,0,0,Length).

help([],_,Length,Length).
	
help([H|T],I,Len,Length):-
	(H>=0 -> NewLen is I+1, help(T,I+1,NewLen,Length)
	; H<0, help(T,I+1,Len,Length)
	).


/*
 *teliko perasma
 */
final(Lmin,Rmax,Length,N,Answer):-
	final(Lmin,Rmax,Length,N,0,0,0,Answer).

final([],_,Answer,_,_,_,_,Answer).

final(_,[],Answer,_,_,_,_,Answer).




final([H1|T1],[H2|T2],Length,N,I,J,Flag,Answer):-
	(J>=N -> final([H1|T1],[H2|T2],Length,N,I,J,1,Answer)
        ; I>=N -> final([H1|T1],[H2|T2],Length,N,I,J,1,Answer)
	; (H1<H2 -> NewLength is max(Length,J-I), NewJ is J+1 ,final([H1|T1],T2,NewLength,N,I,NewJ,Flag,Answer)
	   ; NewI is I+1, final(T1,[H2|T2],Length,N,NewI,J,Flag,Answer)
	   )
	).    



longest(File,Answer):-
    read_input(File,N,K,Lista),
    minus(Lista,K,Lista1),
    pref(Lista1,Presumlist),
    lmin(Presumlist,Lmin), 
    rmax(Presumlist,Rmax), 
    help(Presumlist,Length),
    final(Lmin,Rmax,Length,N,Answer).
