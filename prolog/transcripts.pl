% Replays the slide queries and prints every answer, then traces
q(M, Text) :- term_string(G, Text, [variable_names(V)]),
    format("?- ~w.~n", [Text]),
    findall(V, M:G, Sols),
    ( Sols == [] -> writeln('   false.')
    ; forall(member(S, Sols), (S == [] -> writeln('   true.') ; format("   ~w~n",[S]))) ).
main :-
    consult([likes, logic]), prog:consult(programs),
    forall(member(T, ["likes(mary,X)","mortal(socrates)","once(c)",
        "once(g(victoria,george5))","g(victoria,X)","g(X,Y)"]), q(user,T)),
    forall(member(T, ["f(0,Y)","f(7,Y)","g(21,Y)","talkswith(bob,allen)",
        "talkswith(Who,allen)","talkswith(A,B)","factorial(4,X)","once(fib(10,R))",
        "member(X,[a,b,c])","append1([english,russian],[spanish],L)",
        "bsort([5,2,3,1],Ans)"]), q(prog,T)),
    leash(-all), visible(-all), visible(+call), visible(+exit), visible(+fail), visible(+redo),
    forall(member(G, [factorial(4,_), bsort([5,2,3,1],_), talkswith(bob,allen), talkswith(_,allen)]),
        ( format("~n--- trace: ~p~n", [G]), (trace, prog:G -> R = true ; R = false),
          notrace, nodebug, writeln(result(R, G)) )).
