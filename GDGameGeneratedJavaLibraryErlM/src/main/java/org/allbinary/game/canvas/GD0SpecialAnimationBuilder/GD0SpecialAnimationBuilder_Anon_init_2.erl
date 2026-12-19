%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationBuilder
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.input.GameInputProcessorUtil
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.event.DisplayChangeEvent
% import org.allbinary.graphics.displayable.event.DisplayChangeEventHandler
% import org.allbinary.graphics.displayable.event.DisplayChangeEventListener
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDInitialVariables
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.SmallBasicColorCacheFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.graphics.displayable.MyCanvas
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener
% import org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.thread.NullRunnable
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationBuilder
% import org.allbinary.game.canvas.GDGameGlobals

-module('GD0SpecialAnimationBuilder_Anon_init_2').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationBuilder').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDNode', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationBuilder_Anon_init_2', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationBuilder_Anon_init_2', undefined),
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
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationBuilder_Anon_init_2'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationBuilder_Anon_init_2'}, 'GDGameGlobals':getInstance()).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) ->
        (fun(Target_N67335) -> (erlang:get({Target_N67335, '$class'})):processMotion(Target_N67335, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationBuilder_Anon_init_2'}), 'NODE_19564'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationBuilder_Anon_init_2'}), nodeArray}))).

% throws Exception
processReleased(This) ->
        (fun(Target_N67495) -> (erlang:get({Target_N67495, '$class'})):processReleased(Target_N67495) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationBuilder_Anon_init_2'}), 'NODE_19564'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationBuilder_Anon_init_2'}), nodeArray}))).


