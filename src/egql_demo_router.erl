-module(egql_demo_router).
-behaviour(nova_router).

-export([routes/1]).

routes(_Environment) ->
    [
        #{
            prefix => "",
            security => false,
            routes => [
                {"/", fun egql_demo_main_controller:index/1, #{methods => [get]}},
                {"/graphql", fun egql_nova_controller:graphql/1, #{methods => [post]}},
                {"/graphql", fun egql_nova_controller:graphiql/1, #{methods => [get]}},
                {"/heartbeat", fun(_) -> {status, 200} end, #{methods => [get]}}
            ]
        }
    ].
