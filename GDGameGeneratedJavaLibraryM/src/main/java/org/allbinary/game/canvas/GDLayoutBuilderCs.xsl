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
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDNodeId.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDEventWithOnceCondition.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/condition/GDEventWithKeyFromTextCondition.xsl" />

    <xsl:output method="text" />

    <xsl:template match="/game">
        <xsl:for-each select="layouts">
            <xsl:variable name="layoutIndex" select="position() - 1" />
            <xsl:if test="$layoutIndex = <GD_CURRENT_INDEX>">
                <xsl:call-template name="layout-builder">
                    <xsl:with-param name="layoutIndex" select="$layoutIndex" />
                </xsl:call-template>
            </xsl:if>
        </xsl:for-each>
    </xsl:template>

    <xsl:template name="layout-builder">
        <xsl:param name="layoutIndex" />
        <xsl:variable name="prefix" select="concat('GD', $layoutIndex)" />
        <xsl:variable name="layoutName" select="name" />
        <xsl:text>// Generated Code Do Not Modify
using System;
using AnimationBehavior = org.allbinary.animation.AnimationBehavior;
using SpecialAnimation = org.allbinary.animation.special.SpecialAnimation;
using GameGlobalsFactory = org.allbinary.canvas.GameGlobalsFactory;
using BaseGDNodeStats = org.allbinary.game.layout.BaseGDNodeStats;
using GDNodeStatsFactory = org.allbinary.game.layout.GDNodeStatsFactory;
using GDObjectStrings = org.allbinary.game.layout.GDObjectStrings;
using GDUtil = org.allbinary.game.layout.GDUtil;
using TempGameLayerUtil = org.allbinary.game.layer.special.TempGameLayerUtil;
using PointFactory = org.allbinary.graphics.PointFactory;
using BasicColorUtil = org.allbinary.graphics.color.BasicColorUtil;
using SmallBasicColorCacheFactory = org.allbinary.graphics.color.SmallBasicColorCacheFactory;
using GameTickDisplayInfoSingleton = org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
using NullUtil = org.allbinary.logic.NullUtil;
using SmallIntegerSingletonFactory = org.allbinary.logic.math.SmallIntegerSingletonFactory;
using ArrayUtil = org.allbinary.util.ArrayUtil;
using AllBinaryGameCanvas = org.allbinary.game.displayable.canvas.AllBinaryGameCanvas;
using GameInputProcessor = org.allbinary.game.input.GameInputProcessor;
using GameInputProcessorUtil = org.allbinary.game.input.GameInputProcessorUtil;
using GDNode = org.allbinary.game.layout.GDNode;
using MotionGestureInput = org.allbinary.input.motion.gesture.MotionGestureInput;
using TouchMotionGestureFactory = org.allbinary.input.motion.gesture.TouchMotionGestureFactory;
using GDMotionGestureEventListener = org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener;
using MotionGestureEvent = org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
using LogUtil = org.allbinary.logic.communication.log.LogUtil;
using StringMaker = org.allbinary.logic.@string.StringMaker;
using CommonStrings = org.allbinary.@string.CommonStrings;
using BasicArrayList = org.allbinary.util.BasicArrayList;
using BasicArrayListD = org.allbinary.util.BasicArrayListD;

namespace org.allbinary.game.canvas;

public class </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationBuilder : SpecialAnimation
{
    private readonly NullUtil nullUtil = NullUtil.getInstance();
    private readonly ArrayUtil arrayUtil = ArrayUtil.getInstance();
    private readonly PointFactory pointFactory = PointFactory.getInstance();
    private readonly BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();
    private readonly SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();
    private readonly GameTickDisplayInfoSingleton gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
    private readonly SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
    private readonly GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();
    private readonly GDObjectStrings objectStrings = GDObjectStrings.getInstance();
    private readonly BaseGDNodeStats gdNodeStatsFactory = GDNodeStatsFactory.getInstance();
    private readonly GDUtil gdUtil = GDUtil.getInstance();
    private readonly GDGameGlobals gameGlobals = GDGameGlobals.getInstance();
    private readonly GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
    private readonly </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationGlobals globals = </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationGlobals.getInstance();
    private readonly GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();
    private readonly </xsl:text><xsl:value-of select="$prefix" /><xsl:text>GDObjectsFactory gdObjectsFactory = </xsl:text><xsl:value-of select="$prefix" /><xsl:text>GDObjectsFactory.getInstance();

    private </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationImageResources createSpecialAnimationImageResources()
    {
        try {
            return </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationImageResources.getInstanceOrCreate();
        } catch (Exception e) {
            this.logUtil.put(this.commonStrings.EXCEPTION_LABEL + "</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationImageResources", this, this.commonStrings.CONSTRUCTOR, e);
            return null;
        }
    }

    private </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationTouchImageResources createSpecialAnimationTouchImageResources()
    {
        try {
            return </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationTouchImageResources.getInstanceOrCreate();
        } catch (Exception e) {
            this.logUtil.put(this.commonStrings.EXCEPTION_LABEL + "</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationTouchImageResources", this, this.commonStrings.CONSTRUCTOR, e);
            return null;
        }
    }

    private </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationGDResources createSpecialAnimationGDResources()
    {
        try {
            return </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationGDResources.getInstanceOrCreate();
        } catch (Exception e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            return null;
        }
    }

    public virtual GDGlobalSpecialAnimationImageResources createGlobalSpecialAnimationImageResources()
    {
        try {
            return GDGlobalSpecialAnimationImageResources.getInstanceOrCreate();
        } catch (Exception e) {
            this.logUtil.put(this.commonStrings.EXCEPTION_LABEL + "GDGlobalSpecialAnimationImageResources", this, this.commonStrings.CONSTRUCTOR, e);
            return null;
        }
    }

    public virtual GDGlobalsGDResources createGlobalsSpecialAnimationGDResources()
    {
        try {
            return GDGlobalsGDResources.getInstanceOrCreate();
        } catch (Exception e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            return null;
        }
    }

    public </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationBuilder() : base(AnimationBehavior.getInstance())
    {
        float scale = </xsl:text><xsl:value-of select="$prefix" /><xsl:text>LayoutUtil.getInstance().scale;
        this.logUtil.putF(new StringMaker().append(this.commonStrings.START).append(":</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationBuilder scale: ").appendfloat(scale).ToString(), this, this.commonStrings.CONSTRUCTOR);

        this.globals.eventListenerInterfaceLastPoint = new MouseMotionListener(this.globals);
        this.globals.lastPointGDNode = new LastPointNode(-</xsl:text><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /><xsl:text>);
</xsl:text>
        <xsl:apply-templates select="events" mode="register-pointer-input" />
        <xsl:text>
        this.createGlobalSpecialAnimationImageResources();
        var imageResources = this.createSpecialAnimationImageResources();
        this.createSpecialAnimationTouchImageResources();
        this.createGlobalsSpecialAnimationGDResources();
        var resources = this.createSpecialAnimationGDResources();

        </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalEventGDNodes.getInstance();
        </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalLayoutGDNodes.getInstance();
        </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalActionGDNodes.getInstance();
        </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalConditionGDNodes.getInstance();
        </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalOtherEventGDNodes.getInstance();
        </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalObjectEventGDNodes.getInstance();
        </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationActionGDNodes.getInstance();
        </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationConditionGDNodes.getInstance();
        </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationOtherEventGDNodes.getInstance();
        </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationObjectEventGDNodes.getInstance();

        try {
</xsl:text>
        <xsl:for-each select="instances">
            <xsl:text>            </xsl:text><xsl:value-of select="$prefix" /><xsl:text>Game</xsl:text><xsl:value-of select="position() - 1" /><xsl:text>CreateInstance.getInstance().init(imageResources, resources);
</xsl:text>
        </xsl:for-each>
        <xsl:text>        } catch (Exception e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
        this.gameTickDisplayInfoSingleton.update();
        this.build();
        this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR);
    }

    public virtual void build()
    {
        try {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.PROCESS);
            TempGameLayerUtil.getInstance();
</xsl:text>
        <xsl:for-each select="../externalEvents[associatedLayout = $layoutName]">
            <xsl:call-template name="eventIdsLessRecursion">
                <xsl:with-param name="totalRecursions" select="0" />
                <xsl:with-param name="caller" select="'externalEventsProcess'" />
            </xsl:call-template>
        </xsl:for-each>
        <xsl:for-each select="../externalLayouts[associatedLayout = $layoutName]">
            <xsl:call-template name="eventIdsLessRecursion">
                <xsl:with-param name="totalRecursions" select="0" />
                <xsl:with-param name="caller" select="'externalEventsProcess'" />
            </xsl:call-template>
        </xsl:for-each>
        <xsl:call-template name="startConditionProcessActions">
            <xsl:with-param name="totalRecursions" select="0" />
        </xsl:call-template>
        <xsl:apply-templates select="events" mode="collision-actions" />
        <xsl:call-template name="eventsKeyFromTextConditions">
            <xsl:with-param name="totalRecursions" select="0" />
            <xsl:with-param name="layoutIndex" select="$layoutIndex" />
        </xsl:call-template>
        <xsl:if test="objects[type = 'TextInput::TextInputObject' or type = 'PanelSpriteSlider::PanelSpriteSlider']">
            <xsl:text>            var abToGBUtil = ABToGBUtil.getInstance();
            var abCanvas = (AllBinaryGameCanvas) abToGBUtil.abCanvas;
            abCanvas.setInputProcessor(abCanvas.getRawInputProcessor());
</xsl:text>
        </xsl:if>
        <xsl:text>
            if (this.globals.anyKeyProcessorArray[0] == null) {
                this.globals.anyKeyProcessorArray[0] = GameInputProcessor.getInstance();
            }
            GameInputProcessorUtil.init(this.globals.inputProcessorArray);
            GameInputProcessorUtil.init(this.globals.unmappedInputProcessorArray);
            this.logUtil.putF("DepartScene - completed newCanvas is now false", this, this.commonStrings.PROCESS);
            this.gameGlobalsFactory.newCanvas = false;
            this.globals.eventListenerInterfaceLastPoint.initialized = true;
        } catch (Exception e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
        }
        this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.PROCESS);
    }

    private sealed class MouseMotionListener : GDMotionGestureEventListener
    {
        private readonly GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();
        private readonly </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationGlobals globals;

        public MouseMotionListener(</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationGlobals globals)
        {
            this.globals = globals;
        }

        public override void onMotionGestureEvent(MotionGestureEvent motionGestureEvent)
        {
            try {
                if (!this.initialized) {
                    return;
                }
                this.gameGlobalsFactory.point = motionGestureEvent.getCurrentPoint();
                this.globals.motionEventListOfList[this.globals.inUseMotionEventListIndex].add(motionGestureEvent);
            } catch (Exception e) {
                LogUtil logUtil = LogUtil.getInstance();
                CommonStrings commonStrings = CommonStrings.getInstance();
                logUtil.put(commonStrings.EXCEPTION, this, commonStrings.PROCESS, e);
            }
        }

        public override void onScrolledMotionGestureEvent(MotionGestureEvent motionGestureEvent)
        {
            this.globals.scrollingMotionEventListOfList[this.globals.inUseScrollingMotionEventListIndex].add(motionGestureEvent);
        }
    }

    private sealed class LastPointNode : GDNode
    {
        private readonly TouchMotionGestureFactory touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();
        private readonly GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        public LastPointNode(int nodeId) : base(nodeId) { }

        public override bool processMotion(MotionGestureEvent motionGestureEvent, MotionGestureInput lastMotionGestureInput)
        {
</xsl:text>
        <xsl:call-template name="actionIdsMovedMotionGestureEvent">
            <xsl:with-param name="totalRecursions" select="0" />
        </xsl:call-template>
        <xsl:text>            return true;
        }
    }
</xsl:text>
            <xsl:text>
    private sealed class PointerInputNode : GDNode
    {
        private readonly GDGameGlobals gameGlobals = GDGameGlobals.getInstance();
        private readonly int targetIndex;

        public PointerInputNode(int nodeId, int targetIndex) : base(-nodeId)
        {
            this.targetIndex = targetIndex;
        }

        public override bool processMotion(MotionGestureEvent motionGestureEvent, MotionGestureInput lastMotionGestureInput)
        {
            return this.gameGlobals.nodeArray[this.targetIndex].processMotion(motionGestureEvent, lastMotionGestureInput);
        }

        public override bool processReleased()
        {
            return this.gameGlobals.nodeArray[this.targetIndex].processReleased();
        }

    }

    private sealed class ScrollingInputNode : GDNode
    {
        private readonly GDGameGlobals gameGlobals = GDGameGlobals.getInstance();
        private readonly int targetIndex;

        public ScrollingInputNode(int nodeId, int targetIndex) : base(-nodeId)
        {
            this.targetIndex = targetIndex;
        }

        public override bool processScrolling(MotionGestureEvent motionGestureEvent, MotionGestureInput lastMotionGestureInput)
        {
            return this.gameGlobals.nodeArray[this.targetIndex].processMotion(motionGestureEvent, lastMotionGestureInput);
        }
    }
</xsl:text>
        <xsl:text>}
</xsl:text>
    </xsl:template>

    <xsl:template match="events" mode="register-pointer-input">
        <xsl:apply-templates select="events" mode="register-pointer-input" />
        <xsl:for-each select="conditions">
            <xsl:variable name="fieldPrefix">
                <xsl:choose>
                    <xsl:when test="type/value = 'MouseButtonReleased'">mouseButtonReleased</xsl:when>
                    <xsl:when test="type/value = 'MouseButtonFromTextReleased'">mouseButtonFromTextReleased</xsl:when>
                    <xsl:when test="type/value = 'MouseButtonPressed'">mouseButtonPressed</xsl:when>
                    <xsl:when test="type/value = 'MouseButtonFromTextPressed'">mouseButtonFromTextPressed</xsl:when>
                    <xsl:when test="type/value = 'SourisBouton'">mouseButton</xsl:when>
                    <xsl:when test="type/value = 'SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed'">spriteMultitouchJoystick</xsl:when>
                    <xsl:when test="type/value = 'IsMouseWheelScrollingUp'">mouseWheelScrollingUp</xsl:when>
                    <xsl:when test="type/value = 'IsMouseWheelScrollingDown'">mouseWheelScrollingDown</xsl:when>
                </xsl:choose>
            </xsl:variable>
            <xsl:if test="string-length($fieldPrefix) &gt; 0">
                <xsl:variable name="nodeId" select="number(substring(generate-id(), 2) - 65536)" />
                <xsl:text>        this.globals.</xsl:text><xsl:value-of select="$fieldPrefix" /><xsl:text>GDNode_</xsl:text><xsl:value-of select="$nodeId" /><xsl:text> = new </xsl:text>
                <xsl:choose>
                    <xsl:when test="type/value = 'IsMouseWheelScrollingUp' or type/value = 'IsMouseWheelScrollingDown'">ScrollingInputNode</xsl:when>
                    <xsl:otherwise>PointerInputNode</xsl:otherwise>
                </xsl:choose>
                <xsl:text>(</xsl:text><xsl:value-of select="$nodeId" /><xsl:text>, this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$nodeId" /><xsl:text>);
</xsl:text>
            </xsl:if>
        </xsl:for-each>
    </xsl:template>

    <xsl:template match="events" mode="collision-actions">
        <xsl:apply-templates select="events" mode="collision-actions" />
        <xsl:for-each select="conditions[type/value = 'CollisionNP' or type/value = 'Collision']">
            <xsl:variable name="nodeList" select="concat('nodeList', number(substring(generate-id(), 2) - 65536))" />
            <xsl:text>            BasicArrayList </xsl:text><xsl:value-of select="$nodeList" /><xsl:text> = new BasicArrayListD();
</xsl:text>
            <xsl:for-each select="../events[actions]">
                <xsl:text>            </xsl:text><xsl:value-of select="$nodeList" /><xsl:text>.add(this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /><xsl:text>]);
</xsl:text>
            </xsl:for-each>
        </xsl:for-each>
    </xsl:template>
</xsl:stylesheet>

