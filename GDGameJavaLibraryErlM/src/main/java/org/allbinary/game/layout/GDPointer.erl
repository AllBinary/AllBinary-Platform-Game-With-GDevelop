% Generated Code Do Not Modify
% package org.allbinary.game.layout

-module('GDPointer').
-allbinary_package('org.allbinary.game.layout').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    allbinary_java:rput({?MODULE, instance}, 'GDPointer':new()),
    ok.

init_fields(This) ->
    erlang:put({This,'visible_pGDPointer'}, true),
    erlang:put({This,'latestButton_pGDPointer'}, 1),
    allbinary_java:init_field(This, 'rightPresses_pGDPointer', 0),
    ok.

'$fields'() -> ['visible_pGDPointer', 'latestButton_pGDPointer', 'rightPresses_pGDPointer'].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


watchButtons(This) ->
        ok.

recordButton(This, Button) when is_integer(Button) ->
        case (Button =:= 3) of
            true ->
            erlang:put({This, 'rightPresses_pGDPointer'}, (((erlang:get({This, 'rightPresses_pGDPointer'}) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000));
            false -> ok
        end,
        erlang:put({This, 'latestButton_pGDPointer'}, Button).

rightPresses(This) ->
        erlang:get({This, 'rightPresses_pGDPointer'}).

latestButton(This) ->
        erlang:get({This, 'latestButton_pGDPointer'}).

getInstance() ->
        erlang:get(allbinary_java:static_key('GDPointer', instance)).

install(Pointer) ->
        allbinary_java:rput(allbinary_java:static_key('GDPointer', instance), Pointer).

setVisible(This, Show) when is_boolean(Show) ->
        case (erlang:get({This, 'visible_pGDPointer'}) =/= Show) of
            true ->
            erlang:put({This, 'visible_pGDPointer'}, Show),
            (erlang:get({This, '$class'})):updateCursor(This, Show);
            false -> ok
        end.

updateCursor(This, Show) when is_boolean(Show) ->
        ok.

