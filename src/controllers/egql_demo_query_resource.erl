-module(egql_demo_query_resource).

-export([execute/4]).

execute(_Ctx, _Obj, <<"hello">>, #{<<"name">> := Name}) ->
    {ok, <<"Hello, ", Name/binary, "!">>};
execute(_Ctx, _Obj, <<"books">>, _Args) ->
    {ok, [{ok, B} || B <- egql_demo_data:books()]};
execute(_Ctx, _Obj, <<"book">>, #{<<"id">> := Id}) ->
    case egql_demo_data:find_book(Id) of
        {ok, Book} -> {ok, Book};
        {error, not_found} -> {ok, null}
    end;
execute(_Ctx, _Obj, <<"authors">>, _Args) ->
    {ok, [{ok, A} || A <- egql_demo_data:authors()]}.
