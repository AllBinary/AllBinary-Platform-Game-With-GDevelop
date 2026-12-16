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
    <xsl:template match="/game">
        <xsl:for-each select="layouts[position() - 1 = <GD_CURRENT_INDEX>]">
            <xsl:variable name="index" select="count(preceding-sibling::layouts)" />
            <xsl:variable name="prefix" select="concat('GD', $index)" />
            <xsl:variable name="class" select="concat($prefix, 'SpecialAnimationBuilder')" />
            <xsl:variable name="layout" select="name" />
            <xsl:variable name="external" select="../externalEvents[associatedLayout = $layout] | ../externalLayouts[associatedLayout = $layout]" />
        <xsl:text>// Generated Code Do Not Modify
package org.allbinary.game.canvas

import _root_.org.allbinary.animation.AnimationBehavior
import _root_.org.allbinary.animation.special.SpecialAnimation
import _root_.org.allbinary.canvas.GameGlobalsFactory
import _root_.org.allbinary.game.input.{GameInputProcessor,GameInputProcessorUtil}
import _root_.org.allbinary.game.layer.special.TempGameLayerUtil
import _root_.org.allbinary.game.layout.GDNode
import _root_.org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
import _root_.org.allbinary.input.motion.gesture.MotionGestureInput
import _root_.org.allbinary.input.motion.gesture.observer.{GDMotionGestureEventListener,MotionGestureEvent}

class </xsl:text><xsl:value-of select="$class" /><xsl:text>() extends SpecialAnimation(AnimationBehavior.getInstance()) {
    private val gameGlobalsFactory = GameGlobalsFactory.getInstance()
    private val gameGlobals = GDGameGlobals.getInstance()
    private val globals = </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationGlobals.getInstance()
    private val gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance()
    private val gdObjectsFactory = </xsl:text><xsl:value-of select="$prefix" /><xsl:text>GDObjectsFactory.getInstance()

    private final class MotionListener extends GDMotionGestureEventListener {
        override def onMotionGestureEvent(event: MotionGestureEvent): Unit = {
            if (!initialized) return
            gameGlobalsFactory.point = event.getCurrentPoint()
            globals.motionEventListOfList(globals.inUseMotionEventListIndex).add(event)
        }
        override def onScrolledMotionGestureEvent(event: MotionGestureEvent): Unit = {
            globals.scrollingMotionEventListOfList(globals.inUseScrollingMotionEventListIndex).add(event)
        }
    }

    private final class PointerNode(nodeId: Int, targetIndex: Int) extends GDNode(-nodeId) {
        override def processMotion(event: MotionGestureEvent, input: MotionGestureInput): Boolean = {
            targetIndex &lt; 0 || gameGlobals.nodeArray(targetIndex).processMotion(event, input)
        }
        override def processReleased(): Boolean = {
            targetIndex &lt; 0 || gameGlobals.nodeArray(targetIndex).processReleased()
        }
        override def processScrolling(event: MotionGestureEvent, input: MotionGestureInput): Boolean =
            processMotion(event, input)
    }

    def createGlobalSpecialAnimationImageResources(): GDGlobalSpecialAnimationImageResources =
        GDGlobalSpecialAnimationImageResources.getInstanceOrCreate()

    def createGlobalsSpecialAnimationGDResources(): GDGlobalsGDResources =
        GDGlobalsGDResources.getInstanceOrCreate()

    globals.eventListenerInterfaceLastPoint = new MotionListener()
    globals.lastPointGDNode = new PointerNode(</xsl:text><xsl:value-of select="number(substring(generate-id(), 2)) - 65536" /><xsl:text>, -1)
</xsl:text>
            <xsl:for-each select="events//conditions | $external/events//conditions">
                <xsl:variable name="field"><xsl:call-template name="scala-motion-field" /></xsl:variable>
                <xsl:if test="string-length($field)">
                    <xsl:variable name="id" select="number(substring(generate-id(), 2)) - 65536" />
        <xsl:text>    globals.</xsl:text><xsl:value-of select="$field" /><xsl:text>GDNode_</xsl:text><xsl:value-of select="$id" /><xsl:text> = new PointerNode(</xsl:text><xsl:value-of select="$id" /><xsl:text>, gameGlobals.NODE_</xsl:text><xsl:value-of select="$id" /><xsl:text>)
</xsl:text>
                </xsl:if>
            </xsl:for-each>
        <xsl:text>    createGlobalSpecialAnimationImageResources()
    private val imageResources = </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationImageResources.getInstanceOrCreate()
    </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationTouchImageResources.getInstanceOrCreate()
    createGlobalsSpecialAnimationGDResources()
    private val resources = </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationGDResources.getInstanceOrCreate()
    </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalEventGDNodes.getInstance()
    </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalLayoutGDNodes.getInstance()
    </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalActionGDNodes.getInstance()
    </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalConditionGDNodes.getInstance()
    </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalOtherEventGDNodes.getInstance()
    </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalObjectEventGDNodes.getInstance()
    </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationActionGDNodes.getInstance()
    </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationConditionGDNodes.getInstance()
    </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationOtherEventGDNodes.getInstance()
    </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationObjectEventGDNodes.getInstance()
    try {
</xsl:text>
            <xsl:for-each select="instances">
        <xsl:text>        </xsl:text><xsl:value-of select="$prefix" /><xsl:text>Game</xsl:text><xsl:value-of select="position()-1" /><xsl:text>CreateInstance.getInstance().init(imageResources, resources)
</xsl:text>
            </xsl:for-each>
        <xsl:text>    } catch {
        case e: Exception => logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e)
    }
    build()

    def build(): Unit = {
        try {
            TempGameLayerUtil.getInstance()
            GameTickDisplayInfoSingleton.getInstance().update()
</xsl:text>
            <xsl:for-each select="events/descendant-or-self::events[conditions/type/value = 'DepartScene' or conditions/type/value = 'SceneJustBegins']">
        <xsl:text>            gameGlobals.nodeArray(gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id(), 2)) - 65536" /><xsl:text>).process()
</xsl:text>
            </xsl:for-each>
            <xsl:for-each select="events//conditions[type/value = 'AnyKeyPressed' or type/value = 'KeyPressed' or type/value = 'KeyReleased' or type/value = 'KeyFromTextPressed' or type/value = 'KeyFromTextReleased']">
        <xsl:text>            gameGlobals.nodeArray(gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id(), 2)) - 65536" /><xsl:text>).process()
</xsl:text>
            </xsl:for-each>
        <xsl:text>            if (globals.anyKeyProcessorArray(0) == null) globals.anyKeyProcessorArray(0) = GameInputProcessor.getInstance()
            GameInputProcessorUtil.init(globals.inputProcessorArray)
            GameInputProcessorUtil.init(globals.unmappedInputProcessorArray)
            gameGlobalsFactory.newCanvas = false
            globals.eventListenerInterfaceLastPoint.initialized = true
        } catch {
            case e: Exception => logUtil.put(commonStrings.EXCEPTION, this, commonStrings.PROCESS, e)
        }
    }
}
</xsl:text>
        </xsl:for-each>
    </xsl:template>
</xsl:stylesheet>
