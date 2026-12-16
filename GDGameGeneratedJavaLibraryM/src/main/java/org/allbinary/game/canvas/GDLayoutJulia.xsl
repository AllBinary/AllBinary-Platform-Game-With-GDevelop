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
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDSceneCommonJulia.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDSceneAnimationJulia.xsl" />
    <xsl:template match="/game">
        <xsl:for-each select="layouts[position() - 1 = <GD_CURRENT_INDEX>]">
            <xsl:variable name="index" select="count(preceding-sibling::layouts)" />
            <xsl:variable name="class" select="concat('GD', $index, 'SpecialAnimation')" />
            <xsl:variable name="layout" select="name" />
            <xsl:variable name="conditions" select="events//conditions | ../externalEvents[associatedLayout = $layout]/events//conditions | ../externalLayouts[associatedLayout = $layout]/events//conditions" />
        <xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.animation.special.SpecialAnimation
# java-import org.allbinary.logic.NullUtil
# java-import org.allbinary.game.layer.GDGameLayer
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.graphics.color.BasicColorSetUtil
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.game.layout.GDUtil
# java-import org.allbinary.game.layer.AllBinaryGameLayerManager
# java-import org.allbinary.game.layer.form.GDFormInputProcessor
# java-import org.allbinary.game.layout.GDNodes
# java-import org.allbinary.game.layout.GDNodeStatsFactory
# java-import org.allbinary.game.layout.GDNodeUtil
# java-import org.allbinary.graphics.displayable.MyCanvas
# java-import org.allbinary.graphics.PointFactory
# java-import org.allbinary.graphics.Rectangle
# java-import org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler
# java-import org.allbinary.input.motion.gesture.observer.MovedMotionGesturesHandler
# java-import org.allbinary.input.motion.gesture.observer.ScrolledMotionGesturesHandler
# java-import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
# java-import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.time.GameTickTimeDelayHelper
# java-import org.allbinary.time.GameTickTimeDelayHelperFactory

# extends GDSpecialAnimation: fields supplied by JuliaDesktopClasses
mutable struct </xsl:text><xsl:value-of select="$class" /><xsl:text> &lt;: JObject
    sceneNullUtil::Any
    sceneGlobals::Any
    sceneGameGlobals::Any
    sceneClock::Any
    sceneNodes::Any
    sceneUtil::Any
    globalAnimation::Any
    sceneBuilder::Any
    sceneTouch::Any
    sceneCleared::Bool
    </xsl:text><xsl:value-of select="$class" /><xsl:text>() = new()
end
</xsl:text>
            <xsl:call-template name="jl-singleton"><xsl:with-param name="class" select="$class" /></xsl:call-template>
        <xsl:text>function getInstance(::Type{</xsl:text><xsl:value-of select="$class" /><xsl:text>}, canvas::jOverloadType(:MyCanvas), manager::jOverloadType(:AllBinaryGameLayerManager))
    bridge = AllBinary.getInstance(ABToGBUtil)
    bridge.abCanvas = canvas
    bridge.allBinaryGameLayerManager = manager
    instance = staticGet_instance(</xsl:text><xsl:value-of select="$class" /><xsl:text>)
    if instance === nothing
        return AllBinary.getInstanceOrCreate(</xsl:text><xsl:value-of select="$class" /><xsl:text>)
    end
    AllBinary.reinitInstances(instance)
    instance
end

function init</xsl:text><xsl:value-of select="$class" /><xsl:text>(this::</xsl:text><xsl:value-of select="$class" /><xsl:text>)
    jInitBase(:GDSpecialAnimation, this)
    this.sceneNullUtil = AllBinary.getInstance(NullUtil)
    this.sceneClock = AllBinary.getInstance(GameTickTimeDelayHelperFactory)
    stats = AllBinary.getInstance(GDNodeStatsFactory)
    this.sceneNodes = AllBinary.getOrCreateInstance(AllBinary.getInstance(GDNodeUtil), Int32(</xsl:text><xsl:value-of select="$index" /><xsl:text>))
    this.sceneUtil = AllBinary.getInstance(GDUtil)
    this.sceneGameGlobals = AllBinary.getInstance(GDGameGlobals)
    AllBinary.getInstance(GDExtensionGDNodes)
    this.globalAnimation = AllBinary.getInstance(GDGlobalsSpecialAnimation)
    this.sceneTouch = AllBinary.getInstance(TouchMotionGestureFactory)
    this.sceneCleared = false
    AllBinary.getInstance(GD</xsl:text><xsl:value-of select="$index" /><xsl:text>LayoutUtil)
    AllBinary.reset(stats)
    this.sceneGlobals = AllBinary.getInstanceOrCreate(</xsl:text><xsl:value-of select="$class" /><xsl:text>Globals)
    AllBinary.getInstanceOrCreate(GD</xsl:text><xsl:value-of select="$index" /><xsl:text>GDObjectsFactory)
    this.sceneBuilder = AllBinary.new</xsl:text><xsl:value-of select="$class" /><xsl:text>Builder()
    AllBinary.log(stats, AllBinary.newStringMaker(), this)
    nothing
end

function jlDrainMotion(this::</xsl:text><xsl:value-of select="$class" /><xsl:text>, queue, scrolling)
    globals = this.sceneGlobals
    n = AllBinary.size(queue)
    pressed = false
    i = Int32(0)
    while i &lt; n
        event = AllBinary.get(queue, i)
        input = AllBinary.getMotionGesture(event)
        if input === this.sceneTouch.PRESSED
            globals.lastMotionGestureInput = input
            pressed = true
        elseif input === this.sceneTouch.RELEASED
            if pressed
                n = i
                break
            end
            if scrolling
                globals.lastScrollingMotionGestureInput = input
            else
                globals.lastMotionGestureInput = input
            end
        end
        if scrolling
</xsl:text>
            <xsl:for-each select="$conditions[starts-with(type/value, 'IsMouseWheelScrolling')]">
                <xsl:variable name="field"><xsl:call-template name="jl-motion-field" /></xsl:variable>
        <xsl:text>            AllBinary.processScrolling(globals.</xsl:text><xsl:value-of select="$field" /><xsl:text>GDNode_</xsl:text><xsl:value-of select="number(substring(generate-id(), 2)) - 65536" /><xsl:text>, event, globals.lastScrollingMotionGestureInput)
</xsl:text>
            </xsl:for-each>
        <xsl:text>        else
            AllBinary.processMotion(globals.lastPointGDNode, event, globals.lastMotionGestureInput)
</xsl:text>
            <xsl:for-each select="$conditions[not(starts-with(type/value, 'IsMouseWheelScrolling'))]">
                <xsl:variable name="field"><xsl:call-template name="jl-motion-field" /></xsl:variable>
                <xsl:if test="string-length($field)">
                    <xsl:variable name="node" select="concat($field, 'GDNode_', number(substring(generate-id(), 2)) - 65536)" />
        <xsl:text>            AllBinary.processMotion(globals.</xsl:text><xsl:value-of select="$node" /><xsl:text>, event, globals.lastMotionGestureInput)
            if input === this.sceneTouch.RELEASED
                AllBinary.processReleased(globals.</xsl:text><xsl:value-of select="$node" /><xsl:text>)
            end
</xsl:text>
                </xsl:if>
            </xsl:for-each>
        <xsl:text>        end
        i += Int32(1)
    end
    while n > 0
        AllBinary.removeAt(queue, Int32(0))
        n -= Int32(1)
    end
    nothing
end

function processMotionEvents(this::</xsl:text><xsl:value-of select="$class" /><xsl:text>)
    globals = this.sceneGlobals
    jlDrainMotion(this, globals.motionEventListOfList[globals.processingMotionEventListIndex + 1], false)
    jlDrainMotion(this, globals.scrollingMotionEventListOfList[globals.processingScrollingMotionEventListIndex + 1], true)
    nothing
end

function process(this::</xsl:text><xsl:value-of select="$class" /><xsl:text>)
    clock = this.sceneUtil.globalsGameTickTimeDelayHelper
    AllBinary.loop(clock)
    globals = this.sceneGlobals
    gameGlobals = this.sceneGameGlobals
    globals.processingMotionEventListIndex = Int32(1) - globals.processingMotionEventListIndex
    globals.inUseMotionEventListIndex = Int32(1) - globals.processingMotionEventListIndex
    globals.processingScrollingMotionEventListIndex = Int32(1) - globals.processingScrollingMotionEventListIndex
    globals.inUseScrollingMotionEventListIndex = Int32(1) - globals.processingScrollingMotionEventListIndex
    AllBinary.processMotionEvents(this)
    AllBinary.process(this.sceneNodes)
    timeDelta = clock.timeDelta
    AllBinary.process(this.globalAnimation, timeDelta)
</xsl:text>
            <xsl:for-each select="events[type = 'BuiltinCommonInstructions::Standard' or type = 'BuiltinCommonInstructions::ForEach' or type = 'BuiltinCommonInstructions::ForEachChildVariable' or type = 'BuiltinCommonInstructions::While' or type = 'BuiltinCommonInstructions::Group' or type = 'BuiltinCommonInstructions::Repeat']">
        <xsl:text>    AllBinary.process(gameGlobals.nodeArray[gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id(), 2)) - 65536" /><xsl:text> + 1])
</xsl:text>
            </xsl:for-each>
            <xsl:call-template name="animation-objects" />
        <xsl:text>    clock.lastStartTime = this.sceneClock.startTime
    nothing
end
</xsl:text>
            <xsl:call-template name="animation-layer-methods"><xsl:with-param name="class" select="$class" /></xsl:call-template>
        <xsl:text>function jlTextBounds(this::</xsl:text><xsl:value-of select="$class" /><xsl:text>, rectangles, layers, x, y)
    AllBinary.size(rectangles) == 0 &amp;&amp; return nothing
    obj = AllBinary.get(layers, Int32(0)).gdObject
    point = AllBinary.createXY(AllBinary.getInstance(PointFactory), x + obj.xP, y + obj.yP)
    rect = AllBinary.newRectangle(point, AllBinary.Width(obj, this.sceneGlobals.graphics), AllBinary.Height(obj, this.sceneGlobals.graphics))
    AllBinary.add(rectangles, rect)
    nothing
end

function paint(this::</xsl:text><xsl:value-of select="$class" /><xsl:text>, graphics::jOverloadType(:Graphics), x, y)
    globals = this.sceneGlobals
</xsl:text>
            <xsl:call-template name="animation-color" />
            <xsl:for-each select="instances[name = ../objects[type = 'TextObject::Text']/name]">
        <xsl:text>    jlTextBounds(this, globals.</xsl:text><xsl:value-of select="name" /><xsl:text>RectangleList, globals.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerList, x, y)
</xsl:text>
            </xsl:for-each>
        <xsl:text>    nothing
end

function open(this::</xsl:text><xsl:value-of select="$class" /><xsl:text>)
    listener = this.sceneGlobals.eventListenerInterfaceLastPoint
    AllBinary.addListenerInterface(AllBinary.getInstance(BasicMotionGesturesHandler), listener)
    AllBinary.addListenerInterface(AllBinary.getInstance(MovedMotionGesturesHandler), listener)
    AllBinary.addListenerInterface(AllBinary.getInstance(ScrolledMotionGesturesHandler), listener)
    AllBinary.open(AllBinary.getInstance(GDFormInputProcessor))
    nothing
end

function close(this::</xsl:text><xsl:value-of select="$class" /><xsl:text>)
    AllBinary.close(AllBinary.getInstance(GDFormInputProcessor))
    listener = this.sceneGlobals.eventListenerInterfaceLastPoint
    AllBinary.removeListener(AllBinary.getInstance(MovedMotionGesturesHandler), listener)
    AllBinary.removeListener(AllBinary.getInstance(BasicMotionGesturesHandler), listener)
    AllBinary.removeListener(AllBinary.getInstance(ScrolledMotionGesturesHandler), listener)
    for queue in this.sceneGlobals.motionEventListOfList
        AllBinary.clear(queue)
    end
    this.sceneGlobals.lastMotionGestureInput = this.sceneTouch.NO_MOTION
    nothing
end

function jlRestore(this::</xsl:text><xsl:value-of select="$class" /><xsl:text>, manager, cached, layers)
    n = AllBinary.size(cached)
    i = Int32(0)
    while i &lt; n
        layer = AllBinary.get(cached, i)
        AllBinary.add(AllBinary.getAnimationBehavior(AllBinary.getDimensionalBehavior(layer)), layer)
        AllBinary.reset(layer.gdObject)
        AllBinary.setAllBinaryGameLayerManager(layer, manager)
        AllBinary.insert(manager, layer)
        i += Int32(1)
    end
    AllBinary.addAllList(layers, cached)
    nothing
end

function reinitInstances(this::</xsl:text><xsl:value-of select="$class" /><xsl:text>)
    this.sceneCleared || return nothing
    globals = this.sceneGlobals
    AllBinary.reset(globals)
    manager = AllBinary.getInstance(ABToGBUtil).allBinaryGameLayerManager
</xsl:text>
            <xsl:for-each select="objects[name = ../instances/name]">
        <xsl:text>    jlRestore(this, manager, globals.</xsl:text><xsl:value-of select="name" /><xsl:text>GDInstanceGDGameLayerList, globals.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerList)
</xsl:text>
            </xsl:for-each>
        <xsl:text>    AllBinary.build(this.sceneBuilder)
    globals.highscoreSubmissionComplete = false
    this.sceneCleared = false
    nothing
end

function reset(this::</xsl:text><xsl:value-of select="$class" /><xsl:text>)
    this.sceneCleared = true
    AllBinary.reset(AllBinary.getInstance(GDFormInputProcessor))
    globals = this.sceneGlobals
</xsl:text>
            <xsl:for-each select="objects">
        <xsl:text>    AllBinary.clear(globals.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerList)
</xsl:text>
                <xsl:if test="type = 'TextObject::Text'">
        <xsl:text>    AllBinary.clear(globals.</xsl:text><xsl:value-of select="name" /><xsl:text>RectangleList)
</xsl:text>
                </xsl:if>
        <xsl:text>    AllBinary.clear(globals.</xsl:text><xsl:value-of select="name" /><xsl:text>CacheGDGameLayerList)
</xsl:text>
            </xsl:for-each>
        <xsl:text>    AllBinary.clear(this.sceneNodes)
    nothing
end

function getGlobals(this::</xsl:text><xsl:value-of select="$class" /><xsl:text>)
    this.sceneGlobals
end
</xsl:text>
        </xsl:for-each>
    </xsl:template>
</xsl:stylesheet>
