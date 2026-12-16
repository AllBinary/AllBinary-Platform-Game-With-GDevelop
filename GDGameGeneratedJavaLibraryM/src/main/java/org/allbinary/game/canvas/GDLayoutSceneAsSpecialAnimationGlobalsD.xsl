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
    <xsl:key name="asTimer" match="conditions[type/value = 'Timer']" use="concat(ancestor::layouts/name | ancestor::externalEvents/associatedLayout | ancestor::externalLayouts/associatedLayout, ':', parameters[3])" />
    <xsl:template match="/game">
        <xsl:for-each select="layouts[position() - 1 = <GD_CURRENT_INDEX>]">
            <xsl:variable name="index" select="count(preceding-sibling::layouts)" />
            <xsl:variable name="class" select="concat('GD', $index, 'SpecialAnimationGlobals')" />
            <xsl:variable name="layout" select="name" />
            <xsl:variable name="external" select="../externalEvents[associatedLayout = $layout] | ../externalLayouts[associatedLayout = $layout]" />
            <xsl:variable name="instanceNames" select="instances/name | $external/instances/name" />
            <xsl:variable name="cached" select="objects[name = $instanceNames] | ../objects[name = $instanceNames]" />
            <xsl:variable name="conditions" select="events//conditions | $external/events//conditions" />
            <xsl:variable name="timers" select="$conditions[type/value = 'Timer'][generate-id() = generate-id(key('asTimer', concat($layout, ':', parameters[3]))[1])]" />
        <xsl:text>// Generated Code Do Not Modify
module org_allbinary_game_canvas_</xsl:text><xsl:value-of select="$class" /><xsl:text>;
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
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_game_layout_GDNodeUtil;
static import org_allbinary_game_layout_GDUtil;
static import org_allbinary_input_motion_gesture_MotionGestureInput;
static import org_allbinary_input_motion_gesture_TouchMotionGestureFactory;
static import org_allbinary_time_TimeDelayHelper;
static import org_allbinary_game_canvas_GDGameGlobals;
static import org_allbinary_game_canvas_GDExtensionGDNodes;
static import org_allbinary_game_canvas_GD</xsl:text><xsl:value-of select="$index" /><xsl:text>LayoutUtil;

class </xsl:text><xsl:value-of select="$class" /><xsl:text> : GDSceneGlobals {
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
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias GDNodeUtil = org_allbinary_game_layout_GDNodeUtil.GDNodeUtil;
    alias GDUtil = org_allbinary_game_layout_GDUtil.GDUtil;
    alias MotionGestureInput = org_allbinary_input_motion_gesture_MotionGestureInput.MotionGestureInput;
    alias TouchMotionGestureFactory = org_allbinary_input_motion_gesture_TouchMotionGestureFactory.TouchMotionGestureFactory;
    alias TimeDelayHelper = org_allbinary_time_TimeDelayHelper.TimeDelayHelper;
    alias GDGameGlobals = org_allbinary_game_canvas_GDGameGlobals.GDGameGlobals;
    alias GDExtensionGDNodes = org_allbinary_game_canvas_GDExtensionGDNodes.GDExtensionGDNodes;
    alias GD</xsl:text><xsl:value-of select="$index" /><xsl:text>LayoutUtil = org_allbinary_game_canvas_GD</xsl:text><xsl:value-of select="$index" /><xsl:text>LayoutUtil.GD</xsl:text><xsl:value-of select="$index" /><xsl:text>LayoutUtil;

</xsl:text>
            <xsl:call-template name="d-singleton"><xsl:with-param name="class" select="$class" /></xsl:call-template>
        <xsl:text>    LogUtil logUtil;
    private StringUtil stringUtil;
    private NullUtil nullUtil;
    private GroupFactory groupFactory;
    private GDNodeUtil gdNodeUtil;
    private TouchMotionGestureFactory touchMotionGestureFactory;
    string PROCESS_RELEASE = "processReleased";
    bool highscoreSubmissionComplete;
</xsl:text>
            <xsl:for-each select="$external">
        <xsl:text>    GDNode </xsl:text><xsl:value-of select="name" /><xsl:text>GDNode;
</xsl:text>
            </xsl:for-each>
        <xsl:text>    Graphics graphics;
</xsl:text>
            <xsl:call-template name="globals-fields" />
            <xsl:for-each select="$cached">
        <xsl:text>    BasicArrayList </xsl:text><xsl:value-of select="name" /><xsl:text>GDInstanceGDGameLayerList;
</xsl:text>
            </xsl:for-each>
        <xsl:text>    private GDUtil gdUtil;
    private GDGameGlobals gameGlobals;
    private GDExtensionGDNodes gdExtensionGDNodes;
</xsl:text>
            <xsl:call-template name="d-variables"><xsl:with-param name="declare" select="true()" /></xsl:call-template>
            <xsl:for-each select="$timers">
        <xsl:text>    TimeDelayHelper </xsl:text><xsl:value-of select="translate(parameters[3], '&quot;', '')" /><xsl:text>TimeDelayHelper;
</xsl:text>
            </xsl:for-each>
            <xsl:apply-templates select="$conditions" mode="motion-node" />
        <xsl:text>    GDMotionGestureEventListener eventListenerInterfaceLastPoint;
    GDNode lastPointGDNode;
    int inUseMotionEventListIndex;
    int processingMotionEventListIndex;
    BasicArrayList[] motionEventListOfList;
    int inUseScrollingMotionEventListIndex;
    int processingScrollingMotionEventListIndex;
    BasicArrayList[] scrollingMotionEventListOfList;
    MotionGestureInput lastMotionGestureInput;
    MotionGestureInput lastScrollingMotionGestureInput;
    private LayerManagerEventListener layerManagerEventListener;

    void reset() {
</xsl:text>
            <xsl:call-template name="d-variables" />
        <xsl:text>    }

    this() {
        super();
        this.logUtil = LogUtil.getInstance();
        this.stringUtil = StringUtil.getInstance();
        this.nullUtil = NullUtil.getInstance();
        this.groupFactory = GroupFactory.getInstance();
        this.gdNodeUtil = GDNodeUtil.getInstance();
        this.touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();
</xsl:text>
            <xsl:for-each select="$external">
        <xsl:text>        this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDNode = this.gdNodeUtil.NULL_GDNODE;
</xsl:text>
            </xsl:for-each>
        <xsl:text>        this.graphics = new Graphics();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
</xsl:text>
            <xsl:call-template name="globals-init" />
            <xsl:for-each select="$cached">
        <xsl:text>        this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDInstanceGDGameLayerList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
</xsl:text>
            </xsl:for-each>
        <xsl:text>        this.reset();
</xsl:text>
            <xsl:for-each select="$timers">
                <xsl:text>        this.</xsl:text><xsl:value-of select="translate(parameters[3], '&quot;', '')" /><xsl:text>TimeDelayHelper = new TimeDelayHelper(cast(int)(1000 * </xsl:text>
                <xsl:variable name="duration"><xsl:call-template name="timer-unqualified"><xsl:with-param name="text" select="parameters[2]" /></xsl:call-template></xsl:variable>
                <xsl:call-template name="timer-expression"><xsl:with-param name="text" select="string($duration)" /></xsl:call-template>
        <xsl:text>));
</xsl:text>
            </xsl:for-each>
            <xsl:apply-templates select="$conditions" mode="motion-node"><xsl:with-param name="init" select="true()" /></xsl:apply-templates>
        <xsl:text>        this.lastPointGDNode = this.gdNodeUtil.NULL_GDNODE;
        this.motionEventListOfList = jtyped(cast(BasicArrayList[])[new BasicArrayListD(), new BasicArrayListD()]);
        this.scrollingMotionEventListOfList = jtyped(cast(BasicArrayList[])[new BasicArrayListD(), new BasicArrayListD()]);
        this.lastMotionGestureInput = this.touchMotionGestureFactory.NO_MOTION;
        this.lastScrollingMotionGestureInput = this.touchMotionGestureFactory.NO_MOTION;
        GD</xsl:text><xsl:value-of select="$index" /><xsl:text>LayoutUtil.getInstance();
        this.layerManagerEventListener = new LayerListener(this);
        LayerManagerEventHandler.getInstance().addListener(this.layerManagerEventListener);
    }
</xsl:text>
            <xsl:call-template name="globals-listener"><xsl:with-param name="class" select="$class" /></xsl:call-template>
        <xsl:text>}
</xsl:text>
        </xsl:for-each>
    </xsl:template>
    <xsl:template match="conditions" mode="motion-node">
        <xsl:param name="init" select="false()" />
        <xsl:variable name="prefix"><xsl:call-template name="d-motion-field" /></xsl:variable>
        <xsl:if test="string-length($prefix)">
            <xsl:variable name="field" select="concat($prefix, 'GDNode_', number(substring(generate-id(), 2)) - 65536)" />
            <xsl:choose>
                <xsl:when test="$init">
        <xsl:text>        this.</xsl:text><xsl:value-of select="$field" /><xsl:text> = this.gdNodeUtil.NULL_GDNODE;
</xsl:text>
                </xsl:when>
                <xsl:otherwise>
        <xsl:text>    GDNode </xsl:text><xsl:value-of select="$field" /><xsl:text>;
</xsl:text>
                </xsl:otherwise>
            </xsl:choose>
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
    <xsl:template name="timer-expression">
        <xsl:param name="text" />
        <xsl:choose>
            <xsl:when test="contains($text, 'Variable(')">
                <xsl:variable name="before" select="substring-before($text, 'Variable(')" />
                <xsl:choose>
                    <xsl:when test="substring($before, string-length($before) - 5) = 'Global'">
                        <xsl:value-of select="substring($before, 1, string-length($before) - 6)" />
                        <xsl:text>this.gdUtil.GlobalVariable(this.gameGlobals.</xsl:text>
                    </xsl:when>
                    <xsl:otherwise>
                        <xsl:value-of select="$before" /><xsl:text>this.gdUtil.Variable(this.</xsl:text>
                    </xsl:otherwise>
                </xsl:choose>
                <xsl:call-template name="timer-expression"><xsl:with-param name="text" select="substring-after($text, 'Variable(')" /></xsl:call-template>
            </xsl:when>
            <xsl:otherwise><xsl:value-of select="$text" /></xsl:otherwise>
        </xsl:choose>
    </xsl:template>
</xsl:stylesheet>
