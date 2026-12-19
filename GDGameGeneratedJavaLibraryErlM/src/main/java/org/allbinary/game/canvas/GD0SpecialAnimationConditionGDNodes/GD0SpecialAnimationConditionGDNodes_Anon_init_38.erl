%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0GDObjectsFactory.Bullet
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0GDObjectsFactory.Enemy

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_38').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDNode', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_38', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_20149_pGD0SpecialAnimationConditionGDNodes_Anon_init_38', undefined),
    ok.


new(Jarg0) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) ->
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_20149_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}, "Condition nodeId=N85685 - 20149 type=CollisionNP parameters=Bullet,Enemy,,,").

% throws Exception
process(This) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67935'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67935'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N67935', result}, {local, ?MODULE, 'N67935', index2}, {local, ?MODULE, 'N67935', index}]] end,
        try
        try
        'GDNode':processStats(This),
        erlang:put({local, ?MODULE, 'N67935', result}, false),
        GdGameLayerList2 = erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), 'BulletGDGameLayerList'}),
        EnemySize3 = (fun(Target_N68060) -> (erlang:get({Target_N68060, '$class'})):size(Target_N68060) end)(erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), 'EnemyGDGameLayerListOfList'})),
        lists:foreach(fun(EnemyIndex3) ->
            GdGameLayerList = ((fun(Target_N68135) -> (erlang:get({Target_N68135, '$class'})):get(Target_N68135, EnemyIndex3) end)(erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), 'EnemyGDGameLayerListOfList'}))),
            erlang:put({local, ?MODULE, 'N67935', index2}, 0),
            (fun Loop() -> case (erlang:get({local, ?MODULE, 'N67935', index2}) < (erlang:get({GdGameLayerList2, '$class'})):size(GdGameLayerList2)) of true ->
                InitialSize2 = (erlang:get({GdGameLayerList2, '$class'})):size(GdGameLayerList2),
                GameLayer2 = (erlang:get({GdGameLayerList2, '$class'})):get(GdGameLayerList2, erlang:get({local, ?MODULE, 'N67935', index2})),
                erlang:put({local, ?MODULE, 'N67935', index}, 0),
                (fun Loop() -> case (erlang:get({local, ?MODULE, 'N67935', index}) < (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of true ->
                    InitialSize = (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList),
                    GameLayer = (erlang:get({GdGameLayerList, '$class'})):get(GdGameLayerList, erlang:get({local, ?MODULE, 'N67935', index})),
                    case (fun(Target_N68522) -> (erlang:get({Target_N68522, '$class'})):isCollision(Target_N68522, GameLayer2, GameLayer) end)((erlang:get({GameLayer2, '$class'})):getCollidableInferface(GameLayer2)) of
                        true ->
                        case (erlang:get({GameLayer2, '$class'})):isDestroyed(GameLayer2) of
                            true ->
                            (fun(Target_N68597) -> (erlang:get({Target_N68597, '$class'})):putF(Target_N68597, allbinary_java:string_concat([erlang:get({This, 'CONDITION_AS_STRING_20149_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), " Collision not allowed is already destroyed"]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil})),
                            throw({'$return', erlang:get({local, ?MODULE, 'N67935', result})});
                            false -> ok
                        end,
                        erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), tempGameLayerArray}, array:set(0, GameLayer2, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), tempGameLayerArray}))),
                        erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), tempGameLayerArray}, array:set(1, GameLayer, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), tempGameLayerArray}))),
                        erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), tempGameLayerArray}, array:set(9, GameLayer2, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), tempGameLayerArray}))),
                        erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), tempGameLayerArray}, array:set(25, GameLayer, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), tempGameLayerArray}))),
                        erlang:put({local, ?MODULE, 'N67935', result}, true);
                        false -> ok
                    end,
                    case (InitialSize > (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of
                        true ->
                        erlang:put({local, ?MODULE, 'N67935', index}, erlang:get({local, ?MODULE, 'N67935', index}) - 1);
                        false -> ok
                    end,
                    erlang:put({local, ?MODULE, 'N67935', index}, erlang:get({local, ?MODULE, 'N67935', index}) + 1),
                    Loop();
                false -> ok end end)(),
                case (InitialSize2 > (erlang:get({GdGameLayerList2, '$class'})):size(GdGameLayerList2)) of
                    true ->
                    erlang:put({local, ?MODULE, 'N67935', index2}, erlang:get({local, ?MODULE, 'N67935', index2}) - 1);
                    false -> ok
                end,
                erlang:put({local, ?MODULE, 'N67935', index2}, erlang:get({local, ?MODULE, 'N67935', index2}) + 1),
                Loop();
            false -> ok end end)()
        end, allbinary_java:seq(0, EnemySize3 - 1)),
        'GDNode':processStatsE(This),
        erlang:get({local, ?MODULE, 'N67935', result})
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67935'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N69241'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N69241'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N69241', result}, {local, ?MODULE, 'N69241', index}]] end,
        try
        try
        'GDNode':processStats(This),
        erlang:put({local, ?MODULE, 'N69241', result}, false),
        GdGameLayerList2 = erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), 'BulletGDGameLayerList'}),
        EnemySize3 = (fun(Target_N69366) -> (erlang:get({Target_N69366, '$class'})):size(Target_N69366) end)(erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), 'EnemyGDGameLayerListOfList'})),
        lists:foreach(fun(EnemyIndex3) ->
            GdGameLayerList = ((fun(Target_N69441) -> (erlang:get({Target_N69441, '$class'})):get(Target_N69441, EnemyIndex3) end)(erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), 'EnemyGDGameLayerListOfList'}))),
            GameLayer2 = (erlang:get({GdGameLayerList2, '$class'})):get(GdGameLayerList2, Index3),
            erlang:put({local, ?MODULE, 'N69241', index}, 0),
            (fun Loop() -> case (erlang:get({local, ?MODULE, 'N69241', index}) < (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of true ->
                InitialSize = (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList),
                GameLayer = (erlang:get({GdGameLayerList, '$class'})):get(GdGameLayerList, erlang:get({local, ?MODULE, 'N69241', index})),
                case (fun(Target_N69747) -> (erlang:get({Target_N69747, '$class'})):isCollision(Target_N69747, GameLayer2, GameLayer) end)((erlang:get({GameLayer2, '$class'})):getCollidableInferface(GameLayer2)) of
                    true ->
                    case (erlang:get({GameLayer2, '$class'})):isDestroyed(GameLayer2) of
                        true ->
                        (fun(Target_N69822) -> (erlang:get({Target_N69822, '$class'})):putF(Target_N69822, allbinary_java:string_concat([erlang:get({This, 'CONDITION_AS_STRING_20149_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), " Collision not allowed is already destroyed"]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil})),
                        throw({'$return', erlang:get({local, ?MODULE, 'N69241', result})});
                        false -> ok
                    end,
                    erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), tempGameLayerArray}, array:set(0, GameLayer2, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), tempGameLayerArray}))),
                    erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), tempGameLayerArray}, array:set(1, GameLayer, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), tempGameLayerArray}))),
                    erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), tempGameLayerArray}, array:set(9, GameLayer2, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), tempGameLayerArray}))),
                    erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), tempGameLayerArray}, array:set(25, GameLayer, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), tempGameLayerArray}))),
                    erlang:put({local, ?MODULE, 'N69241', result}, true);
                    false -> ok
                end,
                case (InitialSize > (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of
                    true ->
                    erlang:put({local, ?MODULE, 'N69241', index}, erlang:get({local, ?MODULE, 'N69241', index}) - 1);
                    false -> ok
                end,
                erlang:put({local, ?MODULE, 'N69241', index}, erlang:get({local, ?MODULE, 'N69241', index}) + 1),
                Loop();
            false -> ok end end)()
        end, allbinary_java:seq(0, EnemySize3 - 1)),
        'GDNode':processStatsE(This),
        erlang:get({local, ?MODULE, 'N69241', result})
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N69241'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
processIndex(This, Argument1) ->
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) ->
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N70522'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N70522'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N70522', result}, {local, ?MODULE, 'N70522', gameLayerArray}]] end,
        try
        erlang:put({local, ?MODULE, 'N70522', gameLayerArray}, GameLayerArray),
        try
        erlang:put({local, ?MODULE, 'N70522', result}, false),
        try
            BulletGDGameLayerList = erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), 'BulletGDGameLayerList'}),
            case ((erlang:get({BulletGDGameLayerList, '$class'})):size(BulletGDGameLayerList) =:= 0) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            BulletGDGameLayer = (erlang:get({BulletGDGameLayerList, '$class'})):get(BulletGDGameLayerList, 0),
            Bullet = erlang:get({BulletGDGameLayer, gdObject}),
            SizeG25 = (fun(Target_N70835) -> (erlang:get({Target_N70835, '$class'})):size(Target_N70835) end)(erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), 'EnemyGDGameLayerListOfList'})),
            lists:foreach(fun(IndexG25) ->
                EnemyGDGameLayerList25 = (fun(Target_N70907) -> (erlang:get({Target_N70907, '$class'})):get(Target_N70907, IndexG25) end)(erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), 'EnemyGDGameLayerListOfList'})),
                case ((erlang:get({EnemyGDGameLayerList25, '$class'})):size(EnemyGDGameLayerList25) =:= 0) of
                    true ->
                    throw({'$return', false});
                    false -> ok
                end,
                EnemyGDGameLayer25 = (erlang:get({EnemyGDGameLayerList25, '$class'})):get(EnemyGDGameLayerList25, 0),
                Enemy25 = erlang:get({EnemyGDGameLayer25, gdObject}),
                case (fun(Target_N71168) -> (erlang:get({Target_N71168, '$class'})):isCollision(Target_N71168, EnemyGDGameLayer25, BulletGDGameLayer) end)((erlang:get({EnemyGDGameLayer25, '$class'})):getCollidableInferface(EnemyGDGameLayer25)) of
                    true ->
                    case (erlang:get({EnemyGDGameLayer25, '$class'})):isDestroyed(EnemyGDGameLayer25) of
                        true ->
                        (fun(Target_N71243) -> (erlang:get({Target_N71243, '$class'})):putF(Target_N71243, allbinary_java:string_concat([erlang:get({This, 'CONDITION_AS_STRING_20149_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), " GD Collision not allowed is already destroyed"]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil})),
                        throw({'$return', erlang:get({local, ?MODULE, 'N70522', result})});
                        false -> ok
                    end,
                    erlang:put({local, ?MODULE, 'N70522', gameLayerArray}, array:set(9, BulletGDGameLayer, erlang:get({local, ?MODULE, 'N70522', gameLayerArray}))), erlang:put({'$out_array', 'processGD', 1, 1}, erlang:get({local, ?MODULE, 'N70522', gameLayerArray})),
                    erlang:put({local, ?MODULE, 'N70522', gameLayerArray}, array:set(25, EnemyGDGameLayer25, erlang:get({local, ?MODULE, 'N70522', gameLayerArray}))), erlang:put({'$out_array', 'processGD', 1, 1}, erlang:get({local, ?MODULE, 'N70522', gameLayerArray})),
                    erlang:put({local, ?MODULE, 'N70522', result}, true);
                    false -> ok
                end
            end, allbinary_java:seq(0, SizeG25 - 1))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N71498) -> (erlang:get({Target_N71498, '$class'})):put(Target_N71498, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'CONDITION_AS_STRING_20149_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        erlang:get({local, ?MODULE, 'N70522', result})
        catch throw:{'$return', ReturnValue} -> ReturnValue
        after
            case erlang:get({'$out_array_taking', 'processGD', 1, 1}) of true -> ok; _ -> allbinary_java:publish_array_update(GameLayerArray, erlang:get({local, ?MODULE, 'N70522', gameLayerArray})) end,
            ok end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N70522'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
processGD(This, Argument1) ->
    'GDNode':processGD(This, Argument1).

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) ->
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) ->
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) ->
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) ->
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


