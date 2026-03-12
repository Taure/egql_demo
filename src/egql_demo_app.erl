-module(egql_demo_app).
-behaviour(application).

-export([start/2, stop/1]).

start(_StartType, _StartArgs) ->
    ok = egql_demo_schema:load(),
    egql_demo_sup:start_link().

stop(_State) ->
    ok.
