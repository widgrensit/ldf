-module(ldf_receiver_controller_tests).

-include_lib("eunit/include/eunit.hrl").

retained_header_marks_retained_delivery_test() ->
    Req = #{headers => #{~"x-li-delivery" => ~"retained"}},
    ?assertEqual(retained, ldf_receiver_controller:delivery(Req)).

live_header_is_live_delivery_test() ->
    Req = #{headers => #{~"x-li-delivery" => ~"live"}},
    ?assertEqual(live, ldf_receiver_controller:delivery(Req)).

missing_header_is_live_delivery_test() ->
    ?assertEqual(live, ldf_receiver_controller:delivery(#{headers => #{}})).
