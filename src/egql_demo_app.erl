-module(egql_demo_app).
-behaviour(application).

-export([start/2, prep_stop/1, stop/1]).

start(_StartType, _StartArgs) ->
    ok = egql_demo_schema:load(),
    egql_demo_sup:start_link().

%% OTP stops egql_demo before nova, so without this its tree is gone while Nova still
%% accepts requests. Only on node shutdown: `nova:drain/0` leaves the listeners
%% stopped, which would break a suite that stops and restarts egql_demo.
-spec prep_stop(term()) -> term().
prep_stop(State) ->
    case init:get_status() of
        {stopping, _} -> ok = nova:drain();
        _ -> ok
    end,
    State.

stop(_State) ->
    ok.
