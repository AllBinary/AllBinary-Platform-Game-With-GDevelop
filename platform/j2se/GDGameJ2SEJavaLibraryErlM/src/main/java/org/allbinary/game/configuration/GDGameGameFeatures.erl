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
% package org.allbinary.game.configuration
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.game.configuration.GameConfigurationCentral
% import org.allbinary.game.configuration.GameConfigurationSingleton
% import org.allbinary.game.configuration.feature.GameFeatureChoiceGroups
% import org.allbinary.game.configuration.feature.GameFeatureFactory
% import org.allbinary.game.configuration.feature.SensorFeatureFactory
% import org.allbinary.init.InitInterface

-module('GDGameGameFeatures').
-allbinary_package('org.allbinary.game.configuration').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements InitInterface
-allbinary_implements(['InitInterface']).

init_fields(This) ->
    erlang:put({This, 'GRAPHICS_OPTIONS_pGDGameGameFeatures'}, "Graphics Options"),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

init(This) ->
        SensorFeatureFactory = 'SensorFeatureFactory':getInstance(),
        GameFeatureFactory = 'GameFeatureFactory':getInstance(),
        GameConfigurationSingleton = 'GameConfigurationSingleton':getInstance(),
        GameConfigurationCentral = 'GameConfigurationCentral':getInstance(),
        (erlang:get({GameConfigurationSingleton, '$class'})):add(GameConfigurationSingleton, erlang:get({GameConfigurationCentral, 'VIBRATION'})),
        (erlang:get({GameConfigurationSingleton, '$class'})):add(GameConfigurationSingleton, erlang:get({GameConfigurationCentral, 'ORIENTATION'})),
        (erlang:get({GameConfigurationSingleton, '$class'})):add(GameConfigurationSingleton, erlang:get({GameConfigurationCentral, 'SPEED'})),
        MultipleList = 'BasicArrayListD':new(),
        (erlang:get({MultipleList, '$class'})):add(MultipleList, erlang:get({GameFeatureFactory, 'SOUND'})),
        (erlang:get({MultipleList, '$class'})):add(MultipleList, erlang:get({GameFeatureFactory, 'SCREEN_SHAKE'})),
        (fun(Target_N66319) -> (erlang:get({Target_N66319, '$class'})):add(Target_N66319, erlang:get({This, 'GRAPHICS_OPTIONS_pGDGameGameFeatures'}), MultipleList) end)('GameFeatureChoiceGroups':getMultipleInstance()).

