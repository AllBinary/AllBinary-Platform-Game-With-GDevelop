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
    <xsl:template match="/game">
        <xsl:variable name="class" select="'GDGameGlobals'" />
        <xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters" />
        <xsl:variable name="count" select="count(//objectsGroups | //objects)" />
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
import _root_.org.allbinary.game.layer.{GDGameLayer,GDGameLayerStrings}
import _root_.org.allbinary.game.score.{HighScoresHelper2,HighScoresHelperBase}
import _root_.org.allbinary.graphics.color.{BasicColorUtil,SmallBasicColorCacheFactory}

class GDGameGlobals extends GDGlobals {
    val logUtil: LogUtil = LogUtil.getInstance()
    private val stringUtil = StringUtil.getInstance()
    private val basicColorUtil = BasicColorUtil.getInstance()
    private val smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance()
    private val gameLayerStrings = GDGameLayerStrings.getInstance()
    val highScoresHelper: HighScoresHelperBase = new HighScoresHelper2()
</xsl:text>
        <xsl:for-each select="$nodes">
            <xsl:variable name="ordinal" select="count(preceding::externalEvents) + count(ancestor::externalEvents) + count(preceding::externalLayouts) + count(ancestor::externalLayouts) + count(preceding::events) + count(ancestor::events) + count(preceding::conditions) + count(ancestor::conditions) + count(preceding::subInstructions) + count(ancestor::subInstructions) + count(preceding::whileConditions) + count(ancestor::whileConditions) + count(preceding::actions) + count(ancestor::actions) + count(preceding::parameters[parent::actions]) + count(ancestor::parameters[parent::actions])" />
            <xsl:text>    val </xsl:text><xsl:call-template name="node-field" /><xsl:text>: Int = </xsl:text><xsl:value-of select="$ordinal" /><xsl:text>&#10;</xsl:text>
        </xsl:for-each>
        <xsl:text>    val MAX_NODES: Int = </xsl:text><xsl:value-of select="count($nodes)" /><xsl:text>
    val nodeArray = new Array[GDNode](MAX_NODES)
    val channelSoundArray: Array[BasicArrayList] = Array.fill[BasicArrayList](16)(new BasicArrayListD())
</xsl:text>
        <xsl:call-template name="globals-fields" />
        <xsl:text>    var eventListenerInterfaceLastPoint: GDMotionGestureEventListener = GDMotionGestureEventListener.NULL_GD_MOTION_GESTURE_EVENT_LISTENER
</xsl:text>
        <xsl:call-template name="scala-variables"><xsl:with-param name="declare" select="true()" /></xsl:call-template>
        <xsl:call-template name="scala-variables" />
        <xsl:text>    val tempGameLayerArray = new Array[GDGameLayer](</xsl:text><xsl:value-of select="2 * $count + 1" /><xsl:text>)
    val creationIndex = new Array[Int](</xsl:text><xsl:value-of select="$count + 1" /><xsl:text>)
</xsl:text>
        <xsl:call-template name="globals-listener"><xsl:with-param name="class" select="$class" /></xsl:call-template>
        <xsl:text>
    def reset(): Unit = {
</xsl:text>
        <xsl:for-each select="variables[name = 'RandomDungeon' and type = 'boolean']">
        <xsl:text>        this.RandomDungeon = true
</xsl:text>
        </xsl:for-each>
        <xsl:text>    }
    def VariableString(value: String): String = value
}

object GDGameGlobals {
    private val instance = new GDGameGlobals()
    def getInstance(): GDGameGlobals = instance
}
</xsl:text>
    </xsl:template>
    <xsl:template name="node-field">
        <xsl:if test="self::parameters">PARAM_</xsl:if>
        <xsl:text>NODE_</xsl:text><xsl:value-of select="number(substring(generate-id(), 2)) - 65536" />
    </xsl:template>
</xsl:stylesheet>
