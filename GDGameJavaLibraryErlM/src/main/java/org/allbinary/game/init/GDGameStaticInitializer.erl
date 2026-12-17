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

-module('GDGameStaticInitializer').
-allbinary_package('org.allbinary.game.init').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['CommonGameInitialization']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('CommonGameInitialization', Function, Arguments).

init_fields(This) ->
    ok.


new(ResourceInitializationArray, Portion) when (is_tuple(ResourceInitializationArray) orelse ResourceInitializationArray =:= undefined), is_integer(Portion) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ResourceInitializationArray, Portion),
    This.

'$init'(This, ResourceInitializationArray, Portion) when (is_tuple(ResourceInitializationArray) orelse ResourceInitializationArray =:= undefined), is_integer(Portion) ->
        'CommonGameInitialization':'$init'(This, ResourceInitializationArray, Portion),
        init_fields(This).

% throws Exception
initGame(This) ->
        ok.

