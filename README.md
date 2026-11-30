# ieditops

Line-editor command interpreter

Applies iEdit commands to a buffer of lines. `ins(I, L)` inserts L before line I, `del(I)` deletes line I, and `rep(I, L)` replaces line I. Lines are numbered from 1.

Based on: iEdit (LucianOS suite)

## Usage

```prolog
?- consult('ieditops.pl').

?- run(edit([],[]), Out).
Out = [].

?- run(edit([],[ins(1,intro)]), Out).
Out = [intro].

?- run(edit([a,b],[del(2),rep(1,c)]), Out).
Out = [c].

```

## Tests and proof

```
swipl run_tests.pl
```

Runs the 200 input/output pairs in `io.pl`, checking that each answer is correct and is the only answer, then checks the lemmas in `lemmas.pl` on every pair. See `PROOF.md` for the correctness and termination proof.

## Files

- `ieditops.pl` — the program (`run/2` is the entry point)
- `io.pl` — 200 input/output pairs
- `lemmas.pl` — machine-checked lemmas
- `run_tests.pl` — test and lemma runner
- `PROOF.md` — proof of correctness and termination
