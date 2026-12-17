%
% AllBinary Open License Version 1
% Copyright (c) 2011 AllBinary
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
% package org.allbinary.game.gd.input
% import org.allbinary.game.input.GameKeyFactory
% import org.allbinary.game.input.mapping.GameInputMapping

-module('GDGameGameInputMappingFactory').
-allbinary_package('org.allbinary.game.gd.input').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'SINGLETON'}, 'GDGameGameInputMappingFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'gameInputMappingArray_pGDGameGameInputMappingFactory'}, array:new(7, {default, undefined})),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('GDGameGameInputMappingFactory', 'SINGLETON')).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        GameKeyFactory = 'GameKeyFactory':getInstance(),
        OutFieldOld_N65876 = erlang:get({This, 'gameInputMappingArray_pGDGameGameInputMappingFactory'}),
            erlang:put({This, 'gameInputMappingArray_pGDGameGameInputMappingFactory'}, array:set(0, 'GameInputMapping':new("Fire", erlang:get({GameKeyFactory, 'KEY_NUM1'})), erlang:get({This, 'gameInputMappingArray_pGDGameGameInputMappingFactory'}))), allbinary_java:publish_array_update(OutFieldOld_N65876, erlang:get({This, 'gameInputMappingArray_pGDGameGameInputMappingFactory'})),
        OutFieldOld_N65943 = erlang:get({This, 'gameInputMappingArray_pGDGameGameInputMappingFactory'}),
            erlang:put({This, 'gameInputMappingArray_pGDGameGameInputMappingFactory'}, array:set(1, 'GameInputMapping':new("Up", erlang:get({GameKeyFactory, 'UP'})), erlang:get({This, 'gameInputMappingArray_pGDGameGameInputMappingFactory'}))), allbinary_java:publish_array_update(OutFieldOld_N65943, erlang:get({This, 'gameInputMappingArray_pGDGameGameInputMappingFactory'})),
        OutFieldOld_N66010 = erlang:get({This, 'gameInputMappingArray_pGDGameGameInputMappingFactory'}),
            erlang:put({This, 'gameInputMappingArray_pGDGameGameInputMappingFactory'}, array:set(2, 'GameInputMapping':new("Left", erlang:get({GameKeyFactory, 'LEFT'})), erlang:get({This, 'gameInputMappingArray_pGDGameGameInputMappingFactory'}))), allbinary_java:publish_array_update(OutFieldOld_N66010, erlang:get({This, 'gameInputMappingArray_pGDGameGameInputMappingFactory'})),
        OutFieldOld_N66077 = erlang:get({This, 'gameInputMappingArray_pGDGameGameInputMappingFactory'}),
            erlang:put({This, 'gameInputMappingArray_pGDGameGameInputMappingFactory'}, array:set(3, 'GameInputMapping':new("Right", erlang:get({GameKeyFactory, 'RIGHT'})), erlang:get({This, 'gameInputMappingArray_pGDGameGameInputMappingFactory'}))), allbinary_java:publish_array_update(OutFieldOld_N66077, erlang:get({This, 'gameInputMappingArray_pGDGameGameInputMappingFactory'})),
        OutFieldOld_N66144 = erlang:get({This, 'gameInputMappingArray_pGDGameGameInputMappingFactory'}),
            erlang:put({This, 'gameInputMappingArray_pGDGameGameInputMappingFactory'}, array:set(4, 'GameInputMapping':new("Down", erlang:get({GameKeyFactory, 'DOWN'})), erlang:get({This, 'gameInputMappingArray_pGDGameGameInputMappingFactory'}))), allbinary_java:publish_array_update(OutFieldOld_N66144, erlang:get({This, 'gameInputMappingArray_pGDGameGameInputMappingFactory'})),
        OutFieldOld_N66211 = erlang:get({This, 'gameInputMappingArray_pGDGameGameInputMappingFactory'}),
            erlang:put({This, 'gameInputMappingArray_pGDGameGameInputMappingFactory'}, array:set(5, 'GameInputMapping':new("Zoom Out", erlang:get({GameKeyFactory, 'KEY_NUM3'})), erlang:get({This, 'gameInputMappingArray_pGDGameGameInputMappingFactory'}))), allbinary_java:publish_array_update(OutFieldOld_N66211, erlang:get({This, 'gameInputMappingArray_pGDGameGameInputMappingFactory'})),
        OutFieldOld_N66278 = erlang:get({This, 'gameInputMappingArray_pGDGameGameInputMappingFactory'}),
            erlang:put({This, 'gameInputMappingArray_pGDGameGameInputMappingFactory'}, array:set(6, 'GameInputMapping':new("Zoom In", erlang:get({GameKeyFactory, 'KEY_NUM0'})), erlang:get({This, 'gameInputMappingArray_pGDGameGameInputMappingFactory'}))), allbinary_java:publish_array_update(OutFieldOld_N66278, erlang:get({This, 'gameInputMappingArray_pGDGameGameInputMappingFactory'})).

get(This) ->
        erlang:get({This, 'gameInputMappingArray_pGDGameGameInputMappingFactory'}).

