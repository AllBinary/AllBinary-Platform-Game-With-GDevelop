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
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDSceneCommonD.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDGlobalsStateD.xsl" />
    <xsl:template match="/game">
        <xsl:variable name="class" select="'GDGameGlobals'" />
        <xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters" />
        <xsl:variable name="count" select="count(//objectsGroups | //objects)" />
        <xsl:text>// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDGameGlobals;
import jall;
static import org_allbinary_game_identification_Group;
static import org_allbinary_game_identification_GroupFactory;
static import org_allbinary_game_layout_GDNode;
static import org_allbinary_game_layer_behavior_GDBehavior;
static import org_allbinary_game_layer_behavior_DestroyOutsideBehavior;
static import org_allbinary_input_motion_gesture_observer_GDMotionGestureEventListener;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_layer_event_LayerManagerEvent;
static import org_allbinary_layer_event_LayerManagerEventHandler;
static import org_allbinary_layer_event_LayerManagerEventListener;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_game_layer_GDGameLayer;
static import org_allbinary_game_layer_GDGameLayerStrings;
static import org_allbinary_game_score_HighScoresHelperBase;
static import org_allbinary_game_score_HighScoresHelper2;
static import org_allbinary_graphics_color_BasicColorUtil;
static import org_allbinary_graphics_color_SmallBasicColorCacheFactory;

class GDGameGlobals : GDGlobals {
    alias Group = org_allbinary_game_identification_Group.Group;
    alias GroupFactory = org_allbinary_game_identification_GroupFactory.GroupFactory;
    alias GDNode = org_allbinary_game_layout_GDNode.GDNode;
    alias GDBehavior = org_allbinary_game_layer_behavior_GDBehavior.GDBehavior;
    alias DestroyOutsideBehavior = org_allbinary_game_layer_behavior_DestroyOutsideBehavior.DestroyOutsideBehavior;
    alias GDMotionGestureEventListener = org_allbinary_input_motion_gesture_observer_GDMotionGestureEventListener.GDMotionGestureEventListener;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias LayerManagerEvent = org_allbinary_layer_event_LayerManagerEvent.LayerManagerEvent;
    alias LayerManagerEventHandler = org_allbinary_layer_event_LayerManagerEventHandler.LayerManagerEventHandler;
    alias LayerManagerEventListener = org_allbinary_layer_event_LayerManagerEventListener.LayerManagerEventListener;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    alias GDGameLayerStrings = org_allbinary_game_layer_GDGameLayerStrings.GDGameLayerStrings;
    alias HighScoresHelperBase = org_allbinary_game_score_HighScoresHelperBase.HighScoresHelperBase;
    alias HighScoresHelper2 = org_allbinary_game_score_HighScoresHelper2.HighScoresHelper2;
    alias BasicColorUtil = org_allbinary_graphics_color_BasicColorUtil.BasicColorUtil;
    alias SmallBasicColorCacheFactory = org_allbinary_graphics_color_SmallBasicColorCacheFactory.SmallBasicColorCacheFactory;

</xsl:text>
        <xsl:call-template name="d-singleton">
            <xsl:with-param name="class" select="$class" />
            <xsl:with-param name="eager" select="true()" />
        </xsl:call-template>
        <xsl:text>    LogUtil logUtil;
    private StringUtil stringUtil;
    private BasicColorUtil basicColorUtil;
    private SmallBasicColorCacheFactory smallBasicColorCacheFactory;
    private GDGameLayerStrings gameLayerStrings;
    HighScoresHelperBase highScoresHelper;
</xsl:text>
        <xsl:for-each select="$nodes">
            <xsl:variable name="ordinal" select="count(preceding::externalEvents) + count(ancestor::externalEvents) + count(preceding::externalLayouts) + count(ancestor::externalLayouts) + count(preceding::events) + count(ancestor::events) + count(preceding::conditions) + count(ancestor::conditions) + count(preceding::subInstructions) + count(ancestor::subInstructions) + count(preceding::whileConditions) + count(ancestor::whileConditions) + count(preceding::actions) + count(ancestor::actions) + count(preceding::parameters[parent::actions]) + count(ancestor::parameters[parent::actions])" />
            <xsl:text>    int </xsl:text><xsl:call-template name="node-field" /><xsl:text> = </xsl:text><xsl:value-of select="$ordinal" /><xsl:text>;&#10;</xsl:text>
        </xsl:for-each>
        <xsl:text>    private int MAX_NODES = </xsl:text><xsl:value-of select="count($nodes)" /><xsl:text>;
    GDNode[] nodeArray;
    BasicArrayList[] channelSoundArray;
</xsl:text>
        <xsl:call-template name="globals-fields" />
        <xsl:text>    GDMotionGestureEventListener eventListenerInterfaceLastPoint;
</xsl:text>
        <xsl:call-template name="d-variables"><xsl:with-param name="declare" select="true()" /></xsl:call-template>
        <xsl:text>    GDGameLayer[] tempGameLayerArray;
    int[] creationIndex;
    private LayerManagerEventListener layerManagerEventListener;

    this() {
        super();
        this.logUtil = LogUtil.getInstance();
        this.stringUtil = StringUtil.getInstance();
        this.basicColorUtil = BasicColorUtil.getInstance();
        this.smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();
        this.gameLayerStrings = GDGameLayerStrings.getInstance();
        this.highScoresHelper = new HighScoresHelper2();
        this.nodeArray = new GDNode[](this.MAX_NODES);
        this.channelSoundArray = new BasicArrayList[](16);
        foreach (ref channel; this.channelSoundArray) channel = new BasicArrayListD();
</xsl:text>
        <xsl:call-template name="globals-init" />
        <xsl:call-template name="d-variables" />
        <xsl:text>        this.tempGameLayerArray = new GDGameLayer[](</xsl:text><xsl:value-of select="2 * $count + 1" /><xsl:text>);
        this.creationIndex = new int[](</xsl:text><xsl:value-of select="$count + 1" /><xsl:text>);
        this.layerManagerEventListener = new LayerListener(this);
        LayerManagerEventHandler.getInstance().addListener(this.layerManagerEventListener);
    }

    void reset() {
</xsl:text>
        <xsl:for-each select="variables[name = 'RandomDungeon' and type = 'boolean']">
        <xsl:text>        this.RandomDungeon = true;
</xsl:text>
        </xsl:for-each>
        <xsl:text>    }
    string VariableString(string value) { return value; }
</xsl:text>
        <xsl:call-template name="globals-listener"><xsl:with-param name="class" select="$class" /></xsl:call-template>
        <xsl:text>}
</xsl:text>
    </xsl:template>
    <xsl:template name="node-field">
        <xsl:if test="self::parameters">PARAM_</xsl:if>
        <xsl:text>NODE_</xsl:text><xsl:value-of select="number(substring(generate-id(), 2)) - 65536" />
    </xsl:template>
</xsl:stylesheet>
