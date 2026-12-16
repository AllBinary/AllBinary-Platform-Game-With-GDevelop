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
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDSceneAnimationScala.xsl" />
    <xsl:template match="/game">
        <xsl:for-each select="layouts[position() - 1 = <GD_CURRENT_INDEX>]">
            <xsl:variable name="index" select="count(preceding-sibling::layouts)" />
            <xsl:variable name="class" select="concat('GD', $index, 'SpecialAnimation')" />
            <xsl:variable name="layout" select="name" />
            <xsl:variable name="conditions" select="events//conditions | ../externalEvents[associatedLayout = $layout]/events//conditions | ../externalLayouts[associatedLayout = $layout]/events//conditions" />
        <xsl:text>// Generated Code Do Not Modify
package org.allbinary.game.canvas

import _root_.javax.microedition.lcdui.Graphics
import _root_.org.allbinary.logic.NullUtil
import _root_.org.allbinary.game.layer.GDGameLayer
import _root_.org.allbinary.graphics.color.{BasicColorFactory,BasicColorSetUtil}
import _root_.org.allbinary.util.BasicArrayList
import _root_.org.allbinary.game.layer.AllBinaryGameLayerManager
import _root_.org.allbinary.game.layer.form.GDFormInputProcessor
import _root_.org.allbinary.game.layout.{GDNodeStatsFactory,GDNodeUtil,GDUtil}
import _root_.org.allbinary.graphics.displayable.MyCanvas
import _root_.org.allbinary.graphics.{PointFactory,Rectangle}
import _root_.org.allbinary.input.motion.gesture.observer.{BasicMotionGesturesHandler,MovedMotionGesturesHandler,ScrolledMotionGesturesHandler,MotionGestureEvent}
import _root_.org.allbinary.input.motion.gesture.TouchMotionGestureFactory
import _root_.org.allbinary.logic.string.StringMaker
import _root_.org.allbinary.time.GameTickTimeDelayHelperFactory

class </xsl:text><xsl:value-of select="$class" /><xsl:text> private() extends GDSpecialAnimation {
    private val nullUtil = NullUtil.getInstance()
    private val pointFactory = PointFactory.getInstance()
    private val gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance()
    private val gdNodeStatsFactory = GDNodeStatsFactory.getInstance()
    private val gdNodes = GDNodeUtil.getInstance().getOrCreateInstance(</xsl:text><xsl:value-of select="$index" /><xsl:text>)
    private val gdUtil = GDUtil.getInstance()
    private val gameGlobals = GDGameGlobals.getInstance()
    private val extensionNodes = GDExtensionGDNodes.getInstance()
    private val globalAnimation = GDGlobalsSpecialAnimation.getInstance()
    private val touch = TouchMotionGestureFactory.getInstance()
    private var cleared = false

    GD</xsl:text><xsl:value-of select="$index" /><xsl:text>LayoutUtil.getInstance()
    gdNodeStatsFactory.reset()
    private val globals = </xsl:text><xsl:value-of select="$class" /><xsl:text>Globals.getInstanceOrCreate()
    GD</xsl:text><xsl:value-of select="$index" /><xsl:text>GDObjectsFactory.getInstanceOrCreate()
    private val builder = new </xsl:text><xsl:value-of select="$class" /><xsl:text>Builder()
    gdNodeStatsFactory.log(new StringMaker(), this)

    private def drainMotion(queue: BasicArrayList, scrolling: Boolean): Unit = {
        var count = queue.size()
        var pressed = false
        var i = 0
        while (i &lt; count) {
            val event = queue.get(i).asInstanceOf[MotionGestureEvent]
            val input = event.getMotionGesture()
            if ((input eq touch.RELEASED) &amp;&amp; pressed) {
                count = i
            } else {
                if (input eq touch.PRESSED) {
                    globals.lastMotionGestureInput = input
                    pressed = true
                } else if (input eq touch.RELEASED) {
                    if (scrolling) globals.lastScrollingMotionGestureInput = input
                    else globals.lastMotionGestureInput = input
                }
                if (scrolling) {
</xsl:text>
            <xsl:for-each select="$conditions[starts-with(type/value, 'IsMouseWheelScrolling')]">
                <xsl:variable name="field"><xsl:call-template name="scala-motion-field" /></xsl:variable>
        <xsl:text>                    globals.</xsl:text><xsl:value-of select="$field" /><xsl:text>GDNode_</xsl:text><xsl:value-of select="number(substring(generate-id(), 2)) - 65536" /><xsl:text>.processScrolling(event, globals.lastScrollingMotionGestureInput)
</xsl:text>
            </xsl:for-each>
        <xsl:text>                } else {
                    globals.lastPointGDNode.processMotion(event, globals.lastMotionGestureInput)
</xsl:text>
            <xsl:for-each select="$conditions[not(starts-with(type/value, 'IsMouseWheelScrolling'))]">
                <xsl:variable name="field"><xsl:call-template name="scala-motion-field" /></xsl:variable>
                <xsl:if test="string-length($field)">
                    <xsl:variable name="node" select="concat($field, 'GDNode_', number(substring(generate-id(), 2)) - 65536)" />
        <xsl:text>                    globals.</xsl:text><xsl:value-of select="$node" /><xsl:text>.processMotion(event, globals.lastMotionGestureInput)
                    if (input eq touch.RELEASED) globals.</xsl:text><xsl:value-of select="$node" /><xsl:text>.processReleased()
</xsl:text>
                </xsl:if>
            </xsl:for-each>
        <xsl:text>                }
                i += 1
            }
        }
        while (count > 0) {
            queue.removeAt(0)
            count -= 1
        }
    }

    private def processMotionEvents(): Unit = {
        drainMotion(globals.motionEventListOfList(globals.processingMotionEventListIndex), false)
        drainMotion(globals.scrollingMotionEventListOfList(globals.processingScrollingMotionEventListIndex), true)
    }

    override def process(): Unit = {
        try {
            val clock = gdUtil.globalsGameTickTimeDelayHelper
            clock.loop()
            globals.processingMotionEventListIndex ^= 1
            globals.inUseMotionEventListIndex = 1 - globals.processingMotionEventListIndex
            globals.processingScrollingMotionEventListIndex ^= 1
            globals.inUseScrollingMotionEventListIndex = 1 - globals.processingScrollingMotionEventListIndex
            processMotionEvents()
            gdNodes.process()
            val timeDelta = clock.timeDelta
            globalAnimation.process(timeDelta)
</xsl:text>
            <xsl:for-each select="events[type = 'BuiltinCommonInstructions::Standard' or type = 'BuiltinCommonInstructions::ForEach' or type = 'BuiltinCommonInstructions::ForEachChildVariable' or type = 'BuiltinCommonInstructions::While' or type = 'BuiltinCommonInstructions::Group' or type = 'BuiltinCommonInstructions::Repeat']">
        <xsl:text>            gameGlobals.nodeArray(gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id(), 2)) - 65536" /><xsl:text>).process()
</xsl:text>
            </xsl:for-each>
            <xsl:call-template name="animation-objects" />
        <xsl:text>            clock.lastStartTime = gameTickTimeDelayHelper.startTime
        } catch {
            case e: Exception => logUtil.put(commonStrings.EXCEPTION, this, commonStrings.PROCESS, e)
        }
    }
</xsl:text>
            <xsl:call-template name="animation-layer-methods" />
        <xsl:text>    private def textBounds(rectangles: BasicArrayList, layers: BasicArrayList, x: Int, y: Int): Unit = {
        if (rectangles.size() == 0) return
        val obj = layers.get(0).asInstanceOf[GDGameLayer].gdObject
        rectangles.add(new Rectangle(pointFactory.createXY(x + obj.xP, y + obj.yP),
            obj.Width(globals.graphics), obj.Height(globals.graphics)))
    }

    def paint(graphics: Graphics, x: Int, y: Int): Unit = {
</xsl:text>
            <xsl:call-template name="animation-color" />
            <xsl:for-each select="instances[name = ../objects[type = 'TextObject::Text']/name]">
        <xsl:text>        textBounds(globals.</xsl:text><xsl:value-of select="name" /><xsl:text>RectangleList, globals.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerList, x, y)
</xsl:text>
            </xsl:for-each>
        <xsl:text>    }

    override def open(): Unit = {
        BasicMotionGesturesHandler.getInstance().addListenerInterface(globals.eventListenerInterfaceLastPoint)
        MovedMotionGesturesHandler.getInstance().addListenerInterface(globals.eventListenerInterfaceLastPoint)
        ScrolledMotionGesturesHandler.getInstance().addListenerInterface(globals.eventListenerInterfaceLastPoint)
        GDFormInputProcessor.getInstance().open()
    }

    override def close(): Unit = {
        GDFormInputProcessor.getInstance().close()
        MovedMotionGesturesHandler.getInstance().removeListener(globals.eventListenerInterfaceLastPoint)
        BasicMotionGesturesHandler.getInstance().removeListener(globals.eventListenerInterfaceLastPoint)
        ScrolledMotionGesturesHandler.getInstance().removeListener(globals.eventListenerInterfaceLastPoint)
        globals.motionEventListOfList.foreach(_.clear())
        globals.lastMotionGestureInput = touch.NO_MOTION
    }

    private def restore(manager: AllBinaryGameLayerManager, cached: BasicArrayList, layers: BasicArrayList): Unit = {
        val size = cached.size()
        var i = 0
        while (i &lt; size) {
            val layer = cached.get(i).asInstanceOf[GDGameLayer]
            layer.getDimensionalBehavior().getAnimationBehavior().add(layer)
            layer.gdObject.reset()
            layer.setAllBinaryGameLayerManager(manager)
            manager.insert(layer)
            i += 1
        }
        layers.addAllList(cached)
    }

    def reinitInstances(): Unit = {
        if (!cleared) return
        globals.reset()
        val manager = ABToGBUtil.getInstance().allBinaryGameLayerManager
</xsl:text>
            <xsl:for-each select="objects[name = ../instances/name]">
        <xsl:text>        restore(manager, globals.</xsl:text><xsl:value-of select="name" /><xsl:text>GDInstanceGDGameLayerList, globals.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerList)
</xsl:text>
            </xsl:for-each>
        <xsl:text>        builder.build()
        globals.highscoreSubmissionComplete = false
        cleared = false
    }

    override def reset(): Unit = {
        cleared = true
        GDFormInputProcessor.getInstance().reset()
</xsl:text>
            <xsl:for-each select="objects">
        <xsl:text>        globals.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerList.clear()
</xsl:text>
                <xsl:if test="type = 'TextObject::Text'">
        <xsl:text>        globals.</xsl:text><xsl:value-of select="name" /><xsl:text>RectangleList.clear()
</xsl:text>
                </xsl:if>
        <xsl:text>        globals.</xsl:text><xsl:value-of select="name" /><xsl:text>CacheGDGameLayerList.clear()
</xsl:text>
            </xsl:for-each>
        <xsl:text>        gdNodes.clear()
    }

    override def getGlobals(): GDSceneGlobals = globals
}

object </xsl:text><xsl:value-of select="$class" /><xsl:text> {
    private var instance: </xsl:text><xsl:value-of select="$class" /><xsl:text> = null
    def getInstance(): </xsl:text><xsl:value-of select="$class" /><xsl:text> = instance
    def getInstance(canvas: MyCanvas, manager: AllBinaryGameLayerManager): </xsl:text><xsl:value-of select="$class" /><xsl:text> = {
        val bridge = ABToGBUtil.getInstance()
        bridge.abCanvas = canvas
        bridge.allBinaryGameLayerManager = manager
        if (instance == null) instance = new </xsl:text><xsl:value-of select="$class" /><xsl:text>()
        else instance.reinitInstances()
        instance
    }
}
</xsl:text>
        </xsl:for-each>
    </xsl:template>
</xsl:stylesheet>
