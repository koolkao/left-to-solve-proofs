# zⁿ − 1 is optimal in degrees 1 and 2 (Erdős Problem 1044, variant)

A Palomar-ready Lean project for `Erdos1044.erdos_1044.variants.fixed_degree_of_le_two` from
[formal-conjectures](https://github.com/google-deepmind/formal-conjectures) (commit `9097e2f`).

- `Challenge.lean`: the statement, with the formal-conjectures definitions it uses copied in. It imports
  only Mathlib, and its one `sorry` is deliberate.
- `Solution.lean`: proves the same declaration from the proof development in `FixedDegree/`.
- `FixedDegree/Defs.lean`: the same definitions, used by the proof development.
- `FixedDegree/Proof.lean` (and siblings): the proof, ported from the archived Left to Solve file(s) in
  `lefttosolve/complete/erdos-1044-fixed-degree-of-le-two/` of the `left-to-solve-proofs` collection (Lean v4.33.1, merged in Left
  to Solve PR [#3188](https://github.com/GuillaumeBAUD-coder/open-math-agents/pull/3188)) to Lean v4.36.0 and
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
by `scripts/export-palomar-entry.sh erdos-1044-fixed-degree-of-le-two <dest>` in the collection, through the
[Palomar submission form](https://submit.palomar-registry.org/) with project path `.` and Comparator
path `comparator.json`.
