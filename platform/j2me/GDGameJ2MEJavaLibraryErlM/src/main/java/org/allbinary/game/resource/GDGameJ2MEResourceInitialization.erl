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
% package org.allbinary.game.resource
% import org.allbinary.game.init.GDGameResourceInitialization

-module('GDGameJ2MEResourceInitialization').
-allbinary_package('org.allbinary.game.resource').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDGameResourceInitialization']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDGameResourceInitialization', Function, Arguments).

init_fields(This) ->
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'GDGameResourceInitialization':'$init'(This),
    init_fields(This).


% throws Exception
init(This) ->
        'GDGameResourceInitialization':init(This).

