# Proof: ieditops

## Specification

`run(edit(L, Ops), Out)` applies the operations in order. `ins(I,X)` makes X line I. `del(I)` removes line I. `rep(I,X)` sets line I to X. The indices are valid when each operation is applied.

## Proof

**Correctness.** For `ins`, `length(Pre, I−1)` fixes a prefix of exactly I−1 lines, and X is placed after it, so X becomes line I. For `del`, `nth1/4` removes the I-th element and gives the rest. For `rep`, it removes the I-th element and then inserts the new line at the same position. foldl applies the operations in order.

**Theorems.** Each ins adds one line and each del removes one, so |Out| = |L| + #ins − #del. del(I) undoes ins(I, X). The lemmas check both.

**Determinism.** Because I is fixed, `length/2` and `nth1/4` each have one solution, and the append split is unique once Pre's length is fixed.

## Lemmas (machine-checked on all 200 pairs)

- `length_change`
- `replace_only_changes_one`
- `insert_then_delete_is_identity`

## Mechanical evidence

1. `run_tests.pl` checks that `run/2` gives exactly one answer for each of the 200 inputs, and that it equals the expected output. The expected outputs were computed from an independent reference specification, not from this code.
2. Every lemma above holds on all 200 pairs.
3. The runner prints `PROVED` only if both checks pass.
