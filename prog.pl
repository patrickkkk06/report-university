% Characters
person(wolf).
person(nif).
person(naf).
person(nuf).

% Stamp collections
theme(flora).
theme(sport).
theme(space).
theme(fauna).

% Wolf collects fauna
collection(wolf, fauna).

% All four people have different collections
different(A, B, C, D) :-
permutation([flora, sport, space, fauna], [A, B, C, D]).

% Seating positions
% 1 = 2 = 3 = 4 around the table

left_of(X, Y, Seats) :-
nth1(PX, Seats, X),
nth1(PY, Seats, Y),
PX is (PY mod 4) + 1.

right_of(X, Y, Seats) :-
left_of(Y, X, Seats).

opposite(X, Y, Seats) :-
nth1(PX, Seats, X),
nth1(PY, Seats, Y),
(PX + 2 - 1) mod 4 =:= PY - 1.

solve(Seats, Collections) :-
Seats = [wolf, _, _, _],
left_of(wolf, naf, Seats),
opposite(nuf, naf, Seats),

Collections = [CW, CNif, CNaf, CNuf],
CW = fauna,

permutation([flora, sport, space], [CNif, CNaf, CNuf]),

right_of(nif, SpaceCollector, Seats),
member(SpaceCollector, [nif, naf, nuf]),

member(CNif, [flora, sport, space]),
member(CNaf, [flora, sport, space]),
member(CNuf, [flora, sport, space]),

CNuf \= sport.