-module(day2).

-export([solve/2]).


solve(Input, Part) ->
    {ok, ProgramRaw} = file:read_file(Input),
    Program = [ list_to_existing_atom([C]) || C <- lists:delete(10, binary_to_list(ProgramRaw)) ],
    ProgramFinal = case Part of
                       one -> Program;
                       two -> part2(Program)
                   end,
    io:format("Total travel: ~p~n", [step(ProgramFinal)]),
    ok.


part2(Program) ->
    Freqs = util:count_elems(Program),
    NP = addN(
           addN(
             addN(
               addN(
                 addN(
                   addN([], maps:get(r, Freqs, 0), r), maps:get(v, Freqs, 0), v),
                 maps:get(b, Freqs, 0),
                 b),
               maps:get(g, Freqs, 0),
               g),
             maps:get(y, Freqs, 0),
             y),
           maps:get(o, Freqs, 0),
           o),
    NP.


addN(Acc, N, _) when N == 0 -> Acc;
addN(Acc, N, V) -> addN(Acc ++ [V], N - 1, V).


step(Program) -> step(r, 0, Program).


step(_, Total, []) -> Total;
step(Cur, Total, [Goal | Rem]) ->
    step(Goal, Total + distance(Cur, Goal), Rem).


-compile([inline, next/1]).


next(A) ->
    case A of
        r -> o;
        o -> y;
        y -> g;
        g -> b;
        b -> v;
        v -> r
    end.


distance(A, B) when A =:= B -> 6;
distance(A, B) ->
    NextA = next(A),
    if
        B =:= NextA -> 1;
        true -> distance(NextA, B) + 1
    end.
