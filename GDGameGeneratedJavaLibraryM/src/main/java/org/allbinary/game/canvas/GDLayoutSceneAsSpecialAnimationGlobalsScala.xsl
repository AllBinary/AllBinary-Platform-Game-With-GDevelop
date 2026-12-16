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
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDSceneCommonScala.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDGlobalsStateScala.xsl" />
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
package org.allbinary.game.canvas

import _root_.org.allbinary.game.identification.{Group,GroupFactory}
import _root_.org.allbinary.game.layout.GDNode
import _root_.org.allbinary.game.layer.behavior.{GDBehavior,DestroyOutsideBehavior}
import _root_.org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener
import _root_.org.allbinary.layer.AllBinaryLayer
import _root_.org.allbinary.layer.event.{LayerManagerEvent,LayerManagerEventHandler,LayerManagerEventListener}
import _root_.org.allbinary.logic.communication.log.LogUtil
import _root_.org.allbinary.logic.NullUtil
import _root_.org.allbinary.logic.string.StringUtil
import _root_.org.allbinary.util.{BasicArrayList,BasicArrayListD}
import _root_.javax.microedition.lcdui.Graphics
import _root_.org.allbinary.game.layout.{GDNodeUtil,GDUtil}
import _root_.org.allbinary.input.motion.gesture.{MotionGestureInput,TouchMotionGestureFactory}
import _root_.org.allbinary.time.TimeDelayHelper

class </xsl:text><xsl:value-of select="$class" /><xsl:text> extends GDSceneGlobals {
    val logUtil: LogUtil = LogUtil.getInstance()
    private val stringUtil = StringUtil.getInstance()
    private val nullUtil = NullUtil.getInstance()
    private val groupFactory = GroupFactory.getInstance()
    private val gdNodeUtil = GDNodeUtil.getInstance()
    private val touchMotionGestureFactory = TouchMotionGestureFactory.getInstance()
    val PROCESS_RELEASE = "processReleased"
    var highscoreSubmissionComplete = false
</xsl:text>
            <xsl:for-each select="$external">
        <xsl:text>    var </xsl:text><xsl:value-of select="name" /><xsl:text>GDNode: GDNode = gdNodeUtil.NULL_GDNODE
</xsl:text>
            </xsl:for-each>
        <xsl:text>    val graphics: Graphics = new Graphics()
    private val gdUtil = GDUtil.getInstance()
    private val gameGlobals = GDGameGlobals.getInstance()
    private val gdExtensionGDNodes = GDExtensionGDNodes.getInstance()
</xsl:text>
            <xsl:call-template name="globals-fields" />
            <xsl:for-each select="$cached">
        <xsl:text>    val </xsl:text><xsl:value-of select="name" /><xsl:text>GDInstanceGDGameLayerList = new BasicArrayList(nullUtil.NULL_OBJECT_ARRAY)
</xsl:text>
            </xsl:for-each>
            <xsl:call-template name="scala-variables"><xsl:with-param name="declare" select="true()" /></xsl:call-template>
        <xsl:text>    def reset(): Unit = {
</xsl:text>
            <xsl:call-template name="scala-variables" />
        <xsl:text>    }
    reset()
</xsl:text>
            <xsl:for-each select="$timers">
                <xsl:text>    var </xsl:text><xsl:value-of select="translate(parameters[3], '&quot;', '')" /><xsl:text>TimeDelayHelper = new TimeDelayHelper((1000 * </xsl:text>
                <xsl:variable name="duration"><xsl:call-template name="timer-unqualified"><xsl:with-param name="text" select="parameters[2]" /></xsl:call-template></xsl:variable>
                <xsl:call-template name="timer-expression"><xsl:with-param name="text" select="string($duration)" /></xsl:call-template>
        <xsl:text>).toInt)
</xsl:text>
            </xsl:for-each>
            <xsl:for-each select="$conditions">
                <xsl:variable name="prefix"><xsl:call-template name="scala-motion-field" /></xsl:variable>
                <xsl:if test="string-length($prefix)">
        <xsl:text>    var </xsl:text><xsl:value-of select="$prefix" /><xsl:text>GDNode_</xsl:text><xsl:value-of select="number(substring(generate-id(), 2)) - 65536" /><xsl:text>: GDNode = gdNodeUtil.NULL_GDNODE
</xsl:text>
                </xsl:if>
            </xsl:for-each>
        <xsl:text>    var eventListenerInterfaceLastPoint: GDMotionGestureEventListener = GDMotionGestureEventListener.NULL_GD_MOTION_GESTURE_EVENT_LISTENER
    var lastPointGDNode: GDNode = gdNodeUtil.NULL_GDNODE
    var inUseMotionEventListIndex = 0
    var processingMotionEventListIndex = 0
    val motionEventListOfList = Array[BasicArrayList](new BasicArrayListD(), new BasicArrayListD())
    var inUseScrollingMotionEventListIndex = 0
    var processingScrollingMotionEventListIndex = 0
    val scrollingMotionEventListOfList = Array[BasicArrayList](new BasicArrayListD(), new BasicArrayListD())
    var lastMotionGestureInput: MotionGestureInput = touchMotionGestureFactory.NO_MOTION
    var lastScrollingMotionGestureInput: MotionGestureInput = touchMotionGestureFactory.NO_MOTION
    GD</xsl:text><xsl:value-of select="$index" /><xsl:text>LayoutUtil.getInstance()
</xsl:text>
            <xsl:call-template name="globals-listener"><xsl:with-param name="class" select="$class" /></xsl:call-template>
        <xsl:text>}
</xsl:text>
            <xsl:call-template name="scala-singleton"><xsl:with-param name="class" select="$class" /></xsl:call-template>
        </xsl:for-each>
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
