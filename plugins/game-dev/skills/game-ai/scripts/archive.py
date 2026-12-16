"""Minimal fixed-bin MAP-Elites. The caller owns game trials and their cost."""
from math import isfinite
from random import Random


def search(draw, mutate, evaluate, *, seed, initial, attempts):
    """Return {cell: (score, immutable profile)} and number of infeasible draws."""
    if not 0 < initial <= attempts:
        raise ValueError("require 0 < initial <= attempts")
    rng = Random(seed)
    elites = {}
    cells = []
    invalid = 0
    for i in range(attempts):
        if i < initial or not cells:
            profile = draw(rng)
        else:
            parent = elites[rng.choice(cells)][1]
            profile = mutate(parent, rng)
        result = evaluate(profile)
        if result is None:
            invalid += 1
            continue
        cell, score = result
        if (not isinstance(cell, tuple) or not cell
                or any(type(x) is not int for x in cell)
                or (cells and len(cell) != len(cells[0])) or not isfinite(score)):
            raise ValueError("expected consistent integer bins and finite quality")
        if cell not in elites:
            cells.append(cell)
        elif score <= elites[cell][0]:
            continue
        elites[cell] = score, profile
    return elites, invalid
