% 
% AllBinary Open License Version 1 
% Copyright (c) 2025 AllBinary 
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
% import org.allbinary.graphics.GPoint

-module('SoftJoystickInterface').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% Java interface


setId(This, Id) when is_integer(Id) ->
    erlang:error({abstract_method, setId}).

getId(This) ->
    erlang:error({abstract_method, getId}).

setPoint(This, Point) ->
    erlang:error({abstract_method, setPoint}).

getPoint(This) ->
    erlang:error({abstract_method, getPoint}).

setStickForceX(This, StickForceX) when is_number(StickForceX) ->
    erlang:error({abstract_method, setStickForceX}).

setStickForceY(This, StickForceY) when is_number(StickForceY) ->
    erlang:error({abstract_method, setStickForceY}).

'StickForceX'(This) ->
    erlang:error({abstract_method, 'StickForceX'}).

'StickForceY'(This) ->
    erlang:error({abstract_method, 'StickForceY'}).

