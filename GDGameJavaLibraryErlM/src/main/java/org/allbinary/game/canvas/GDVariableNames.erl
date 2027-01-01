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

-module('GDVariableNames').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).
% Java interface


getVariableByName(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
    erlang:error({abstract_method, getVariableByName}).

setVariableByName(This, Name, Value) when (is_list(Name) orelse Name =:= undefined) ->
    erlang:error({abstract_method, setVariableByName}).

