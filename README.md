# Lógica: Razonamiento con Certeza (Prolog)

## Misión
Diseñar la “inteligencia” de un sistema que, a partir de hechos y reglas, pueda:
- Inferir estados ocultos
- Detectar contradicciones
- Resolver conflictos logísticos
- Evaluar satisfacibilidad (SAT/UNSAT) en CNF

## Representación (Lógica Proposicional)
- Proposición: `p`, `alarm`, `fire`, `sensor(smoke)`
- Negación explícita: `neg(P)` representa ¬P (evita confusión con `\+` que es negación por falla)
- Hechos: `fact/1`
- Reglas: `rule(Head, BodyList)` (equivalente a Body → Head)

## Inferencia
Se usa encadenamiento hacia atrás:
- Un objetivo se deriva si es un hecho
- O si existe una regla con ese head y todos los literales del body se derivan
Esto implementa Modus Ponens operacionalmente.

## Estados ocultos
`hidden_state(P)` si:
- `entails(P)` y
- `P` no está almacenado como hecho directo

## Contradicciones
Hay contradicción si:
- se deriva `P` y también `neg(P)`

## Conflictos logísticos y resolución
Conflictos detectados:
- Stock insuficiente: `stock_shortage(Order, Item, Need, Have)`
- Traslape de ventanas con un mismo camión: `time_overlap(Truck, O1, O2)`
- Inconsistencia lógica: `logic_contradiction(P)`

Resoluciones propuestas:
- shortage → `backorder`
- overlap → `reassign` a camión alterno disponible
- contradicción → `review_inconsistency(P, neg(P))`

## SAT (CNF) – DPLL
CNF se representa como lista de cláusulas (disyunciones), y la CNF completa es conjunción de cláusulas.
Se implementa DPLL con:
- simplificación por asignación
- unit propagation
- branching + backtracking

## Cómo ejecutar (CLI)
Requisito: SWI-Prolog

```bash
swipl -q -s src/main.pl -g main

