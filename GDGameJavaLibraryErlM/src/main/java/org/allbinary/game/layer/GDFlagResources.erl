% 
% To change this template, choose Tools | Templates 
% and open the template in the editor.  
% Generated Code Do Not Modify
% package org.allbinary.game.layer
% import org.allbinary.game.layer.waypoint.FlagGameResources
% import org.allbinary.logic.NullUtil

-module('GDFlagResources').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['FlagGameResources']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('FlagGameResources', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) ->
    ok.


getInstance() ->
        case (erlang:get(allbinary_java:static_key('GDFlagResources', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true ->
            erlang:put(allbinary_java:static_key('GDFlagResources', instance), 'GDFlagResources':new());
            false -> ok
        end,
        erlang:get(allbinary_java:static_key('GDFlagResources', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'FlagGameResources':'$init'(This),
    init_fields(This),
        ROOT = "/gd_flag",
        SMALL = "_64_by_64.png",
        MEDIUM = SMALL,
        SIZE_FOUR = SMALL,
        SIZE_FIVE = SMALL,
        SIZE_SIX = SMALL,
        erlang:put({local, ?MODULE, 'N65875', 'SIZE'}, array:from_list([SMALL, MEDIUM, SIZE_FOUR, SIZE_FIVE, SIZE_SIX])),
        begin erlang:erase({'$out_array', 'init', 2, 2}), erlang:put({'$out_array_taking', 'init', 2, 2}, true), OutArrayCall_N66216 = 'FlagGameResources':init(This, ROOT, erlang:get({local, ?MODULE, 'N65875', 'SIZE'})), erlang:erase({'$out_array_taking', 'init', 2, 2}), case erlang:erase({'$out_array', 'init', 2, 2}) of undefined -> ok; OutArray_N66236 -> erlang:put({local, ?MODULE, 'N65875', 'SIZE'}, OutArray_N66236) end, OutArrayCall_N66216 end,
        erlang:put({This, 'NAME'}, "Player Waypoint").

