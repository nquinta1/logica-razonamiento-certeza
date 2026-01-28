:- module(kb, [
  clear_kb/0,
  assert_fact/1, assert_rule/2,
  fact/1, rule/2
]).

:- dynamic fact/1.
:- dynamic rule/2.

clear_kb :-
  retractall(fact(_)),
  retractall(rule(_,_)).

assert_fact(F) :-
  ( fact(F) -> true ; assertz(fact(F)) ).

assert_rule(Head, BodyList) :-
  ( rule(Head, BodyList) -> true ; assertz(rule(Head, BodyList)) ).

