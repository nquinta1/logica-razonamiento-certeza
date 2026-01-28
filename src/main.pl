:- module(main, [main/0]).

:- use_module(kb).
:- use_module(reasoner).
:- use_module(logistics).
:- use_module(sat).
:- use_module(examples).

main :-
  examples:load_demo,
  banner,
  repl.

banner :-
  writeln("=== Lógica: Razonamiento con Certeza (Prolog) ==="),
  writeln("Comandos:"),
  writeln("  infer <formula>.        % ej: infer alarm."),
  writeln("  explain <formula>.      % ej: explain alarm."),
  writeln("  hidden <formula>.       % ej: hidden alarm."),
  writeln("  contradictions.         % lista contradicciones"),
  writeln("  conflicts.              % lista conflictos logísticos"),
  writeln("  resolve.                % propone acciones"),
  writeln("  sat_demo.               % prueba SAT/UNSAT"),
  writeln("  quit.").

repl :-
  write("> "),
  read(Term),
  ( Term == quit -> writeln("bye 👋")
  ; handle(Term),
    repl
  ).

handle(infer(G)) :-
  ( reasoner:entails(G) -> writeln(true) ; writeln(false) ).

handle(explain(G)) :-
  ( reasoner:explain(G, Proof) -> portray_clause(Proof) ; writeln("No se puede derivar.") ).

handle(hidden(G)) :-
  ( reasoner:hidden_state(G) -> writeln("inferido (oculto)") ; writeln("no oculto / no derivable") ).

handle(contradictions) :-
  findall(P, reasoner:contradicts(P), Ps0),
  sort(Ps0, Ps),
  ( Ps == [] -> writeln("Sin contradicciones.")
  ; writeln("Contradicciones detectadas:"), forall(member(X, Ps), writeln(X))
  ).

handle(conflicts) :-
  findall(C, logistics:conflict(C), Cs0),
  sort(Cs0, Cs),
  ( Cs == [] -> writeln("Sin conflictos.")
  ; writeln("Conflictos:"), forall(member(C, Cs), writeln(C))
  ).

handle(resolve) :-
  findall(C, logistics:conflict(C), Cs0),
  sort(Cs0, Cs),
  ( Cs == [] -> writeln("Nada que resolver.")
  ; forall(member(C, Cs),
      ( logistics:resolve(C, Action),
        write(C), write(" -> "), writeln(Action)
      ))
  ).

handle(sat_demo) :-
  CNF1 = [[p, q], [neg(p), r], [neg(r)]],
  ( sat:sat(CNF1) -> writeln("CNF1 SAT ✅") ; writeln("CNF1 UNSAT ❌") ),
  CNF2 = [[p], [neg(p)]],
  ( sat:unsat(CNF2) -> writeln("CNF2 UNSAT ✅") ; writeln("CNF2 SAT ❌") ).

handle(X) :-
  writeln("No entendí. Intenta otro comando."),
  writeln(X).

