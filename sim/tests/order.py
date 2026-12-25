#!/usr/bin/env python3
"""python3 sim/tests/order.py: the guard of numbers that saves hold (tools/order_guard.py, sim/texts.txt)."""
import importlib.util, pathlib, sys
ROOT = pathlib.Path(__file__).resolve().parents[2]
spec = importlib.util.spec_from_file_location("sim_build", ROOT / "sim" / "build.py")  # there is a build.py in the root as well
sim = importlib.util.module_from_spec(spec); spec.loader.exec_module(sim)
TOKEN, G, PKG, known_texts = sim.TOKEN, sim.order_guard, sim.PKG, sim.known_texts

failed = 0
def check(ok, label):
    global failed
    print("PASS" if ok else "FAIL", label)
    failed += not ok

SRC = """local S = Sim
local NAMES = { {'Анна','Anna'}, {'Вера','Vera'}, {'Ольга','Olga'}, {'Зоя','Zoya'}, {'Нина','Nina'} }
local D = S.data({ {'a', 1}, {'b', 2}, {'c', 3}, {'d', 4}, k = { 'x', 'y', 'z', 'w' } })
kind('hut', {'Изба','Hut'}) kind('shop', {}) kind('mine', {}) kind('port', {})
function S.f() local b = { 'one', 'two', 'three', 'four' } return b end
"""
def lists(code):
    out = {}
    for name, records in G.lists_of(code, TOKEN):
        out.setdefault(("m.lua", name), []).append(records)
    return out
was = lists(SRC)
check(sorted(n for _, n in was) == ["NAMES", "deck", "k", "kind()"], "lists outside of functions, decks and kinds are found")
check(G.read(G.write(was)) == was, "the list file reads back")
def bad(a, b): assert a in SRC; return G.moved(was, lists(SRC.replace(a, b)))
check(not G.moved(was, was), "nothing moved")
check(not bad("{'Зоя','Zoya'}", "{'Зоя','Zoe'}"), "a record may be edited")
check(not bad("{'Нина','Nina'}", "{'Нина','Nina'}, {'Лия','Leah'}"), "a record may be added at the end")
check(bad("{'Вера','Vera'}", "{'Лия','Leah'}, {'Вера','Vera'}"), "a record in the middle is caught")
check(bad("{'b', 2}, ", ""), "a record taken out of a deck is caught")
check(bad("kind('shop', {})", "kind('bank', {}) kind('shop', {})"), "a kind in the middle is caught")
check(not G.moved(was, lists("local E = S.data({ {'p'}, {'q'}, {'r'}, {'s'} })\n" + SRC)), "a new deck before an old one is no harm")
check(G.moved(was, lists(SRC.replace("local NAMES", "local OTHER"))), "a list that is gone is caught")

# the numbers of the texts in the package are those that are written down
def bank(name):
    out, k = [], 0
    while (PKG / "data" / f"{name}{k}.txt").exists():
        out += (PKG / "data" / f"{name}{k}.txt").read_text(encoding="utf-8").split("\n")[:-1]; k += 1
    return out
ru, en, known = bank("ru"), bank("en"), known_texts()
check(len(ru) == len(en) and list(zip(ru, en))[1:len(known) + 1] == known, f"{len(known)} committed texts keep their numbers, {len(ru) - 1 - len(known)} new")
print("Failed checks", failed)
sys.exit(1 if failed else 0)
