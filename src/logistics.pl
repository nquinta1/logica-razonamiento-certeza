:- module(logistics, [
  conflict/1,
  resolve/2
]).

:- use_module(reasoner).
:- use_module(kb).

overlap(S1,E1,S2,E2) :- S1 < E2, S2 < E1.

conflict(stock_shortage(Order, Item, Need, Have)) :-
  kb:fact(demand(Order, Item, Need)),
  ( kb:fact(stock(_, Item, Have)) -> true ; Have = 0 ),
  Need > Have.

conflict(time_overlap(Truck, O1, O2)) :-
  kb:fact(assign(Truck, O1)),
  kb:fact(assign(Truck, O2)),
  O1 @< O2,
  kb:fact(window(O1, S1, E1)),
  kb:fact(window(O2, S2, E2)),
  overlap(S1,E1,S2,E2).

conflict(logic_contradiction(P)) :-
  reasoner:contradicts(P).

resolve(stock_shortage(Order, Item, Need, Have), action(backorder(Order, Item, Missing))) :-
  Missing is Need - Have.

resolve(time_overlap(Truck, _O1, O2), action(reassign(O2, NewTruck))) :-
  kb:fact(window(O2, S2, E2)),
  kb:fact(truck_available(NewTruck, S2, E2)),
  NewTruck \= Truck,
  \+ kb:fact(assign(NewTruck, O2)).

resolve(logic_contradiction(P), action(review_inconsistency(P, neg(P)))).

