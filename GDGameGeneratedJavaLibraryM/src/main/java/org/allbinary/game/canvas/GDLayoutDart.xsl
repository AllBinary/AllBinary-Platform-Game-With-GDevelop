<?xml version="1.0" encoding="UTF-8"?>
<!--
AllBinary Open License Version 1
Copyright (c) 2011 AllBinary

By agreeing to this license you and any business entity you represent are
legally bound to the AllBinary Open License Version 1 legal agreement.

You may obtain the AllBinary Open License Version 1 legal agreement from
AllBinary or the root directory of AllBinary's AllBinary Platform repository.

Created By: Travis Berthelot
-->
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDSceneCommonDart.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDSceneAnimationDart.xsl" />
    <xsl:template match="/game">
        <xsl:for-each select="layouts[position() - 1 = <GD_CURRENT_INDEX>]">
            <xsl:variable name="index" select="count(preceding-sibling::layouts)" />
            <xsl:variable name="class" select="concat('GD', $index, 'SpecialAnimation')" />
            <xsl:variable name="layout" select="name" />
            <xsl:variable name="conditions" select="events//conditions | ../externalEvents[associatedLayout = $layout]/events//conditions | ../externalLayouts[associatedLayout = $layout]/events//conditions" />
        <xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import 'package:allbinary/org/allbinary/game/canvas/GDSpecialAnimation.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDGameGlobals.dart';
import 'package:allbinary/org/allbinary/logic/NullUtil.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColorFactory.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColorSetUtil.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';
import 'package:allbinary/org/allbinary/game/canvas/ABToGBUtil.dart';
import 'package:allbinary/org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index" /><xsl:text>GDObjectsFactory.dart';
import 'package:allbinary/org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index" /><xsl:text>LayoutUtil.dart';
import 'package:allbinary/org/allbinary/game/canvas/</xsl:text><xsl:value-of select="$class" /><xsl:text>Builder.dart';
import 'package:allbinary/org/allbinary/game/canvas/</xsl:text><xsl:value-of select="$class" /><xsl:text>Globals.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDGlobalsSpecialAnimation.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDExtensionGDNodes.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDSceneGlobals.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryGameLayerManager.dart';
import 'package:allbinary/org/allbinary/game/layer/form/GDFormInputProcessor.dart';
import 'package:allbinary/org/allbinary/game/layout/GDNodeStatsFactory.dart';
import 'package:allbinary/org/allbinary/game/layout/GDNodeUtil.dart';
import 'package:allbinary/org/allbinary/game/layout/GDUtil.dart';
import 'package:allbinary/org/allbinary/graphics/displayable/MyCanvas.dart';
import 'package:allbinary/org/allbinary/graphics/PointFactory.dart';
import 'package:allbinary/org/allbinary/graphics/Rectangle.dart';
import 'package:allbinary/org/allbinary/input/motion/gesture/observer/BasicMotionGesturesHandler.dart';
import 'package:allbinary/org/allbinary/input/motion/gesture/observer/MovedMotionGesturesHandler.dart';
import 'package:allbinary/org/allbinary/input/motion/gesture/observer/ScrolledMotionGesturesHandler.dart';
import 'package:allbinary/org/allbinary/input/motion/gesture/observer/MotionGestureEvent.dart';
import 'package:allbinary/org/allbinary/input/motion/gesture/TouchMotionGestureFactory.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/time/GameTickTimeDelayHelperFactory.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';

class </xsl:text><xsl:value-of select="$class" /><xsl:text> extends GDSpecialAnimation {
    static </xsl:text><xsl:value-of select="$class" /><xsl:text>? _instance;
    static </xsl:text><xsl:value-of select="$class" /><xsl:text> getInstance() => _instance!;

    static </xsl:text><xsl:value-of select="$class" /><xsl:text> getInstance2(MyCanvas canvas, AllBinaryGameLayerManager manager) {
        final bridge = ABToGBUtil.getInstance();
        bridge.abCanvas = canvas;
        bridge.allBinaryGameLayerManager = manager;
        final previous = _instance;
        if (previous != null) {
            previous.reinitInstances();
            return previous;
        }
        return _instance = </xsl:text><xsl:value-of select="$class" /><xsl:text>();
    }

    final nullUtil = NullUtil.getInstance();
    final pointFactory = PointFactory.getInstance();
    final gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();
    final gdNodes = GDNodeUtil.getInstance().getOrCreateInstance(</xsl:text><xsl:value-of select="$index" /><xsl:text>);
    final gdUtil = GDUtil.getInstance();
    final gameGlobals = GDGameGlobals.getInstance();
    final globalAnimation = GDGlobalsSpecialAnimation.getInstance();
    final touch = TouchMotionGestureFactory.getInstance();
    late final </xsl:text><xsl:value-of select="$class" /><xsl:text>Globals globals;
    late final </xsl:text><xsl:value-of select="$class" /><xsl:text>Builder builder;
    bool cleared = false;

    </xsl:text><xsl:value-of select="$class" /><xsl:text>() {
        GDExtensionGDNodes.getInstance();
        GD</xsl:text><xsl:value-of select="$index" /><xsl:text>LayoutUtil.getInstance();
        final stats = GDNodeStatsFactory.getInstance();
        stats.reset();
        globals = </xsl:text><xsl:value-of select="$class" /><xsl:text>Globals.getInstanceOrCreate();
        GD</xsl:text><xsl:value-of select="$index" /><xsl:text>GDObjectsFactory.getInstanceOrCreate();
        builder = </xsl:text><xsl:value-of select="$class" /><xsl:text>Builder();
        stats.log(StringMaker(), this);
    }

    void _drainMotion(BasicArrayList queue, bool scrolling) {
        int count = queue.size();
        bool pressed = false;
        for (int i = 0; i &lt; count; ++i) {
            final event = queue.get(i) as MotionGestureEvent;
            final input = event.getMotionGesture();
            if (identical(input, touch.PRESSED)) {
                globals.lastMotionGestureInput = input;
                pressed = true;
            } else if (identical(input, touch.RELEASED)) {
                if (pressed) {
                    count = i;
                    break;
                }
                if (scrolling) {
                    globals.lastScrollingMotionGestureInput = input;
                } else {
                    globals.lastMotionGestureInput = input;
                }
            }
            if (scrolling) {
</xsl:text>
            <xsl:for-each select="$conditions[starts-with(type/value, 'IsMouseWheelScrolling')]">
                <xsl:variable name="field"><xsl:call-template name="dart-motion-field" /></xsl:variable>
        <xsl:text>                globals.</xsl:text><xsl:value-of select="$field" /><xsl:text>GDNode_</xsl:text><xsl:value-of select="number(substring(generate-id(), 2)) - 65536" /><xsl:text>.processScrolling(event, globals.lastScrollingMotionGestureInput);
</xsl:text>
            </xsl:for-each>
        <xsl:text>                continue;
            }
            globals.lastPointGDNode.processMotion(event, globals.lastMotionGestureInput);
</xsl:text>
            <xsl:for-each select="$conditions[not(starts-with(type/value, 'IsMouseWheelScrolling'))]">
                <xsl:variable name="field"><xsl:call-template name="dart-motion-field" /></xsl:variable>
                <xsl:if test="string-length($field)">
                    <xsl:variable name="node" select="concat($field, 'GDNode_', number(substring(generate-id(), 2)) - 65536)" />
        <xsl:text>            globals.</xsl:text><xsl:value-of select="$node" /><xsl:text>.processMotion(event, globals.lastMotionGestureInput);
            if (identical(input, touch.RELEASED)) globals.</xsl:text><xsl:value-of select="$node" /><xsl:text>.processReleased();
</xsl:text>
                </xsl:if>
            </xsl:for-each>
        <xsl:text>        }
        for (int i = 0; i &lt; count; ++i) queue.removeAt(0);
    }

    void processMotionEvents() {
        _drainMotion(globals.motionEventListOfList[globals.processingMotionEventListIndex]!, false);
        _drainMotion(globals.scrollingMotionEventListOfList[globals.processingScrollingMotionEventListIndex]!, true);
    }

    @override
    void process() {
        final clock = gdUtil.globalsGameTickTimeDelayHelper;
        clock.loop();
        globals.processingMotionEventListIndex ^= 1;
        globals.inUseMotionEventListIndex = 1 - globals.processingMotionEventListIndex;
        globals.processingScrollingMotionEventListIndex ^= 1;
        globals.inUseScrollingMotionEventListIndex = 1 - globals.processingScrollingMotionEventListIndex;
        processMotionEvents();
        gdNodes.process();
        final timeDelta = clock.timeDelta;
        globalAnimation.process(timeDelta);
</xsl:text>
            <xsl:for-each select="events[type = 'BuiltinCommonInstructions::Standard' or type = 'BuiltinCommonInstructions::ForEach' or type = 'BuiltinCommonInstructions::ForEachChildVariable' or type = 'BuiltinCommonInstructions::While' or type = 'BuiltinCommonInstructions::Group' or type = 'BuiltinCommonInstructions::Repeat']">
        <xsl:text>        gameGlobals.nodeArray[gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id(), 2)) - 65536" /><xsl:text>]!.process();
</xsl:text>
            </xsl:for-each>
            <xsl:call-template name="animation-objects" />
        <xsl:text>        clock.lastStartTime = gameTickTimeDelayHelper.startTime;
    }

    void _textBounds(BasicArrayList rectangles, BasicArrayList layers, int x, int y) {
        if (rectangles.size() == 0) return;
        final obj = (layers.get(0) as GDGameLayer).gdObject;
        rectangles.add(Rectangle(pointFactory.createXY(x + obj.xP, y + obj.yP),
            obj.Width(globals.graphics), obj.Height(globals.graphics)));
    }

    void paint(dynamic graphics, int x, int y) {
</xsl:text>
            <xsl:call-template name="animation-color" />
            <xsl:for-each select="instances[name = ../objects[type = 'TextObject::Text']/name]">
        <xsl:text>        _textBounds(globals.</xsl:text><xsl:value-of select="name" /><xsl:text>RectangleList, globals.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerList, x, y);
</xsl:text>
            </xsl:for-each>
        <xsl:text>    }

    @override
    void open() {
        BasicMotionGesturesHandler.getInstance().addListenerInterface(globals.eventListenerInterfaceLastPoint);
        MovedMotionGesturesHandler.getInstance().addListenerInterface(globals.eventListenerInterfaceLastPoint);
        ScrolledMotionGesturesHandler.getInstance().addListenerInterface(globals.eventListenerInterfaceLastPoint);
        GDFormInputProcessor.getInstance().open();
    }

    @override
    void close() {
        GDFormInputProcessor.getInstance().close();
        MovedMotionGesturesHandler.getInstance().removeListener(globals.eventListenerInterfaceLastPoint);
        BasicMotionGesturesHandler.getInstance().removeListener(globals.eventListenerInterfaceLastPoint);
        ScrolledMotionGesturesHandler.getInstance().removeListener(globals.eventListenerInterfaceLastPoint);
        for (final queue in globals.motionEventListOfList) {
            queue!.clear();
        }
        globals.lastMotionGestureInput = touch.NO_MOTION;
    }

    void _restore(AllBinaryGameLayerManager manager, BasicArrayList cached, BasicArrayList layers) {
        final size = cached.size();
        for (int i = 0; i &lt; size; ++i) {
            final layer = cached.get(i) as GDGameLayer;
            layer.getDimensionalBehavior().getAnimationBehavior().add(layer);
            layer.gdObject.reset();
            layer.setAllBinaryGameLayerManager(manager);
            manager.insert(layer);
        }
        layers.addAllList(cached);
    }

    void reinitInstances() {
        if (!cleared) return;
        globals.reset();
        final manager = ABToGBUtil.getInstance().allBinaryGameLayerManager;
</xsl:text>
            <xsl:for-each select="objects[name = ../instances/name]">
        <xsl:text>        _restore(manager, globals.</xsl:text><xsl:value-of select="name" /><xsl:text>GDInstanceGDGameLayerList, globals.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerList);
</xsl:text>
            </xsl:for-each>
        <xsl:text>        builder.build();
        globals.highscoreSubmissionComplete = false;
        cleared = false;
    }

    @override
    void reset() {
        cleared = true;
        GDFormInputProcessor.getInstance().reset();
</xsl:text>
            <xsl:for-each select="objects">
        <xsl:text>        globals.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerList.clear();
</xsl:text>
                <xsl:if test="type = 'TextObject::Text'">
        <xsl:text>        globals.</xsl:text><xsl:value-of select="name" /><xsl:text>RectangleList.clear();
</xsl:text>
                </xsl:if>
        <xsl:text>        globals.</xsl:text><xsl:value-of select="name" /><xsl:text>CacheGDGameLayerList.clear();
</xsl:text>
            </xsl:for-each>
        <xsl:text>        gdNodes.clear();
    }

    @override
    GDSceneGlobals getGlobals() => globals;
}
</xsl:text>
        </xsl:for-each>
    </xsl:template>
</xsl:stylesheet>
