% Machine-checked lemmas for ieditops: each lemma(Name, In, Out) must hold
% for every io(In, Out) pair (see PROOF.md).

lemma_name(length_change).
lemma_name(replace_only_changes_one).
lemma_name(insert_then_delete_is_identity).

lemma(length_change, edit(L, Ops), Out) :- aggregate_all(count, member(ins(_,_), Ops), I), aggregate_all(count, member(del(_), Ops), D), length(L, N0), length(Out, N), N =:= N0 + I - D.
lemma(replace_only_changes_one, edit(L, [rep(I, W)]), Out) :- !, forall(nth1(J, L, X), (J =:= I -> nth1(J, Out, W) ; nth1(J, Out, X))).
lemma(replace_only_changes_one, _, _).
lemma(insert_then_delete_is_identity, edit(L, Ops), Out) :- ( Ops = [ins(I, _)] -> run(edit(Out, [del(I)]), L2), L2 == L ; true ).
