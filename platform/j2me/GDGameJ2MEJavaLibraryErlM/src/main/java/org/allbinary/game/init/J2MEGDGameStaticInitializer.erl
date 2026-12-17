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
% package org.allbinary.game.init
% import org.allbinary.game.resource.ResourceInitialization
% import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
% import javax.microedition.lcdui.CommandListener
% import org.allbinary.game.configuration.GDGameGameFeatures
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface

-module('J2MEGDGameStaticInitializer').
-allbinary_package('org.allbinary.game.init').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDGameStaticInitializer']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDGameStaticInitializer', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, 'platformGameInitialized_pJ2MEGDGameStaticInitializer', false),
    ok.


new(ResourceInitializationArray, Portion) when (is_tuple(ResourceInitializationArray) orelse ResourceInitializationArray =:= undefined), is_integer(Portion) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ResourceInitializationArray, Portion),
    This.

'$init'(This, ResourceInitializationArray, Portion) when (is_tuple(ResourceInitializationArray) orelse ResourceInitializationArray =:= undefined), is_integer(Portion) ->
        'GDGameStaticInitializer':'$init'(This, ResourceInitializationArray, Portion),
        init_fields(This).

% throws Exception
initKey(This, Portion) when is_integer(Portion) ->
        'GDGameStaticInitializer':initKey(This, Portion);
initKey(This, Argument1) ->
    'GDGameStaticInitializer':initKey(This, Argument1).

% throws Exception
init(This, AbeClientInformation, CommandListener, Level) when is_integer(Level) ->
        try
        'GDGameStaticInitializer':init(This, AbeClientInformation, CommandListener, Level),
        case (erlang:get({This, '$class'})):isPlatformGameInitialized(This) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        (erlang:get({This, '$class'})):setPlatformGameInitialized(This, true),
        (fun(Target_N66058) -> (erlang:get({Target_N66058, '$class'})):addNormalPortion(Target_N66058, 50, "Game Options") end)('ProgressCanvasFactory':getInstance()),
        (fun(Target_N66097) -> (erlang:get({Target_N66097, '$class'})):init(Target_N66097) end)('GDGameGameFeatures':new())
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
init(This, Argument1, Argument2, Argument3) ->
    'GDGameStaticInitializer':init(This, Argument1, Argument2, Argument3).

setPlatformGameInitialized(This, PlatformGameInitialized) when is_boolean(PlatformGameInitialized) ->
        erlang:put({This, 'platformGameInitialized_pJ2MEGDGameStaticInitializer'}, PlatformGameInitialized);
setPlatformGameInitialized(This, Argument1) ->
    'GDGameStaticInitializer':setPlatformGameInitialized(This, Argument1).

isPlatformGameInitialized(This) ->
        erlang:get({This, 'platformGameInitialized_pJ2MEGDGameStaticInitializer'}).

