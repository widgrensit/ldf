-module(m20261225100220_alter_ldf_message).
-moduledoc false.
-behaviour(kura_migration).
-include_lib("kura/include/kura.hrl").
-export([up/0, down/0]).

-spec up() -> [kura_migration:operation()].
up() ->
    [
        {alter_table, ~"ldf_message", [
            {add_column, #kura_column{
                name = delivery, type = string, nullable = false, default = <<"live">>
            }}
        ]}
    ].

-spec down() -> [kura_migration:operation()].
down() ->
    [
        {alter_table, ~"ldf_message", [
            {drop_column, delivery}
        ]}
    ].
