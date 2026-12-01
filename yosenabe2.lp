% identify possible horizontal destinations
possible_target(X,Y,XX,Y) :- number(X,Y,_), area(XX,Y,_), X != XX.

% identify possible vertical destinations
possible_target(X,Y,X,YY) :- number(X,Y,_), area(X,YY,_), Y != YY.

% move each number to one valid destination
1 { target(X,Y,XX,YY) : possible_target(X,Y,XX,YY) } 1 :- number(X,Y,_).

occupied(A) :- target(_,_,XX,YY), area(XX,YY,A).
:- area(_,_,A), not occupied(A).

#show target/4.
