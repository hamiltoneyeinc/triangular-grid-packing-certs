#!/usr/bin/env python3
"""Direct reference baseline adapter for eval_v2.py."""
import oracles as O

def generate_cnf(family: str, params: dict, k: int):
    return O.ENCODERS[family](params, k)
