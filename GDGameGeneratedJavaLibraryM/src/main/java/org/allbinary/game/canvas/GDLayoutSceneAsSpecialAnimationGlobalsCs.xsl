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
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/replace.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDObjectClassPropertyGDObjectsCs.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDGlobalsStateCs.xsl" />
    <xsl:output method="text" />
    <xsl:key name="sceneTimer" match="conditions[type/value = 'Timer']"
        use="concat(ancestor::layouts/name | ancestor::externalEvents/associatedLayout | ancestor::externalLayouts/associatedLayout, ':', parameters[3])" />

    <xsl:template match="/game">
        <xsl:for-each select="layouts[position() - 1 = <GD_CURRENT_INDEX>]">
            <xsl:variable name="index" select="count(preceding-sibling::layouts)" />
            <xsl:variable name="class" select="concat('GD', $index, 'SpecialAnimationGlobals')" />
            <xsl:variable name="layout" select="name" />
            <xsl:variable name="external" select="../externalEvents[associatedLayout = $layout] | ../externalLayouts[associatedLayout = $layout]" />
            <xsl:variable name="instanceNames" select="instances/name | $external/instances/name" />
            <xsl:variable name="cached" select="objects[name = $instanceNames] | ../objects[name = $instanceNames]" />
            <xsl:variable name="conditions" select="events//conditions | $external/events//conditions" />
            <xsl:variable name="timers" select="$conditions[type/value = 'Timer'][generate-id() = generate-id(key('sceneTimer', concat($layout, ':', parameters[3]))[1])]" />
            <xsl:text>// Generated Code Do Not Modify
using System;
using Graphics = javax.microedition.lcdui.Graphics;
using org.allbinary.game.identification;
using org.allbinary.game.layer.behavior;
using org.allbinary.game.layout;
using org.allbinary.graphics;
using org.allbinary.graphics.displayable;
using org.allbinary.input.motion.gesture;
using org.allbinary.input.motion.gesture.observer;
using org.allbinary.layer;
using org.allbinary.layer.@event;
using org.allbinary.logic;
using org.allbinary.logic.@string;
using org.allbinary.logic.communication.log;
using org.allbinary.logic.math;
using org.allbinary.@string;
using org.allbinary.time;
using org.allbinary.util;

namespace org.allbinary.game.canvas;

public class </xsl:text><xsl:value-of select="$class" /><xsl:text> : GDSceneGlobals
{
    private static object instance = NullUtil.getInstance().NULL_OBJECT;

    public static </xsl:text><xsl:value-of select="$class" /><xsl:text> getInstanceOrCreate()
    {
        if (instance == NullUtil.getInstance().NULL_OBJECT) {
            instance = new </xsl:text><xsl:value-of select="$class" /><xsl:text>();
        }
        return getInstance();
    }

    public static </xsl:text><xsl:value-of select="$class" /><xsl:text> getInstance()
    {
        return (</xsl:text><xsl:value-of select="$class" /><xsl:text>) instance;
    }

    public readonly LogUtil logUtil = LogUtil.getInstance();
    private readonly CommonStrings commonStrings = CommonStrings.getInstance();
    private readonly StringUtil stringUtil = StringUtil.getInstance();
    private readonly string EMPTY_STRING;
    private readonly NullUtil nullUtil = NullUtil.getInstance();
    private readonly ArrayUtil arrayUtil = ArrayUtil.getInstance();
    private readonly GroupFactory groupFactory = GroupFactory.getInstance();
    private readonly GameTickDisplayInfoSingleton gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
    private readonly SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
    private readonly PointFactory pointFactory = PointFactory.getInstance();
    private readonly GDNodeUtil gdNodeUtil = GDNodeUtil.getInstance();
    private readonly TouchMotionGestureFactory touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();
    private readonly GDUtil gdUtil = GDUtil.getInstance();
    private readonly GDGameGlobals gameGlobals = GDGameGlobals.getInstance();
    private readonly GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
    public readonly string PROCESS_RELEASE = "processReleased";
    public bool highscoreSubmissionComplete = false;
    public readonly Graphics graphics = new Graphics();
</xsl:text>
            <xsl:for-each select="$external">
                <xsl:text>    public GDNode </xsl:text><xsl:value-of select="name" /><xsl:text>GDNode = GDNodeUtil.getInstance().NULL_GDNODE;
</xsl:text>
            </xsl:for-each>
            <xsl:call-template name="globals-once-fields" />
            <xsl:call-template name="globals-object-fields"><xsl:with-param name="scene" select="true()" /></xsl:call-template>
            <xsl:for-each select="$cached">
                <xsl:text>    public readonly BasicArrayList </xsl:text><xsl:value-of select="name" /><xsl:text>GDInstanceGDGameLayerList;
</xsl:text>
            </xsl:for-each>
            <xsl:call-template name="globals-object-types"><xsl:with-param name="scene" select="true()" /></xsl:call-template>
            <xsl:call-template name="globals-variables" />
            <xsl:text>
    public virtual void reset()
    {
</xsl:text>
            <xsl:call-template name="globals-variables"><xsl:with-param name="reset" select="true()" /></xsl:call-template>
            <xsl:text>    }

</xsl:text>
            <xsl:for-each select="$timers">
                    <xsl:text>    public TimeDelayHelper </xsl:text><xsl:value-of select="translate(parameters[3], '&quot;', '')" /><xsl:text>TimeDelayHelper;
</xsl:text>
            </xsl:for-each>
            <xsl:apply-templates select="$conditions" mode="scene-condition" />
            <xsl:text>    public GDMotionGestureEventListener eventListenerInterfaceLastPoint = GDMotionGestureEventListener.NULL_GD_MOTION_GESTURE_EVENT_LISTENER;
    public GDNode lastPointGDNode = GDNodeUtil.getInstance().NULL_GDNODE;
    public int inUseMotionEventListIndex = 0;
    public int processingMotionEventListIndex = 0;
    public BasicArrayList[] motionEventListOfList = { new BasicArrayListD(), new BasicArrayListD() };
    public int inUseScrollingMotionEventListIndex = 0;
    public int processingScrollingMotionEventListIndex = 0;
    public BasicArrayList[] scrollingMotionEventListOfList = { new BasicArrayListD(), new BasicArrayListD() };
    public MotionGestureInput lastMotionGestureInput;
    public MotionGestureInput lastScrollingMotionGestureInput;
    private readonly LayerManagerEventListener layerManagerEventListener;

    private </xsl:text><xsl:value-of select="$class" /><xsl:text>()
    {
        this.EMPTY_STRING = this.stringUtil.EMPTY_STRING;
</xsl:text>
            <xsl:for-each select="$cached">
                <xsl:text>        this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDInstanceGDGameLayerList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
</xsl:text>
            </xsl:for-each>
            <xsl:for-each select="$timers">
                    <xsl:text>        this.</xsl:text><xsl:value-of select="translate(parameters[3], '&quot;', '')" /><xsl:text>TimeDelayHelper = new TimeDelayHelper((int) (1000 * </xsl:text>
                    <xsl:variable name="rawTimer">
                        <xsl:call-template name="timer-unqualified"><xsl:with-param name="text" select="parameters[2]" /></xsl:call-template>
                    </xsl:variable>
                    <xsl:call-template name="scene-timer-expression"><xsl:with-param name="text" select="string($rawTimer)" /></xsl:call-template>
                    <xsl:text>));
</xsl:text>
            </xsl:for-each>
            <xsl:text>        float scale = GD</xsl:text><xsl:value-of select="$index" /><xsl:text>LayoutUtil.getInstance().scale;
        int scaleLayout = </xsl:text><xsl:value-of select="1 + number(contains($layout, 'Scaled'))" /><xsl:text>;
        float scaleTouchButtons = </xsl:text>
            <xsl:choose>
                <xsl:when test="$index = 1 and /game/properties/scale">
                    <xsl:text>GDConfig.getInstance().getGameScale(</xsl:text><xsl:value-of select="/game/properties/scale/android" /><xsl:text>, </xsl:text><xsl:value-of select="/game/properties/scale/html" /><xsl:text>, </xsl:text><xsl:value-of select="/game/properties/scale/j2se" /><xsl:text>)</xsl:text>
                </xsl:when>
                <xsl:otherwise>1.0f</xsl:otherwise>
            </xsl:choose>
            <xsl:text>;
</xsl:text>
            <xsl:if test="variables[name = 'scale']">
                <xsl:text>        this.scale = scale;
</xsl:text>
            </xsl:if>
            <xsl:call-template name="globals-object-initialization"><xsl:with-param name="scene" select="true()" /></xsl:call-template>
            <xsl:text>        this.layerManagerEventListener = new LayoutSceneLayerManagerEventListener(this);
        LayerManagerEventHandler.getInstance().addListener(this.layerManagerEventListener);
    }

    public virtual void layerManagerEventListenerRemove(AllBinaryLayer layerInterface)
    {
</xsl:text>
            <xsl:call-template name="globals-remove-layer" />
            <xsl:text>    }
</xsl:text>
            <xsl:call-template name="globals-layer-listener">
                <xsl:with-param name="globalsType" select="$class" />
                <xsl:with-param name="listenerType" select="'LayoutSceneLayerManagerEventListener'" />
            </xsl:call-template>
            <xsl:text>}
</xsl:text>
        </xsl:for-each>
    </xsl:template>

    <xsl:template match="conditions" mode="scene-condition">
        <xsl:variable name="type" select="type/value" />
        <xsl:variable name="prefix">
            <xsl:choose>
                <xsl:when test="$type = 'MouseButtonReleased' or $type = 'MouseButtonFromTextReleased' or $type = 'MouseButtonPressed' or $type = 'MouseButtonFromTextPressed'">
                    <xsl:value-of select="concat('m', substring($type, 2))" />
                </xsl:when>
                <xsl:when test="$type = 'IsMouseWheelScrollingUp' or $type = 'IsMouseWheelScrollingDown'">
                    <xsl:value-of select="concat('m', substring($type, 4))" />
                </xsl:when>
                <xsl:when test="$type = 'SourisBouton'">mouseButton</xsl:when>
                <xsl:when test="$type = 'SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed'">spriteMultitouchJoystick</xsl:when>
            </xsl:choose>
        </xsl:variable>
        <xsl:if test="string-length($prefix)">
            <xsl:text>    public GDNode </xsl:text><xsl:value-of select="$prefix" /><xsl:text>GDNode_</xsl:text><xsl:value-of select="number(substring(generate-id(), 2)) - 65536" /><xsl:text> = GDNodeUtil.getInstance().NULL_GDNODE;
</xsl:text>
        </xsl:if>
    </xsl:template>

    <!-- The full layout generator qualifies expressions before XSLT. Raw game.xml does not. -->
    <xsl:template name="timer-unqualified">
        <xsl:param name="text" />
        <xsl:choose>
            <xsl:when test="contains($text, 'this.')">
                <xsl:value-of select="substring-before($text, 'this.')" />
                <xsl:variable name="rest" select="substring-after($text, 'this.')" />
                <xsl:variable name="tail">
                    <xsl:choose>
                        <xsl:when test="starts-with($rest, 'gdUtil.') or starts-with($rest, 'gameGlobals.') or starts-with($rest, 'globals.')">
                            <xsl:value-of select="substring-after($rest, '.')" />
                        </xsl:when>
                        <xsl:otherwise><xsl:value-of select="$rest" /></xsl:otherwise>
                    </xsl:choose>
                </xsl:variable>
                <xsl:call-template name="timer-unqualified"><xsl:with-param name="text" select="string($tail)" /></xsl:call-template>
            </xsl:when>
            <xsl:otherwise><xsl:value-of select="$text" /></xsl:otherwise>
        </xsl:choose>
    </xsl:template>
    <xsl:template name="scene-timer-expression">
        <xsl:param name="text" />
        <xsl:choose>
            <xsl:when test="contains($text, 'Variable(')">
                <xsl:variable name="before" select="substring-before($text, 'Variable(')" />
                <xsl:choose>
                    <xsl:when test="substring($before, string-length($before) - 5) = 'Global'">
                        <xsl:value-of select="substring($before, 1, string-length($before) - 6)" />
                        <xsl:text>this.gdUtil.GlobalVariable(this.gameGlobals.@</xsl:text>
                    </xsl:when>
                    <xsl:otherwise>
                        <xsl:value-of select="$before" /><xsl:text>this.gdUtil.Variable(this.@</xsl:text>
                    </xsl:otherwise>
                </xsl:choose>
                <xsl:call-template name="scene-timer-expression"><xsl:with-param name="text" select="substring-after($text, 'Variable(')" /></xsl:call-template>
            </xsl:when>
            <xsl:otherwise><xsl:value-of select="$text" /></xsl:otherwise>
        </xsl:choose>
    </xsl:template>
</xsl:stylesheet>
