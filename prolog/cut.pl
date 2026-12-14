% The slide's "f(X,5) :-." is a syntax error, and dropping the test is
% not equivalent: f_slide(0,5) would succeed (head f(0,1) does not match).
f_slide(0,1) :- !.
f_slide(_,5).
% FIX: bind the result after the cut
f_cut(X,Y) :- X =:= 0, !, Y = 1.
f_cut(_,5).
