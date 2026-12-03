-module(aoc2026).

-export([main/1]).


main([]) ->
    io:format("Usage: aoc2026 [day] [sample] [part2]"),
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
              "1" -> fun day1:solve/2;
              "2" -> fun day2:solve/2;
              _ -> io:format("Unknown day ~p~n", [DayStr]), erlang:halt(1)
          end,
    case apply(Fun, [InputPath, Part]) of
        ok -> erlang:halt(0);
        {error, Reason} -> io:format("ERROR: ~p~n", Reason), erlang:halt(1)
    end.
