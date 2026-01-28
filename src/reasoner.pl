:- module(reasoner, [
  entails/1,
  entails/2,
  contradicts/1,
  hidden_state/1,
  explain/2
]).

:- use_module(kb).

entails(G) :- entails(G, _).

entails(G, proof(fact, G)) :-
  kb:fact(G), !.

entails(G, proof(rule, G, Proofs)) :-
  kb:rule(G, Body),
  prove_all(Body, Proofs).

prove_all([], []).
prove_all([X|Xs], [PX|PXs]) :-
  entails(X, PX),
  prove_all(Xs, PXs).

contradicts(P) :-
  entails(P),
  entails(neg(P)).

contradicts(neg(P)) :-
  entails(neg(P)),
  entails(P).

hidden_state(P) :-
  entails(P),
  \+ kb:fact(P).

explain(G, Proof) :- entails(G, Proof).

