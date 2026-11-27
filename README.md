# Left to Solve proofs

Lean 4 proofs of statements from
[formal-conjectures](https://github.com/google-deepmind/formal-conjectures) that Ming-Chih Kao
(GitHub `koolkao`, Stanford University) submitted to
[Left to Solve](https://github.com/GuillaumeBAUD-coder/open-math-agents) and that were merged there,
together with Palomar-ready ports and supporting files. Ming-Chih Kao licenses his contributions
under the Apache License 2.0 (see `LICENSE` and `NOTICE`); the statements remain under
formal-conjectures' Apache-2.0 licence.

Every archived proof file comes from a merged Left to Solve pull request authored by `koolkao`
(checked with `gh pr view` on 27 Nov 2026). Ports of other people's formalizations (Left to Solve PRs
#2827, #3019, #3026) and the proofs that build on randyxian08's port of de Boor–Pinkus (#1597,
#1638, #1708, #1709, #1712, #1714, #1750, #1752, #1754) are left out.

**Before publishing:** the MathOverflow 10799 proof contains about 75 lines from Genbox's Left to
Solve PR #341, for which no licence has been granted (see `NOTICE`). Either obtain Genbox's
permission or remove `lefttosolve/complete/mo-10799-weak-kahn-kalai/` and
`palomar/mo-10799-weak-kahn-kalai/` first. Two partial results are steps of reductions by dk8827
(PRs #2099 and #3051); those reductions are not included, and `lefttosolve/scripts/prepare.sh` downloads
them (with fixed checksums) into the build directory only when `FETCH_UPSTREAM_REDUCTIONS=1` is set;
without them, `scripts/check.sh` cannot compile those two steps.

## Use of AI

Apart from the formal-conjectures statements and the material named in `NOTICE`, the Lean proofs,
the ports, the metadata and this documentation were written by Claude Code agents (Anthropic's Claude
Opus 5.5) directed by Ming-Chih Kao, who chose the problems, reviewed the work and is responsible for
it. Other models were consulted for brainstorming (recorded in the relevant `formalization.yaml`) and
for read-only reviews of the licensing text and of two Challenge files (OpenAI Astra 6.2, Google
Gemini 4 Neon). Each proof was accepted by the Lean kernel in Left to Solve's CI, which
rejects `sorry` and every axiom other than `propext`, `Classical.choice` and `Quot.sound`, and
was checked again for this repository as described below.

## Layout

| Folder | What | Lean |
| --- | --- | --- |
| `lefttosolve/` | The archival copy: the merged files, byte for byte, with the formal-conjectures statement modules they prove (`formal-conjectures-9097e2f/`) | v4.33.1, Mathlib `0df444a`, formal-conjectures `9097e2f` (as checked by Left to Solve) |
| `lefttosolve/complete/` | Complete results: the file (or reduction plus steps) proves the formal-conjectures statement | |
| `lefttosolve/partial/` | Reductions and single steps of problems that remain open on Left to Solve. Not Palomar candidates | |
| `palomar/<result>/` | One Palomar-ready Lake project per complete result: `Challenge.lean`, `Solution.lean`, `comparator.json`, `formalization.yaml` | v4.36.0, Mathlib `fc4f59e` |

## Complete results

| Result (formal-conjectures declaration) | Left to Solve PRs | Archival check | Palomar entry |
| --- | --- | --- | --- |
| `Erdos1166.erdos_1166.variants.erdos_taylor` (Erdős–Taylor) | #750 (reduction), #909, #1067, #1157 | each file: axioms `propext, Classical.choice, Quot.sound` | `palomar/erdos-1166-erdos-taylor` |
| `Hadamard.HadamardConjecture.variants.first_cases` (orders 4k ≤ 664) | #3464 | axioms `propext, Classical.choice, Quot.sound` | `palomar/hadamard-first-cases` |
| `Erdos70.erdos_70.variants.erdos_rado` (ℝ → (ω + n, 4)³) | #4934 | axioms `propext, Classical.choice, Quot.sound` | `palomar/erdos-70-erdos-rado` |
| `Erdos1129.erdos_1129.variants.chebyshev_upper_bound` | #767 | axioms `propext, Classical.choice, Quot.sound` | `palomar/erdos-1129-chebyshev-upper-bound` |
| `Erdos1129.erdos_1129.variants.free_nodes_not_unique` | #1047 | axioms `propext, Classical.choice, Quot.sound` | `palomar/erdos-1129-free-nodes-not-unique` |
| `Erdos1130.erdos_1130.variants.erdos_sqrt` (Υ < √n) | #981 | axioms `propext, Classical.choice, Quot.sound` | `palomar/erdos-1130-erdos-sqrt` |
| `Erdos1044.erdos_1044.variants.fixed_degree_of_le_two` | #3188 | axioms `propext, Classical.choice, Quot.sound` | `palomar/erdos-1044-fixed-degree-of-le-two` |
| `Mathoverflow10799.mathoverflow_10799.variants.weak_kahn_kalai` | #1352 | axioms `propext, Classical.choice, Quot.sound` | `palomar/mo-10799-weak-kahn-kalai` (see `NOTICE`) |
| `Mathoverflow339137.mathoverflow_339137_probabilistic` | #504 | axioms `propext, Classical.choice, Quot.sound` | not ported (a warm-up result) |

Each of the eight `palomar/` entries builds with `lake build` (Lean v4.36.0), and `lake comparator`
accepted its Solution against its Challenge with all three bundled kernels (Lean, NanoDa, con-ron)
on 27 Nov 2026. That run was on macOS, where Comparator's `bwrap` sandbox is unavailable
(`--inadvisably-no-sandbox`); Palomar reruns it sandboxed. The Hadamard entry needs about 12 GB of
memory and 20 minutes for the external kernels.

Partial results (`lefttosolve/partial/`): reductions #1225 (Erdős 1129 lower bound), #1227 (Erdős 1132),
#1386 (Erdős 1164), #4676 and #4679 (Erdős 1162), #4755 (Erdős 416); steps #1345 (Erdős 1129 lower
bound, H2), #1367 (Erdős 1132, H2), #2534 (Erdős 1164, H1), #4614 (Erdős 599, H1 of dk8827's #2099),
#4781 (Erdős 1186, H1 of dk8827's #3051).

`lefttosolve/AXIOMS.txt` is the output of `lefttosolve/scripts/check.sh` on all 23 archived files.

## Building

The archival copy (`lefttosolve/`):

```text
cd lefttosolve
lake exe cache get            # or scripts/link-local-packages.sh <built formal-conjectures checkout>
scripts/prepare.sh            # recreates OMAReductions/ as the Left to Solve checker does
                              # (FETCH_UPSTREAM_REDUCTIONS=1 also downloads dk8827's two reductions)
lake build OMAReductions
scripts/check.sh              # compiles each file with `#print axioms` appended
```

A Palomar entry (`palomar/<result>/`):

```text
cd palomar/<result>
lake exe cache get
lake build
```

and `lake comparator --config comparator.json` (Linux with `bwrap`), as in
[PalomarTemplate](https://github.com/PalomarRegistry/PalomarTemplate)'s `scripts/verify-comparator.sh`.
Palomar checks every `.lean` file of a submitted repository for a `module` header, and the archived
v4.33.1 files in `lefttosolve/` have none (they are kept byte for byte). So each entry is submitted
from its own repository: `scripts/export-palomar-entry.sh <entry> <dest>` copies `palomar/<entry>/`
with `LICENSE` and `NOTICE` into a fresh git repository and checks the headers. Submit that
repository through the [Palomar submission form](https://submit.palomar-registry.org/) with project
path `.` and Comparator path `comparator.json`.

## Provenance

- Statements: formal-conjectures commit `9097e2f90e66d2f6244209cb1c07f7120d17ec53` (Apache-2.0), the
  commit pinned by Left to Solve. In `palomar/*/Challenge.lean` the definitions are copied in so that
  the Challenge imports only Mathlib; each Challenge's header lists every change.
- Proofs: the Left to Solve PRs listed above, all authored by `koolkao` and merged between 26 Nov
  2026 23:15 UTC (#504) and 27 Nov 2026 10:20 UTC (#4934) (`gh pr view`). Each archived file was
  compared by SHA-256 with the file at its PR's merge commit and at `open-math-agents` main
  `668192b12d4769088623ab3da4a35c3d4a49e3c9`; all are identical.
- Hadamard data: the sequence data were regenerated from published tables. The numbers (published
  in the papers cited in the proof file) were extracted from the tables compiled in SageMath
  (GPL-2.0-or-later) and re-encoded as Lean data, which the kernel checks. No SageMath code is used
  or included.

## Licence

Apache License 2.0, copyright 2026 Ming-Chih Kao, except as stated in `NOTICE`.
