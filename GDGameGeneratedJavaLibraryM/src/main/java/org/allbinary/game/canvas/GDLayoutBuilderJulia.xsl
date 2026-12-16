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
    <xsl:template match="/game">
        <xsl:for-each select="layouts[position() - 1 = <GD_CURRENT_INDEX>]">
            <xsl:variable name="index" select="count(preceding-sibling::layouts)" />
            <xsl:variable name="prefix" select="concat('GD', $index)" />
            <xsl:variable name="class" select="concat($prefix, 'SpecialAnimationBuilder')" />
            <xsl:variable name="layout" select="name" />
            <xsl:variable name="external" select="../externalEvents[associatedLayout = $layout] | ../externalLayouts[associatedLayout = $layout]" />
        <xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import org.allbinary.animation.AnimationBehavior
# java-import org.allbinary.animation.special.SpecialAnimation
# java-import org.allbinary.canvas.GameGlobalsFactory
# java-import org.allbinary.game.input.GameInputProcessor
# java-import org.allbinary.game.input.GameInputProcessorUtil
# java-import org.allbinary.game.layer.special.TempGameLayerUtil
# java-import org.allbinary.game.layout.GDNode
# java-import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
# java-import org.allbinary.input.motion.gesture.MotionGestureInput
# java-import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
# java-import org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener

# extends SpecialAnimation: fields supplied by JuliaDesktopClasses
mutable struct </xsl:text><xsl:value-of select="$class" /><xsl:text> &lt;: JObject
    gameGlobals_p</xsl:text><xsl:value-of select="$class" /><xsl:text>::Any
    globals_p</xsl:text><xsl:value-of select="$class" /><xsl:text>::Any
    gameGlobalsFactory_p</xsl:text><xsl:value-of select="$class" /><xsl:text>::Any
    </xsl:text><xsl:value-of select="$class" /><xsl:text>() = new()
end

function createGlobalSpecialAnimationImageResources(this::</xsl:text><xsl:value-of select="$class" /><xsl:text>)
    AllBinary.getInstanceOrCreate(GDGlobalSpecialAnimationImageResources)
end
function createGlobalsSpecialAnimationGDResources(this::</xsl:text><xsl:value-of select="$class" /><xsl:text>)
    AllBinary.getInstanceOrCreate(GDGlobalsGDResources)
end
function createSpecialAnimationImageResources(this::</xsl:text><xsl:value-of select="$class" /><xsl:text>)
    AllBinary.getInstanceOrCreate(</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationImageResources)
end
function createSpecialAnimationTouchImageResources(this::</xsl:text><xsl:value-of select="$class" /><xsl:text>)
    AllBinary.getInstanceOrCreate(</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationTouchImageResources)
end
function createSpecialAnimationGDResources(this::</xsl:text><xsl:value-of select="$class" /><xsl:text>)
    AllBinary.getInstanceOrCreate(</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationGDResources)
end

function init</xsl:text><xsl:value-of select="$class" /><xsl:text>(this::</xsl:text><xsl:value-of select="$class" /><xsl:text>)
    jInitBase(:SpecialAnimation, this, AllBinary.getInstance(AnimationBehavior))
    this.gameGlobalsFactory_p</xsl:text><xsl:value-of select="$class" /><xsl:text> = AllBinary.getInstance(GameGlobalsFactory)
    gameGlobals = AllBinary.getInstance(GDGameGlobals)
    globals = AllBinary.getInstance(</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationGlobals)
    this.gameGlobals_p</xsl:text><xsl:value-of select="$class" /><xsl:text> = gameGlobals
    this.globals_p</xsl:text><xsl:value-of select="$class" /><xsl:text> = globals
    AllBinary.getInstance(GDGlobalsGDObjectsFactory)
    AllBinary.getInstance(</xsl:text><xsl:value-of select="$prefix" /><xsl:text>GDObjectsFactory)
    globals.eventListenerInterfaceLastPoint = AllBinary.new</xsl:text><xsl:value-of select="$class" /><xsl:text>_MotionListener(globals)
    globals.lastPointGDNode = AllBinary.new</xsl:text><xsl:value-of select="$class" /><xsl:text>_PointerNode(Int32(</xsl:text><xsl:value-of select="number(substring(generate-id(), 2)) - 65536" /><xsl:text>), Int32(-1))
</xsl:text>
            <xsl:for-each select="events//conditions | $external/events//conditions">
                <xsl:variable name="field"><xsl:call-template name="jl-motion-field" /></xsl:variable>
                <xsl:if test="string-length($field)">
                    <xsl:variable name="id" select="number(substring(generate-id(), 2)) - 65536" />
        <xsl:text>    globals.</xsl:text><xsl:value-of select="$field" /><xsl:text>GDNode_</xsl:text><xsl:value-of select="$id" /><xsl:text> = AllBinary.new</xsl:text><xsl:value-of select="$class" /><xsl:text>_PointerNode(Int32(</xsl:text><xsl:value-of select="$id" /><xsl:text>), gameGlobals.NODE_</xsl:text><xsl:value-of select="$id" /><xsl:text>)
</xsl:text>
                </xsl:if>
            </xsl:for-each>
        <xsl:text>    AllBinary.createGlobalSpecialAnimationImageResources(this)
    imageResources = AllBinary.createSpecialAnimationImageResources(this)
    AllBinary.createSpecialAnimationTouchImageResources(this)
    AllBinary.createGlobalsSpecialAnimationGDResources(this)
    resources = AllBinary.createSpecialAnimationGDResources(this)
    AllBinary.getInstance(</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalEventGDNodes)
    AllBinary.getInstance(</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalLayoutGDNodes)
    AllBinary.getInstance(</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalActionGDNodes)
    AllBinary.getInstance(</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalConditionGDNodes)
    AllBinary.getInstance(</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalOtherEventGDNodes)
    AllBinary.getInstance(</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalObjectEventGDNodes)
    AllBinary.getInstance(</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationActionGDNodes)
    AllBinary.getInstance(</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationConditionGDNodes)
    AllBinary.getInstance(</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationOtherEventGDNodes)
    AllBinary.getInstance(</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationObjectEventGDNodes)
</xsl:text>
            <xsl:for-each select="instances">
        <xsl:text>    AllBinary.init(AllBinary.getInstance(</xsl:text><xsl:value-of select="$prefix" /><xsl:text>Game</xsl:text><xsl:value-of select="position()-1" /><xsl:text>CreateInstance), imageResources, resources)
</xsl:text>
            </xsl:for-each>
        <xsl:text>    AllBinary.build(this)
    nothing
end

function new</xsl:text><xsl:value-of select="$class" /><xsl:text>()
    initializeJavaClass(</xsl:text><xsl:value-of select="$class" /><xsl:text>)
    this = </xsl:text><xsl:value-of select="$class" /><xsl:text>()
    init</xsl:text><xsl:value-of select="$class" /><xsl:text>(this)
    this
end

function build(this::</xsl:text><xsl:value-of select="$class" /><xsl:text>)
    globals = this.globals_p</xsl:text><xsl:value-of select="$class" /><xsl:text>
    gameGlobals = this.gameGlobals_p</xsl:text><xsl:value-of select="$class" /><xsl:text>
    AllBinary.getInstance(TempGameLayerUtil)
    AllBinary.update(AllBinary.getInstance(GameTickDisplayInfoSingleton))
</xsl:text>
            <xsl:for-each select="events/descendant-or-self::events[conditions/type/value = 'DepartScene' or conditions/type/value = 'SceneJustBegins']">
        <xsl:text>    AllBinary.process(gameGlobals.nodeArray[gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id(), 2)) - 65536" /><xsl:text> + 1])
</xsl:text>
            </xsl:for-each>
            <xsl:for-each select="events//conditions[type/value = 'AnyKeyPressed' or type/value = 'KeyPressed' or type/value = 'KeyReleased' or type/value = 'KeyFromTextPressed' or type/value = 'KeyFromTextReleased']">
        <xsl:text>    AllBinary.process(gameGlobals.nodeArray[gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id(), 2)) - 65536" /><xsl:text> + 1])
</xsl:text>
            </xsl:for-each>
        <xsl:text>    if globals.anyKeyProcessorArray[1] === nothing
        globals.anyKeyProcessorArray[1] = AllBinary.getInstance(GameInputProcessor)
    end
    AllBinary.init(GameInputProcessorUtil, globals.inputProcessorArray)
    AllBinary.init(GameInputProcessorUtil, globals.unmappedInputProcessorArray)
    this.gameGlobalsFactory_p</xsl:text><xsl:value-of select="$class" /><xsl:text>.newCanvas = false
    globals.eventListenerInterfaceLastPoint.initialized = true
    nothing
end

# extends GDMotionGestureEventListener: scene input
mutable struct </xsl:text><xsl:value-of select="$class" /><xsl:text>_MotionListener &lt;: JObject
    scene::Any
    </xsl:text><xsl:value-of select="$class" /><xsl:text>_MotionListener() = new(nothing)
end
function new</xsl:text><xsl:value-of select="$class" /><xsl:text>_MotionListener(globals)
    initializeJavaClass(</xsl:text><xsl:value-of select="$class" /><xsl:text>_MotionListener)
    this = </xsl:text><xsl:value-of select="$class" /><xsl:text>_MotionListener()
    jInitBase(:GDMotionGestureEventListener, this)
    this.scene = globals
    this
end
function onMotionGestureEvent(this::</xsl:text><xsl:value-of select="$class" /><xsl:text>_MotionListener, event::jOverloadType(:MotionGestureEvent))
    this.initialized || return nothing
    AllBinary.getInstance(GameGlobalsFactory).point = AllBinary.getCurrentPoint(event)
    AllBinary.add(this.scene.motionEventListOfList[this.scene.inUseMotionEventListIndex + 1], event)
    nothing
end
function onScrolledMotionGestureEvent(this::</xsl:text><xsl:value-of select="$class" /><xsl:text>_MotionListener, event::jOverloadType(:MotionGestureEvent))
    AllBinary.add(this.scene.scrollingMotionEventListOfList[this.scene.inUseScrollingMotionEventListIndex + 1], event)
    nothing
end

# extends GDNode: pointer dispatch
mutable struct </xsl:text><xsl:value-of select="$class" /><xsl:text>_PointerNode &lt;: JObject
    targetIndex::Int32
    </xsl:text><xsl:value-of select="$class" /><xsl:text>_PointerNode() = new(Int32(-1))
end
function new</xsl:text><xsl:value-of select="$class" /><xsl:text>_PointerNode(nodeId, targetIndex)
    initializeJavaClass(</xsl:text><xsl:value-of select="$class" /><xsl:text>_PointerNode)
    this = </xsl:text><xsl:value-of select="$class" /><xsl:text>_PointerNode()
    jInitBase(:GDNode, this, -nodeId)
    this.targetIndex = targetIndex
    this
end
function processMotion(this::</xsl:text><xsl:value-of select="$class" /><xsl:text>_PointerNode, event::jOverloadType(:MotionGestureEvent), input::jOverloadType(:MotionGestureInput))
    this.targetIndex &lt; 0 &amp;&amp; return true
    AllBinary.processMotion(AllBinary.getInstance(GDGameGlobals).nodeArray[this.targetIndex + 1], event, input)
end
function processReleased(this::</xsl:text><xsl:value-of select="$class" /><xsl:text>_PointerNode)
    this.targetIndex &lt; 0 &amp;&amp; return true
    AllBinary.processReleased(AllBinary.getInstance(GDGameGlobals).nodeArray[this.targetIndex + 1])
end
function processScrolling(this::</xsl:text><xsl:value-of select="$class" /><xsl:text>_PointerNode, event::jOverloadType(:MotionGestureEvent), input::jOverloadType(:MotionGestureInput))
    AllBinary.processMotion(this, event, input)
end
</xsl:text>
        </xsl:for-each>
    </xsl:template>
</xsl:stylesheet>
