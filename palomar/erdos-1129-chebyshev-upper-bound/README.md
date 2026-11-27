# Lebesgue constant of the Chebyshev nodes ≤ (2/π) log n + 3 (Erdős Problem 1129, variant)

A Palomar-ready Lean project for `Erdos1129.erdos_1129.variants.chebyshev_upper_bound` from
[formal-conjectures](https://github.com/google-deepmind/formal-conjectures) (commit `9097e2f`).

- `Challenge.lean`: the statement, with the formal-conjectures definitions it uses copied in. It imports
  only Mathlib, and its one `sorry` is deliberate.
- `Solution.lean`: proves the same declaration from the proof development in `ChebyshevLebesgue/`.
- `ChebyshevLebesgue/Defs.lean`: the same definitions, used by the proof development.
- `ChebyshevLebesgue/Proof.lean` (and siblings): the proof, ported from the archived Left to Solve file(s) in
  `lefttosolve/complete/erdos-1129-chebyshev-upper-bound/` of the `left-to-solve-proofs` collection (Lean v4.33.1, merged in Left
  to Solve PR [#767](https://github.com/GuillaumeBAUD-coder/open-math-agents/pull/767)) to Lean v4.36.0 and
  the module system. Comments marked `Port` explain each change; the mathematics is unchanged.
- `comparator.json`, `formalization.yaml`: Palomar metadata.

Lean `v4.36.0`, Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` (the `v4.36.0` tag).

## Check

```text
lake exe cache get
lake build
lake comparator --config comparator.json     # needs bwrap (Linux); see the template's scripts/verify-comparator.sh
```

Licence: Apache-2.0 (`LICENSE`), with the attributions in `NOTICE`.

Palomar checks every `.lean` file of a submitted repository for a `module` header, and the archival
files of `left-to-solve-proofs` have none. So this entry is submitted from a standalone repository made
by `scripts/export-palomar-entry.sh erdos-1129-chebyshev-upper-bound <dest>` in the collection, through the
[Palomar submission form](https://submit.palomar-registry.org/) with project path `.` and Comparator
path `comparator.json`.
