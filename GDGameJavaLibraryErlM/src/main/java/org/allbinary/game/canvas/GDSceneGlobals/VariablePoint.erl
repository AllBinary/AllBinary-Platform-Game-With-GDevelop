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
% package org.allbinary.game.canvas.GDSceneGlobals
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.canvas.GDSceneGlobals

-module('VariablePoint').
-allbinary_package('org.allbinary.game.canvas.GDSceneGlobals').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:init_field(This, 'X', 0.0),
    allbinary_java:init_field(This, 'Y', 0.0),
    ok.

'$fields'() -> ['X', 'Y'].


new(X, Y) when is_number(X), is_number(Y) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, X, Y),
    This.

'$init'(This, X, Y) when is_number(X), is_number(Y) ->
    init_fields(This),
        erlang:put({This, 'X'}, X),
        erlang:put({This, 'Y'}, Y).

