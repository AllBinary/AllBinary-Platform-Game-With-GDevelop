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
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_28.GD0SpecialAnimationConditionGDNodes_Anon_init_28_Anon_init_1
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_28').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDNode', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, 'touchMotionGestureFactory_pGD0SpecialAnimationConditionGDNodes_Anon_init_28', undefined),
    allbinary_java:init_field(This, 'rectangleCollisionUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_28', undefined),
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_28', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_28', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_28', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_19724_pGD0SpecialAnimationConditionGDNodes_Anon_init_28', undefined),
    allbinary_java:init_field(This, 'runnable_pGD0SpecialAnimationConditionGDNodes_Anon_init_28', undefined),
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
        erlang:put({This, 'touchMotionGestureFactory_pGD0SpecialAnimationConditionGDNodes_Anon_init_28'}, 'TouchMotionGestureFactory':getInstance()),
        erlang:put({This, 'rectangleCollisionUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_28'}, 'RectangleCollisionUtil':getInstance()),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_28'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_28'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_28'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_19724_pGD0SpecialAnimationConditionGDNodes_Anon_init_28'}, "Condition nodeId=N85260 - 19724 type=SourisSurObjet parameters=Right,,yes,,"),
        erlang:put({This, 'runnable_pGD0SpecialAnimationConditionGDNodes_Anon_init_28'}, 'GD0SpecialAnimationConditionGDNodes_Anon_init_28_Anon_init_1':new()).

% throws Exception
process(This) ->
        'GDNode':processStats(This),
        erlang:put({This, currentRunnable}, erlang:get({This, 'runnable_pGD0SpecialAnimationConditionGDNodes_Anon_init_28'})),
        true.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N68190'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N68190'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N68190', gameLayer}]] end,
        try
        try
        'GDNode':processMotionStats(This, MotionGestureEvent),
        Size = (fun(Target_N68242) -> (erlang:get({Target_N68242, '$class'})):size(Target_N68242) end)(erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_28'}), 'RightGDGameLayerList'})),
        erlang:put({local, ?MODULE, 'N68190', gameLayer}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N68190', gameLayer}, (fun(Target_N68342) -> (erlang:get({Target_N68342, '$class'})):get(Target_N68342, Index) end)(erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_28'}), 'RightGDGameLayerList'}))),
            Point = (erlang:get({MotionGestureEvent, '$class'})):getCurrentPoint(MotionGestureEvent),
            case (fun(Target_N68452) -> (erlang:get({Target_N68452, '$class'})):isInside(Target_N68452, (fun(Target_N68472) -> (erlang:get({Target_N68472, '$class'})):getXP(Target_N68472) end)(erlang:get({local, ?MODULE, 'N68190', gameLayer})), ((fun(Target_N68492) -> (erlang:get({Target_N68492, '$class'})):getYP(Target_N68492) end)(erlang:get({local, ?MODULE, 'N68190', gameLayer})) - 2), (fun(Target_N68513) -> (erlang:get({Target_N68513, '$class'})):getX2(Target_N68513) end)(erlang:get({local, ?MODULE, 'N68190', gameLayer})), ((fun(Target_N68533) -> (erlang:get({Target_N68533, '$class'})):getY2(Target_N68533) end)(erlang:get({local, ?MODULE, 'N68190', gameLayer})) + 2), (erlang:get({Point, '$class'})):getX(Point), (erlang:get({Point, '$class'})):getY(Point)) end)(erlang:get({This, 'rectangleCollisionUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_28'})) of
                true ->
                case (LastMotionGestureInput =:= erlang:get({erlang:get({This, 'touchMotionGestureFactory_pGD0SpecialAnimationConditionGDNodes_Anon_init_28'}), 'PRESSED'})) of
                    true ->
                    throw({'$return', (erlang:get({This, '$class'})):process(This)});
                    false ->
                    case (LastMotionGestureInput =:= erlang:get({erlang:get({This, 'touchMotionGestureFactory_pGD0SpecialAnimationConditionGDNodes_Anon_init_28'}), 'RELEASED'})) of
                    true ->
                    (erlang:get({This, '$class'})):processReleased(This);
                    false -> ok
                end
                end;
                false ->
                (erlang:get({This, '$class'})):processReleased(This)
            end
        end, allbinary_java:seq(0, Size - 1)),
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N68190'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
processReleased(This) ->
        'GDNode':processReleasedStats(This),
        case (erlang:get({This, currentRunnable}) =/= 'NullRunnable':getInstance()) of
            true ->
            erlang:put({This, currentRunnable}, 'NullRunnable':getInstance()),
            (fun(Target_N69035) -> (erlang:get({Target_N69035, '$class'})):processReleased(Target_N69035) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_28'}), 'NODE_19743'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_28'}), nodeArray})));
            false ->
            ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) ->
        erlang:put({local, ?MODULE, 'N69140', gameLayerArray}, GameLayerArray),
        try
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N69151 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N69140', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -> ok; OutArray_N69163 -> erlang:put({local, ?MODULE, 'N69140', gameLayerArray}, OutArray_N69163), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N69163) end, OutArrayCall_N69151 end,
        try
            throw({'$return', (erlang:get({This, '$class'})):process(This)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N69216) -> (erlang:get({Target_N69216, '$class'})):put(Target_N69216, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'CONDITION_AS_STRING_19724_pGD0SpecialAnimationConditionGDNodes_Anon_init_28'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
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


