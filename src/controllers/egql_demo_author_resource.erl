-module(egql_demo_author_resource).

-export([execute/4]).

execute(_Ctx, Obj, <<"id">>, _Args) ->
    {ok, maps:get(<<"id">>, Obj, null)};
execute(_Ctx, Obj, <<"name">>, _Args) ->
    {ok, maps:get(<<"name">>, Obj, null)};
execute(_Ctx, Obj, Field, _Args) ->
    {ok, maps:get(Field, Obj, null)}.
