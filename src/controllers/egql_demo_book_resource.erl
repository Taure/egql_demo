-module(egql_demo_book_resource).

-export([execute/4]).

execute(_Ctx, Obj, <<"id">>, _Args) ->
    {ok, maps:get(<<"id">>, Obj, null)};
execute(_Ctx, Obj, <<"title">>, _Args) ->
    {ok, maps:get(<<"title">>, Obj, null)};
execute(_Ctx, Obj, <<"author">>, _Args) ->
    AuthorId = maps:get(<<"author_id">>, Obj, null),
    egql_demo_data:find_author(AuthorId);
execute(_Ctx, Obj, Field, _Args) ->
    {ok, maps:get(Field, Obj, null)}.
