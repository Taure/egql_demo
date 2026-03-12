-module(egql_demo_scalar_resource).

-export([input/2, output/2]).

input(_Type, Value) ->
    {ok, Value}.

output(_Type, Value) ->
    {ok, Value}.
