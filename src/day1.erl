-module(day1).

-export([solve/2]).


solve(Input, Part) ->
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
