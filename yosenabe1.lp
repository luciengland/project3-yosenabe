%% Your code here

% identify possible horizontal destinations
possible_target(X,Y,XX,Y) :- number(X,Y,N), area(XX,Y,A), X != XX.

% identify possible vertical destinations
possible_target(X,Y,X,YY) :- number(X,Y,N), area(X,YY,A), Y != YY.

% move each number to one valid destination
1 { target(X,Y,XX,YY) : possible_target(X,Y,XX,YY) } 1 :- number(X,Y,N).

#show target/4.