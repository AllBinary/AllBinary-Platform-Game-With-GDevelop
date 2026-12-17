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
% package org.allbinary.game.layer.behavior

-module('GDBehaviorUtil').
-allbinary_package('org.allbinary.game.layer.behavior').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'GDBehaviorUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'PATHFINDING_BEHAVIOR_INDEX'}, 0),
    erlang:put({This, 'DRAGGABLE_BEHAVIOR_INDEX'}, 1),
    erlang:put({This, 'MAX'}, (erlang:get({This, 'DRAGGABLE_BEHAVIOR_INDEX'}) + 1)),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('GDBehaviorUtil', instance)).

getInstance(This, Index) when is_integer(Index) ->
        try
        case (Index =:= erlang:get({This, 'PATHFINDING_BEHAVIOR_INDEX'})) of
            true ->
            throw({'$return', 'PathFindingBehavior':getInstance()});
            false ->
            case (Index =:= erlang:get({This, 'DRAGGABLE_BEHAVIOR_INDEX'})) of
            true ->
            throw({'$return', 'DraggableBehavior':getInstance()});
            false ->
            erlang:error({'RuntimeException'})
        end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

