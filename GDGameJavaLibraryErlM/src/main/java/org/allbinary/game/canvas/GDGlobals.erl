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
% package org.allbinary.game.canvas
% import org.allbinary.game.identification.GroupFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.ArrayUtil

-module('GDGlobals').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, nullUtil}, 'NullUtil':getInstance()),
    erlang:put({This, arrayUtil}, 'ArrayUtil':getInstance()),
    erlang:put({This, groupFactory}, 'GroupFactory':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


