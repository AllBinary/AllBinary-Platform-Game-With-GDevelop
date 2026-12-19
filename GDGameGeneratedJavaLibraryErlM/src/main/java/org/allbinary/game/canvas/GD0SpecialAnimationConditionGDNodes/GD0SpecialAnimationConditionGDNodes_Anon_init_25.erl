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

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_25').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDNode', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, 'touchMotionGestureFactory_pGD0SpecialAnimationConditionGDNodes_Anon_init_25', undefined),
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_25', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_19564_pGD0SpecialAnimationConditionGDNodes_Anon_init_25', undefined),
    allbinary_java:init_field(This, 'released_pGD0SpecialAnimationConditionGDNodes_Anon_init_25', false),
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
        erlang:put({This, 'touchMotionGestureFactory_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}, 'TouchMotionGestureFactory':getInstance()),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_19564_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}, "Condition nodeId=N85100 - 19564 type=SourisBouton parameters=,Left,"),
        erlang:put({This, 'released_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}, true).

% throws Exception
process(This) ->
        'GDNode':processStats(This),
        (fun(Target_N67973) -> (erlang:get({Target_N67973, '$class'})):process(Target_N67973) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), 'NODE_19578'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), nodeArray}))),
        (fun(Target_N68031) -> (erlang:get({Target_N68031, '$class'})):process(Target_N68031) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), 'NODE_19592'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), nodeArray}))),
        (fun(Target_N68089) -> (erlang:get({Target_N68089, '$class'})):process(Target_N68089) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), 'NODE_19606'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), nodeArray}))),
        (fun(Target_N68147) -> (erlang:get({Target_N68147, '$class'})):process(Target_N68147) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), 'NODE_19620'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), nodeArray}))),
        (fun(Target_N68205) -> (erlang:get({Target_N68205, '$class'})):process(Target_N68205) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), 'NODE_19634'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), nodeArray}))),
        (fun(Target_N68263) -> (erlang:get({Target_N68263, '$class'})):process(Target_N68263) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), 'NODE_19652'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), nodeArray}))),
        (fun(Target_N68321) -> (erlang:get({Target_N68321, '$class'})):process(Target_N68321) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), 'NODE_19719'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), nodeArray}))),
        (fun(Target_N68379) -> (erlang:get({Target_N68379, '$class'})):process(Target_N68379) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), 'NODE_19786'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), nodeArray}))),
        true.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) ->
        try
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case ((erlang:get({MotionGestureEvent, '$class'})):getMotionGesture(MotionGestureEvent) =:= erlang:get({erlang:get({This, 'touchMotionGestureFactory_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), 'RELEASED'})) of
            true ->
            erlang:put({This, 'released_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}, true),
            throw({'$return', false});
            false -> ok
        end,
        case ((erlang:get({MotionGestureEvent, '$class'})):getMotionGesture(MotionGestureEvent) =:= erlang:get({erlang:get({This, 'touchMotionGestureFactory_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), 'PRESSED'})) of
            true ->
            erlang:put({This, 'released_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}, false);
            false -> ok
        end,
        case erlang:get({This, 'released_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        (fun(Target_N68747) -> (erlang:get({Target_N68747, '$class'})):processMotion(Target_N68747, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), 'NODE_19578'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), nodeArray}))),
        (fun(Target_N68824) -> (erlang:get({Target_N68824, '$class'})):processMotion(Target_N68824, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), 'NODE_19592'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), nodeArray}))),
        (fun(Target_N68901) -> (erlang:get({Target_N68901, '$class'})):processMotion(Target_N68901, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), 'NODE_19606'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), nodeArray}))),
        (fun(Target_N68978) -> (erlang:get({Target_N68978, '$class'})):processMotion(Target_N68978, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), 'NODE_19620'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), nodeArray}))),
        (fun(Target_N69055) -> (erlang:get({Target_N69055, '$class'})):processMotion(Target_N69055, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), 'NODE_19634'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), nodeArray}))),
        (fun(Target_N69132) -> (erlang:get({Target_N69132, '$class'})):processMotion(Target_N69132, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), 'NODE_19652'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), nodeArray}))),
        (fun(Target_N69209) -> (erlang:get({Target_N69209, '$class'})):processMotion(Target_N69209, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), 'NODE_19719'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), nodeArray}))),
        (fun(Target_N69286) -> (erlang:get({Target_N69286, '$class'})):processMotion(Target_N69286, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), 'NODE_19786'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), nodeArray}))),
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
processReleased(This) ->
        (erlang:get({This, '$class'})):processReleasedStats(This),
        (fun(Target_N69473) -> (erlang:get({Target_N69473, '$class'})):processReleased(Target_N69473) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), 'NODE_19578'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), nodeArray}))),
        (fun(Target_N69531) -> (erlang:get({Target_N69531, '$class'})):processReleased(Target_N69531) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), 'NODE_19592'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), nodeArray}))),
        (fun(Target_N69589) -> (erlang:get({Target_N69589, '$class'})):processReleased(Target_N69589) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), 'NODE_19606'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), nodeArray}))),
        (fun(Target_N69647) -> (erlang:get({Target_N69647, '$class'})):processReleased(Target_N69647) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), 'NODE_19620'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), nodeArray}))),
        (fun(Target_N69705) -> (erlang:get({Target_N69705, '$class'})):processReleased(Target_N69705) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), 'NODE_19634'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), nodeArray}))),
        (fun(Target_N69763) -> (erlang:get({Target_N69763, '$class'})):processReleased(Target_N69763) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), 'NODE_19652'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), nodeArray}))),
        (fun(Target_N69821) -> (erlang:get({Target_N69821, '$class'})):processReleased(Target_N69821) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), 'NODE_19719'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), nodeArray}))),
        (fun(Target_N69879) -> (erlang:get({Target_N69879, '$class'})):processReleased(Target_N69879) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), 'NODE_19786'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), nodeArray}))),
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) ->
        try
        try
            throw({'$return', (erlang:get({This, '$class'})):process(This)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N70020) -> (erlang:get({Target_N70020, '$class'})):put(Target_N70020, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'CONDITION_AS_STRING_19564_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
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


