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
% package org.allbinary.game.layer
% import org.allbinary.animation.AnimationInterfaceFactoryInterface
% import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
% import org.allbinary.animation.NullRotationAnimationFactory
% import org.allbinary.game.identification.GroupFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.graphics.RectangleFactory
% import org.allbinary.util.BasicArrayListUtil

-module('NullGDGameLayerFactory').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDGameLayerFactory']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDGameLayerFactory', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'NULL_GD_GAME_LAYER_FACTORY'}, 'NullGDGameLayerFactory':new()),
    ok.

init_fields(This) ->
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'GDGameLayerFactory':'$init'(This, (fun(Target_N65847) -> (erlang:get({Target_N65847, '$class'})):getImmutableInstance(Target_N65847) end)('BasicArrayListUtil':getInstance()), (fun(Target_N65871) -> (erlang:get({Target_N65871, '$class'})):getImmutableInstance(Target_N65871) end)('BasicArrayListUtil':getInstance()), erlang:get({'GroupFactory':getInstance(), 'NULL_GROUP_ARRAY'}), (fun(Target_N65919) -> (erlang:get({Target_N65919, '$class'})):getImmutableInstance(Target_N65919) end)('BasicArrayListUtil':getInstance()), array:from_list(['NullRotationAnimationFactory':getFactoryInstance()]), array:from_list(['NullRotationAnimationFactory':getFactoryInstance()]), erlang:get(allbinary_java:static_key('RectangleFactory', 'SINGLETON')), erlang:get(allbinary_java:static_key('RectangleFactory', 'ARRAY_OF_ARRAYS')), 'GDRotationBehaviorFactory':getInstance(), false),
        init_fields(This).

create(This, GdObject) ->
        erlang:error({'RuntimeException'}).

