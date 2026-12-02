% identify possible horizontal destinations
possible_target(X,Y,XX,Y) :- number(X,Y,_), area(XX,Y,_), X != XX.

% identify possible vertical destinations
possible_target(X,Y,X,YY) :- number(X,Y,_), area(X,YY,_), Y != YY.

% move each number to one valid destination
1 { target(X,Y,XX,YY) : possible_target(X,Y,XX,YY) } 1 :- number(X,Y,_).

occupied(A) :- target(_,_,XX,YY), area(XX,YY,A).
:- area(_,_,A), not occupied(A).

% every grid cell occupied by a horizontal or vertical movement path
on_path(X,Y,K,Y) :- target(X,Y,XX,Y), X < XX, K = X..XX.
on_path(X,Y,K,Y) :- target(X,Y,XX,Y), XX < X, K = XX..X.
on_path(X,Y,X,K) :- target(X,Y,X,YY), Y < YY, K = Y..YY.
on_path(X,Y,X,K) :- target(X,Y,X,YY), YY < Y, K = YY..Y.

% no two moved-number paths may share a grid cell
:- on_path(X,Y,K,L), on_path(XX,YY,K,L), X != XX.
:- on_path(X,Y,K,L), on_path(XX,YY,K,L), X == XX, Y != YY.

%question 4 developing the summation
area_sum(A,S) :-
    area(_,_,A),
    S = #sum {
        N,X,Y : number(X,Y,N),
                target(X,Y,XX,YY),
                area(XX,YY,A)
    }.

% enforce the goal number of each area
:- goal(A,G), area_sum(A,S), S != G.

#show target/4.
