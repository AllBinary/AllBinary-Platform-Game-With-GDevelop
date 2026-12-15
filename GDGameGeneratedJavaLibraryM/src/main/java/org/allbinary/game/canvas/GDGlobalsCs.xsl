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

    <xsl:template match="/game">
        <xsl:text>// Generated Code Do Not Modify
using System;
using BasicColorUtil = org.allbinary.graphics.color.BasicColorUtil;
using SmallBasicColorCacheFactory = org.allbinary.graphics.color.SmallBasicColorCacheFactory;
using BasicArrayList = org.allbinary.util.BasicArrayList;
using BasicArrayListD = org.allbinary.util.BasicArrayListD;
using Group = org.allbinary.game.identification.Group;
using GDNode = org.allbinary.game.layout.GDNode;
using GDConfig = org.allbinary.game.layout.GDConfig;
using GDGameLayer = org.allbinary.game.layer.GDGameLayer;
using GDGameLayerStrings = org.allbinary.game.layer.GDGameLayerStrings;
using GPoint = org.allbinary.graphics.GPoint;
using PointFactory = org.allbinary.graphics.PointFactory;
using GDBehavior = org.allbinary.game.layer.behavior.GDBehavior;
using DestroyOutsideBehavior = org.allbinary.game.layer.behavior.DestroyOutsideBehavior;
using HighScoresHelperBase = org.allbinary.game.score.HighScoresHelperBase;
using HighScoresHelper2 = org.allbinary.game.score.HighScoresHelper2;
using GDMotionGestureEventListener = org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener;
using AllBinaryLayer = org.allbinary.layer.AllBinaryLayer;
using LayerManagerEvent = org.allbinary.layer.@event.LayerManagerEvent;
using LayerManagerEventHandler = org.allbinary.layer.@event.LayerManagerEventHandler;
using LayerManagerEventListener = org.allbinary.layer.@event.LayerManagerEventListener;
using LogUtil = org.allbinary.logic.communication.log.LogUtil;
using StringMaker = org.allbinary.logic.@string.StringMaker;
using StringUtil = org.allbinary.logic.@string.StringUtil;

namespace org.allbinary.game.canvas;

public class GDGameGlobals : GDGlobals
{
    private static readonly GDGameGlobals instance = new GDGameGlobals();

    public static GDGameGlobals getInstance()
    {
        return instance;
    }

    public readonly LogUtil logUtil = LogUtil.getInstance();
    private readonly StringUtil stringUtil = StringUtil.getInstance();
    private readonly BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();
    private readonly SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();
    private readonly GDGameLayerStrings gameLayerStrings = GDGameLayerStrings.getInstance();
    public readonly HighScoresHelperBase highScoresHelper = new HighScoresHelper2();
</xsl:text>
        <xsl:call-template name="globals-once-fields" />
        <xsl:for-each select="externalEvents">
            <xsl:call-template name="globals-node-index" />
            <xsl:apply-templates select="events" mode="globals-node-index" />
        </xsl:for-each>
        <xsl:for-each select="externalLayouts">
            <xsl:call-template name="globals-node-index" />
            <xsl:apply-templates select="events" mode="globals-node-index" />
        </xsl:for-each>
        <xsl:apply-templates select="layouts/events" mode="globals-node-index" />
        <xsl:text>
    private readonly int MAX_NODES = </xsl:text>
        <xsl:value-of select="count(//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters)" />
        <xsl:text>;
    public readonly GDNode[] nodeArray;
    public readonly BasicArrayList[] channelSoundArray = new BasicArrayList[16];
</xsl:text>
        <xsl:call-template name="globals-object-fields" />
        <xsl:call-template name="globals-object-types" />
        <xsl:text>    public GDMotionGestureEventListener eventListenerInterfaceLastPoint = GDMotionGestureEventListener.NULL_GD_MOTION_GESTURE_EVENT_LISTENER;
</xsl:text>
        <xsl:variable name="declaredVariables" select="variables/name" />
        <xsl:for-each select="events//actions[type/value = 'SetNumberVariable'] | layouts/events//actions[type/value = 'SetNumberVariable']">
            <xsl:variable name="variable" select="parameters[1]" />
            <xsl:if test="string-length($variable) &gt; 0 and not($variable = $declaredVariables or preceding::actions[type/value = 'SetNumberVariable']/parameters[1] = $variable)">
                <xsl:text>    public </xsl:text>
                <xsl:choose>
                    <xsl:when test="contains(parameters[3], '.') and number(parameters[3])">double</xsl:when>
                    <xsl:otherwise>int</xsl:otherwise>
                </xsl:choose>
                <xsl:text> @</xsl:text><xsl:value-of select="$variable" /><xsl:text>;
</xsl:text>
            </xsl:if>
        </xsl:for-each>
        <xsl:call-template name="globals-variables" />
        <xsl:text>
    public readonly GDGameLayer[] tempGameLayerArray = new GDGameLayer[</xsl:text><xsl:value-of select="2 * count(//objectsGroups | //objects) + 1" /><xsl:text>];
    public readonly int[] creationIndex = new int[</xsl:text><xsl:value-of select="count(//objectsGroups | //objects) + 1" /><xsl:text>];
    private readonly LayerManagerEventListener layerManagerEventListener;

    private GDGameGlobals()
    {
        this.nodeArray = new GDNode[this.MAX_NODES];
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        for (int index = 0; index &lt; this.channelSoundArray.Length; index++) {
            this.channelSoundArray[index] = new BasicArrayListD();
        }
</xsl:text>
        <xsl:if test="variables[type = 'boolean' and name = 'RandomDungeon']">
            <xsl:text>        this.RandomDungeon = true;
        this.logUtil.putF(new StringMaker().append("PlatformerMap: RandomDungeon: ").appendboolean(this.RandomDungeon).ToString(), this, this.commonStrings.PROCESS);
</xsl:text>
        </xsl:if>
        <xsl:call-template name="globals-object-initialization" />
        <xsl:text>        this.layerManagerEventListener = new GlobalsLayerManagerEventListener(this);
        LayerManagerEventHandler.getInstance().addListener(this.layerManagerEventListener);
        this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR);
    }

    public virtual void layerManagerEventListenerRemove(AllBinaryLayer layerInterface)
    {
</xsl:text>
        <xsl:call-template name="globals-remove-layer" />
        <xsl:text>    }

    public virtual void reset()
    {
</xsl:text>
        <xsl:for-each select="objects">
            <xsl:variable name="suffix"><xsl:call-template name="globals-list-name-suffix" /></xsl:variable>
            <xsl:text>        this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerList</xsl:text><xsl:value-of select="$suffix" /><xsl:text>.clear();
</xsl:text>
            <xsl:if test="type = 'TextObject::Text'">
                <xsl:text>        this.</xsl:text><xsl:value-of select="name" /><xsl:text>RectangleList</xsl:text><xsl:value-of select="$suffix" /><xsl:text>.clear();
</xsl:text>
            </xsl:if>
            <xsl:text>        this.</xsl:text><xsl:value-of select="name" /><xsl:text>CacheGDGameLayerList.clear();
        this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerDestroyedList.clear();
</xsl:text>
        </xsl:for-each>
        <xsl:text>    }

    public virtual string VariableString(string value)
    {
        return value;
    }
</xsl:text>
        <xsl:call-template name="globals-layer-listener">
            <xsl:with-param name="globalsType" select="'GDGameGlobals'" />
            <xsl:with-param name="listenerType" select="'GlobalsLayerManagerEventListener'" />
        </xsl:call-template>
        <xsl:text>}
</xsl:text>
    </xsl:template>

    <xsl:template match="events" mode="globals-node-index">
        <xsl:call-template name="globals-node-index" />
        <xsl:for-each select="whileConditions">
            <xsl:call-template name="globals-node-with-instructions" />
        </xsl:for-each>
        <xsl:for-each select="conditions">
            <xsl:call-template name="globals-node-with-instructions" />
        </xsl:for-each>
        <xsl:for-each select="actions">
            <xsl:call-template name="globals-node-index" />
            <xsl:for-each select="parameters">
                <xsl:call-template name="globals-node-index">
                    <xsl:with-param name="prefix" select="'PARAM_NODE_'" />
                </xsl:call-template>
            </xsl:for-each>
        </xsl:for-each>
        <xsl:apply-templates select="events" mode="globals-node-index" />
    </xsl:template>

    <xsl:template name="globals-node-with-instructions">
        <xsl:call-template name="globals-node-index" />
        <xsl:for-each select="subInstructions">
            <xsl:call-template name="globals-node-index" />
        </xsl:for-each>
    </xsl:template>

    <xsl:template name="globals-node-index">
        <xsl:param name="prefix" select="'NODE_'" />
        <xsl:variable name="index" select="
            count(preceding::externalEvents) + count(ancestor::externalEvents)
            + count(preceding::externalLayouts) + count(ancestor::externalLayouts)
            + count(preceding::events) + count(ancestor::events)
            + count(preceding::conditions) + count(ancestor::conditions)
            + count(preceding::subInstructions) + count(ancestor::subInstructions)
            + count(preceding::whileConditions) + count(ancestor::whileConditions)
            + count(preceding::actions) + count(ancestor::actions)
            + count(preceding::parameters[parent::actions]) + count(ancestor::parameters[parent::actions])" />
        <xsl:text>    public readonly int </xsl:text><xsl:value-of select="$prefix" /><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /><xsl:text> = </xsl:text><xsl:value-of select="$index" /><xsl:text>;
</xsl:text>
    </xsl:template>
</xsl:stylesheet>

