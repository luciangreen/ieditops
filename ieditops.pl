%% ieditops - Line-editor command interpreter
%% Based on: iEdit (LucianOS suite)
%% Author: Lucian Green, with Claude (Opus 5.5)

run(edit(Lines, Ops), Out) :- foldl(edit_op, Ops, Lines, Out).

edit_op(ins(I, L), B0, B) :- I0 is I - 1, length(Pre, I0), append(Pre, Post, B0), append(Pre, [L|Post], B).
edit_op(del(I), B0, B) :- nth1(I, B0, _, B).
edit_op(rep(I, L), B0, B) :- nth1(I, B0, _, Rest), nth1(I, B, L, Rest).
