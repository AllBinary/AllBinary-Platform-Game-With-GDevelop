% 
% AllBinary Open License Version 1 
% Copyright (c) 2022 AllBinary 
%  
% By agreeing to this license you and any business entity you represent are 
% legally bound to the AllBinary Open License Version 1 legal agreement. 
%  
% You may obtain the AllBinary Open License Version 1 legal agreement from 
% AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
%  
% Created By: Travis Berthelot 
%   
% Generated Code Do Not Modify
% package org.allbinary.game.layer.special
% import org.allbinary.game.layer.CollidableCompositeLayer

-module('TempGameLayerUtil').
-allbinary_package('org.allbinary.game.layer.special').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'TempGameLayerUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, gameLayerArray}, array:new(5, {default, undefined})),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('TempGameLayerUtil', instance)).

clear(This) ->
        lists:foreach(fun(Index) ->
            OutFieldOld_N65811 = erlang:get({This, gameLayerArray}),
            erlang:put({This, gameLayerArray}, array:set(Index, undefined, erlang:get({This, gameLayerArray}))), allbinary_java:publish_array_update(OutFieldOld_N65811, erlang:get({This, gameLayerArray}))
        end, allbinary_java:seq(0, 5 - 1)).

clear2(This) ->
        (erlang:get({This, '$class'})):clear(This).

