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
% import org.allbinary.game.resource.GDGameJ2MEEarlyResourceInitialization

-module('GDGameStaticInitializerFactory').
-allbinary_package('org.allbinary.game.init').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicBuildGameInitializerFactory']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicBuildGameInitializerFactory', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'STATIC'}, 'J2MEGDGameStaticInitializer':new(array:from_list(['GDGameJ2MEEarlyResourceInitialization':new(), 'GDGameResourceInitialization':new(), 'GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization':new(), 'GDGameJ2MEAnimationInterfaceFactoryResourceInitialization':new()]), 15)),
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
    'BasicBuildGameInitializerFactory':'$init'(This),
    init_fields(This).


getInstance(This) ->
        erlang:get(allbinary_java:static_key('GDGameStaticInitializerFactory', 'STATIC')).

