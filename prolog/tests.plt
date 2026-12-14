:- use_module(library(plunit)).
:- consult([likes, logic]).
% programs.pl has its own g/2 (doubling), so it is loaded into a module
:- prog:consult(programs).
:- consult(cut).

:- begin_tests(likes_and_logic).
test(likes_mary, all(X == [sue,tom])) :- likes(mary,X).
test(socrates) :- once(mortal(socrates)).
test(propositional) :- once(c).
test(victoria_george5) :- once(g(victoria,george5)).
test(victoria_grandkids, all(X == [george5])) :- g(victoria,X).
test(brotherof, true(X-Y == bill-john)) :- brotherof(john,X) = brotherof(Y,bill).
:- end_tests(likes_and_logic).

:- begin_tests(programs).
test(f0, all(Y == [1])) :- prog:f(0,Y).
test(f7, all(Y == [5])) :- prog:f(7,Y).
test(double) :- forall(between(-200,200,X), (prog:g(X,Y), Y =:= X+X)).
test(talk_no, fail) :- prog:talkswith(bob,allen).
test(talk_who, all(W == [mary])) :- prog:talkswith(W,allen).
test(talk_all, set(A-B == [allen-mary,mary-allen,bob-mary,mary-bob])) :- prog:talkswith(A,B).
test(fact_slide, all(R == [24])) :- prog:factorial(4,R).
test(fib, L == [1,1,2,3,5,8,13,21,34,55,89]) :-
      findall(R, (between(0,10,N), once(prog:fib(N,R))), L).
test(member_all, all(X == [1,2,3])) :- prog:member(X,[1,2,3]).
test(append_slide, all(L == [[english,russian,spanish]])) :-
      prog:append1([english,russian],[spanish],L).
test(bsort_slide, all(S == [[1,2,3,5]])) :- prog:bsort([5,2,3,1],S).
:- end_tests(programs).

:- begin_tests(cut).
test(slide_version_bug) :- f_slide(0,5).
test(fixed_rejects, fail) :- f_cut(0,5).
test(fixed0, all(Y == [1])) :- f_cut(0,Y).
:- end_tests(cut).

% arithmetic, comparisons, type checks, list built-ins
:- begin_tests(builtins).
test(is, X == 9) :- X is 4+5.
test(lists) :- append([1],[2],[1,2]), length([a,b,c],3), reverse([1,2,3],[3,2,1]),
      sort([3,1,3,2],[1,2,3]), [H|Tl] = [x,y], H == x, Tl == [y], [_,_,z] = [a,b,z].
test(closed_world, fail) :- likes(sue,mary).
:- end_tests(builtins).
