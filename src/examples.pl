:- module(examples, [load_demo/0]).

:- use_module(kb).

load_demo :-
  kb:clear_kb,

  kb:assert_fact(sensor(temp_high)),
  kb:assert_fact(sensor(smoke)),

  kb:assert_fact(stock(wh1, water, 50)),
  kb:assert_fact(demand(order1, water, 70)),

  kb:assert_fact(assign(truck1, order1)),
  kb:assert_fact(assign(truck1, order2)),
  kb:assert_fact(window(order1, 10, 12)),
  kb:assert_fact(window(order2, 11, 13)),
  kb:assert_fact(truck_available(truck2, 11, 13)),

  kb:assert_rule(fire, [sensor(smoke), sensor(temp_high)]),
  kb:assert_rule(alarm, [fire]),

  kb:assert_fact(maintenance_mode),
  kb:assert_rule(neg(alarm), [maintenance_mode]).

