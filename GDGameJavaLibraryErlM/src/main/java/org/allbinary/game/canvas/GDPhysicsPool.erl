% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import java.util.ArrayList
% import org.jbox2d.collision.AABB
% import org.jbox2d.collision.Collision
% import org.jbox2d.collision.Distance
% import org.jbox2d.collision.TimeOfImpact
% import org.jbox2d.common.Mat22
% import org.jbox2d.common.Mat33
% import org.jbox2d.common.Rot
% import org.jbox2d.common.Vec2
% import org.jbox2d.common.Vec3
% import org.jbox2d.dynamics.World
% import org.jbox2d.dynamics.contacts.Contact
% import org.jbox2d.pooling.IDynamicStack
% import org.jbox2d.pooling.IWorldPool
% import org.jbox2d.pooling.normal.DefaultWorldPool

-module('GDPhysicsPool').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).
% implements IWorldPool
-allbinary_implements(['IWorldPool']).

init_fields(This) ->
    allbinary_java:rput({This,'pool_pGDPhysicsPool'}, 'DefaultWorldPool':new(allbinary_java:handout(allbinary_java:static_key('World', 'WORLD_POOL_SIZE')), allbinary_java:handout(allbinary_java:static_key('World', 'WORLD_POOL_CONTAINER_SIZE')))),
    allbinary_java:rput({This,'rotationStack_pGDPhysicsPool'}, 'ArrayList':new()),
    allbinary_java:rput({This,'vectorStack_pGDPhysicsPool'}, 'ArrayList':new()),
    allbinary_java:init_field(This, 'rotations_pGDPhysicsPool', 0),
    allbinary_java:init_field(This, 'vectors_pGDPhysicsPool', 0),
    ok.

'$fields'() -> ['pool_pGDPhysicsPool', 'rotationStack_pGDPhysicsPool', 'vectorStack_pGDPhysicsPool', 'rotations_pGDPhysicsPool', 'vectors_pGDPhysicsPool'].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


step(This, World, Seconds, VelocityIterations, PositionIterations) when is_number(Seconds), is_integer(VelocityIterations), is_integer(PositionIterations) ->
        StartRotations = erlang:get({This, 'rotations_pGDPhysicsPool'}),
        StartVectors = erlang:get({This, 'vectors_pGDPhysicsPool'}),
        (erlang:get({World, '$class'})):step(World, Seconds, VelocityIterations, PositionIterations),
        case (erlang:get({This, 'rotations_pGDPhysicsPool'}) > StartRotations) of
            true ->
            (erlang:get({This, '$class'})):pushRot(This, (((erlang:get({This, 'rotations_pGDPhysicsPool'}) - StartRotations) + 16#80000000) band 16#FFFFFFFF - 16#80000000));
            false -> ok
        end,
        case (erlang:get({This, 'vectors_pGDPhysicsPool'}) > StartVectors) of
            true ->
            (erlang:get({This, '$class'})):pushVec2(This, (((erlang:get({This, 'vectors_pGDPhysicsPool'}) - StartVectors) + 16#80000000) band 16#FFFFFFFF - 16#80000000));
            false -> ok
        end.

popRot(This) ->
        case (erlang:get({This, 'rotations_pGDPhysicsPool'}) =:= (fun(Target_N66665) -> (erlang:get({Target_N66665, '$class'})):size(Target_N66665) end)(erlang:get({This, 'rotationStack_pGDPhysicsPool'}))) of
            true ->
            (fun(Target_N66693) -> (erlang:get({Target_N66693, '$class'})):add(Target_N66693, 'Rot':new()) end)(erlang:get({This, 'rotationStack_pGDPhysicsPool'}));
            false -> ok
        end,
        (fun(Target_N66734) -> (erlang:get({Target_N66734, '$class'})):get(Target_N66734, allbinary_java:first(erlang:get({This, 'rotations_pGDPhysicsPool'}), erlang:put({This, 'rotations_pGDPhysicsPool'}, ((erlang:get({This, 'rotations_pGDPhysicsPool'}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)))) end)(erlang:get({This, 'rotationStack_pGDPhysicsPool'})).

pushRot(This, Count) when is_integer(Count) ->
        case ((Count < 0) orelse (Count > erlang:get({This, 'rotations_pGDPhysicsPool'}))) of
            true ->
            erlang:error({'IllegalArgumentException', "Rotation pool underflow"});
            false -> ok
        end,
        erlang:put({This, 'rotations_pGDPhysicsPool'}, (((erlang:get({This, 'rotations_pGDPhysicsPool'}) - Count) + 16#80000000) band 16#FFFFFFFF - 16#80000000)).

popVec2(This) ->
        case (erlang:get({This, 'vectors_pGDPhysicsPool'}) =:= (fun(Target_N66977) -> (erlang:get({Target_N66977, '$class'})):size(Target_N66977) end)(erlang:get({This, 'vectorStack_pGDPhysicsPool'}))) of
            true ->
            (fun(Target_N67005) -> (erlang:get({Target_N67005, '$class'})):add(Target_N67005, 'Vec2':new()) end)(erlang:get({This, 'vectorStack_pGDPhysicsPool'}));
            false -> ok
        end,
        (fun(Target_N67046) -> (erlang:get({Target_N67046, '$class'})):get(Target_N67046, allbinary_java:first(erlang:get({This, 'vectors_pGDPhysicsPool'}), erlang:put({This, 'vectors_pGDPhysicsPool'}, ((erlang:get({This, 'vectors_pGDPhysicsPool'}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)))) end)(erlang:get({This, 'vectorStack_pGDPhysicsPool'})).

popVec2Array(This, Count) when is_integer(Count) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67107'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67107'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N67107', values}]] end,
        try
        erlang:put({local, ?MODULE, 'N67107', values}, array:new(Count, {default, undefined})),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N67107', values}, allbinary_java:rc_set(Index, (erlang:get({This, '$class'})):popVec2(This), erlang:get({local, ?MODULE, 'N67107', values})))
        end, allbinary_java:seq(0, Count - 1)),
        allbinary_java:handout({local, ?MODULE, 'N67107', values})
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67107'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

pushVec2(This, Count) when is_integer(Count) ->
        case ((Count < 0) orelse (Count > erlang:get({This, 'vectors_pGDPhysicsPool'}))) of
            true ->
            erlang:error({'IllegalArgumentException', "Vector pool underflow"});
            false -> ok
        end,
        erlang:put({This, 'vectors_pGDPhysicsPool'}, (((erlang:get({This, 'vectors_pGDPhysicsPool'}) - Count) + 16#80000000) band 16#FFFFFFFF - 16#80000000)).

getPolyContactStack(This) ->
        (fun(Target_N67524) -> (erlang:get({Target_N67524, '$class'})):getPolyContactStack(Target_N67524) end)(erlang:get({This, 'pool_pGDPhysicsPool'})).

getCircleContactStack(This) ->
        (fun(Target_N67588) -> (erlang:get({Target_N67588, '$class'})):getCircleContactStack(Target_N67588) end)(erlang:get({This, 'pool_pGDPhysicsPool'})).

getPolyCircleContactStack(This) ->
        (fun(Target_N67652) -> (erlang:get({Target_N67652, '$class'})):getPolyCircleContactStack(Target_N67652) end)(erlang:get({This, 'pool_pGDPhysicsPool'})).

getEdgeCircleContactStack(This) ->
        (fun(Target_N67716) -> (erlang:get({Target_N67716, '$class'})):getEdgeCircleContactStack(Target_N67716) end)(erlang:get({This, 'pool_pGDPhysicsPool'})).

getEdgePolyContactStack(This) ->
        (fun(Target_N67780) -> (erlang:get({Target_N67780, '$class'})):getEdgePolyContactStack(Target_N67780) end)(erlang:get({This, 'pool_pGDPhysicsPool'})).

getChainCircleContactStack(This) ->
        (fun(Target_N67844) -> (erlang:get({Target_N67844, '$class'})):getChainCircleContactStack(Target_N67844) end)(erlang:get({This, 'pool_pGDPhysicsPool'})).

getChainPolyContactStack(This) ->
        (fun(Target_N67908) -> (erlang:get({Target_N67908, '$class'})):getChainPolyContactStack(Target_N67908) end)(erlang:get({This, 'pool_pGDPhysicsPool'})).

popVec3(This) ->
        (fun(Target_N67972) -> (erlang:get({Target_N67972, '$class'})):popVec3(Target_N67972) end)(erlang:get({This, 'pool_pGDPhysicsPool'})).

popVec3Array(This, Count) when is_integer(Count) ->
        (fun(Target_N68025) -> (erlang:get({Target_N68025, '$class'})):popVec3Array(Target_N68025, Count) end)(erlang:get({This, 'pool_pGDPhysicsPool'})).

pushVec3(This, Count) when is_integer(Count) ->
        (fun(Target_N68117) -> (erlang:get({Target_N68117, '$class'})):pushVec3(Target_N68117, Count) end)(erlang:get({This, 'pool_pGDPhysicsPool'})).

popMat22(This) ->
        (fun(Target_N68199) -> (erlang:get({Target_N68199, '$class'})):popMat22(Target_N68199) end)(erlang:get({This, 'pool_pGDPhysicsPool'})).

popMat22Array(This, Count) when is_integer(Count) ->
        (fun(Target_N68252) -> (erlang:get({Target_N68252, '$class'})):popMat22Array(Target_N68252, Count) end)(erlang:get({This, 'pool_pGDPhysicsPool'})).

pushMat22(This, Count) when is_integer(Count) ->
        (fun(Target_N68344) -> (erlang:get({Target_N68344, '$class'})):pushMat22(Target_N68344, Count) end)(erlang:get({This, 'pool_pGDPhysicsPool'})).

popMat33(This) ->
        (fun(Target_N68426) -> (erlang:get({Target_N68426, '$class'})):popMat33(Target_N68426) end)(erlang:get({This, 'pool_pGDPhysicsPool'})).

pushMat33(This, Count) when is_integer(Count) ->
        (fun(Target_N68479) -> (erlang:get({Target_N68479, '$class'})):pushMat33(Target_N68479, Count) end)(erlang:get({This, 'pool_pGDPhysicsPool'})).

popAABB(This) ->
        (fun(Target_N68561) -> (erlang:get({Target_N68561, '$class'})):popAABB(Target_N68561) end)(erlang:get({This, 'pool_pGDPhysicsPool'})).

popAABBArray(This, Count) when is_integer(Count) ->
        (fun(Target_N68614) -> (erlang:get({Target_N68614, '$class'})):popAABBArray(Target_N68614, Count) end)(erlang:get({This, 'pool_pGDPhysicsPool'})).

pushAABB(This, Count) when is_integer(Count) ->
        (fun(Target_N68706) -> (erlang:get({Target_N68706, '$class'})):pushAABB(Target_N68706, Count) end)(erlang:get({This, 'pool_pGDPhysicsPool'})).

getCollision(This) ->
        (fun(Target_N68788) -> (erlang:get({Target_N68788, '$class'})):getCollision(Target_N68788) end)(erlang:get({This, 'pool_pGDPhysicsPool'})).

getTimeOfImpact(This) ->
        (fun(Target_N68841) -> (erlang:get({Target_N68841, '$class'})):getTimeOfImpact(Target_N68841) end)(erlang:get({This, 'pool_pGDPhysicsPool'})).

getDistance(This) ->
        (fun(Target_N68894) -> (erlang:get({Target_N68894, '$class'})):getDistance(Target_N68894) end)(erlang:get({This, 'pool_pGDPhysicsPool'})).

getFloatArray(This, Count) when is_integer(Count) ->
        (fun(Target_N68947) -> (erlang:get({Target_N68947, '$class'})):getFloatArray(Target_N68947, Count) end)(erlang:get({This, 'pool_pGDPhysicsPool'})).

getIntArray(This, Count) when is_integer(Count) ->
        (fun(Target_N69035) -> (erlang:get({Target_N69035, '$class'})):getIntArray(Target_N69035, Count) end)(erlang:get({This, 'pool_pGDPhysicsPool'})).

getVec2Array(This, Count) when is_integer(Count) ->
        (fun(Target_N69123) -> (erlang:get({Target_N69123, '$class'})):getVec2Array(Target_N69123, Count) end)(erlang:get({This, 'pool_pGDPhysicsPool'})).

