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
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDGlobalsAnimationCs.xsl" />

    <xsl:template match="/game">
        <xsl:for-each select="layouts[position() - 1 = <GD_CURRENT_INDEX>]">
            <xsl:variable name="index" select="count(preceding-sibling::layouts)" />
            <xsl:variable name="prefix" select="concat('GD', $index)" />
            <xsl:variable name="class" select="concat($prefix, 'SpecialAnimation')" />
            <xsl:variable name="layout" select="name" />
            <xsl:variable name="conditions" select="events//conditions | ../externalEvents[associatedLayout = $layout]/events//conditions | ../externalLayouts[associatedLayout = $layout]/events//conditions" />
            <xsl:text>// Generated Code Do Not Modify
using System;
using Graphics = javax.microedition.lcdui.Graphics;
using org.allbinary.game.layer;
using org.allbinary.game.layer.form;
using org.allbinary.game.layout;
using org.allbinary.graphics;
using org.allbinary.graphics.color;
using org.allbinary.graphics.displayable;
using org.allbinary.input.motion.gesture;
using org.allbinary.input.motion.gesture.observer;
using org.allbinary.math;
using org.allbinary.logic;
using org.allbinary.logic.@string;
using org.allbinary.time;
using org.allbinary.util;

namespace org.allbinary.game.canvas;

public class </xsl:text><xsl:value-of select="$class" /><xsl:text> : GDSpecialAnimation
{
    private static object instance = NullUtil.getInstance().NULL_OBJECT;

    public static </xsl:text><xsl:value-of select="$class" /><xsl:text> getInstance(MyCanvas abCanvas, AllBinaryGameLayerManager allBinaryGameLayerManager)
    {
        var bridge = ABToGBUtil.getInstance();
        bridge.abCanvas = abCanvas;
        bridge.allBinaryGameLayerManager = allBinaryGameLayerManager;
        if (instance == NullUtil.getInstance().NULL_OBJECT) {
            instance = new </xsl:text><xsl:value-of select="$class" /><xsl:text>();
        } else {
            getInstance().reinitInstances();
        }
        return getInstance();
    }

    public new static </xsl:text><xsl:value-of select="$class" /><xsl:text> getInstance()
    {
        return (</xsl:text><xsl:value-of select="$class" /><xsl:text>) instance;
    }

    private readonly NullUtil nullUtil = NullUtil.getInstance();
    private readonly ArrayUtil arrayUtil = ArrayUtil.getInstance();
    private readonly PointFactory pointFactory = PointFactory.getInstance();
    private readonly RectangleCollisionUtil rectangleCollisionUtil = RectangleCollisionUtil.getInstance();
    private readonly GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();
    private readonly BaseGDNodeStats gdNodeStatsFactory = GDNodeStatsFactory.getInstance();
    private readonly StringMaker stringBuilder = new StringMaker();
    private readonly GDNodes gdNodes = GDNodeUtil.getInstance().getOrCreateInstance(</xsl:text><xsl:value-of select="$index" /><xsl:text>);
    private readonly GDUtil gdUtil = GDUtil.getInstance();
    private readonly GDGameGlobals gameGlobals = GDGameGlobals.getInstance();
    private readonly GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
    private readonly GDGlobalsSpecialAnimation gdGlobalsSpecialAnimation = GDGlobalsSpecialAnimation.getInstance();
    private readonly </xsl:text><xsl:value-of select="$class" /><xsl:text>Globals globals;
    private readonly </xsl:text><xsl:value-of select="$class" /><xsl:text>Builder builder;
    private readonly TouchMotionGestureFactory touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();
    private bool clear = false;

    private </xsl:text><xsl:value-of select="$class" /><xsl:text>()
    {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        float scale = </xsl:text><xsl:value-of select="$prefix" /><xsl:text>LayoutUtil.getInstance().scale;
</xsl:text>
            <xsl:if test="$index = 1 and /game/properties/scale">
                <xsl:text>        float scaleTouchButtons = GDConfig.getInstance().getGameScale(</xsl:text><xsl:value-of select="/game/properties/scale/android" /><xsl:text>, </xsl:text><xsl:value-of select="/game/properties/scale/html" /><xsl:text>, </xsl:text><xsl:value-of select="/game/properties/scale/j2se" /><xsl:text>);
</xsl:text>
            </xsl:if>
            <xsl:text>        this.gdNodeStatsFactory.reset();
        this.globals = </xsl:text><xsl:value-of select="$class" /><xsl:text>Globals.getInstanceOrCreate();
        </xsl:text><xsl:value-of select="$prefix" /><xsl:text>GDObjectsFactory.getInstanceOrCreate();
        this.builder = new </xsl:text><xsl:value-of select="$class" /><xsl:text>Builder();
        this.gdNodeStatsFactory.log(this.stringBuilder, this);
        this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR);
    }

    private void processMotionEvents()
    {
        this.drainMotionQueue(this.globals.motionEventListOfList[this.globals.processingMotionEventListIndex], false);
        this.drainMotionQueue(this.globals.scrollingMotionEventListOfList[this.globals.processingScrollingMotionEventListIndex], true);
    }

    private void drainMotionQueue(BasicArrayList queue, bool scrolling)
    {
        int count = queue.size();
        bool pressedAlready = false;
        for (int i = 0; i &lt; count; i++) {
            var motion = (MotionGestureEvent) queue.get(i);
            var input = motion.getMotionGesture();
            if (input == this.touchMotionGestureFactory.PRESSED) {
                this.globals.lastMotionGestureInput = input;
                pressedAlready = true;
            } else if (input == this.touchMotionGestureFactory.RELEASED) {
                if (pressedAlready) {
                    count = i;
                    break;
                }
                if (scrolling) this.globals.lastScrollingMotionGestureInput = input;
                else this.globals.lastMotionGestureInput = input;
            }
            if (scrolling) {
</xsl:text>
            <xsl:for-each select="$conditions[type/value = 'IsMouseWheelScrollingUp' or type/value = 'IsMouseWheelScrollingDown']">
                <xsl:text>                this.globals.m</xsl:text><xsl:value-of select="substring(type/value, 4)" /><xsl:text>GDNode_</xsl:text><xsl:value-of select="number(substring(generate-id(), 2)) - 65536" /><xsl:text>.processMotion(motion, this.globals.lastScrollingMotionGestureInput);
</xsl:text>
            </xsl:for-each>
            <xsl:text>                continue;
            }
            this.globals.lastPointGDNode.processMotion(motion, this.globals.lastMotionGestureInput);
</xsl:text>
            <xsl:for-each select="$conditions[type/value = 'SourisBouton' or starts-with(type/value, 'MouseButton') or type/value = 'SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed']">
                <xsl:variable name="node">
                    <xsl:choose>
                        <xsl:when test="type/value = 'SourisBouton'">mouseButton</xsl:when>
                        <xsl:when test="starts-with(type/value, 'MouseButton')"><xsl:value-of select="concat('m', substring(type/value, 2))" /></xsl:when>
                        <xsl:otherwise>spriteMultitouchJoystick</xsl:otherwise>
                    </xsl:choose>
                    <xsl:text>GDNode_</xsl:text><xsl:value-of select="number(substring(generate-id(), 2)) - 65536" />
                </xsl:variable>
                <xsl:text>            this.globals.</xsl:text><xsl:value-of select="$node" /><xsl:text>.processMotion(motion, this.globals.lastMotionGestureInput);
            if (input == this.touchMotionGestureFactory.RELEASED) this.globals.</xsl:text><xsl:value-of select="$node" /><xsl:text>.processReleased();
</xsl:text>
            </xsl:for-each>
            <xsl:text>        }
        for (int i = 0; i &lt; count; i++) queue.removeAt(0);
    }

    public override void process()
    {
        try {
            this.gdUtil.globalsGameTickTimeDelayHelper.loop();
            this.globals.processingMotionEventListIndex ^= 1;
            this.globals.inUseMotionEventListIndex = 1 - this.globals.processingMotionEventListIndex;
            this.globals.processingScrollingMotionEventListIndex ^= 1;
            this.globals.inUseScrollingMotionEventListIndex = 1 - this.globals.processingScrollingMotionEventListIndex;
            this.processMotionEvents();
            this.gdNodes.process();
            long timeDelta = this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta;
            this.gdGlobalsSpecialAnimation.process(timeDelta);
</xsl:text>
            <xsl:for-each select="events[type = 'BuiltinCommonInstructions::Standard' or type = 'BuiltinCommonInstructions::ForEach' or type = 'BuiltinCommonInstructions::ForEachChildVariable' or type = 'BuiltinCommonInstructions::While' or type = 'BuiltinCommonInstructions::Group' or type = 'BuiltinCommonInstructions::Repeat']">
                <xsl:text>            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id(), 2)) - 65536" /><xsl:text>].process();
</xsl:text>
            </xsl:for-each>
            <xsl:call-template name="animate-objects" />
            <xsl:text>            this.gdUtil.globalsGameTickTimeDelayHelper.lastStartTime = this.gameTickTimeDelayHelper.startTime;
        } catch (Exception e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
        }
    }

    public virtual void paint(Graphics graphics, int x, int y)
    {
</xsl:text>
            <xsl:call-template name="animation-paint-color" />
            <xsl:for-each select="instances[name = ../objects[type = 'TextObject::Text']/name]">
                <xsl:text>        this.updateTextBounds(this.globals.</xsl:text><xsl:value-of select="name" /><xsl:text>RectangleList, this.globals.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerList, x, y);
</xsl:text>
            </xsl:for-each>
            <xsl:text>    }

    private void updateTextBounds(BasicArrayList rectangles, BasicArrayList layers, int x, int y)
    {
        if (rectangles.size() == 0) return;
        var obj = ((GDGameLayer) layers.get(0)).gdObject;
        var point = this.pointFactory.createXY(x + obj.xP, y + obj.yP);
        rectangles.add(new Rectangle(point, obj.Width(this.globals.graphics), obj.Height(this.globals.graphics)));
    }

    public override void open()
    {
        BasicMotionGesturesHandler.getInstance().addListenerInterface(this.globals.eventListenerInterfaceLastPoint);
        MovedMotionGesturesHandler.getInstance().addListenerInterface(this.globals.eventListenerInterfaceLastPoint);
        ScrolledMotionGesturesHandler.getInstance().addListenerInterface(this.globals.eventListenerInterfaceLastPoint);
        GDFormInputProcessor.getInstance().open();
    }

    public override void close()
    {
        GDFormInputProcessor.getInstance().close();
        MovedMotionGesturesHandler.getInstance().removeListener(this.globals.eventListenerInterfaceLastPoint);
        BasicMotionGesturesHandler.getInstance().removeListener(this.globals.eventListenerInterfaceLastPoint);
        ScrolledMotionGesturesHandler.getInstance().removeListener(this.globals.eventListenerInterfaceLastPoint);
        foreach (var queue in this.globals.motionEventListOfList) queue.clear();
        this.globals.lastMotionGestureInput = this.touchMotionGestureFactory.NO_MOTION;
    }

    public virtual void reinitInstances()
    {
        if (!this.clear) return;
        this.globals.reset();
        var manager = ABToGBUtil.getInstance().allBinaryGameLayerManager;
</xsl:text>
            <xsl:for-each select="objects[name = ../instances/name]">
                <xsl:text>        this.restoreLayers(manager, this.globals.</xsl:text><xsl:value-of select="name" /><xsl:text>GDInstanceGDGameLayerList, this.globals.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerList);
</xsl:text>
            </xsl:for-each>
            <xsl:text>        this.builder.build();
        this.globals.highscoreSubmissionComplete = false;
        this.clear = false;
    }

    private void restoreLayers(AllBinaryGameLayerManager manager, BasicArrayList cached, BasicArrayList layers)
    {
        int count = cached.size();
        for (int i = 0; i &lt; count; i++) {
            var layer = (GDGameLayer) cached.get(i);
            layer.getDimensionalBehavior().getAnimationBehavior().add(layer);
            layer.gdObject.reset();
            layer.setAllBinaryGameLayerManager(manager);
            manager.insert(layer);
        }
        layers.addAllList(cached);
    }

    public override void reset()
    {
        this.clear = true;
        GDFormInputProcessor.getInstance().reset();
</xsl:text>
            <xsl:for-each select="objects">
                <xsl:text>        this.globals.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerList.clear();
</xsl:text>
                <xsl:if test="type = 'TextObject::Text'">
                    <xsl:text>        this.globals.</xsl:text><xsl:value-of select="name" /><xsl:text>RectangleList.clear();
</xsl:text>
                </xsl:if>
                <xsl:text>        this.globals.</xsl:text><xsl:value-of select="name" /><xsl:text>CacheGDGameLayerList.clear();
</xsl:text>
            </xsl:for-each>
            <xsl:text>        this.gdNodes.clear();
    }

    public override GDSceneGlobals getGlobals()
    {
        return this.globals;
    }
}
</xsl:text>
        </xsl:for-each>
    </xsl:template>
</xsl:stylesheet>
