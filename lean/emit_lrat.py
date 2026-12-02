#!/usr/bin/env python3
"""Render DIMACS and text or binary LRAT as ordinary Lean definitions."""

import argparse
from pathlib import Path


def dimacs(path):
    with path.open() as source:
        header = next(line for line in source if line.startswith("p ")).split()
        nvars, nclauses = map(int, header[2:])
        clauses = []
        for line in source:
            if line.strip() and not line.startswith("c"):
                *lits, end = map(int, line.split())
                assert end == 0 and all(0 < abs(lit) <= nvars for lit in lits)
                clauses.append(lits)
    assert len(clauses) == nclauses
    return clauses


def binary_records(data):
    def number():
        byte = next(source)
        value = byte & 127
        shift = 7
        while byte & 128:
            byte = next(source)
            value |= (byte & 127) << shift
            shift += 7
        return -(value >> 1) if value & 1 else value >> 1

    def terminated():
        values = []
        while (value := number()) != 0:
            values.append(value)
        return values

    source = iter(data)
    for kind in source:
        if kind == ord("d"):
            yield None, [], terminated()
        elif kind == ord("a"):
            ident = number()
            yield ident, terminated(), terminated()
        else:
            raise ValueError(f"Unknown BLRAT record byte {kind}")


def text_records(data):
    for line in data.decode("ascii").splitlines():
        if not line.strip() or line.startswith("c"):
            continue
        ident, *tokens, end = line.split()
        assert end == "0"
        if tokens[0] == "d":
            yield None, [], list(map(int, tokens[1:]))
        else:
            sep = tokens.index("0")
            yield int(ident), list(map(int, tokens[:sep])), list(map(int, tokens[sep + 1:]))


def array(items):
    return "#[" + ", ".join(map(str, items)) + "]"


def literal(lit, base=0):
    return f"({abs(lit) + base}, {'true' if lit > 0 else 'false'})"


def action(ident, clause, hints):
    if ident is None:
        return f".del {array(hints)}"
    rup, rat = [], []
    for hint in hints:
        if hint < 0:
            rat.append((-hint, []))
        else:
            (rat[-1][1] if rat else rup).append(hint)
    if rat:
        groups = array(f"({i}, {array(group)})" for i, group in rat)
        return f".addRat {ident} {array(clause)} {literal(clause[0])} {array(rup)} {groups}"
    if clause:
        return f".addRup {ident} {array(clause)} {array(rup)}"
    return f".addEmpty {ident} {array(rup)}"


def emit_array(out, name, typ, elements, size=128, private=True, indexed=False):
    chunks = []
    for start in range(0, len(elements), size):
        chunk = f"{name}Chunk{start // size}"
        chunks.append(chunk)
        print(f"private def {chunk} : Array {typ} := #[", file=out)
        print(",\n".join("  " + entry for entry in elements[start:start + size]), file=out)
        print("]\n", file=out)
    if indexed:
        print(f"{'private ' if private else ''}def {name} (i : Nat) : {typ} :=", file=out)
        print(f"  ({array(chunks)}[i / {size}]!)[i % {size}]!\n", file=out)
    else:
        print(f"{'private ' if private else ''}def {name} : Array {typ} :=", file=out)
        print(f"  ({array(chunks)}).foldl (· ++ ·) #[]\n", file=out)


def rup_replay(out, name, clauses, records, cnf_only):
    count = len(clauses)
    getter = name + "Clause"
    emit_array(out, getter, "(CNF.Clause Nat)", clauses, size=64, private=False, indexed=True)
    print(f"def {name}Cnf : CNF Nat := ⟨Array.ofFn fun i : Fin {count} => {getter} i⟩\n", file=out)
    if cnf_only:
        return
    print(f"""private theorem inputSat {{a}} (h : {name}Cnf.Sat a) (i : Fin {count}) :
    ({getter} i).eval a = true := by
  have hi : i.val < {name}Cnf.clauses.size := by simp [{name}Cnf]
  simpa only [{name}Cnf, Array.getElem_ofFn] using (Array.all_eq_true.mp h i hi)

set_option maxHeartbeats 0
""", file=out)
    active = set(range(1, count + 1))
    for ident, clause, hints in records:
        if ident is None:
            active.difference_update(hints)
            continue
        assert ident > count and ident not in active
        assert all(hint in active for hint in hints)
        active.add(ident)
        lits = "[" + ", ".join(literal(lit, -1) for lit in clause) + "]"
        print(f"private def c{ident} : CNF.Clause Nat := {lits}", file=out)
        print(f"private theorem step{ident} {{a}} (h : {name}Cnf.Sat a) : (c{ident}).eval a = true :=", file=out)
        print("  rup_sound (by rfl) <|", file=out)
        for hint in hints:
            premise = f"inputSat h {hint - 1}" if hint <= count else f"step{hint} h"
            print(f"  TrueClauses.cons ({premise}) <|", file=out)
        print("  TrueClauses.nil\n", file=out)
        if not clause:
            print(f"""theorem {name}_cnf_unsat : {name}Cnf.Unsat := by
  intro a
  apply eq_false_of_ne_true
  intro h
  exact Bool.noConfusion (step{ident} h)
""", file=out)
            return
    raise ValueError("No empty clause in proof")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("cnf", type=Path)
    parser.add_argument("lrat", type=Path)
    parser.add_argument("output", type=Path)
    parser.add_argument("namespace")
    parser.add_argument("name")
    parser.add_argument("--data-only", action="store_true")
    parser.add_argument("--rup-replay", action="store_true")
    parser.add_argument("--cnf-only", action="store_true")
    args = parser.parse_args()
    data = args.lrat.read_bytes()
    records = binary_records(data) if args.lrat.suffix == ".blrat" else text_records(data)
    with args.output.open("w") as out:
        if args.cnf_only:
            print("import Std.Sat.CNF\n", file=out)
        elif args.rup_replay:
            print(f"import {args.namespace}.Rup\n", file=out)
        else:
            print("import Std.Tactic.BVDecide.LRAT.Checker\n", file=out)
        print(f"namespace {args.namespace}\n", file=out)
        print("open Std.Sat\n" if args.rup_replay or args.cnf_only else "open Std.Sat Std.Tactic.BVDecide.LRAT\n", file=out)
        print("set_option maxRecDepth 8192\n", file=out)
        print(f"-- Generated from {args.cnf.name} and {args.lrat.name}.\n", file=out)
        stem = args.name
        clauses = [
            "[" + ", ".join(literal(lit, -1) for lit in clause) + "]" for clause in dimacs(args.cnf)
        ]
        if args.rup_replay or args.cnf_only:
            rup_replay(out, stem, clauses, records, args.cnf_only)
            print(f"end {args.namespace}", file=out)
            return
        emit_array(out, stem + "Clauses", "(CNF.Clause Nat)", clauses)
        print(f"def {stem}Cnf : CNF Nat := ⟨{stem}Clauses⟩\n", file=out)
        emit_array(out, stem + "Proof", "IntAction", [action(*record) for record in records],
                   private=not args.data_only)
        if not args.data_only:
            print("set_option maxRecDepth 100000 in\nset_option maxHeartbeats 0 in", file=out)
            print(f"theorem {stem}_cnf_unsat : {stem}Cnf.Unsat :=", file=out)
            print(f"  check_sound {stem}Proof {stem}Cnf (by rfl)\n", file=out)
        print(f"end {args.namespace}", file=out)


if __name__ == "__main__":
    main()
