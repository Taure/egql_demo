-module(egql_demo_data).

-export([books/0, authors/0, find_book/1, find_author/1]).

books() ->
    [
        #{
            <<"id">> => <<"1">>,
            <<"title">> => <<"The Erlang Runtime System">>,
            <<"author_id">> => <<"1">>
        },
        #{<<"id">> => <<"2">>, <<"title">> => <<"Programming Erlang">>, <<"author_id">> => <<"2">>},
        #{
            <<"id">> => <<"3">>,
            <<"title">> => <<"Designing for Scalability with Erlang/OTP">>,
            <<"author_id">> => <<"3">>
        }
    ].

authors() ->
    [
        #{<<"id">> => <<"1">>, <<"name">> => <<"Erik Stenman">>},
        #{<<"id">> => <<"2">>, <<"name">> => <<"Joe Armstrong">>},
        #{<<"id">> => <<"3">>, <<"name">> => <<"Francesco Cesarini">>}
    ].

find_book(Id) ->
    case [B || B <- books(), maps:get(<<"id">>, B) =:= Id] of
        [Book] -> {ok, Book};
        [] -> {error, not_found}
    end.

find_author(Id) ->
    case [A || A <- authors(), maps:get(<<"id">>, A) =:= Id] of
        [Author] -> {ok, Author};
        [] -> {error, not_found}
    end.
