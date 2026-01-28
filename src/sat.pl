:- module(sat, [
  sat/1,
  unsat/1
]).

unsat(CNF) :- \+ sat(CNF).

sat(CNF) :-
  dpll(CNF, []).

dpll(CNF, A) :-
  simplify(CNF, A, SCNF),
  ( SCNF == [] -> true
  ; member([], SCNF) -> fail
  ; unit_propagate(SCNF, A, CNF2, A2) -> dpll(CNF2, A2)
  ; choose_literal(SCNF, L),
    ( dpll(SCNF, [L|A])
    ; negate_lit(L, NL), dpll(SCNF, [NL|A])
    )
  ).

choose_literal([[L|_]|_], L).

negate_lit(neg(X), X) :- !.
negate_lit(X, neg(X)).

simplify(CNF, A, SCNF) :-
  maplist(simpl_clause(A), CNF, CNF1),
  exclude(==(true_clause), CNF1, CNF2),
  maplist(norm_clause, CNF2, SCNF).

simpl_clause(A, Clause, true_clause) :-
  member(L, Clause),
  member(L, A), !.
simpl_clause(A, Clause, NewClause) :-
  exclude(is_false_lit(A), Clause, NewClause).

is_false_lit(A, L) :-
  negate_lit(L, NL),
  member(NL, A).

norm_clause(true_clause, true_clause) :- !.
norm_clause(C, C).

unit_propagate(CNF, A, CNF2, A2) :-
  member([U], CNF),
  \+ member(U, A),
  negate_lit(U, NU),
  \+ member(NU, A), !,
  A2 = [U|A],
  simplify(CNF, A2, CNF2).

