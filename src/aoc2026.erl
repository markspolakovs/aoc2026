-module(aoc2026).

-export([main/1]).


main([]) ->
    io:format("Usage: aoc2026 [day1]"),
    erlang:halt(1);

main([Day | Rest]) ->
    Path = case lists:member("sample", Rest) of
               true -> io_lib:format("samples/day~s.txt", [Day]);
               false -> io_lib:format("inputs/day~s.txt", [Day])
           end,
    Part = case lists:member("part2", Rest) of
               false -> one;
               true -> two
           end,
    exec(Day, Part, Path).


exec(DayStr, Part, InputPath) ->
    Fun = case DayStr of
              "1" -> fun day1/2;
              _ -> io:format("Unknown day ~p~n", [DayStr]), erlang:halt(1)
          end,
    case apply(Fun, [InputPath, Part]) of
        ok -> erlang:halt(0);
        {error, Reason} -> io:format("ERROR: ~p~n", Reason), erlang:halt(1)
    end.


day1(Input, Part) ->
    {ok, Fd} = file:open(Input, [read]),
    Top = find_most_common(Fd),
    Sorted = lists:sort(fun({_, A}, {_, B}) -> A =< B end, maps:to_list(Top)),
    TopL = case Part of
               one -> lists:reverse(Sorted);
               two -> Sorted
           end,
    case TopL of
        [{A, _}, {B, _}, {C, _} | _] -> io:format("Result: ~p~n", [A * B * C]), ok;
        _ -> {error, "less than three items"}
    end.


find_most_common(Fd) -> find_most_common(Fd, maps:new()).


find_most_common(Fd, Acc) ->
    case file:read_line(Fd) of
        eof ->
            file:close(Fd),
            Acc;
        {ok, Line} ->
            {Value, _} = string:to_integer(Line),
            find_most_common(Fd, maps:update_with(Value, fun(V) -> V + 1 end, 1, Acc))
    end.
