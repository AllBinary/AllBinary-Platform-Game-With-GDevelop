<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>%layoutName=Phase1
% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.input.event.RawKeyEventHandler
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.form.GDFormInputProcessor
% import org.allbinary.game.layout.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDNodeStats
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.color.BasicColorSetUtil
% import org.allbinary.graphics.displayable.MyCanvas
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.input.motion.gesture.observer.MovedMotionGesturesHandler
% import org.allbinary.input.motion.gesture.observer.ScrolledMotionGesturesHandler
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig

-module('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDSpecialAnimation']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDSpecialAnimation', Function, Arguments).

static_init() -&gt;
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) -&gt;
    erlang:put({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}, 'NullUtil':getInstance()),
    erlang:put({This, 'arrayUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}, 'ArrayUtil':getInstance()),
    erlang:put({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}, 'PointFactory':getInstance()),
    erlang:put({This, 'rectangleCollisionUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}, 'RectangleCollisionUtil':getInstance()),
    erlang:put({This, 'gameTickTimeDelayHelper_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}, 'GameTickTimeDelayHelperFactory':getInstance()),
    erlang:put({This, 'gdNodeStatsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}, 'GDNodeStatsFactory':getInstance()),
    erlang:put({This, 'stringBuilder_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}, 'StringMaker':new()),
    erlang:put({This, 'gdNodes_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}, (fun(Target_N67843) -&gt; (erlang:get({Target_N67843, '$class'})):getOrCreateInstance(Target_N67843, 0) end)('GDNodeUtil':getInstance())),
    erlang:put({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'gdGlobalsSpecialAnimation_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}, 'GDGlobalsSpecialAnimation':getInstance()),
    allbinary_java:init_field(This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation', undefined),
    allbinary_java:init_field(This, 'builder_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation', undefined),
    erlang:put({This, 'touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}, 'TouchMotionGestureFactory':getInstance()),
    erlang:put({This, 'clear_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}, false),
    ok.


% throws Exception
getInstance(AbCanvas, AllBinaryGameLayerManager) -&gt;
        AbToGBUtil = 'ABToGBUtil':getInstance(),
        erlang:put({AbToGBUtil, abCanvas}, AbCanvas),
        erlang:put({AbToGBUtil, allBinaryGameLayerManager}, AllBinaryGameLayerManager),
        case (erlang:get(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true -&gt;
            erlang:put(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation', instance), 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation':new());
            false -&gt;
            MyInstance = erlang:get(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation', instance)),
            (erlang:get({MyInstance, '$class'})):reinitInstances(MyInstance)
        end,
        erlang:get(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation', instance)).

getInstance() -&gt;
        erlang:get(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation', instance)).

new() -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) -&gt;
    'GDSpecialAnimation':'$init'(This),
    init_fields(This),
        (fun(Target_N68252) -&gt; (erlang:get({Target_N68252, '$class'})):putF(Target_N68252, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        Scale = erlang:get({'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil':getInstance(), scale}),
        ScaleLayout = 1,
        ScaleTouchButtons = 1.0,
        (fun(Target_N68449) -&gt; (erlang:get({Target_N68449, '$class'})):reset(Target_N68449) end)(erlang:get({This, 'gdNodeStatsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'})),
        erlang:put({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals':getInstanceOrCreate()),
        'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory':getInstanceOrCreate(),
        erlang:put({This, 'builder_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder':new()),
        (fun(Target_N68564) -&gt; (erlang:get({Target_N68564, '$class'})):log(Target_N68564, erlang:get({This, 'stringBuilder_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), This) end)(erlang:get({This, 'gdNodeStatsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'})),
        (fun(Target_N68608) -&gt; (erlang:get({Target_N68608, '$class'})):putF(Target_N68608, erlang:get({erlang:get({This, commonStrings}), 'END'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})).

% throws Exception
processMotionEvents(This) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N68686'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N68686'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N68686', motionEventSize}, {local, ?MODULE, 'N68686', motionGestureEvent}, {local, ?MODULE, 'N68686', motionGestureInput}, {local, ?MODULE, 'N68686', pressedAlready}]] end,
        try
        MotionEventList = array:get(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), processingMotionEventListIndex}), erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), motionEventListOfList})),
        erlang:put({local, ?MODULE, 'N68686', motionEventSize}, (erlang:get({MotionEventList, '$class'})):size(MotionEventList)),
        erlang:put({local, ?MODULE, 'N68686', motionGestureEvent}, undefined),
        erlang:put({local, ?MODULE, 'N68686', motionGestureInput}, undefined),
        erlang:put({local, ?MODULE, 'N68686', pressedAlready}, false),
        try lists:foreach(fun(Index) -&gt;
            erlang:put({local, ?MODULE, 'N68686', motionGestureEvent}, (erlang:get({MotionEventList, '$class'})):get(MotionEventList, Index)),
            erlang:put({local, ?MODULE, 'N68686', motionGestureInput}, (fun(Target_N68981) -&gt; (erlang:get({Target_N68981, '$class'})):getMotionGesture(Target_N68981) end)(erlang:get({local, ?MODULE, 'N68686', motionGestureEvent}))),
            case (erlang:get({local, ?MODULE, 'N68686', motionGestureInput}) =:= erlang:get({erlang:get({This, 'touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'PRESSED'})) of
                true -&gt;
                erlang:put({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), lastMotionGestureInput}, erlang:get({local, ?MODULE, 'N68686', motionGestureInput})),
                erlang:put({local, ?MODULE, 'N68686', pressedAlready}, true);
                false -&gt;
                case (erlang:get({local, ?MODULE, 'N68686', motionGestureInput}) =:= erlang:get({erlang:get({This, 'touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'RELEASED'})) of
                true -&gt;
                case erlang:get({local, ?MODULE, 'N68686', pressedAlready}) of
                    true -&gt;
                    erlang:put({local, ?MODULE, 'N68686', motionEventSize}, Index),
                    throw('$break');
                    false -&gt; ok
                end,
                erlang:put({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), lastMotionGestureInput}, erlang:get({local, ?MODULE, 'N68686', motionGestureInput}));
                false -&gt; ok
            end
            end,
            (fun(Target_N69228) -&gt; (erlang:get({Target_N69228, '$class'})):processMotion(Target_N69228, erlang:get({local, ?MODULE, 'N68686', motionGestureEvent}), erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), lastMotionGestureInput})) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), lastPointGDNode})),
            (fun(Target_N69293) -&gt; (erlang:get({Target_N69293, '$class'})):processMotion(Target_N69293, erlang:get({local, ?MODULE, 'N68686', motionGestureEvent}), erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), lastMotionGestureInput})) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text>})),
            case (erlang:get({local, ?MODULE, 'N68686', motionGestureInput}) =:= erlang:get({erlang:get({This, 'touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'RELEASED'})) of
                true -&gt;
                (fun(Target_N69398) -&gt; (erlang:get({Target_N69398, '$class'})):processReleased(Target_N69398) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text>}));
                false -&gt; ok
            end
        end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N68686', motionEventSize}) - 1)) catch throw:'$break' -&gt; ok end,
        lists:foreach(fun(Index) -&gt;
            (erlang:get({MotionEventList, '$class'})):removeAt(MotionEventList, 0)
        end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N68686', motionEventSize}) - 1)),
        ScrollingMotionEventList = array:get(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), processingMotionEventListIndex}), erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), scrollingMotionEventListOfList})),
        erlang:put({local, ?MODULE, 'N68686', motionEventSize}, (erlang:get({ScrollingMotionEventList, '$class'})):size(ScrollingMotionEventList)),
        erlang:put({local, ?MODULE, 'N68686', pressedAlready}, false),
        try lists:foreach(fun(Index) -&gt;
            erlang:put({local, ?MODULE, 'N68686', motionGestureEvent}, (erlang:get({ScrollingMotionEventList, '$class'})):get(ScrollingMotionEventList, Index)),
            erlang:put({local, ?MODULE, 'N68686', motionGestureInput}, (fun(Target_N69821) -&gt; (erlang:get({Target_N69821, '$class'})):getMotionGesture(Target_N69821) end)(erlang:get({local, ?MODULE, 'N68686', motionGestureEvent}))),
            case (erlang:get({local, ?MODULE, 'N68686', motionGestureInput}) =:= erlang:get({erlang:get({This, 'touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'PRESSED'})) of
                true -&gt;
                erlang:put({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), lastMotionGestureInput}, erlang:get({local, ?MODULE, 'N68686', motionGestureInput})),
                erlang:put({local, ?MODULE, 'N68686', pressedAlready}, true);
                false -&gt;
                case (erlang:get({local, ?MODULE, 'N68686', motionGestureInput}) =:= erlang:get({erlang:get({This, 'touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'RELEASED'})) of
                true -&gt;
                case erlang:get({local, ?MODULE, 'N68686', pressedAlready}) of
                    true -&gt;
                    erlang:put({local, ?MODULE, 'N68686', motionEventSize}, Index),
                    throw('$break');
                    false -&gt; ok
                end,
                erlang:put({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), lastScrollingMotionGestureInput}, erlang:get({local, ?MODULE, 'N68686', motionGestureInput}));
                false -&gt; ok
            end
            end
        end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N68686', motionEventSize}) - 1)) catch throw:'$break' -&gt; ok end,
        lists:foreach(fun(Index) -&gt;
            (erlang:get({ScrollingMotionEventList, '$class'})):removeAt(ScrollingMotionEventList, 0)
        end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N68686', motionEventSize}) - 1))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N68686'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

process(This) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N70260'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N70260'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N70260', size}, {local, ?MODULE, 'N70260', gameLayer}, {local, ?MODULE, 'N70260', gameLayer}, {local, ?MODULE, 'N70260', gameLayer}, {local, ?MODULE, 'N70260', gameLayer}, {local, ?MODULE, 'N70260', gameLayer}, {local, ?MODULE, 'N70260', removeList}, {local, ?MODULE, 'N70260', gdGameLayer}, {local, ?MODULE, 'N70260', gameLayer}, {local, ?MODULE, 'N70260', gameLayer}, {local, ?MODULE, 'N70260', gameLayer}, {local, ?MODULE, 'N70260', gameLayer}, {local, ?MODULE, 'N70260', gameLayer}, {local, ?MODULE, 'N70260', gameLayer}, {local, ?MODULE, 'N70260', removeList}, {local, ?MODULE, 'N70260', gdGameLayer}, {local, ?MODULE, 'N70260', gameLayer}, {local, ?MODULE, 'N70260', gameLayer}, {local, ?MODULE, 'N70260', gameLayer}, {local, ?MODULE, 'N70260', gameLayer}, {local, ?MODULE, 'N70260', gameLayer}]] end,
        try
        try
            (fun(Target_N70279) -&gt; (erlang:get({Target_N70279, '$class'})):loop(Target_N70279) end)(erlang:get({erlang:get({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), globalsGameTickTimeDelayHelper})),
            case (erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), processingMotionEventListIndex}) =:= 0) of
                true -&gt;
                erlang:put({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), processingMotionEventListIndex}, 1),
                erlang:put({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), inUseMotionEventListIndex}, 0);
                false -&gt;
                erlang:put({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), processingMotionEventListIndex}, 0),
                erlang:put({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), inUseMotionEventListIndex}, 1)
            end,
            case (erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), processingScrollingMotionEventListIndex}) =:= 0) of
                true -&gt;
                erlang:put({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), processingScrollingMotionEventListIndex}, 1),
                erlang:put({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), inUseScrollingMotionEventListIndex}, 0);
                false -&gt;
                erlang:put({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), processingScrollingMotionEventListIndex}, 0),
                erlang:put({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), inUseScrollingMotionEventListIndex}, 1)
            end,
            (erlang:get({This, '$class'})):processMotionEvents(This),
            (fun(Target_N70677) -&gt; (erlang:get({Target_N70677, '$class'})):process(Target_N70677) end)(erlang:get({This, 'gdNodes_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'})),
            (fun(Target_N70700) -&gt; (erlang:get({Target_N70700, '$class'})):process(Target_N70700, erlang:get({erlang:get({erlang:get({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), globalsGameTickTimeDelayHelper}), timeDelta})) end)(erlang:get({This, 'gdGlobalsSpecialAnimation_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'})),
            (fun(Target_N70753) -&gt; (erlang:get({Target_N70753, '$class'})):process(Target_N70753) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[3]),2)) - 65536"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), nodeArray}))),
            (fun(Target_N70811) -&gt; (erlang:get({Target_N70811, '$class'})):process(Target_N70811) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[4]),2)) - 65536"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), nodeArray}))),
            (fun(Target_N70869) -&gt; (erlang:get({Target_N70869, '$class'})):process(Target_N70869) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[201]),2)) - 65536"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), nodeArray}))),
            (fun(Target_N70927) -&gt; (erlang:get({Target_N70927, '$class'})):process(Target_N70927) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[203]),2)) - 65536"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), nodeArray}))),
            (fun(Target_N70985) -&gt; (erlang:get({Target_N70985, '$class'})):process(Target_N70985) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[213]),2)) - 65536"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), nodeArray}))),
            (fun(Target_N71043) -&gt; (erlang:get({Target_N71043, '$class'})):process(Target_N71043) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[224]),2)) - 65536"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), nodeArray}))),
            (fun(Target_N71101) -&gt; (erlang:get({Target_N71101, '$class'})):process(Target_N71101) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[361]),2)) - 65536"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), nodeArray}))),
            (fun(Target_N71159) -&gt; (erlang:get({Target_N71159, '$class'})):process(Target_N71159) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[371]),2)) - 65536"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), nodeArray}))),
            (fun(Target_N71217) -&gt; (erlang:get({Target_N71217, '$class'})):process(Target_N71217) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[381]),2)) - 65536"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), nodeArray}))),
            (fun(Target_N71275) -&gt; (erlang:get({Target_N71275, '$class'})):process(Target_N71275) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[391]),2)) - 65536"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), nodeArray}))),
            (fun(Target_N71333) -&gt; (erlang:get({Target_N71333, '$class'})):process(Target_N71333) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[401]),2)) - 65536"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), nodeArray}))),
            (fun(Target_N71391) -&gt; (erlang:get({Target_N71391, '$class'})):process(Target_N71391) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[411]),2)) - 65536"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), nodeArray}))),
            (fun(Target_N71449) -&gt; (erlang:get({Target_N71449, '$class'})):process(Target_N71449) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[412]),2)) - 65536"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), nodeArray}))),
            (fun(Target_N71507) -&gt; (erlang:get({Target_N71507, '$class'})):process(Target_N71507) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[463]),2)) - 65536"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), nodeArray}))),
            (fun(Target_N71565) -&gt; (erlang:get({Target_N71565, '$class'})):process(Target_N71565) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[464]),2)) - 65536"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), nodeArray}))),
            (fun(Target_N71623) -&gt; (erlang:get({Target_N71623, '$class'})):process(Target_N71623) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[472]),2)) - 65536"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), nodeArray}))),
            (fun(Target_N71681) -&gt; (erlang:get({Target_N71681, '$class'})):process(Target_N71681) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[480]),2)) - 65536"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), nodeArray}))),
            (fun(Target_N71739) -&gt; (erlang:get({Target_N71739, '$class'})):process(Target_N71739) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[497]),2)) - 65536"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), nodeArray}))),
            (fun(Target_N71797) -&gt; (erlang:get({Target_N71797, '$class'})):process(Target_N71797) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[498]),2)) - 65536"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), nodeArray}))),
            (fun(Target_N71855) -&gt; (erlang:get({Target_N71855, '$class'})):process(Target_N71855) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[521]),2)) - 65536"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), nodeArray}))),
            (fun(Target_N71913) -&gt; (erlang:get({Target_N71913, '$class'})):process(Target_N71913) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[540]),2)) - 65536"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), nodeArray}))),
            (fun(Target_N71971) -&gt; (erlang:get({Target_N71971, '$class'})):process(Target_N71971) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[555]),2)) - 65536"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), nodeArray}))),
            (fun(Target_N72029) -&gt; (erlang:get({Target_N72029, '$class'})):process(Target_N72029) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[565]),2)) - 65536"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), nodeArray}))),
            (fun(Target_N72087) -&gt; (erlang:get({Target_N72087, '$class'})):process(Target_N72087) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[566]),2)) - 65536"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), nodeArray}))),
            (fun(Target_N72145) -&gt; (erlang:get({Target_N72145, '$class'})):process(Target_N72145) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[580]),2)) - 65536"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), nodeArray}))),
            (fun(Target_N72203) -&gt; (erlang:get({Target_N72203, '$class'})):process(Target_N72203) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[599]),2)) - 65536"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), nodeArray}))),
            (fun(Target_N72261) -&gt; (erlang:get({Target_N72261, '$class'})):process(Target_N72261) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[600]),2)) - 65536"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), nodeArray}))),
            (fun(Target_N72319) -&gt; (erlang:get({Target_N72319, '$class'})):process(Target_N72319) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[613]),2)) - 65536"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), nodeArray}))),
            (fun(Target_N72377) -&gt; (erlang:get({Target_N72377, '$class'})):process(Target_N72377) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[627]),2)) - 65536"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), nodeArray}))),
            (fun(Target_N72435) -&gt; (erlang:get({Target_N72435, '$class'})):process(Target_N72435) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[650]),2)) - 65536"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), nodeArray}))),
            (fun(Target_N72493) -&gt; (erlang:get({Target_N72493, '$class'})):process(Target_N72493) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[651]),2)) - 65536"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), nodeArray}))),
            (fun(Target_N72551) -&gt; (erlang:get({Target_N72551, '$class'})):process(Target_N72551) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[661]),2)) - 65536"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), nodeArray}))),
            (fun(Target_N72609) -&gt; (erlang:get({Target_N72609, '$class'})):process(Target_N72609) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[662]),2)) - 65536"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), nodeArray}))),
            (fun(Target_N72667) -&gt; (erlang:get({Target_N72667, '$class'})):process(Target_N72667) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[667]),2)) - 65536"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), nodeArray}))),
            (fun(Target_N72725) -&gt; (erlang:get({Target_N72725, '$class'})):process(Target_N72725) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[669]),2)) - 65536"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), nodeArray}))),
            (fun(Target_N72783) -&gt; (erlang:get({Target_N72783, '$class'})):process(Target_N72783) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[677]),2)) - 65536"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), nodeArray}))),
            (fun(Target_N72841) -&gt; (erlang:get({Target_N72841, '$class'})):process(Target_N72841) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[678]),2)) - 65536"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), nodeArray}))),
            erlang:put({local, ?MODULE, 'N70260', size}, 0),
            case (erlang:get({erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList'}), objectArray}) =/= erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NULL_OBJECT_ARRAY'})) of
                true -&gt;
                erlang:put({local, ?MODULE, 'N70260', size}, (fun(Target_N72997) -&gt; (erlang:get({Target_N72997, '$class'})):size(Target_N72997) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList'}))),
                erlang:put({local, ?MODULE, 'N70260', gameLayer}, undefined),
                lists:foreach(fun(Index) -&gt;
                    erlang:put({local, ?MODULE, 'N70260', gameLayer}, ((fun(Target_N73086) -&gt; (erlang:get({Target_N73086, '$class'})):get(Target_N73086, Index) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList'})))),
                    (fun(Target_N73139) -&gt; (erlang:get({Target_N73139, '$class'})):process(Target_N73139, erlang:get({erlang:get({erlang:get({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), globalsGameTickTimeDelayHelper}), timeDelta})) end)(erlang:get({local, ?MODULE, 'N70260', gameLayer})),
                    (fun(Target_N73189) -&gt; (erlang:get({Target_N73189, '$class'})):animate(Target_N73189, erlang:get({erlang:get({erlang:get({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), globalsGameTickTimeDelayHelper}), timeDelta})) end)(erlang:get({local, ?MODULE, 'N70260', gameLayer}))
                end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N70260', size}) - 1));
                false -&gt; ok
            end,
            case (erlang:get({erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList'}), objectArray}) =/= erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NULL_OBJECT_ARRAY'})) of
                true -&gt;
                erlang:put({local, ?MODULE, 'N70260', size}, (fun(Target_N73379) -&gt; (erlang:get({Target_N73379, '$class'})):size(Target_N73379) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList'}))),
                erlang:put({local, ?MODULE, 'N70260', gameLayer}, undefined),
                lists:foreach(fun(Index) -&gt;
                    erlang:put({local, ?MODULE, 'N70260', gameLayer}, ((fun(Target_N73468) -&gt; (erlang:get({Target_N73468, '$class'})):get(Target_N73468, Index) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList'})))),
                    (fun(Target_N73521) -&gt; (erlang:get({Target_N73521, '$class'})):process(Target_N73521, erlang:get({erlang:get({erlang:get({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), globalsGameTickTimeDelayHelper}), timeDelta})) end)(erlang:get({local, ?MODULE, 'N70260', gameLayer})),
                    (fun(Target_N73571) -&gt; (erlang:get({Target_N73571, '$class'})):animate(Target_N73571, erlang:get({erlang:get({erlang:get({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), globalsGameTickTimeDelayHelper}), timeDelta})) end)(erlang:get({local, ?MODULE, 'N70260', gameLayer}))
                end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N70260', size}) - 1));
                false -&gt; ok
            end,
            case (erlang:get({erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList'}), objectArray}) =/= erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NULL_OBJECT_ARRAY'})) of
                true -&gt;
                erlang:put({local, ?MODULE, 'N70260', size}, (fun(Target_N73761) -&gt; (erlang:get({Target_N73761, '$class'})):size(Target_N73761) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList'}))),
                erlang:put({local, ?MODULE, 'N70260', gameLayer}, undefined),
                lists:foreach(fun(Index) -&gt;
                    erlang:put({local, ?MODULE, 'N70260', gameLayer}, ((fun(Target_N73850) -&gt; (erlang:get({Target_N73850, '$class'})):get(Target_N73850, Index) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList'})))),
                    (fun(Target_N73903) -&gt; (erlang:get({Target_N73903, '$class'})):process(Target_N73903, erlang:get({erlang:get({erlang:get({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), globalsGameTickTimeDelayHelper}), timeDelta})) end)(erlang:get({local, ?MODULE, 'N70260', gameLayer})),
                    (fun(Target_N73953) -&gt; (erlang:get({Target_N73953, '$class'})):animate(Target_N73953, erlang:get({erlang:get({erlang:get({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), globalsGameTickTimeDelayHelper}), timeDelta})) end)(erlang:get({local, ?MODULE, 'N70260', gameLayer}))
                end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N70260', size}) - 1));
                false -&gt; ok
            end,
            case (erlang:get({erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList'}), objectArray}) =/= erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NULL_OBJECT_ARRAY'})) of
                true -&gt;
                erlang:put({local, ?MODULE, 'N70260', size}, (fun(Target_N74143) -&gt; (erlang:get({Target_N74143, '$class'})):size(Target_N74143) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList'}))),
                erlang:put({local, ?MODULE, 'N70260', gameLayer}, undefined),
                lists:foreach(fun(Index) -&gt;
                    erlang:put({local, ?MODULE, 'N70260', gameLayer}, ((fun(Target_N74232) -&gt; (erlang:get({Target_N74232, '$class'})):get(Target_N74232, Index) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList'})))),
                    (fun(Target_N74285) -&gt; (erlang:get({Target_N74285, '$class'})):process(Target_N74285, erlang:get({erlang:get({erlang:get({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), globalsGameTickTimeDelayHelper}), timeDelta})) end)(erlang:get({local, ?MODULE, 'N70260', gameLayer})),
                    (fun(Target_N74335) -&gt; (erlang:get({Target_N74335, '$class'})):animate(Target_N74335, erlang:get({erlang:get({erlang:get({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), globalsGameTickTimeDelayHelper}), timeDelta})) end)(erlang:get({local, ?MODULE, 'N70260', gameLayer}))
                end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N70260', size}) - 1));
                false -&gt; ok
            end,
            case (erlang:get({erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList'}), objectArray}) =/= erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NULL_OBJECT_ARRAY'})) of
                true -&gt;
                erlang:put({local, ?MODULE, 'N70260', size}, (fun(Target_N74525) -&gt; (erlang:get({Target_N74525, '$class'})):size(Target_N74525) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList'}))),
                erlang:put({local, ?MODULE, 'N70260', gameLayer}, undefined),
                lists:foreach(fun(Index) -&gt;
                    erlang:put({local, ?MODULE, 'N70260', gameLayer}, ((fun(Target_N74614) -&gt; (erlang:get({Target_N74614, '$class'})):get(Target_N74614, Index) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList'})))),
                    (fun(Target_N74667) -&gt; (erlang:get({Target_N74667, '$class'})):process(Target_N74667, erlang:get({erlang:get({erlang:get({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), globalsGameTickTimeDelayHelper}), timeDelta})) end)(erlang:get({local, ?MODULE, 'N70260', gameLayer})),
                    (fun(Target_N74717) -&gt; (erlang:get({Target_N74717, '$class'})):animate(Target_N74717, erlang:get({erlang:get({erlang:get({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), globalsGameTickTimeDelayHelper}), timeDelta})) end)(erlang:get({local, ?MODULE, 'N70260', gameLayer}))
                end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N70260', size}) - 1));
                false -&gt; ok
            end,
            case (erlang:get({erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList'}), objectArray}) =/= erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NULL_OBJECT_ARRAY'})) of
                true -&gt;
                erlang:put({local, ?MODULE, 'N70260', removeList}, 'BasicArrayListD':new()),
                erlang:put({local, ?MODULE, 'N70260', size}, (fun(Target_N74957) -&gt; (erlang:get({Target_N74957, '$class'})):size(Target_N74957) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList'}))),
                lists:foreach(fun(Index) -&gt;
                    case (fun(Target_N74997) -&gt; (erlang:get({Target_N74997, '$class'})):process(Target_N74997, erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList'}), Index, erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), graphics})) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), destroyOutsideBehavior})) of
                        true -&gt;
                        (fun(Target_N75081) -&gt; (erlang:get({Target_N75081, '$class'})):add(Target_N75081, (fun(Target_N75098) -&gt; (erlang:get({Target_N75098, '$class'})):get(Target_N75098, Index) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList'}))) end)(erlang:get({local, ?MODULE, 'N70260', removeList}));
                        false -&gt; ok
                    end
                end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N70260', size}) - 1)),
                erlang:put({local, ?MODULE, 'N70260', gdGameLayer}, undefined),
                lists:foreach(fun(Index) -&gt;
                    erlang:put({local, ?MODULE, 'N70260', gdGameLayer}, (fun(Target_N75269) -&gt; (erlang:get({Target_N75269, '$class'})):get(Target_N75269, Index) end)(erlang:get({local, ?MODULE, 'N70260', removeList}))),
                    (fun(Target_N75310) -&gt; (erlang:get({Target_N75310, '$class'})):setDestroyed(Target_N75310, true) end)(erlang:get({local, ?MODULE, 'N70260', gdGameLayer}))
                end, allbinary_java:seq(0, (fun(Target_N75352) -&gt; (erlang:get({Target_N75352, '$class'})):size(Target_N75352) end)(erlang:get({local, ?MODULE, 'N70260', removeList})) - 1)),
                erlang:put({local, ?MODULE, 'N70260', size}, (fun(Target_N75427) -&gt; (erlang:get({Target_N75427, '$class'})):size(Target_N75427) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList'}))),
                erlang:put({local, ?MODULE, 'N70260', gameLayer}, undefined),
                lists:foreach(fun(Index) -&gt;
                    erlang:put({local, ?MODULE, 'N70260', gameLayer}, ((fun(Target_N75512) -&gt; (erlang:get({Target_N75512, '$class'})):get(Target_N75512, Index) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList'})))),
                    (fun(Target_N75565) -&gt; (erlang:get({Target_N75565, '$class'})):process(Target_N75565, erlang:get({erlang:get({erlang:get({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), globalsGameTickTimeDelayHelper}), timeDelta})) end)(erlang:get({local, ?MODULE, 'N70260', gameLayer})),
                    (fun(Target_N75615) -&gt; (erlang:get({Target_N75615, '$class'})):animate(Target_N75615, erlang:get({erlang:get({erlang:get({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), globalsGameTickTimeDelayHelper}), timeDelta})) end)(erlang:get({local, ?MODULE, 'N70260', gameLayer}))
                end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N70260', size}) - 1));
                false -&gt; ok
            end,
            case (erlang:get({erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList'}), objectArray}) =/= erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NULL_OBJECT_ARRAY'})) of
                true -&gt;
                erlang:put({local, ?MODULE, 'N70260', size}, (fun(Target_N75805) -&gt; (erlang:get({Target_N75805, '$class'})):size(Target_N75805) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList'}))),
                erlang:put({local, ?MODULE, 'N70260', gameLayer}, undefined),
                lists:foreach(fun(Index) -&gt;
                    erlang:put({local, ?MODULE, 'N70260', gameLayer}, ((fun(Target_N75894) -&gt; (erlang:get({Target_N75894, '$class'})):get(Target_N75894, Index) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList'})))),
                    (fun(Target_N75947) -&gt; (erlang:get({Target_N75947, '$class'})):process(Target_N75947, erlang:get({erlang:get({erlang:get({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), globalsGameTickTimeDelayHelper}), timeDelta})) end)(erlang:get({local, ?MODULE, 'N70260', gameLayer})),
                    (fun(Target_N75997) -&gt; (erlang:get({Target_N75997, '$class'})):animate(Target_N75997, erlang:get({erlang:get({erlang:get({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), globalsGameTickTimeDelayHelper}), timeDelta})) end)(erlang:get({local, ?MODULE, 'N70260', gameLayer}))
                end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N70260', size}) - 1));
                false -&gt; ok
            end,
            case (erlang:get({erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList'}), objectArray}) =/= erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NULL_OBJECT_ARRAY'})) of
                true -&gt;
                erlang:put({local, ?MODULE, 'N70260', size}, (fun(Target_N76187) -&gt; (erlang:get({Target_N76187, '$class'})):size(Target_N76187) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList'}))),
                erlang:put({local, ?MODULE, 'N70260', gameLayer}, undefined),
                lists:foreach(fun(Index) -&gt;
                    erlang:put({local, ?MODULE, 'N70260', gameLayer}, ((fun(Target_N76276) -&gt; (erlang:get({Target_N76276, '$class'})):get(Target_N76276, Index) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList'})))),
                    (fun(Target_N76329) -&gt; (erlang:get({Target_N76329, '$class'})):process(Target_N76329, erlang:get({erlang:get({erlang:get({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), globalsGameTickTimeDelayHelper}), timeDelta})) end)(erlang:get({local, ?MODULE, 'N70260', gameLayer})),
                    (fun(Target_N76379) -&gt; (erlang:get({Target_N76379, '$class'})):animate(Target_N76379, erlang:get({erlang:get({erlang:get({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), globalsGameTickTimeDelayHelper}), timeDelta})) end)(erlang:get({local, ?MODULE, 'N70260', gameLayer}))
                end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N70260', size}) - 1));
                false -&gt; ok
            end,
            case (erlang:get({erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList'}), objectArray}) =/= erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NULL_OBJECT_ARRAY'})) of
                true -&gt;
                erlang:put({local, ?MODULE, 'N70260', size}, (fun(Target_N76569) -&gt; (erlang:get({Target_N76569, '$class'})):size(Target_N76569) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList'}))),
                erlang:put({local, ?MODULE, 'N70260', gameLayer}, undefined),
                lists:foreach(fun(Index) -&gt;
                    erlang:put({local, ?MODULE, 'N70260', gameLayer}, ((fun(Target_N76658) -&gt; (erlang:get({Target_N76658, '$class'})):get(Target_N76658, Index) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList'})))),
                    (fun(Target_N76711) -&gt; (erlang:get({Target_N76711, '$class'})):process(Target_N76711, erlang:get({erlang:get({erlang:get({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), globalsGameTickTimeDelayHelper}), timeDelta})) end)(erlang:get({local, ?MODULE, 'N70260', gameLayer})),
                    (fun(Target_N76761) -&gt; (erlang:get({Target_N76761, '$class'})):animate(Target_N76761, erlang:get({erlang:get({erlang:get({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), globalsGameTickTimeDelayHelper}), timeDelta})) end)(erlang:get({local, ?MODULE, 'N70260', gameLayer}))
                end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N70260', size}) - 1));
                false -&gt; ok
            end,
            case (erlang:get({erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList'}), objectArray}) =/= erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NULL_OBJECT_ARRAY'})) of
                true -&gt;
                erlang:put({local, ?MODULE, 'N70260', size}, (fun(Target_N76951) -&gt; (erlang:get({Target_N76951, '$class'})):size(Target_N76951) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList'}))),
                erlang:put({local, ?MODULE, 'N70260', gameLayer}, undefined),
                lists:foreach(fun(Index) -&gt;
                    erlang:put({local, ?MODULE, 'N70260', gameLayer}, ((fun(Target_N77040) -&gt; (erlang:get({Target_N77040, '$class'})):get(Target_N77040, Index) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList'})))),
                    (fun(Target_N77093) -&gt; (erlang:get({Target_N77093, '$class'})):process(Target_N77093, erlang:get({erlang:get({erlang:get({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), globalsGameTickTimeDelayHelper}), timeDelta})) end)(erlang:get({local, ?MODULE, 'N70260', gameLayer})),
                    (fun(Target_N77143) -&gt; (erlang:get({Target_N77143, '$class'})):animate(Target_N77143, erlang:get({erlang:get({erlang:get({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), globalsGameTickTimeDelayHelper}), timeDelta})) end)(erlang:get({local, ?MODULE, 'N70260', gameLayer}))
                end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N70260', size}) - 1));
                false -&gt; ok
            end,
            case (erlang:get({erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList'}), objectArray}) =/= erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NULL_OBJECT_ARRAY'})) of
                true -&gt;
                erlang:put({local, ?MODULE, 'N70260', size}, (fun(Target_N77333) -&gt; (erlang:get({Target_N77333, '$class'})):size(Target_N77333) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList'}))),
                erlang:put({local, ?MODULE, 'N70260', gameLayer}, undefined),
                lists:foreach(fun(Index) -&gt;
                    erlang:put({local, ?MODULE, 'N70260', gameLayer}, ((fun(Target_N77422) -&gt; (erlang:get({Target_N77422, '$class'})):get(Target_N77422, Index) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList'})))),
                    (fun(Target_N77475) -&gt; (erlang:get({Target_N77475, '$class'})):process(Target_N77475, erlang:get({erlang:get({erlang:get({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), globalsGameTickTimeDelayHelper}), timeDelta})) end)(erlang:get({local, ?MODULE, 'N70260', gameLayer})),
                    (fun(Target_N77525) -&gt; (erlang:get({Target_N77525, '$class'})):animate(Target_N77525, erlang:get({erlang:get({erlang:get({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), globalsGameTickTimeDelayHelper}), timeDelta})) end)(erlang:get({local, ?MODULE, 'N70260', gameLayer}))
                end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N70260', size}) - 1));
                false -&gt; ok
            end,
            case (erlang:get({erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList'}), objectArray}) =/= erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NULL_OBJECT_ARRAY'})) of
                true -&gt;
                erlang:put({local, ?MODULE, 'N70260', removeList}, 'BasicArrayListD':new()),
                erlang:put({local, ?MODULE, 'N70260', size}, (fun(Target_N77765) -&gt; (erlang:get({Target_N77765, '$class'})):size(Target_N77765) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList'}))),
                lists:foreach(fun(Index) -&gt;
                    case (fun(Target_N77805) -&gt; (erlang:get({Target_N77805, '$class'})):process(Target_N77805, erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList'}), Index, erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), graphics})) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), destroyOutsideBehavior})) of
                        true -&gt;
                        (fun(Target_N77889) -&gt; (erlang:get({Target_N77889, '$class'})):add(Target_N77889, (fun(Target_N77906) -&gt; (erlang:get({Target_N77906, '$class'})):get(Target_N77906, Index) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList'}))) end)(erlang:get({local, ?MODULE, 'N70260', removeList}));
                        false -&gt; ok
                    end
                end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N70260', size}) - 1)),
                erlang:put({local, ?MODULE, 'N70260', gdGameLayer}, undefined),
                lists:foreach(fun(Index) -&gt;
                    erlang:put({local, ?MODULE, 'N70260', gdGameLayer}, (fun(Target_N78077) -&gt; (erlang:get({Target_N78077, '$class'})):get(Target_N78077, Index) end)(erlang:get({local, ?MODULE, 'N70260', removeList}))),
                    (fun(Target_N78118) -&gt; (erlang:get({Target_N78118, '$class'})):setDestroyed(Target_N78118, true) end)(erlang:get({local, ?MODULE, 'N70260', gdGameLayer}))
                end, allbinary_java:seq(0, (fun(Target_N78160) -&gt; (erlang:get({Target_N78160, '$class'})):size(Target_N78160) end)(erlang:get({local, ?MODULE, 'N70260', removeList})) - 1)),
                erlang:put({local, ?MODULE, 'N70260', size}, (fun(Target_N78235) -&gt; (erlang:get({Target_N78235, '$class'})):size(Target_N78235) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList'}))),
                erlang:put({local, ?MODULE, 'N70260', gameLayer}, undefined),
                lists:foreach(fun(Index) -&gt;
                    erlang:put({local, ?MODULE, 'N70260', gameLayer}, ((fun(Target_N78320) -&gt; (erlang:get({Target_N78320, '$class'})):get(Target_N78320, Index) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList'})))),
                    (fun(Target_N78373) -&gt; (erlang:get({Target_N78373, '$class'})):process(Target_N78373, erlang:get({erlang:get({erlang:get({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), globalsGameTickTimeDelayHelper}), timeDelta})) end)(erlang:get({local, ?MODULE, 'N70260', gameLayer})),
                    (fun(Target_N78423) -&gt; (erlang:get({Target_N78423, '$class'})):animate(Target_N78423, erlang:get({erlang:get({erlang:get({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), globalsGameTickTimeDelayHelper}), timeDelta})) end)(erlang:get({local, ?MODULE, 'N70260', gameLayer}))
                end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N70260', size}) - 1));
                false -&gt; ok
            end,
            case (erlang:get({erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList'}), objectArray}) =/= erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NULL_OBJECT_ARRAY'})) of
                true -&gt;
                erlang:put({local, ?MODULE, 'N70260', size}, (fun(Target_N78613) -&gt; (erlang:get({Target_N78613, '$class'})):size(Target_N78613) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList'}))),
                erlang:put({local, ?MODULE, 'N70260', gameLayer}, undefined),
                lists:foreach(fun(Index) -&gt;
                    erlang:put({local, ?MODULE, 'N70260', gameLayer}, ((fun(Target_N78702) -&gt; (erlang:get({Target_N78702, '$class'})):get(Target_N78702, Index) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList'})))),
                    (fun(Target_N78755) -&gt; (erlang:get({Target_N78755, '$class'})):process(Target_N78755, erlang:get({erlang:get({erlang:get({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), globalsGameTickTimeDelayHelper}), timeDelta})) end)(erlang:get({local, ?MODULE, 'N70260', gameLayer})),
                    (fun(Target_N78805) -&gt; (erlang:get({Target_N78805, '$class'})):animate(Target_N78805, erlang:get({erlang:get({erlang:get({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), globalsGameTickTimeDelayHelper}), timeDelta})) end)(erlang:get({local, ?MODULE, 'N70260', gameLayer}))
                end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N70260', size}) - 1));
                false -&gt; ok
            end,
            case (erlang:get({erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList'}), objectArray}) =/= erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NULL_OBJECT_ARRAY'})) of
                true -&gt;
                erlang:put({local, ?MODULE, 'N70260', size}, (fun(Target_N78995) -&gt; (erlang:get({Target_N78995, '$class'})):size(Target_N78995) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList'}))),
                erlang:put({local, ?MODULE, 'N70260', gameLayer}, undefined),
                lists:foreach(fun(Index) -&gt;
                    erlang:put({local, ?MODULE, 'N70260', gameLayer}, ((fun(Target_N79084) -&gt; (erlang:get({Target_N79084, '$class'})):get(Target_N79084, Index) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList'})))),
                    (fun(Target_N79137) -&gt; (erlang:get({Target_N79137, '$class'})):process(Target_N79137, erlang:get({erlang:get({erlang:get({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), globalsGameTickTimeDelayHelper}), timeDelta})) end)(erlang:get({local, ?MODULE, 'N70260', gameLayer})),
                    (fun(Target_N79187) -&gt; (erlang:get({Target_N79187, '$class'})):animate(Target_N79187, erlang:get({erlang:get({erlang:get({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), globalsGameTickTimeDelayHelper}), timeDelta})) end)(erlang:get({local, ?MODULE, 'N70260', gameLayer}))
                end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N70260', size}) - 1));
                false -&gt; ok
            end,
            case (erlang:get({erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList'}), objectArray}) =/= erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NULL_OBJECT_ARRAY'})) of
                true -&gt;
                erlang:put({local, ?MODULE, 'N70260', size}, (fun(Target_N79377) -&gt; (erlang:get({Target_N79377, '$class'})):size(Target_N79377) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList'}))),
                erlang:put({local, ?MODULE, 'N70260', gameLayer}, undefined),
                lists:foreach(fun(Index) -&gt;
                    erlang:put({local, ?MODULE, 'N70260', gameLayer}, ((fun(Target_N79466) -&gt; (erlang:get({Target_N79466, '$class'})):get(Target_N79466, Index) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList'})))),
                    (fun(Target_N79519) -&gt; (erlang:get({Target_N79519, '$class'})):process(Target_N79519, erlang:get({erlang:get({erlang:get({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), globalsGameTickTimeDelayHelper}), timeDelta})) end)(erlang:get({local, ?MODULE, 'N70260', gameLayer})),
                    (fun(Target_N79569) -&gt; (erlang:get({Target_N79569, '$class'})):animate(Target_N79569, erlang:get({erlang:get({erlang:get({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), globalsGameTickTimeDelayHelper}), timeDelta})) end)(erlang:get({local, ?MODULE, 'N70260', gameLayer}))
                end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N70260', size}) - 1));
                false -&gt; ok
            end,
            case (erlang:get({erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList'}), objectArray}) =/= erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NULL_OBJECT_ARRAY'})) of
                true -&gt;
                erlang:put({local, ?MODULE, 'N70260', size}, (fun(Target_N79759) -&gt; (erlang:get({Target_N79759, '$class'})):size(Target_N79759) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList'}))),
                erlang:put({local, ?MODULE, 'N70260', gameLayer}, undefined),
                lists:foreach(fun(Index) -&gt;
                    erlang:put({local, ?MODULE, 'N70260', gameLayer}, ((fun(Target_N79848) -&gt; (erlang:get({Target_N79848, '$class'})):get(Target_N79848, Index) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList'})))),
                    (fun(Target_N79901) -&gt; (erlang:get({Target_N79901, '$class'})):process(Target_N79901, erlang:get({erlang:get({erlang:get({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), globalsGameTickTimeDelayHelper}), timeDelta})) end)(erlang:get({local, ?MODULE, 'N70260', gameLayer})),
                    (fun(Target_N79951) -&gt; (erlang:get({Target_N79951, '$class'})):animate(Target_N79951, erlang:get({erlang:get({erlang:get({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), globalsGameTickTimeDelayHelper}), timeDelta})) end)(erlang:get({local, ?MODULE, 'N70260', gameLayer}))
                end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N70260', size}) - 1));
                false -&gt; ok
            end,
            erlang:put({erlang:get({erlang:get({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), globalsGameTickTimeDelayHelper}), lastStartTime}, erlang:get({erlang:get({This, 'gameTickTimeDelayHelper_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), startTime}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N80137) -&gt; (erlang:get({Target_N80137, '$class'})):put(Target_N80137, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N70260'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

paint(This, Graphics, X, Y) when is_integer(X), is_integer(Y) -&gt;
        BasicColorUtil = 'BasicColorSetUtil':getInstance(),
        (erlang:get({BasicColorUtil, '$class'})):setBasicColorP3(BasicColorUtil, Graphics, erlang:get({'BasicColorFactory':getInstance(), 'RED'}), (fun(Target_N80373) -&gt; (erlang:get({Target_N80373, '$class'})):intValue(Target_N80373) end)(erlang:get({'BasicColorFactory':getInstance(), 'RED'}))),
        (erlang:get({This, '$class'})):textObjectText5(This, X, Y),
        (erlang:get({This, '$class'})):textObjectText6(This, X, Y),
        (erlang:get({This, '$class'})):textObjectText7(This, X, Y),
        (erlang:get({This, '$class'})):textObjectText8(This, X, Y);
paint(This, Argument1, Argument2, Argument3) -&gt;
    'GDSpecialAnimation':paint(This, Argument1, Argument2, Argument3).

textObjectText5(This, X, Y) when is_integer(X), is_integer(Y) -&gt;
        </xsl:text><xsl:value-of select="$name14"/><xsl:text>Size = (fun(Target_N80649) -&gt; (erlang:get({Target_N80649, '$class'})):size(Target_N80649) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleList'})),
        case (</xsl:text><xsl:value-of select="$name14"/><xsl:text>Size =/= 0) of
            true -&gt;
            </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayer = (fun(Target_N80734) -&gt; (erlang:get({Target_N80734, '$class'})):get(Target_N80734, 0) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList'})),
            </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDobject = erlang:get({</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayer, gdObject}),
            </xsl:text><xsl:value-of select="$name14"/><xsl:text>X = (X + erlang:get({</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDobject, xP})),
            </xsl:text><xsl:value-of select="$name14"/><xsl:text>Y = (Y + erlang:get({</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDobject, yP})),
            </xsl:text><xsl:value-of select="$name14"/><xsl:text>Rectangle = 'GameRectangle':new((fun(Target_N81021) -&gt; (erlang:get({Target_N81021, '$class'})):createXY(Target_N81021, </xsl:text><xsl:value-of select="$name14"/><xsl:text>X, </xsl:text><xsl:value-of select="$name14"/><xsl:text>Y) end)(erlang:get({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'})), (erlang:get({</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDobject, '$class'})):'Width'(</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDobject, erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), graphics})), (erlang:get({</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDobject, '$class'})):'Height'(</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDobject, erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), graphics}))),
            (fun(Target_N81161) -&gt; (erlang:get({Target_N81161, '$class'})):add(Target_N81161, </xsl:text><xsl:value-of select="$name14"/><xsl:text>Rectangle) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleList'}));
            false -&gt; ok
        end;
textObjectText5(This, Argument1, Argument2) -&gt;
    'GDSpecialAnimation':textObjectText5(This, Argument1, Argument2).

textObjectText6(This, X, Y) when is_integer(X), is_integer(Y) -&gt;
        </xsl:text><xsl:value-of select="$name11"/><xsl:text>Size = (fun(Target_N81293) -&gt; (erlang:get({Target_N81293, '$class'})):size(Target_N81293) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleList'})),
        case (</xsl:text><xsl:value-of select="$name11"/><xsl:text>Size =/= 0) of
            true -&gt;
            </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayer = (fun(Target_N81378) -&gt; (erlang:get({Target_N81378, '$class'})):get(Target_N81378, 0) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList'})),
            </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDobject = erlang:get({</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayer, gdObject}),
            </xsl:text><xsl:value-of select="$name11"/><xsl:text>X = (X + erlang:get({</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDobject, xP})),
            </xsl:text><xsl:value-of select="$name11"/><xsl:text>Y = (Y + erlang:get({</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDobject, yP})),
            </xsl:text><xsl:value-of select="$name11"/><xsl:text>Rectangle = 'GameRectangle':new((fun(Target_N81665) -&gt; (erlang:get({Target_N81665, '$class'})):createXY(Target_N81665, </xsl:text><xsl:value-of select="$name11"/><xsl:text>X, </xsl:text><xsl:value-of select="$name11"/><xsl:text>Y) end)(erlang:get({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'})), (erlang:get({</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDobject, '$class'})):'Width'(</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDobject, erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), graphics})), (erlang:get({</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDobject, '$class'})):'Height'(</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDobject, erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), graphics}))),
            (fun(Target_N81805) -&gt; (erlang:get({Target_N81805, '$class'})):add(Target_N81805, </xsl:text><xsl:value-of select="$name11"/><xsl:text>Rectangle) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleList'}));
            false -&gt; ok
        end;
textObjectText6(This, Argument1, Argument2) -&gt;
    'GDSpecialAnimation':textObjectText6(This, Argument1, Argument2).

textObjectText7(This, X, Y) when is_integer(X), is_integer(Y) -&gt;
        </xsl:text><xsl:value-of select="$name10"/><xsl:text>Size = (fun(Target_N81937) -&gt; (erlang:get({Target_N81937, '$class'})):size(Target_N81937) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleList'})),
        case (</xsl:text><xsl:value-of select="$name10"/><xsl:text>Size =/= 0) of
            true -&gt;
            </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayer = (fun(Target_N82022) -&gt; (erlang:get({Target_N82022, '$class'})):get(Target_N82022, 0) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList'})),
            </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDobject = erlang:get({</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayer, gdObject}),
            </xsl:text><xsl:value-of select="$name10"/><xsl:text>X = (X + erlang:get({</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDobject, xP})),
            </xsl:text><xsl:value-of select="$name10"/><xsl:text>Y = (Y + erlang:get({</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDobject, yP})),
            </xsl:text><xsl:value-of select="$name10"/><xsl:text>Rectangle = 'GameRectangle':new((fun(Target_N82309) -&gt; (erlang:get({Target_N82309, '$class'})):createXY(Target_N82309, </xsl:text><xsl:value-of select="$name10"/><xsl:text>X, </xsl:text><xsl:value-of select="$name10"/><xsl:text>Y) end)(erlang:get({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'})), (erlang:get({</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDobject, '$class'})):'Width'(</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDobject, erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), graphics})), (erlang:get({</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDobject, '$class'})):'Height'(</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDobject, erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), graphics}))),
            (fun(Target_N82449) -&gt; (erlang:get({Target_N82449, '$class'})):add(Target_N82449, </xsl:text><xsl:value-of select="$name10"/><xsl:text>Rectangle) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleList'}));
            false -&gt; ok
        end;
textObjectText7(This, Argument1, Argument2) -&gt;
    'GDSpecialAnimation':textObjectText7(This, Argument1, Argument2).

textObjectText8(This, X, Y) when is_integer(X), is_integer(Y) -&gt;
        </xsl:text><xsl:value-of select="$name15"/><xsl:text>Size = (fun(Target_N82581) -&gt; (erlang:get({Target_N82581, '$class'})):size(Target_N82581) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleList'})),
        case (</xsl:text><xsl:value-of select="$name15"/><xsl:text>Size =/= 0) of
            true -&gt;
            </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayer = (fun(Target_N82666) -&gt; (erlang:get({Target_N82666, '$class'})):get(Target_N82666, 0) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList'})),
            </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDobject = erlang:get({</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayer, gdObject}),
            </xsl:text><xsl:value-of select="$name15"/><xsl:text>X = (X + erlang:get({</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDobject, xP})),
            </xsl:text><xsl:value-of select="$name15"/><xsl:text>Y = (Y + erlang:get({</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDobject, yP})),
            </xsl:text><xsl:value-of select="$name15"/><xsl:text>Rectangle = 'GameRectangle':new((fun(Target_N82953) -&gt; (erlang:get({Target_N82953, '$class'})):createXY(Target_N82953, </xsl:text><xsl:value-of select="$name15"/><xsl:text>X, </xsl:text><xsl:value-of select="$name15"/><xsl:text>Y) end)(erlang:get({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'})), (erlang:get({</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDobject, '$class'})):'Width'(</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDobject, erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), graphics})), (erlang:get({</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDobject, '$class'})):'Height'(</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDobject, erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), graphics}))),
            (fun(Target_N83093) -&gt; (erlang:get({Target_N83093, '$class'})):add(Target_N83093, </xsl:text><xsl:value-of select="$name15"/><xsl:text>Rectangle) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleList'}));
            false -&gt; ok
        end;
textObjectText8(This, Argument1, Argument2) -&gt;
    'GDSpecialAnimation':textObjectText8(This, Argument1, Argument2).

open(This) -&gt;
        (fun(Target_N83210) -&gt; (erlang:get({Target_N83210, '$class'})):addListenerInterface(Target_N83210, erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), eventListenerInterfaceLastPoint})) end)('BasicMotionGesturesHandler':getInstance()),
        (fun(Target_N83264) -&gt; (erlang:get({Target_N83264, '$class'})):addListenerInterface(Target_N83264, erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), eventListenerInterfaceLastPoint})) end)('MovedMotionGesturesHandler':getInstance()),
        (fun(Target_N83314) -&gt; (erlang:get({Target_N83314, '$class'})):addListenerInterface(Target_N83314, erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), eventListenerInterfaceLastPoint})) end)('ScrolledMotionGesturesHandler':getInstance()),
        (fun(Target_N83364) -&gt; (erlang:get({Target_N83364, '$class'})):open(Target_N83364) end)('GDFormInputProcessor':getInstance()).

close(This) -&gt;
        (fun(Target_N83432) -&gt; (erlang:get({Target_N83432, '$class'})):close(Target_N83432) end)('GDFormInputProcessor':getInstance()),
        (fun(Target_N83464) -&gt; (erlang:get({Target_N83464, '$class'})):removeListener(Target_N83464, erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), eventListenerInterfaceLastPoint})) end)('MovedMotionGesturesHandler':getInstance()),
        (fun(Target_N83514) -&gt; (erlang:get({Target_N83514, '$class'})):removeListener(Target_N83514, erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), eventListenerInterfaceLastPoint})) end)('BasicMotionGesturesHandler':getInstance()),
        (fun(Target_N83564) -&gt; (erlang:get({Target_N83564, '$class'})):removeListener(Target_N83564, erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), eventListenerInterfaceLastPoint})) end)('ScrolledMotionGesturesHandler':getInstance()),
        MotionEventListOfList = erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), motionEventListOfList}),
        Size = array:size(MotionEventListOfList),
        lists:foreach(fun(Index) -&gt;
            MotionEventList = array:get(Index, MotionEventListOfList),
            (erlang:get({MotionEventList, '$class'})):clear(MotionEventList)
        end, allbinary_java:seq(0, Size - 1)),
        erlang:put({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), lastMotionGestureInput}, erlang:get({erlang:get({This, 'touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NO_MOTION'})).

% throws Exception
reinitInstances(This) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N83938'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N83938'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N83938', size}, {local, ?MODULE, 'N83938', gameLayer}]] end,
        try
        try
        case (not erlang:get({This, 'clear_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'})) of
            true -&gt;
            throw({'$return', ok});
            false -&gt; ok
        end,
        (fun(Target_N83984) -&gt; (erlang:get({Target_N83984, '$class'})):reset(Target_N83984) end)(erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'})),
        AbToGBUtil = 'ABToGBUtil':getInstance(),
        AllBinaryGameLayerManager = erlang:get({AbToGBUtil, allBinaryGameLayerManager}),
        erlang:put({local, ?MODULE, 'N83938', size}, 0),
        erlang:put({local, ?MODULE, 'N83938', gameLayer}, undefined),
        erlang:put({local, ?MODULE, 'N83938', size}, (fun(Target_N84173) -&gt; (erlang:get({Target_N84173, '$class'})):size(Target_N84173) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList'}))),
        lists:foreach(fun(Index) -&gt;
            erlang:put({local, ?MODULE, 'N83938', gameLayer}, (fun(Target_N84232) -&gt; (erlang:get({Target_N84232, '$class'})):get(Target_N84232, Index) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList'}))),
            (fun(Target_N84284) -&gt; (erlang:get({Target_N84284, '$class'})):add(Target_N84284, erlang:get({local, ?MODULE, 'N83938', gameLayer})) end)((fun(Target_N84291) -&gt; (erlang:get({Target_N84291, '$class'})):getAnimationBehavior(Target_N84291) end)((fun(Target_N84298) -&gt; (erlang:get({Target_N84298, '$class'})):getDimensionalBehavior(Target_N84298) end)(erlang:get({local, ?MODULE, 'N83938', gameLayer})))),
            (fun(Target_N84331) -&gt; (erlang:get({Target_N84331, '$class'})):reset(Target_N84331) end)(erlang:get({erlang:get({local, ?MODULE, 'N83938', gameLayer}), gdObject})),
            (fun(Target_N84359) -&gt; (erlang:get({Target_N84359, '$class'})):setAllBinaryGameLayerManager(Target_N84359, AllBinaryGameLayerManager) end)(erlang:get({local, ?MODULE, 'N83938', gameLayer})),
            (erlang:get({AllBinaryGameLayerManager, '$class'})):insert(AllBinaryGameLayerManager, erlang:get({local, ?MODULE, 'N83938', gameLayer}))
        end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N83938', size}) - 1)),
        (fun(Target_N84487) -&gt; (erlang:get({Target_N84487, '$class'})):addAllList(Target_N84487, erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList'})) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList'})),
        erlang:put({local, ?MODULE, 'N83938', size}, (fun(Target_N84552) -&gt; (erlang:get({Target_N84552, '$class'})):size(Target_N84552) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList'}))),
        lists:foreach(fun(Index) -&gt;
            erlang:put({local, ?MODULE, 'N83938', gameLayer}, (fun(Target_N84611) -&gt; (erlang:get({Target_N84611, '$class'})):get(Target_N84611, Index) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList'}))),
            (fun(Target_N84663) -&gt; (erlang:get({Target_N84663, '$class'})):add(Target_N84663, erlang:get({local, ?MODULE, 'N83938', gameLayer})) end)((fun(Target_N84670) -&gt; (erlang:get({Target_N84670, '$class'})):getAnimationBehavior(Target_N84670) end)((fun(Target_N84677) -&gt; (erlang:get({Target_N84677, '$class'})):getDimensionalBehavior(Target_N84677) end)(erlang:get({local, ?MODULE, 'N83938', gameLayer})))),
            (fun(Target_N84710) -&gt; (erlang:get({Target_N84710, '$class'})):reset(Target_N84710) end)(erlang:get({erlang:get({local, ?MODULE, 'N83938', gameLayer}), gdObject})),
            (fun(Target_N84738) -&gt; (erlang:get({Target_N84738, '$class'})):setAllBinaryGameLayerManager(Target_N84738, AllBinaryGameLayerManager) end)(erlang:get({local, ?MODULE, 'N83938', gameLayer})),
            (erlang:get({AllBinaryGameLayerManager, '$class'})):insert(AllBinaryGameLayerManager, erlang:get({local, ?MODULE, 'N83938', gameLayer}))
        end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N83938', size}) - 1)),
        (fun(Target_N84866) -&gt; (erlang:get({Target_N84866, '$class'})):addAllList(Target_N84866, erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList'})) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList'})),
        erlang:put({local, ?MODULE, 'N83938', size}, (fun(Target_N84931) -&gt; (erlang:get({Target_N84931, '$class'})):size(Target_N84931) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDInstanceGDGameLayerList'}))),
        lists:foreach(fun(Index) -&gt;
            erlang:put({local, ?MODULE, 'N83938', gameLayer}, (fun(Target_N84990) -&gt; (erlang:get({Target_N84990, '$class'})):get(Target_N84990, Index) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDInstanceGDGameLayerList'}))),
            (fun(Target_N85042) -&gt; (erlang:get({Target_N85042, '$class'})):add(Target_N85042, erlang:get({local, ?MODULE, 'N83938', gameLayer})) end)((fun(Target_N85049) -&gt; (erlang:get({Target_N85049, '$class'})):getAnimationBehavior(Target_N85049) end)((fun(Target_N85056) -&gt; (erlang:get({Target_N85056, '$class'})):getDimensionalBehavior(Target_N85056) end)(erlang:get({local, ?MODULE, 'N83938', gameLayer})))),
            (fun(Target_N85089) -&gt; (erlang:get({Target_N85089, '$class'})):reset(Target_N85089) end)(erlang:get({erlang:get({local, ?MODULE, 'N83938', gameLayer}), gdObject})),
            (fun(Target_N85117) -&gt; (erlang:get({Target_N85117, '$class'})):setAllBinaryGameLayerManager(Target_N85117, AllBinaryGameLayerManager) end)(erlang:get({local, ?MODULE, 'N83938', gameLayer})),
            (erlang:get({AllBinaryGameLayerManager, '$class'})):insert(AllBinaryGameLayerManager, erlang:get({local, ?MODULE, 'N83938', gameLayer}))
        end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N83938', size}) - 1)),
        (fun(Target_N85245) -&gt; (erlang:get({Target_N85245, '$class'})):addAllList(Target_N85245, erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDInstanceGDGameLayerList'})) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList'})),
        erlang:put({local, ?MODULE, 'N83938', size}, (fun(Target_N85310) -&gt; (erlang:get({Target_N85310, '$class'})):size(Target_N85310) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDInstanceGDGameLayerList'}))),
        lists:foreach(fun(Index) -&gt;
            erlang:put({local, ?MODULE, 'N83938', gameLayer}, (fun(Target_N85369) -&gt; (erlang:get({Target_N85369, '$class'})):get(Target_N85369, Index) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDInstanceGDGameLayerList'}))),
            (fun(Target_N85421) -&gt; (erlang:get({Target_N85421, '$class'})):add(Target_N85421, erlang:get({local, ?MODULE, 'N83938', gameLayer})) end)((fun(Target_N85428) -&gt; (erlang:get({Target_N85428, '$class'})):getAnimationBehavior(Target_N85428) end)((fun(Target_N85435) -&gt; (erlang:get({Target_N85435, '$class'})):getDimensionalBehavior(Target_N85435) end)(erlang:get({local, ?MODULE, 'N83938', gameLayer})))),
            (fun(Target_N85468) -&gt; (erlang:get({Target_N85468, '$class'})):reset(Target_N85468) end)(erlang:get({erlang:get({local, ?MODULE, 'N83938', gameLayer}), gdObject})),
            (fun(Target_N85496) -&gt; (erlang:get({Target_N85496, '$class'})):setAllBinaryGameLayerManager(Target_N85496, AllBinaryGameLayerManager) end)(erlang:get({local, ?MODULE, 'N83938', gameLayer})),
            (erlang:get({AllBinaryGameLayerManager, '$class'})):insert(AllBinaryGameLayerManager, erlang:get({local, ?MODULE, 'N83938', gameLayer}))
        end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N83938', size}) - 1)),
        (fun(Target_N85624) -&gt; (erlang:get({Target_N85624, '$class'})):addAllList(Target_N85624, erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDInstanceGDGameLayerList'})) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList'})),
        erlang:put({local, ?MODULE, 'N83938', size}, (fun(Target_N85689) -&gt; (erlang:get({Target_N85689, '$class'})):size(Target_N85689) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDInstanceGDGameLayerList'}))),
        lists:foreach(fun(Index) -&gt;
            erlang:put({local, ?MODULE, 'N83938', gameLayer}, (fun(Target_N85748) -&gt; (erlang:get({Target_N85748, '$class'})):get(Target_N85748, Index) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDInstanceGDGameLayerList'}))),
            (fun(Target_N85800) -&gt; (erlang:get({Target_N85800, '$class'})):add(Target_N85800, erlang:get({local, ?MODULE, 'N83938', gameLayer})) end)((fun(Target_N85807) -&gt; (erlang:get({Target_N85807, '$class'})):getAnimationBehavior(Target_N85807) end)((fun(Target_N85814) -&gt; (erlang:get({Target_N85814, '$class'})):getDimensionalBehavior(Target_N85814) end)(erlang:get({local, ?MODULE, 'N83938', gameLayer})))),
            (fun(Target_N85847) -&gt; (erlang:get({Target_N85847, '$class'})):reset(Target_N85847) end)(erlang:get({erlang:get({local, ?MODULE, 'N83938', gameLayer}), gdObject})),
            (fun(Target_N85875) -&gt; (erlang:get({Target_N85875, '$class'})):setAllBinaryGameLayerManager(Target_N85875, AllBinaryGameLayerManager) end)(erlang:get({local, ?MODULE, 'N83938', gameLayer})),
            (erlang:get({AllBinaryGameLayerManager, '$class'})):insert(AllBinaryGameLayerManager, erlang:get({local, ?MODULE, 'N83938', gameLayer}))
        end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N83938', size}) - 1)),
        (fun(Target_N86003) -&gt; (erlang:get({Target_N86003, '$class'})):addAllList(Target_N86003, erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDInstanceGDGameLayerList'})) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList'})),
        erlang:put({local, ?MODULE, 'N83938', size}, (fun(Target_N86068) -&gt; (erlang:get({Target_N86068, '$class'})):size(Target_N86068) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDInstanceGDGameLayerList'}))),
        lists:foreach(fun(Index) -&gt;
            erlang:put({local, ?MODULE, 'N83938', gameLayer}, (fun(Target_N86127) -&gt; (erlang:get({Target_N86127, '$class'})):get(Target_N86127, Index) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDInstanceGDGameLayerList'}))),
            (fun(Target_N86179) -&gt; (erlang:get({Target_N86179, '$class'})):add(Target_N86179, erlang:get({local, ?MODULE, 'N83938', gameLayer})) end)((fun(Target_N86186) -&gt; (erlang:get({Target_N86186, '$class'})):getAnimationBehavior(Target_N86186) end)((fun(Target_N86193) -&gt; (erlang:get({Target_N86193, '$class'})):getDimensionalBehavior(Target_N86193) end)(erlang:get({local, ?MODULE, 'N83938', gameLayer})))),
            (fun(Target_N86226) -&gt; (erlang:get({Target_N86226, '$class'})):reset(Target_N86226) end)(erlang:get({erlang:get({local, ?MODULE, 'N83938', gameLayer}), gdObject})),
            (fun(Target_N86254) -&gt; (erlang:get({Target_N86254, '$class'})):setAllBinaryGameLayerManager(Target_N86254, AllBinaryGameLayerManager) end)(erlang:get({local, ?MODULE, 'N83938', gameLayer})),
            (erlang:get({AllBinaryGameLayerManager, '$class'})):insert(AllBinaryGameLayerManager, erlang:get({local, ?MODULE, 'N83938', gameLayer}))
        end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N83938', size}) - 1)),
        (fun(Target_N86382) -&gt; (erlang:get({Target_N86382, '$class'})):addAllList(Target_N86382, erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDInstanceGDGameLayerList'})) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList'})),
        erlang:put({local, ?MODULE, 'N83938', size}, (fun(Target_N86447) -&gt; (erlang:get({Target_N86447, '$class'})):size(Target_N86447) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDInstanceGDGameLayerList'}))),
        lists:foreach(fun(Index) -&gt;
            erlang:put({local, ?MODULE, 'N83938', gameLayer}, (fun(Target_N86506) -&gt; (erlang:get({Target_N86506, '$class'})):get(Target_N86506, Index) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDInstanceGDGameLayerList'}))),
            (fun(Target_N86558) -&gt; (erlang:get({Target_N86558, '$class'})):add(Target_N86558, erlang:get({local, ?MODULE, 'N83938', gameLayer})) end)((fun(Target_N86565) -&gt; (erlang:get({Target_N86565, '$class'})):getAnimationBehavior(Target_N86565) end)((fun(Target_N86572) -&gt; (erlang:get({Target_N86572, '$class'})):getDimensionalBehavior(Target_N86572) end)(erlang:get({local, ?MODULE, 'N83938', gameLayer})))),
            (fun(Target_N86605) -&gt; (erlang:get({Target_N86605, '$class'})):reset(Target_N86605) end)(erlang:get({erlang:get({local, ?MODULE, 'N83938', gameLayer}), gdObject})),
            (fun(Target_N86633) -&gt; (erlang:get({Target_N86633, '$class'})):setAllBinaryGameLayerManager(Target_N86633, AllBinaryGameLayerManager) end)(erlang:get({local, ?MODULE, 'N83938', gameLayer})),
            (erlang:get({AllBinaryGameLayerManager, '$class'})):insert(AllBinaryGameLayerManager, erlang:get({local, ?MODULE, 'N83938', gameLayer}))
        end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N83938', size}) - 1)),
        (fun(Target_N86761) -&gt; (erlang:get({Target_N86761, '$class'})):addAllList(Target_N86761, erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDInstanceGDGameLayerList'})) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList'})),
        erlang:put({local, ?MODULE, 'N83938', size}, (fun(Target_N86826) -&gt; (erlang:get({Target_N86826, '$class'})):size(Target_N86826) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDInstanceGDGameLayerList'}))),
        lists:foreach(fun(Index) -&gt;
            erlang:put({local, ?MODULE, 'N83938', gameLayer}, (fun(Target_N86885) -&gt; (erlang:get({Target_N86885, '$class'})):get(Target_N86885, Index) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDInstanceGDGameLayerList'}))),
            (fun(Target_N86937) -&gt; (erlang:get({Target_N86937, '$class'})):add(Target_N86937, erlang:get({local, ?MODULE, 'N83938', gameLayer})) end)((fun(Target_N86944) -&gt; (erlang:get({Target_N86944, '$class'})):getAnimationBehavior(Target_N86944) end)((fun(Target_N86951) -&gt; (erlang:get({Target_N86951, '$class'})):getDimensionalBehavior(Target_N86951) end)(erlang:get({local, ?MODULE, 'N83938', gameLayer})))),
            (fun(Target_N86984) -&gt; (erlang:get({Target_N86984, '$class'})):reset(Target_N86984) end)(erlang:get({erlang:get({local, ?MODULE, 'N83938', gameLayer}), gdObject})),
            (fun(Target_N87012) -&gt; (erlang:get({Target_N87012, '$class'})):setAllBinaryGameLayerManager(Target_N87012, AllBinaryGameLayerManager) end)(erlang:get({local, ?MODULE, 'N83938', gameLayer})),
            (erlang:get({AllBinaryGameLayerManager, '$class'})):insert(AllBinaryGameLayerManager, erlang:get({local, ?MODULE, 'N83938', gameLayer}))
        end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N83938', size}) - 1)),
        (fun(Target_N87140) -&gt; (erlang:get({Target_N87140, '$class'})):addAllList(Target_N87140, erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDInstanceGDGameLayerList'})) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList'})),
        erlang:put({local, ?MODULE, 'N83938', size}, (fun(Target_N87205) -&gt; (erlang:get({Target_N87205, '$class'})):size(Target_N87205) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDInstanceGDGameLayerList'}))),
        lists:foreach(fun(Index) -&gt;
            erlang:put({local, ?MODULE, 'N83938', gameLayer}, (fun(Target_N87264) -&gt; (erlang:get({Target_N87264, '$class'})):get(Target_N87264, Index) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDInstanceGDGameLayerList'}))),
            (fun(Target_N87316) -&gt; (erlang:get({Target_N87316, '$class'})):add(Target_N87316, erlang:get({local, ?MODULE, 'N83938', gameLayer})) end)((fun(Target_N87323) -&gt; (erlang:get({Target_N87323, '$class'})):getAnimationBehavior(Target_N87323) end)((fun(Target_N87330) -&gt; (erlang:get({Target_N87330, '$class'})):getDimensionalBehavior(Target_N87330) end)(erlang:get({local, ?MODULE, 'N83938', gameLayer})))),
            (fun(Target_N87363) -&gt; (erlang:get({Target_N87363, '$class'})):reset(Target_N87363) end)(erlang:get({erlang:get({local, ?MODULE, 'N83938', gameLayer}), gdObject})),
            (fun(Target_N87391) -&gt; (erlang:get({Target_N87391, '$class'})):setAllBinaryGameLayerManager(Target_N87391, AllBinaryGameLayerManager) end)(erlang:get({local, ?MODULE, 'N83938', gameLayer})),
            (erlang:get({AllBinaryGameLayerManager, '$class'})):insert(AllBinaryGameLayerManager, erlang:get({local, ?MODULE, 'N83938', gameLayer}))
        end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N83938', size}) - 1)),
        (fun(Target_N87519) -&gt; (erlang:get({Target_N87519, '$class'})):addAllList(Target_N87519, erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDInstanceGDGameLayerList'})) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList'})),
        (fun(Target_N87572) -&gt; (erlang:get({Target_N87572, '$class'})):build(Target_N87572) end)(erlang:get({This, 'builder_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'})),
        (fun(Target_N87595) -&gt; (erlang:get({Target_N87595, '$class'})):putF(Target_N87595, "This layout should not be the highscore layout", This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil})),
        erlang:put({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), highscoreSubmissionComplete}, false),
        erlang:put({This, 'clear_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}, false)
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N83938'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

reset(This) -&gt;
        erlang:put({This, 'clear_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}, true),
        (fun(Target_N87771) -&gt; (erlang:get({Target_N87771, '$class'})):reset(Target_N87771) end)('GDFormInputProcessor':getInstance()),
        (fun(Target_N87799) -&gt; (erlang:get({Target_N87799, '$class'})):clear(Target_N87799) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList'})),
        (fun(Target_N87834) -&gt; (erlang:get({Target_N87834, '$class'})):clear(Target_N87834) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerList'})),
        (fun(Target_N87865) -&gt; (erlang:get({Target_N87865, '$class'})):clear(Target_N87865) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList'})),
        (fun(Target_N87900) -&gt; (erlang:get({Target_N87900, '$class'})):clear(Target_N87900) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList'})),
        (fun(Target_N87931) -&gt; (erlang:get({Target_N87931, '$class'})):clear(Target_N87931) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList'})),
        (fun(Target_N87966) -&gt; (erlang:get({Target_N87966, '$class'})):clear(Target_N87966) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList'})),
        (fun(Target_N87997) -&gt; (erlang:get({Target_N87997, '$class'})):clear(Target_N87997) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList'})),
        (fun(Target_N88032) -&gt; (erlang:get({Target_N88032, '$class'})):clear(Target_N88032) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList'})),
        (fun(Target_N88063) -&gt; (erlang:get({Target_N88063, '$class'})):clear(Target_N88063) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList'})),
        (fun(Target_N88098) -&gt; (erlang:get({Target_N88098, '$class'})):clear(Target_N88098) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList'})),
        (fun(Target_N88129) -&gt; (erlang:get({Target_N88129, '$class'})):clear(Target_N88129) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList'})),
        (fun(Target_N88164) -&gt; (erlang:get({Target_N88164, '$class'})):clear(Target_N88164) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name6"/><xsl:text>CacheGDGameLayerList'})),
        (fun(Target_N88195) -&gt; (erlang:get({Target_N88195, '$class'})):clear(Target_N88195) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList'})),
        (fun(Target_N88230) -&gt; (erlang:get({Target_N88230, '$class'})):clear(Target_N88230) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name7"/><xsl:text>CacheGDGameLayerList'})),
        (fun(Target_N88261) -&gt; (erlang:get({Target_N88261, '$class'})):clear(Target_N88261) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList'})),
        (fun(Target_N88296) -&gt; (erlang:get({Target_N88296, '$class'})):clear(Target_N88296) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name8"/><xsl:text>CacheGDGameLayerList'})),
        (fun(Target_N88327) -&gt; (erlang:get({Target_N88327, '$class'})):clear(Target_N88327) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList'})),
        (fun(Target_N88362) -&gt; (erlang:get({Target_N88362, '$class'})):clear(Target_N88362) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name9"/><xsl:text>CacheGDGameLayerList'})),
        (fun(Target_N88393) -&gt; (erlang:get({Target_N88393, '$class'})):clear(Target_N88393) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList'})),
        (fun(Target_N88428) -&gt; (erlang:get({Target_N88428, '$class'})):clear(Target_N88428) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleList'})),
        (fun(Target_N88459) -&gt; (erlang:get({Target_N88459, '$class'})):clear(Target_N88459) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name10"/><xsl:text>CacheGDGameLayerList'})),
        (fun(Target_N88490) -&gt; (erlang:get({Target_N88490, '$class'})):clear(Target_N88490) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList'})),
        (fun(Target_N88525) -&gt; (erlang:get({Target_N88525, '$class'})):clear(Target_N88525) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleList'})),
        (fun(Target_N88556) -&gt; (erlang:get({Target_N88556, '$class'})):clear(Target_N88556) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name11"/><xsl:text>CacheGDGameLayerList'})),
        (fun(Target_N88587) -&gt; (erlang:get({Target_N88587, '$class'})):clear(Target_N88587) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList'})),
        (fun(Target_N88622) -&gt; (erlang:get({Target_N88622, '$class'})):clear(Target_N88622) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name12"/><xsl:text>CacheGDGameLayerList'})),
        (fun(Target_N88653) -&gt; (erlang:get({Target_N88653, '$class'})):clear(Target_N88653) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList'})),
        (fun(Target_N88688) -&gt; (erlang:get({Target_N88688, '$class'})):clear(Target_N88688) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name13"/><xsl:text>CacheGDGameLayerList'})),
        (fun(Target_N88719) -&gt; (erlang:get({Target_N88719, '$class'})):clear(Target_N88719) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList'})),
        (fun(Target_N88754) -&gt; (erlang:get({Target_N88754, '$class'})):clear(Target_N88754) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleList'})),
        (fun(Target_N88785) -&gt; (erlang:get({Target_N88785, '$class'})):clear(Target_N88785) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name14"/><xsl:text>CacheGDGameLayerList'})),
        (fun(Target_N88816) -&gt; (erlang:get({Target_N88816, '$class'})):clear(Target_N88816) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList'})),
        (fun(Target_N88851) -&gt; (erlang:get({Target_N88851, '$class'})):clear(Target_N88851) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleList'})),
        (fun(Target_N88882) -&gt; (erlang:get({Target_N88882, '$class'})):clear(Target_N88882) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name15"/><xsl:text>CacheGDGameLayerList'})),
        (fun(Target_N88913) -&gt; (erlang:get({Target_N88913, '$class'})):clear(Target_N88913) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList'})),
        (fun(Target_N88948) -&gt; (erlang:get({Target_N88948, '$class'})):clear(Target_N88948) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name0"/><xsl:text>CacheGDGameLayerList'})),
        (fun(Target_N88979) -&gt; (erlang:get({Target_N88979, '$class'})):clear(Target_N88979) end)(erlang:get({This, 'gdNodes_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'})).

getGlobals(This) -&gt;
        erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}).

</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text>%layoutName=</xsl:text><xsl:value-of select="$name2"/><xsl:text>
% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.input.event.RawKeyEventHandler
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.form.GDFormInputProcessor
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.color.BasicColorSetUtil
% import org.allbinary.graphics.displayable.MyCanvas
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.input.motion.gesture.observer.MovedMotionGesturesHandler
% import org.allbinary.input.motion.gesture.observer.ScrolledMotionGesturesHandler
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig

-module('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDSpecialAnimation']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDSpecialAnimation', Function, Arguments).

static_init() -&gt;
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) -&gt;
    erlang:put({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}, 'NullUtil':getInstance()),
    erlang:put({This, 'arrayUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}, 'ArrayUtil':getInstance()),
    erlang:put({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}, 'PointFactory':getInstance()),
    erlang:put({This, 'rectangleCollisionUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}, 'RectangleCollisionUtil':getInstance()),
    erlang:put({This, 'gameTickTimeDelayHelper_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}, 'GameTickTimeDelayHelperFactory':getInstance()),
    erlang:put({This, 'gdNodeStatsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}, 'GDNodeStatsFactory':getInstance()),
    erlang:put({This, 'stringBuilder_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}, 'StringMaker':new()),
    erlang:put({This, 'gdNodes_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}, (fun(Target_N67843) -&gt; (erlang:get({Target_N67843, '$class'})):getOrCreateInstance(Target_N67843, 1) end)('GDNodeUtil':getInstance())),
    erlang:put({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'gdGlobalsSpecialAnimation_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}, 'GDGlobalsSpecialAnimation':getInstance()),
    allbinary_java:init_field(This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation', undefined),
    allbinary_java:init_field(This, 'builder_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation', undefined),
    erlang:put({This, 'touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}, 'TouchMotionGestureFactory':getInstance()),
    erlang:put({This, 'clear_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}, false),
    ok.


% throws Exception
getInstance(AbCanvas, AllBinaryGameLayerManager) -&gt;
        AbToGBUtil = 'ABToGBUtil':getInstance(),
        erlang:put({AbToGBUtil, abCanvas}, AbCanvas),
        erlang:put({AbToGBUtil, allBinaryGameLayerManager}, AllBinaryGameLayerManager),
        case (erlang:get(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true -&gt;
            erlang:put(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation', instance), 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation':new());
            false -&gt;
            MyInstance = erlang:get(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation', instance)),
            (erlang:get({MyInstance, '$class'})):reinitInstances(MyInstance)
        end,
        erlang:get(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation', instance)).

getInstance() -&gt;
        erlang:get(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation', instance)).

new() -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) -&gt;
    'GDSpecialAnimation':'$init'(This),
    init_fields(This),
        (fun(Target_N68252) -&gt; (erlang:get({Target_N68252, '$class'})):putF(Target_N68252, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        Scale = erlang:get({'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil':getInstance(), scale}),
        ScaleLayout = 1,
        ScaleTouchButtons = (fun(Target_N68430) -&gt; (erlang:get({Target_N68430, '$class'})):getGameScale(Target_N68430, 1.0, 1.0, 1.0) end)('GDConfig':getInstance()),
        (fun(Target_N68484) -&gt; (erlang:get({Target_N68484, '$class'})):reset(Target_N68484) end)(erlang:get({This, 'gdNodeStatsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'})),
        erlang:put({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals':getInstanceOrCreate()),
        'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory':getInstanceOrCreate(),
        erlang:put({This, 'builder_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder':new()),
        (fun(Target_N68599) -&gt; (erlang:get({Target_N68599, '$class'})):log(Target_N68599, erlang:get({This, 'stringBuilder_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), This) end)(erlang:get({This, 'gdNodeStatsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'})),
        (fun(Target_N68643) -&gt; (erlang:get({Target_N68643, '$class'})):putF(Target_N68643, erlang:get({erlang:get({This, commonStrings}), 'END'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})).

% throws Exception
processMotionEvents(This) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N68721'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N68721'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N68721', motionEventSize}, {local, ?MODULE, 'N68721', motionGestureEvent}, {local, ?MODULE, 'N68721', motionGestureInput}, {local, ?MODULE, 'N68721', pressedAlready}]] end,
        try
        MotionEventList = array:get(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), processingMotionEventListIndex}), erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), motionEventListOfList})),
        erlang:put({local, ?MODULE, 'N68721', motionEventSize}, (erlang:get({MotionEventList, '$class'})):size(MotionEventList)),
        erlang:put({local, ?MODULE, 'N68721', motionGestureEvent}, undefined),
        erlang:put({local, ?MODULE, 'N68721', motionGestureInput}, undefined),
        erlang:put({local, ?MODULE, 'N68721', pressedAlready}, false),
        try lists:foreach(fun(Index) -&gt;
            erlang:put({local, ?MODULE, 'N68721', motionGestureEvent}, (erlang:get({MotionEventList, '$class'})):get(MotionEventList, Index)),
            erlang:put({local, ?MODULE, 'N68721', motionGestureInput}, (fun(Target_N69016) -&gt; (erlang:get({Target_N69016, '$class'})):getMotionGesture(Target_N69016) end)(erlang:get({local, ?MODULE, 'N68721', motionGestureEvent}))),
            case (erlang:get({local, ?MODULE, 'N68721', motionGestureInput}) =:= erlang:get({erlang:get({This, 'touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'PRESSED'})) of
                true -&gt;
                erlang:put({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), lastMotionGestureInput}, erlang:get({local, ?MODULE, 'N68721', motionGestureInput})),
                erlang:put({local, ?MODULE, 'N68721', pressedAlready}, true);
                false -&gt;
                case (erlang:get({local, ?MODULE, 'N68721', motionGestureInput}) =:= erlang:get({erlang:get({This, 'touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'RELEASED'})) of
                true -&gt;
                case erlang:get({local, ?MODULE, 'N68721', pressedAlready}) of
                    true -&gt;
                    erlang:put({local, ?MODULE, 'N68721', motionEventSize}, Index),
                    throw('$break');
                    false -&gt; ok
                end,
                erlang:put({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), lastMotionGestureInput}, erlang:get({local, ?MODULE, 'N68721', motionGestureInput}));
                false -&gt; ok
            end
            end,
            (fun(Target_N69263) -&gt; (erlang:get({Target_N69263, '$class'})):processMotion(Target_N69263, erlang:get({local, ?MODULE, 'N68721', motionGestureEvent}), erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), lastMotionGestureInput})) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), lastPointGDNode})),
            (fun(Target_N69328) -&gt; (erlang:get({Target_N69328, '$class'})):processMotion(Target_N69328, erlang:get({local, ?MODULE, 'N68721', motionGestureEvent}), erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), lastMotionGestureInput})) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text>})),
            case (erlang:get({local, ?MODULE, 'N68721', motionGestureInput}) =:= erlang:get({erlang:get({This, 'touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'RELEASED'})) of
                true -&gt;
                (fun(Target_N69433) -&gt; (erlang:get({Target_N69433, '$class'})):processReleased(Target_N69433) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text>}));
                false -&gt; ok
            end
        end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N68721', motionEventSize}) - 1)) catch throw:'$break' -&gt; ok end,
        lists:foreach(fun(Index) -&gt;
            (erlang:get({MotionEventList, '$class'})):removeAt(MotionEventList, 0)
        end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N68721', motionEventSize}) - 1)),
        ScrollingMotionEventList = array:get(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), processingMotionEventListIndex}), erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), scrollingMotionEventListOfList})),
        erlang:put({local, ?MODULE, 'N68721', motionEventSize}, (erlang:get({ScrollingMotionEventList, '$class'})):size(ScrollingMotionEventList)),
        erlang:put({local, ?MODULE, 'N68721', pressedAlready}, false),
        try lists:foreach(fun(Index) -&gt;
            erlang:put({local, ?MODULE, 'N68721', motionGestureEvent}, (erlang:get({ScrollingMotionEventList, '$class'})):get(ScrollingMotionEventList, Index)),
            erlang:put({local, ?MODULE, 'N68721', motionGestureInput}, (fun(Target_N69856) -&gt; (erlang:get({Target_N69856, '$class'})):getMotionGesture(Target_N69856) end)(erlang:get({local, ?MODULE, 'N68721', motionGestureEvent}))),
            case (erlang:get({local, ?MODULE, 'N68721', motionGestureInput}) =:= erlang:get({erlang:get({This, 'touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'PRESSED'})) of
                true -&gt;
                erlang:put({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), lastMotionGestureInput}, erlang:get({local, ?MODULE, 'N68721', motionGestureInput})),
                erlang:put({local, ?MODULE, 'N68721', pressedAlready}, true);
                false -&gt;
                case (erlang:get({local, ?MODULE, 'N68721', motionGestureInput}) =:= erlang:get({erlang:get({This, 'touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'RELEASED'})) of
                true -&gt;
                case erlang:get({local, ?MODULE, 'N68721', pressedAlready}) of
                    true -&gt;
                    erlang:put({local, ?MODULE, 'N68721', motionEventSize}, Index),
                    throw('$break');
                    false -&gt; ok
                end,
                erlang:put({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), lastScrollingMotionGestureInput}, erlang:get({local, ?MODULE, 'N68721', motionGestureInput}));
                false -&gt; ok
            end
            end
        end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N68721', motionEventSize}) - 1)) catch throw:'$break' -&gt; ok end,
        lists:foreach(fun(Index) -&gt;
            (erlang:get({ScrollingMotionEventList, '$class'})):removeAt(ScrollingMotionEventList, 0)
        end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N68721', motionEventSize}) - 1))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N68721'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

process(This) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N70295'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N70295'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N70295', size}, {local, ?MODULE, 'N70295', gameLayer}, {local, ?MODULE, 'N70295', gameLayer}, {local, ?MODULE, 'N70295', gameLayer}, {local, ?MODULE, 'N70295', gameLayer}, {local, ?MODULE, 'N70295', gameLayer}]] end,
        try
        try
            (fun(Target_N70314) -&gt; (erlang:get({Target_N70314, '$class'})):loop(Target_N70314) end)(erlang:get({erlang:get({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), globalsGameTickTimeDelayHelper})),
            case (erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), processingMotionEventListIndex}) =:= 0) of
                true -&gt;
                erlang:put({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), processingMotionEventListIndex}, 1),
                erlang:put({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), inUseMotionEventListIndex}, 0);
                false -&gt;
                erlang:put({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), processingMotionEventListIndex}, 0),
                erlang:put({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), inUseMotionEventListIndex}, 1)
            end,
            case (erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), processingScrollingMotionEventListIndex}) =:= 0) of
                true -&gt;
                erlang:put({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), processingScrollingMotionEventListIndex}, 1),
                erlang:put({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), inUseScrollingMotionEventListIndex}, 0);
                false -&gt;
                erlang:put({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), processingScrollingMotionEventListIndex}, 0),
                erlang:put({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), inUseScrollingMotionEventListIndex}, 1)
            end,
            (erlang:get({This, '$class'})):processMotionEvents(This),
            (fun(Target_N70712) -&gt; (erlang:get({Target_N70712, '$class'})):process(Target_N70712) end)(erlang:get({This, 'gdNodes_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'})),
            (fun(Target_N70735) -&gt; (erlang:get({Target_N70735, '$class'})):process(Target_N70735, erlang:get({erlang:get({erlang:get({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), globalsGameTickTimeDelayHelper}), timeDelta})) end)(erlang:get({This, 'gdGlobalsSpecialAnimation_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'})),
            (fun(Target_N70788) -&gt; (erlang:get({Target_N70788, '$class'})):process(Target_N70788) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[687]),2)) - 65536"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), nodeArray}))),
            (fun(Target_N70846) -&gt; (erlang:get({Target_N70846, '$class'})):process(Target_N70846) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[710]),2)) - 65536"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), nodeArray}))),
            (fun(Target_N70904) -&gt; (erlang:get({Target_N70904, '$class'})):process(Target_N70904) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[716]),2)) - 65536"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), nodeArray}))),
            erlang:put({local, ?MODULE, 'N70295', size}, 0),
            case (erlang:get({erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList'}), objectArray}) =/= erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NULL_OBJECT_ARRAY'})) of
                true -&gt;
                erlang:put({local, ?MODULE, 'N70295', size}, (fun(Target_N71060) -&gt; (erlang:get({Target_N71060, '$class'})):size(Target_N71060) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList'}))),
                erlang:put({local, ?MODULE, 'N70295', gameLayer}, undefined),
                lists:foreach(fun(Index) -&gt;
                    erlang:put({local, ?MODULE, 'N70295', gameLayer}, ((fun(Target_N71149) -&gt; (erlang:get({Target_N71149, '$class'})):get(Target_N71149, Index) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList'})))),
                    (fun(Target_N71202) -&gt; (erlang:get({Target_N71202, '$class'})):process(Target_N71202, erlang:get({erlang:get({erlang:get({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), globalsGameTickTimeDelayHelper}), timeDelta})) end)(erlang:get({local, ?MODULE, 'N70295', gameLayer})),
                    (fun(Target_N71252) -&gt; (erlang:get({Target_N71252, '$class'})):animate(Target_N71252, erlang:get({erlang:get({erlang:get({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), globalsGameTickTimeDelayHelper}), timeDelta})) end)(erlang:get({local, ?MODULE, 'N70295', gameLayer}))
                end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N70295', size}) - 1));
                false -&gt; ok
            end,
            case (erlang:get({erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList'}), objectArray}) =/= erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NULL_OBJECT_ARRAY'})) of
                true -&gt;
                erlang:put({local, ?MODULE, 'N70295', size}, (fun(Target_N71442) -&gt; (erlang:get({Target_N71442, '$class'})):size(Target_N71442) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList'}))),
                erlang:put({local, ?MODULE, 'N70295', gameLayer}, undefined),
                lists:foreach(fun(Index) -&gt;
                    erlang:put({local, ?MODULE, 'N70295', gameLayer}, ((fun(Target_N71531) -&gt; (erlang:get({Target_N71531, '$class'})):get(Target_N71531, Index) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList'})))),
                    (fun(Target_N71584) -&gt; (erlang:get({Target_N71584, '$class'})):process(Target_N71584, erlang:get({erlang:get({erlang:get({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), globalsGameTickTimeDelayHelper}), timeDelta})) end)(erlang:get({local, ?MODULE, 'N70295', gameLayer})),
                    (fun(Target_N71634) -&gt; (erlang:get({Target_N71634, '$class'})):animate(Target_N71634, erlang:get({erlang:get({erlang:get({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), globalsGameTickTimeDelayHelper}), timeDelta})) end)(erlang:get({local, ?MODULE, 'N70295', gameLayer}))
                end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N70295', size}) - 1));
                false -&gt; ok
            end,
            case (erlang:get({erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList'}), objectArray}) =/= erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NULL_OBJECT_ARRAY'})) of
                true -&gt;
                erlang:put({local, ?MODULE, 'N70295', size}, (fun(Target_N71824) -&gt; (erlang:get({Target_N71824, '$class'})):size(Target_N71824) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList'}))),
                erlang:put({local, ?MODULE, 'N70295', gameLayer}, undefined),
                lists:foreach(fun(Index) -&gt;
                    erlang:put({local, ?MODULE, 'N70295', gameLayer}, ((fun(Target_N71913) -&gt; (erlang:get({Target_N71913, '$class'})):get(Target_N71913, Index) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList'})))),
                    (fun(Target_N71966) -&gt; (erlang:get({Target_N71966, '$class'})):process(Target_N71966, erlang:get({erlang:get({erlang:get({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), globalsGameTickTimeDelayHelper}), timeDelta})) end)(erlang:get({local, ?MODULE, 'N70295', gameLayer})),
                    (fun(Target_N72016) -&gt; (erlang:get({Target_N72016, '$class'})):animate(Target_N72016, erlang:get({erlang:get({erlang:get({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), globalsGameTickTimeDelayHelper}), timeDelta})) end)(erlang:get({local, ?MODULE, 'N70295', gameLayer}))
                end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N70295', size}) - 1));
                false -&gt; ok
            end,
            case (erlang:get({erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList'}), objectArray}) =/= erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NULL_OBJECT_ARRAY'})) of
                true -&gt;
                erlang:put({local, ?MODULE, 'N70295', size}, (fun(Target_N72206) -&gt; (erlang:get({Target_N72206, '$class'})):size(Target_N72206) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList'}))),
                erlang:put({local, ?MODULE, 'N70295', gameLayer}, undefined),
                lists:foreach(fun(Index) -&gt;
                    erlang:put({local, ?MODULE, 'N70295', gameLayer}, ((fun(Target_N72295) -&gt; (erlang:get({Target_N72295, '$class'})):get(Target_N72295, Index) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList'})))),
                    (fun(Target_N72348) -&gt; (erlang:get({Target_N72348, '$class'})):process(Target_N72348, erlang:get({erlang:get({erlang:get({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), globalsGameTickTimeDelayHelper}), timeDelta})) end)(erlang:get({local, ?MODULE, 'N70295', gameLayer})),
                    (fun(Target_N72398) -&gt; (erlang:get({Target_N72398, '$class'})):animate(Target_N72398, erlang:get({erlang:get({erlang:get({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), globalsGameTickTimeDelayHelper}), timeDelta})) end)(erlang:get({local, ?MODULE, 'N70295', gameLayer}))
                end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N70295', size}) - 1));
                false -&gt; ok
            end,
            case (erlang:get({erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList'}), objectArray}) =/= erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NULL_OBJECT_ARRAY'})) of
                true -&gt;
                erlang:put({local, ?MODULE, 'N70295', size}, (fun(Target_N72588) -&gt; (erlang:get({Target_N72588, '$class'})):size(Target_N72588) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList'}))),
                erlang:put({local, ?MODULE, 'N70295', gameLayer}, undefined),
                lists:foreach(fun(Index) -&gt;
                    erlang:put({local, ?MODULE, 'N70295', gameLayer}, ((fun(Target_N72677) -&gt; (erlang:get({Target_N72677, '$class'})):get(Target_N72677, Index) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList'})))),
                    (fun(Target_N72730) -&gt; (erlang:get({Target_N72730, '$class'})):process(Target_N72730, erlang:get({erlang:get({erlang:get({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), globalsGameTickTimeDelayHelper}), timeDelta})) end)(erlang:get({local, ?MODULE, 'N70295', gameLayer})),
                    (fun(Target_N72780) -&gt; (erlang:get({Target_N72780, '$class'})):animate(Target_N72780, erlang:get({erlang:get({erlang:get({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), globalsGameTickTimeDelayHelper}), timeDelta})) end)(erlang:get({local, ?MODULE, 'N70295', gameLayer}))
                end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N70295', size}) - 1));
                false -&gt; ok
            end,
            erlang:put({erlang:get({erlang:get({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), globalsGameTickTimeDelayHelper}), lastStartTime}, erlang:get({erlang:get({This, 'gameTickTimeDelayHelper_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), startTime}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N72966) -&gt; (erlang:get({Target_N72966, '$class'})):put(Target_N72966, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N70295'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

paint(This, Graphics, X, Y) when is_integer(X), is_integer(Y) -&gt;
        BasicColorUtil = 'BasicColorSetUtil':getInstance(),
        (erlang:get({BasicColorUtil, '$class'})):setBasicColorP3(BasicColorUtil, Graphics, erlang:get({'BasicColorFactory':getInstance(), 'RED'}), (fun(Target_N73202) -&gt; (erlang:get({Target_N73202, '$class'})):intValue(Target_N73202) end)(erlang:get({'BasicColorFactory':getInstance(), 'RED'}))),
        (erlang:get({This, '$class'})):textObjectText1(This, X, Y),
        (erlang:get({This, '$class'})):textObjectText2(This, X, Y),
        (erlang:get({This, '$class'})):textObjectText4(This, X, Y),
        (erlang:get({This, '$class'})):textObjectText5(This, X, Y);
paint(This, Argument1, Argument2, Argument3) -&gt;
    'GDSpecialAnimation':paint(This, Argument1, Argument2, Argument3).

textObjectText1(This, X, Y) when is_integer(X), is_integer(Y) -&gt;
        </xsl:text><xsl:value-of select="$name2"/><xsl:text>Size = (fun(Target_N73478) -&gt; (erlang:get({Target_N73478, '$class'})):size(Target_N73478) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList'})),
        case (</xsl:text><xsl:value-of select="$name2"/><xsl:text>Size =/= 0) of
            true -&gt;
            </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayer = (fun(Target_N73563) -&gt; (erlang:get({Target_N73563, '$class'})):get(Target_N73563, 0) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList'})),
            </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDobject = erlang:get({</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayer, gdObject}),
            </xsl:text><xsl:value-of select="$name2"/><xsl:text>X = (X + erlang:get({</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDobject, xP})),
            </xsl:text><xsl:value-of select="$name2"/><xsl:text>Y = (Y + erlang:get({</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDobject, yP})),
            </xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle = 'GameRectangle':new((fun(Target_N73850) -&gt; (erlang:get({Target_N73850, '$class'})):createXY(Target_N73850, </xsl:text><xsl:value-of select="$name2"/><xsl:text>X, </xsl:text><xsl:value-of select="$name2"/><xsl:text>Y) end)(erlang:get({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'})), (erlang:get({</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDobject, '$class'})):'Width'(</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDobject, erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), graphics})), (erlang:get({</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDobject, '$class'})):'Height'(</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDobject, erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), graphics}))),
            (fun(Target_N73990) -&gt; (erlang:get({Target_N73990, '$class'})):add(Target_N73990, </xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList'}));
            false -&gt; ok
        end;
textObjectText1(This, Argument1, Argument2) -&gt;
    'GDSpecialAnimation':textObjectText1(This, Argument1, Argument2).

textObjectText2(This, X, Y) when is_integer(X), is_integer(Y) -&gt;
        </xsl:text><xsl:value-of select="$name4"/><xsl:text>Size = (fun(Target_N74122) -&gt; (erlang:get({Target_N74122, '$class'})):size(Target_N74122) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList'})),
        case (</xsl:text><xsl:value-of select="$name4"/><xsl:text>Size =/= 0) of
            true -&gt;
            </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayer = (fun(Target_N74207) -&gt; (erlang:get({Target_N74207, '$class'})):get(Target_N74207, 0) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList'})),
            </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDobject = erlang:get({</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayer, gdObject}),
            </xsl:text><xsl:value-of select="$name4"/><xsl:text>X = (X + erlang:get({</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDobject, xP})),
            </xsl:text><xsl:value-of select="$name4"/><xsl:text>Y = (Y + erlang:get({</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDobject, yP})),
            </xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle = 'GameRectangle':new((fun(Target_N74494) -&gt; (erlang:get({Target_N74494, '$class'})):createXY(Target_N74494, </xsl:text><xsl:value-of select="$name4"/><xsl:text>X, </xsl:text><xsl:value-of select="$name4"/><xsl:text>Y) end)(erlang:get({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'})), (erlang:get({</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDobject, '$class'})):'Width'(</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDobject, erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), graphics})), (erlang:get({</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDobject, '$class'})):'Height'(</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDobject, erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), graphics}))),
            (fun(Target_N74634) -&gt; (erlang:get({Target_N74634, '$class'})):add(Target_N74634, </xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList'}));
            false -&gt; ok
        end;
textObjectText2(This, Argument1, Argument2) -&gt;
    'GDSpecialAnimation':textObjectText2(This, Argument1, Argument2).

textObjectText4(This, X, Y) when is_integer(X), is_integer(Y) -&gt;
        </xsl:text><xsl:value-of select="$name3"/><xsl:text>Size = (fun(Target_N74766) -&gt; (erlang:get({Target_N74766, '$class'})):size(Target_N74766) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList'})),
        case (</xsl:text><xsl:value-of select="$name3"/><xsl:text>Size =/= 0) of
            true -&gt;
            </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayer = (fun(Target_N74851) -&gt; (erlang:get({Target_N74851, '$class'})):get(Target_N74851, 0) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList'})),
            </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDobject = erlang:get({</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayer, gdObject}),
            </xsl:text><xsl:value-of select="$name3"/><xsl:text>X = (X + erlang:get({</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDobject, xP})),
            </xsl:text><xsl:value-of select="$name3"/><xsl:text>Y = (Y + erlang:get({</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDobject, yP})),
            </xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle = 'GameRectangle':new((fun(Target_N75138) -&gt; (erlang:get({Target_N75138, '$class'})):createXY(Target_N75138, </xsl:text><xsl:value-of select="$name3"/><xsl:text>X, </xsl:text><xsl:value-of select="$name3"/><xsl:text>Y) end)(erlang:get({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'})), (erlang:get({</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDobject, '$class'})):'Width'(</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDobject, erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), graphics})), (erlang:get({</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDobject, '$class'})):'Height'(</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDobject, erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), graphics}))),
            (fun(Target_N75278) -&gt; (erlang:get({Target_N75278, '$class'})):add(Target_N75278, </xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList'}));
            false -&gt; ok
        end;
textObjectText4(This, Argument1, Argument2) -&gt;
    'GDSpecialAnimation':textObjectText4(This, Argument1, Argument2).

textObjectText5(This, X, Y) when is_integer(X), is_integer(Y) -&gt;
        </xsl:text><xsl:value-of select="$name5"/><xsl:text>Size = (fun(Target_N75410) -&gt; (erlang:get({Target_N75410, '$class'})):size(Target_N75410) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleList'})),
        case (</xsl:text><xsl:value-of select="$name5"/><xsl:text>Size =/= 0) of
            true -&gt;
            </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayer = (fun(Target_N75495) -&gt; (erlang:get({Target_N75495, '$class'})):get(Target_N75495, 0) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList'})),
            </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDobject = erlang:get({</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayer, gdObject}),
            </xsl:text><xsl:value-of select="$name5"/><xsl:text>X = (X + erlang:get({</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDobject, xP})),
            </xsl:text><xsl:value-of select="$name5"/><xsl:text>Y = (Y + erlang:get({</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDobject, yP})),
            </xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle = 'GameRectangle':new((fun(Target_N75782) -&gt; (erlang:get({Target_N75782, '$class'})):createXY(Target_N75782, </xsl:text><xsl:value-of select="$name5"/><xsl:text>X, </xsl:text><xsl:value-of select="$name5"/><xsl:text>Y) end)(erlang:get({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'})), (erlang:get({</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDobject, '$class'})):'Width'(</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDobject, erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), graphics})), (erlang:get({</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDobject, '$class'})):'Height'(</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDobject, erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), graphics}))),
            (fun(Target_N75922) -&gt; (erlang:get({Target_N75922, '$class'})):add(Target_N75922, </xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleList'}));
            false -&gt; ok
        end;
textObjectText5(This, Argument1, Argument2) -&gt;
    'GDSpecialAnimation':textObjectText5(This, Argument1, Argument2).

open(This) -&gt;
        (fun(Target_N76039) -&gt; (erlang:get({Target_N76039, '$class'})):addListenerInterface(Target_N76039, erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), eventListenerInterfaceLastPoint})) end)('BasicMotionGesturesHandler':getInstance()),
        (fun(Target_N76093) -&gt; (erlang:get({Target_N76093, '$class'})):addListenerInterface(Target_N76093, erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), eventListenerInterfaceLastPoint})) end)('MovedMotionGesturesHandler':getInstance()),
        (fun(Target_N76143) -&gt; (erlang:get({Target_N76143, '$class'})):addListenerInterface(Target_N76143, erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), eventListenerInterfaceLastPoint})) end)('ScrolledMotionGesturesHandler':getInstance()),
        (fun(Target_N76193) -&gt; (erlang:get({Target_N76193, '$class'})):open(Target_N76193) end)('GDFormInputProcessor':getInstance()).

close(This) -&gt;
        (fun(Target_N76261) -&gt; (erlang:get({Target_N76261, '$class'})):close(Target_N76261) end)('GDFormInputProcessor':getInstance()),
        (fun(Target_N76293) -&gt; (erlang:get({Target_N76293, '$class'})):removeListener(Target_N76293, erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), eventListenerInterfaceLastPoint})) end)('MovedMotionGesturesHandler':getInstance()),
        (fun(Target_N76343) -&gt; (erlang:get({Target_N76343, '$class'})):removeListener(Target_N76343, erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), eventListenerInterfaceLastPoint})) end)('BasicMotionGesturesHandler':getInstance()),
        (fun(Target_N76393) -&gt; (erlang:get({Target_N76393, '$class'})):removeListener(Target_N76393, erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), eventListenerInterfaceLastPoint})) end)('ScrolledMotionGesturesHandler':getInstance()),
        MotionEventListOfList = erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), motionEventListOfList}),
        Size = array:size(MotionEventListOfList),
        lists:foreach(fun(Index) -&gt;
            MotionEventList = array:get(Index, MotionEventListOfList),
            (erlang:get({MotionEventList, '$class'})):clear(MotionEventList)
        end, allbinary_java:seq(0, Size - 1)),
        erlang:put({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), lastMotionGestureInput}, erlang:get({erlang:get({This, 'touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), 'NO_MOTION'})).

% throws Exception
reinitInstances(This) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N76767'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N76767'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N76767', size}, {local, ?MODULE, 'N76767', gameLayer}]] end,
        try
        try
        case (not erlang:get({This, 'clear_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'})) of
            true -&gt;
            throw({'$return', ok});
            false -&gt; ok
        end,
        (fun(Target_N76813) -&gt; (erlang:get({Target_N76813, '$class'})):reset(Target_N76813) end)(erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'})),
        AbToGBUtil = 'ABToGBUtil':getInstance(),
        AllBinaryGameLayerManager = erlang:get({AbToGBUtil, allBinaryGameLayerManager}),
        erlang:put({local, ?MODULE, 'N76767', size}, 0),
        erlang:put({local, ?MODULE, 'N76767', gameLayer}, undefined),
        erlang:put({local, ?MODULE, 'N76767', size}, (fun(Target_N77002) -&gt; (erlang:get({Target_N77002, '$class'})):size(Target_N77002) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDInstanceGDGameLayerList'}))),
        lists:foreach(fun(Index) -&gt;
            erlang:put({local, ?MODULE, 'N76767', gameLayer}, (fun(Target_N77061) -&gt; (erlang:get({Target_N77061, '$class'})):get(Target_N77061, Index) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDInstanceGDGameLayerList'}))),
            (fun(Target_N77113) -&gt; (erlang:get({Target_N77113, '$class'})):add(Target_N77113, erlang:get({local, ?MODULE, 'N76767', gameLayer})) end)((fun(Target_N77120) -&gt; (erlang:get({Target_N77120, '$class'})):getAnimationBehavior(Target_N77120) end)((fun(Target_N77127) -&gt; (erlang:get({Target_N77127, '$class'})):getDimensionalBehavior(Target_N77127) end)(erlang:get({local, ?MODULE, 'N76767', gameLayer})))),
            (fun(Target_N77160) -&gt; (erlang:get({Target_N77160, '$class'})):reset(Target_N77160) end)(erlang:get({erlang:get({local, ?MODULE, 'N76767', gameLayer}), gdObject})),
            (fun(Target_N77188) -&gt; (erlang:get({Target_N77188, '$class'})):setAllBinaryGameLayerManager(Target_N77188, AllBinaryGameLayerManager) end)(erlang:get({local, ?MODULE, 'N76767', gameLayer})),
            (erlang:get({AllBinaryGameLayerManager, '$class'})):insert(AllBinaryGameLayerManager, erlang:get({local, ?MODULE, 'N76767', gameLayer}))
        end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N76767', size}) - 1)),
        (fun(Target_N77316) -&gt; (erlang:get({Target_N77316, '$class'})):addAllList(Target_N77316, erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDInstanceGDGameLayerList'})) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList'})),
        erlang:put({local, ?MODULE, 'N76767', size}, (fun(Target_N77381) -&gt; (erlang:get({Target_N77381, '$class'})):size(Target_N77381) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDInstanceGDGameLayerList'}))),
        lists:foreach(fun(Index) -&gt;
            erlang:put({local, ?MODULE, 'N76767', gameLayer}, (fun(Target_N77440) -&gt; (erlang:get({Target_N77440, '$class'})):get(Target_N77440, Index) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDInstanceGDGameLayerList'}))),
            (fun(Target_N77492) -&gt; (erlang:get({Target_N77492, '$class'})):add(Target_N77492, erlang:get({local, ?MODULE, 'N76767', gameLayer})) end)((fun(Target_N77499) -&gt; (erlang:get({Target_N77499, '$class'})):getAnimationBehavior(Target_N77499) end)((fun(Target_N77506) -&gt; (erlang:get({Target_N77506, '$class'})):getDimensionalBehavior(Target_N77506) end)(erlang:get({local, ?MODULE, 'N76767', gameLayer})))),
            (fun(Target_N77539) -&gt; (erlang:get({Target_N77539, '$class'})):reset(Target_N77539) end)(erlang:get({erlang:get({local, ?MODULE, 'N76767', gameLayer}), gdObject})),
            (fun(Target_N77567) -&gt; (erlang:get({Target_N77567, '$class'})):setAllBinaryGameLayerManager(Target_N77567, AllBinaryGameLayerManager) end)(erlang:get({local, ?MODULE, 'N76767', gameLayer})),
            (erlang:get({AllBinaryGameLayerManager, '$class'})):insert(AllBinaryGameLayerManager, erlang:get({local, ?MODULE, 'N76767', gameLayer}))
        end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N76767', size}) - 1)),
        (fun(Target_N77695) -&gt; (erlang:get({Target_N77695, '$class'})):addAllList(Target_N77695, erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDInstanceGDGameLayerList'})) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList'})),
        erlang:put({local, ?MODULE, 'N76767', size}, (fun(Target_N77760) -&gt; (erlang:get({Target_N77760, '$class'})):size(Target_N77760) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDInstanceGDGameLayerList'}))),
        lists:foreach(fun(Index) -&gt;
            erlang:put({local, ?MODULE, 'N76767', gameLayer}, (fun(Target_N77819) -&gt; (erlang:get({Target_N77819, '$class'})):get(Target_N77819, Index) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDInstanceGDGameLayerList'}))),
            (fun(Target_N77871) -&gt; (erlang:get({Target_N77871, '$class'})):add(Target_N77871, erlang:get({local, ?MODULE, 'N76767', gameLayer})) end)((fun(Target_N77878) -&gt; (erlang:get({Target_N77878, '$class'})):getAnimationBehavior(Target_N77878) end)((fun(Target_N77885) -&gt; (erlang:get({Target_N77885, '$class'})):getDimensionalBehavior(Target_N77885) end)(erlang:get({local, ?MODULE, 'N76767', gameLayer})))),
            (fun(Target_N77918) -&gt; (erlang:get({Target_N77918, '$class'})):reset(Target_N77918) end)(erlang:get({erlang:get({local, ?MODULE, 'N76767', gameLayer}), gdObject})),
            (fun(Target_N77946) -&gt; (erlang:get({Target_N77946, '$class'})):setAllBinaryGameLayerManager(Target_N77946, AllBinaryGameLayerManager) end)(erlang:get({local, ?MODULE, 'N76767', gameLayer})),
            (erlang:get({AllBinaryGameLayerManager, '$class'})):insert(AllBinaryGameLayerManager, erlang:get({local, ?MODULE, 'N76767', gameLayer}))
        end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N76767', size}) - 1)),
        (fun(Target_N78074) -&gt; (erlang:get({Target_N78074, '$class'})):addAllList(Target_N78074, erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDInstanceGDGameLayerList'})) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList'})),
        erlang:put({local, ?MODULE, 'N76767', size}, (fun(Target_N78139) -&gt; (erlang:get({Target_N78139, '$class'})):size(Target_N78139) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList'}))),
        lists:foreach(fun(Index) -&gt;
            erlang:put({local, ?MODULE, 'N76767', gameLayer}, (fun(Target_N78198) -&gt; (erlang:get({Target_N78198, '$class'})):get(Target_N78198, Index) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList'}))),
            (fun(Target_N78250) -&gt; (erlang:get({Target_N78250, '$class'})):add(Target_N78250, erlang:get({local, ?MODULE, 'N76767', gameLayer})) end)((fun(Target_N78257) -&gt; (erlang:get({Target_N78257, '$class'})):getAnimationBehavior(Target_N78257) end)((fun(Target_N78264) -&gt; (erlang:get({Target_N78264, '$class'})):getDimensionalBehavior(Target_N78264) end)(erlang:get({local, ?MODULE, 'N76767', gameLayer})))),
            (fun(Target_N78297) -&gt; (erlang:get({Target_N78297, '$class'})):reset(Target_N78297) end)(erlang:get({erlang:get({local, ?MODULE, 'N76767', gameLayer}), gdObject})),
            (fun(Target_N78325) -&gt; (erlang:get({Target_N78325, '$class'})):setAllBinaryGameLayerManager(Target_N78325, AllBinaryGameLayerManager) end)(erlang:get({local, ?MODULE, 'N76767', gameLayer})),
            (erlang:get({AllBinaryGameLayerManager, '$class'})):insert(AllBinaryGameLayerManager, erlang:get({local, ?MODULE, 'N76767', gameLayer}))
        end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N76767', size}) - 1)),
        (fun(Target_N78453) -&gt; (erlang:get({Target_N78453, '$class'})):addAllList(Target_N78453, erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList'})) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList'})),
        erlang:put({local, ?MODULE, 'N76767', size}, (fun(Target_N78518) -&gt; (erlang:get({Target_N78518, '$class'})):size(Target_N78518) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList'}))),
        lists:foreach(fun(Index) -&gt;
            erlang:put({local, ?MODULE, 'N76767', gameLayer}, (fun(Target_N78577) -&gt; (erlang:get({Target_N78577, '$class'})):get(Target_N78577, Index) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList'}))),
            (fun(Target_N78629) -&gt; (erlang:get({Target_N78629, '$class'})):add(Target_N78629, erlang:get({local, ?MODULE, 'N76767', gameLayer})) end)((fun(Target_N78636) -&gt; (erlang:get({Target_N78636, '$class'})):getAnimationBehavior(Target_N78636) end)((fun(Target_N78643) -&gt; (erlang:get({Target_N78643, '$class'})):getDimensionalBehavior(Target_N78643) end)(erlang:get({local, ?MODULE, 'N76767', gameLayer})))),
            (fun(Target_N78676) -&gt; (erlang:get({Target_N78676, '$class'})):reset(Target_N78676) end)(erlang:get({erlang:get({local, ?MODULE, 'N76767', gameLayer}), gdObject})),
            (fun(Target_N78704) -&gt; (erlang:get({Target_N78704, '$class'})):setAllBinaryGameLayerManager(Target_N78704, AllBinaryGameLayerManager) end)(erlang:get({local, ?MODULE, 'N76767', gameLayer})),
            (erlang:get({AllBinaryGameLayerManager, '$class'})):insert(AllBinaryGameLayerManager, erlang:get({local, ?MODULE, 'N76767', gameLayer}))
        end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N76767', size}) - 1)),
        (fun(Target_N78832) -&gt; (erlang:get({Target_N78832, '$class'})):addAllList(Target_N78832, erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList'})) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList'})),
        (fun(Target_N78885) -&gt; (erlang:get({Target_N78885, '$class'})):build(Target_N78885) end)(erlang:get({This, 'builder_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'})),
        (fun(Target_N78908) -&gt; (erlang:get({Target_N78908, '$class'})):putF(Target_N78908, "This layout should not be the highscore layout", This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil})),
        erlang:put({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), highscoreSubmissionComplete}, false),
        erlang:put({This, 'clear_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}, false)
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N76767'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

reset(This) -&gt;
        erlang:put({This, 'clear_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}, true),
        (fun(Target_N79084) -&gt; (erlang:get({Target_N79084, '$class'})):reset(Target_N79084) end)('GDFormInputProcessor':getInstance()),
        (fun(Target_N79112) -&gt; (erlang:get({Target_N79112, '$class'})):clear(Target_N79112) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList'})),
        (fun(Target_N79147) -&gt; (erlang:get({Target_N79147, '$class'})):clear(Target_N79147) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerList'})),
        (fun(Target_N79178) -&gt; (erlang:get({Target_N79178, '$class'})):clear(Target_N79178) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList'})),
        (fun(Target_N79213) -&gt; (erlang:get({Target_N79213, '$class'})):clear(Target_N79213) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList'})),
        (fun(Target_N79244) -&gt; (erlang:get({Target_N79244, '$class'})):clear(Target_N79244) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList'})),
        (fun(Target_N79275) -&gt; (erlang:get({Target_N79275, '$class'})):clear(Target_N79275) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList'})),
        (fun(Target_N79310) -&gt; (erlang:get({Target_N79310, '$class'})):clear(Target_N79310) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList'})),
        (fun(Target_N79341) -&gt; (erlang:get({Target_N79341, '$class'})):clear(Target_N79341) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList'})),
        (fun(Target_N79372) -&gt; (erlang:get({Target_N79372, '$class'})):clear(Target_N79372) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList'})),
        (fun(Target_N79407) -&gt; (erlang:get({Target_N79407, '$class'})):clear(Target_N79407) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList'})),
        (fun(Target_N79438) -&gt; (erlang:get({Target_N79438, '$class'})):clear(Target_N79438) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList'})),
        (fun(Target_N79469) -&gt; (erlang:get({Target_N79469, '$class'})):clear(Target_N79469) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList'})),
        (fun(Target_N79504) -&gt; (erlang:get({Target_N79504, '$class'})):clear(Target_N79504) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleList'})),
        (fun(Target_N79535) -&gt; (erlang:get({Target_N79535, '$class'})):clear(Target_N79535) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}), '</xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList'})),
        (fun(Target_N79566) -&gt; (erlang:get({Target_N79566, '$class'})):clear(Target_N79566) end)(erlang:get({This, 'gdNodes_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'})).

getGlobals(This) -&gt;
        erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation'}).

</xsl:text></xsl:template>
<xsl:variable name="name0" select="$scene/objects[16]/name"/>
<xsl:variable name="name1" select="$scene/objects[1]/name"/>
<xsl:variable name="name2" select="$scene/objects[2]/name"/>
<xsl:variable name="name3" select="$scene/objects[3]/name"/>
<xsl:variable name="name4" select="$scene/objects[4]/name"/>
<xsl:variable name="name5" select="$scene/objects[5]/name"/>
<xsl:variable name="name6" select="$scene/objects[6]/name"/>
<xsl:variable name="name7" select="$scene/objects[7]/name"/>
<xsl:variable name="name8" select="$scene/objects[8]/name"/>
<xsl:variable name="name9" select="$scene/objects[9]/name"/>
<xsl:variable name="name10" select="$scene/objects[10]/name"/>
<xsl:variable name="name11" select="$scene/objects[11]/name"/>
<xsl:variable name="name12" select="$scene/objects[12]/name"/>
<xsl:variable name="name13" select="$scene/objects[13]/name"/>
<xsl:variable name="name14" select="$scene/objects[14]/name"/>
<xsl:variable name="name15" select="$scene/objects[15]/name"/>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
