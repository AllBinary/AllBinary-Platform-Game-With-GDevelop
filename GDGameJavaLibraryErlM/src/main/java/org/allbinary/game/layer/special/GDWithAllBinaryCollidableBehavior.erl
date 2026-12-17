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
% package org.allbinary.game.layer.special
% import org.allbinary.game.collision.CollidableBaseBehavior
% import org.allbinary.game.collision.CollidableInterfaceCompositeInterface
% import org.allbinary.game.identification.GameGroup
% import org.allbinary.game.identification.GroupInterface
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.logic.communication.log.ForcedLogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil

-module('GDWithAllBinaryCollidableBehavior').
-allbinary_package('org.allbinary.game.layer.special').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['CollidableBaseBehavior']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('CollidableBaseBehavior', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, conditionWIthGroupActions, undefined),
    erlang:put({This, 'IS_COLLISION_pGDWithAllBinaryCollidableBehavior'}, "isCollision"),
    ok.


new(CollidableBehavior, Collidable) when is_boolean(Collidable) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, CollidableBehavior, Collidable),
    This.

'$init'(This, CollidableBehavior, Collidable) when is_boolean(Collidable) ->
        'CollidableBaseBehavior':'$init'(This, Collidable),
        init_fields(This),
        erlang:put({This, conditionWIthGroupActions}, CollidableBehavior).

isCollision(This, OwnerLayer, CollisionLayer) ->
        try
        GdWithAllBinaryCollidableBehavior = ((erlang:get({CollisionLayer, '$class'})):getCollidableInferface(CollisionLayer)),
        case ((fun(Target_N66153) -> (erlang:get({Target_N66153, '$class'})):size(Target_N66153) end)(erlang:get({erlang:get({GdWithAllBinaryCollidableBehavior, conditionWIthGroupActions}), groupWithActionsList})) > 0) of
            true ->
            case (array:get(0, (erlang:get({OwnerLayer, '$class'})):getGroupInterface(OwnerLayer)) =/= array:get(0, (erlang:get({CollisionLayer, '$class'})):getGroupInterface(CollisionLayer))) of
                true ->
                case (OwnerLayer =/= CollisionLayer) of
                    true ->
                    throw({'$return', 'CollidableBaseBehavior':isCollision(This, OwnerLayer, CollisionLayer)});
                    false -> ok
                end;
                false -> ok
            end;
            false ->
            ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
collide(This, OwnerLayer, CollisionLayer) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N66435'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N66435'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N66435', indexOfGroup}, {local, ?MODULE, 'N66435', node}]] end,
        try
        try
        case (erlang:get({(CollisionLayer), '$class'})):isDestroyed((CollisionLayer)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        case (erlang:get({(OwnerLayer), '$class'})):isDestroyed((OwnerLayer)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        case ((fun(Target_N66542) -> (erlang:get({Target_N66542, '$class'})):size(Target_N66542) end)(erlang:get({erlang:get({This, conditionWIthGroupActions}), groupWithActionsList})) > 0) of
            true ->
            GroupInterfaceArray = (erlang:get({CollisionLayer, '$class'})):getGroupInterface(CollisionLayer),
            Size = array:size(GroupInterfaceArray),
            erlang:put({local, ?MODULE, 'N66435', indexOfGroup}, 0),
            erlang:put({local, ?MODULE, 'N66435', node}, undefined),
            lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N66435', indexOfGroup}, (fun(Target_N66765) -> (erlang:get({Target_N66765, '$class'})):indexOf(Target_N66765, array:get(Index, GroupInterfaceArray)) end)(erlang:get({erlang:get({This, conditionWIthGroupActions}), groupWithActionsList}))),
                case (erlang:get({local, ?MODULE, 'N66435', indexOfGroup}) >= 0) of
                    true ->
                    erlang:put({local, ?MODULE, 'N66435', node}, ((fun(Target_N66863) -> (erlang:get({Target_N66863, '$class'})):get(Target_N66863, erlang:get({local, ?MODULE, 'N66435', indexOfGroup})) end)(erlang:get({erlang:get({This, conditionWIthGroupActions}), actionForGroupsList})))),
                    TempGameLayerUtil = 'TempGameLayerUtil':getInstance(),
                    (erlang:get({TempGameLayerUtil, '$class'})):clear(TempGameLayerUtil),
                    erlang:put({TempGameLayerUtil, gameLayerArray}, array:set(0, OwnerLayer, erlang:get({TempGameLayerUtil, gameLayerArray}))),
                    erlang:put({TempGameLayerUtil, gameLayerArray}, array:set(1, CollisionLayer, erlang:get({TempGameLayerUtil, gameLayerArray}))),
                    (erlang:get({TempGameLayerUtil, '$class'})):clear2(TempGameLayerUtil);
                    false -> ok
                end
            end, allbinary_java:seq(0, Size - 1));
            false ->
            ok
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N66435'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

isCollisionInterface(This, OwnerLayer, CollidableInterfaceCompositeInterface) ->
        'ForcedLogUtil':log("No Longer Used", This),
        false.

% throws Exception
collideInterface(This, OwnerLayer, CollidableInterfaceCompositeInterface) ->
        'ForcedLogUtil':log("No Longer Used", This).

toString(This, OwnerLayer, CollisionLayer, StringBuilder) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67517'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67517'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N67517', size}]] end,
        try
        StringUtil = 'StringUtil':getInstance(),
        erlang:put({local, ?MODULE, 'N67517', size}, array:size((erlang:get({OwnerLayer, '$class'})):getGroupInterface(OwnerLayer))),
        lists:foreach(fun(Index) ->
            (erlang:get({StringBuilder, '$class'})):append(StringBuilder, (erlang:get({StringUtil, '$class'})):toString(StringUtil, array:get(Index, (erlang:get({OwnerLayer, '$class'})):getGroupInterface(OwnerLayer))))
        end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N67517', size}) - 1)),
        (erlang:get({StringBuilder, '$class'})):append(StringBuilder, " != "),
        erlang:put({local, ?MODULE, 'N67517', size}, array:size((erlang:get({CollisionLayer, '$class'})):getGroupInterface(CollisionLayer))),
        lists:foreach(fun(Index) ->
            (erlang:get({StringBuilder, '$class'})):append(StringBuilder, (erlang:get({StringUtil, '$class'})):toString(StringUtil, array:get(Index, (erlang:get({CollisionLayer, '$class'})):getGroupInterface(CollisionLayer))))
        end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N67517', size}) - 1)),
        (erlang:get({StringBuilder, '$class'})):toString(StringBuilder)
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67517'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

