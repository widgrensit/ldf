-module(ldf_app_tests).

-include_lib("eunit/include/eunit.hrl").

prep_stop_outside_shutdown_test() ->
    ?assertEqual(state, ldf_app:prep_stop(state)).
