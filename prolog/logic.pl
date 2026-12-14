% Logic examples written as Prolog
% syllogism
man(socrates).
mortal(X) :- man(X).
% propositional program
e. f. b.
c :- a, b.
a :- e, f.
% royal family
p(edward7, george5).
p(victoria, edward7).
p(alexandra, george5).
p(george6, elizabeth2).
p(george5, george6).
g(X,Y) :- p(X,Z), p(Z,Y).
