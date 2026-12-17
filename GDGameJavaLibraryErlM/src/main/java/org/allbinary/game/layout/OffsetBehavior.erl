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
% package org.allbinary.game.layout

-module('OffsetBehavior').
-allbinary_package('org.allbinary.game.layout').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BaseOffsetBehavior']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BaseOffsetBehavior', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instance}, 'OffsetBehavior':new()),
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
    'BaseOffsetBehavior':'$init'(This),
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('OffsetBehavior', instance)).

'PointX'(This, Value) when is_integer(Value) ->
        Value;
'PointX'(This, Argument1) ->
    'BaseOffsetBehavior':'PointX'(This, Argument1).

'PointY'(This, Value) when is_integer(Value) ->
        Value;
'PointY'(This, Argument1) ->
    'BaseOffsetBehavior':'PointY'(This, Argument1).

