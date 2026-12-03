-module(util).

-export([count_elems/1]).


-spec count_elems(list()) -> map().

count_elems(List) -> count_elems(List, maps:new()).


count_elems([], Acc) -> Acc;
count_elems([Cur | Rest], Acc) ->
    count_elems(Rest, maps:update_with(Cur, fun(V) -> V + 1 end, 1, Acc)).
