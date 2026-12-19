%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_26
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
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_26
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GDGameGlobals

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_26').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ABRunnable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ABRunnable', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1', undefined),
    allbinary_java:init_field(This, 'logUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1', undefined),
    allbinary_java:init_field(This, 'commonStrings_pGD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1', undefined),
    allbinary_java:init_field(This, 'gdNodeStatsFactory_pGD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1', undefined),
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1', undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'ABRunnable':'$init'(This),
        init_fields(This),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'logUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1'}, 'LogUtil':getInstance()),
        erlang:put({This, 'commonStrings_pGD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1'}, 'CommonStrings':getInstance()),
        erlang:put({This, 'gdNodeStatsFactory_pGD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1'}, 'GDNodeStatsFactory':getInstance()),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1'}, 'GDGameGlobals':getInstance()).

run(This) ->
        try
            (fun(Target_N68016) -> (erlang:get({Target_N68016, '$class'})):push(Target_N68016, 0, 19657) end)(erlang:get({This, 'gdNodeStatsFactory_pGD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1'})),
            (fun(Target_N68054) -> (erlang:get({Target_N68054, '$class'})):process(Target_N68054) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1'}), 'NODE_19676'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1'}), nodeArray}))),
            (fun(Target_N68112) -> (erlang:get({Target_N68112, '$class'})):push(Target_N68112, 1, 19657) end)(erlang:get({This, 'gdNodeStatsFactory_pGD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1'}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N68158) -> (erlang:get({Target_N68158, '$class'})):put(Target_N68158, allbinary_java:string_concat([erlang:get({erlang:get({This, 'commonStrings_pGD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1'}), 'EXCEPTION_LABEL'}), "Runnable"]), This, erlang:get({erlang:get({This, 'commonStrings_pGD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1'}), 'RUN'}), E) end)(erlang:get({This, 'logUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1'}))
        end.


