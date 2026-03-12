-module(egql_demo_mutation_resource).

-export([execute/4]).

execute(_Ctx, _Obj, <<"addBook">>, #{<<"title">> := Title, <<"authorId">> := AuthorId}) ->
    Id = integer_to_binary(erlang:unique_integer([positive])),
    {ok, #{<<"id">> => Id, <<"title">> => Title, <<"author_id">> => AuthorId}}.
