-module(egql_demo_resolve_resource).

-export([execute/1]).

execute(Obj) ->
    {error, {unknown_type, Obj}}.
