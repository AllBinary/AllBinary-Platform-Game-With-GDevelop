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

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_35').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDNode', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_35', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_35', undefined),
    allbinary_java:init_field(This, 'gdExtensionGDNodes_pGD0SpecialAnimationConditionGDNodes_Anon_init_35', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_35', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_19992_pGD0SpecialAnimationConditionGDNodes_Anon_init_35', undefined),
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
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_35'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_35'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'gdExtensionGDNodes_pGD0SpecialAnimationConditionGDNodes_Anon_init_35'}, 'GDExtensionGDNodes':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_35'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_19992_pGD0SpecialAnimationConditionGDNodes_Anon_init_35'}, "Condition nodeId=N85528 - 19992 type=PosX parameters=Ship,<,this.gdUtil.SceneWindowWidth() - 50,").

% throws Exception
process(This) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67932'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67932'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N67932', 'ShipGDGameLayer'}, {local, ?MODULE, 'N67932', 'Ship'}]] end,
        try
        try
        'GDNode':processStats(This),
        Size = (fun(Target_N67973) -> (erlang:get({Target_N67973, '$class'})):size(Target_N67973) end)(erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_35'}), 'ShipGDGameLayerList'})),
        erlang:put({local, ?MODULE, 'N67932', 'ShipGDGameLayer'}, undefined),
        erlang:put({local, ?MODULE, 'N67932', 'Ship'}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N67932', 'ShipGDGameLayer'}, (fun(Target_N68096) -> (erlang:get({Target_N68096, '$class'})):get(Target_N68096, Index) end)(erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_35'}), 'ShipGDGameLayerList'}))),
            erlang:put({local, ?MODULE, 'N67932', 'Ship'}, erlang:get({erlang:get({local, ?MODULE, 'N67932', 'ShipGDGameLayer'}), gdObject})),
            case ((fun(Target_N68185) -> (erlang:get({Target_N68185, '$class'})):getXP(Target_N68185) end)(erlang:get({local, ?MODULE, 'N67932', 'ShipGDGameLayer'})) < ((fun(Target_N68205) -> (erlang:get({Target_N68205, '$class'})):'SceneWindowWidth'(Target_N68205) end)(erlang:get({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_35'})) - 50)) of
                true ->
                throw({'$return', true});
                false -> ok
            end
        end, allbinary_java:seq(0, Size - 1)),
        'GDNode':processStatsE(This),
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67932'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) ->
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) ->
        erlang:put({local, ?MODULE, 'N68529', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68540 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68529', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -> ok; OutArray_N68552 -> erlang:put({local, ?MODULE, 'N68529', gameLayerArray}, OutArray_N68552), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68552) end, OutArrayCall_N68540 end,
        try
            case true of
                true ->
                erlang:error({'RuntimeException'});
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N68614) -> (erlang:get({Target_N68614, '$class'})):put(Target_N68614, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'CONDITION_AS_STRING_19992_pGD0SpecialAnimationConditionGDNodes_Anon_init_35'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        false;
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


