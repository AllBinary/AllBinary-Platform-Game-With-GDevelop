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
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDGlobalsStateJulia.xsl" />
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
        <xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import org.allbinary.game.identification.Group
# java-import org.allbinary.game.identification.GroupFactory
# java-import org.allbinary.game.layout.GDNode
# java-import org.allbinary.game.layer.behavior.GDBehavior
# java-import org.allbinary.game.layer.behavior.DestroyOutsideBehavior
# java-import org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.layer.event.LayerManagerEvent
# java-import org.allbinary.layer.event.LayerManagerEventHandler
# java-import org.allbinary.layer.event.LayerManagerEventListener
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.NullUtil
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.game.layout.GDNodeUtil
# java-import org.allbinary.game.layout.GDUtil
# java-import org.allbinary.input.motion.gesture.MotionGestureInput
# java-import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
# java-import org.allbinary.time.TimeDelayHelper

# extends GDSceneGlobals: fields supplied by JuliaDesktopClasses
mutable struct </xsl:text><xsl:value-of select="$class" /><xsl:text> &lt;: JObject
    logUtil::Any
    nullUtil::Any
    groupFactory::Any
    gdNodeUtil::Any
    touchMotionGestureFactory::Any
    PROCESS_RELEASE::Any
    highscoreSubmissionComplete::Bool
</xsl:text>
            <xsl:for-each select="$external">
        <xsl:text>    </xsl:text><xsl:value-of select="name" /><xsl:text>GDNode::Any
</xsl:text>
            </xsl:for-each>
        <xsl:text>    graphics::Any
</xsl:text>
            <xsl:call-template name="globals-fields" />
            <xsl:for-each select="$cached">
        <xsl:text>    </xsl:text><xsl:value-of select="name" /><xsl:text>GDInstanceGDGameLayerList::Any
</xsl:text>
            </xsl:for-each>
        <xsl:text>    gdUtil::Any
    sceneGameGlobals::Any
    gdExtensionGDNodes::Any
</xsl:text>
            <xsl:call-template name="jl-variables"><xsl:with-param name="declare" select="true()" /></xsl:call-template>
            <xsl:for-each select="$timers">
        <xsl:text>    </xsl:text><xsl:value-of select="translate(parameters[3], '&quot;', '')" /><xsl:text>TimeDelayHelper::Any
</xsl:text>
            </xsl:for-each>
            <xsl:apply-templates select="$conditions" mode="motion-node" />
        <xsl:text>    eventListenerInterfaceLastPoint::Any
    lastPointGDNode::Any
    inUseMotionEventListIndex::Int32
    processingMotionEventListIndex::Int32
    motionEventListOfList::Any
    inUseScrollingMotionEventListIndex::Int32
    processingScrollingMotionEventListIndex::Int32
    scrollingMotionEventListOfList::Any
    lastMotionGestureInput::Any
    lastScrollingMotionGestureInput::Any
    layerManagerEventListener::Any
    </xsl:text><xsl:value-of select="$class" /><xsl:text>() = new()
end
</xsl:text>
            <xsl:call-template name="jl-singleton"><xsl:with-param name="class" select="$class" /></xsl:call-template>
        <xsl:text>function reset(this::</xsl:text><xsl:value-of select="$class" /><xsl:text>)
</xsl:text>
            <xsl:call-template name="jl-variables" />
        <xsl:text>    nothing
end

function initFields</xsl:text><xsl:value-of select="$class" /><xsl:text>(this::</xsl:text><xsl:value-of select="$class" /><xsl:text>)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.nullUtil = AllBinary.getInstance(NullUtil)
    this.groupFactory = AllBinary.getInstance(GroupFactory)
    this.gdNodeUtil = AllBinary.getInstance(GDNodeUtil)
    this.touchMotionGestureFactory = AllBinary.getInstance(TouchMotionGestureFactory)
    this.PROCESS_RELEASE = "processReleased"
    this.highscoreSubmissionComplete = false
</xsl:text>
            <xsl:for-each select="$external">
        <xsl:text>    this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDNode = this.gdNodeUtil.NULL_GDNODE
</xsl:text>
            </xsl:for-each>
        <xsl:text>    this.graphics = AllBinary.newGraphics()
    this.gdUtil = AllBinary.getInstance(GDUtil)
    this.sceneGameGlobals = AllBinary.getInstance(GDGameGlobals)
    this.gdExtensionGDNodes = AllBinary.getInstance(GDExtensionGDNodes)
</xsl:text>
            <xsl:call-template name="globals-init" />
            <xsl:for-each select="$cached">
        <xsl:text>    this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDInstanceGDGameLayerList = AllBinary.newBasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY)
</xsl:text>
            </xsl:for-each>
        <xsl:text>    AllBinary.reset(this)
</xsl:text>
            <xsl:for-each select="$timers">
                <xsl:variable name="duration"><xsl:call-template name="timer-unqualified"><xsl:with-param name="text" select="parameters[2]" /></xsl:call-template></xsl:variable>
                <xsl:text>    this.</xsl:text><xsl:value-of select="translate(parameters[3], '&quot;', '')" /><xsl:text>TimeDelayHelper = AllBinary.newTimeDelayHelper(jNarrow(Int32, </xsl:text>
                <xsl:choose>
                    <xsl:when test="contains($duration, '/')">
                        <xsl:text>jDivide(Int32(1000) * </xsl:text><xsl:call-template name="timer-expression"><xsl:with-param name="text" select="substring-before($duration, '/')" /></xsl:call-template>
                        <xsl:text>, </xsl:text><xsl:call-template name="timer-expression"><xsl:with-param name="text" select="substring-after($duration, '/')" /></xsl:call-template><xsl:text>)</xsl:text>
                    </xsl:when>
                    <xsl:otherwise>
                        <xsl:text>Int32(1000) * </xsl:text><xsl:call-template name="timer-expression"><xsl:with-param name="text" select="string($duration)" /></xsl:call-template>
                    </xsl:otherwise>
                </xsl:choose>
        <xsl:text>))
</xsl:text>
            </xsl:for-each>
            <xsl:apply-templates select="$conditions" mode="motion-node"><xsl:with-param name="init" select="true()" /></xsl:apply-templates>
        <xsl:text>    this.lastPointGDNode = this.gdNodeUtil.NULL_GDNODE
    this.inUseMotionEventListIndex = Int32(0)
    this.processingMotionEventListIndex = Int32(0)
    this.inUseScrollingMotionEventListIndex = Int32(0)
    this.processingScrollingMotionEventListIndex = Int32(0)
    this.motionEventListOfList = Any[AllBinary.newBasicArrayListD(), AllBinary.newBasicArrayListD()]
    this.scrollingMotionEventListOfList = Any[AllBinary.newBasicArrayListD(), AllBinary.newBasicArrayListD()]
    this.lastMotionGestureInput = this.touchMotionGestureFactory.NO_MOTION
    this.lastScrollingMotionGestureInput = this.touchMotionGestureFactory.NO_MOTION
    nothing
end

function init</xsl:text><xsl:value-of select="$class" /><xsl:text>(this::</xsl:text><xsl:value-of select="$class" /><xsl:text>)
    jInitBase(:GDSceneGlobals, this)
    initFields</xsl:text><xsl:value-of select="$class" /><xsl:text>(this)
    AllBinary.getInstance(GD</xsl:text><xsl:value-of select="$index" /><xsl:text>LayoutUtil)
    this.layerManagerEventListener = AllBinary.new</xsl:text><xsl:value-of select="$class" /><xsl:text>_LayerListener(this)
    AllBinary.addListener(AllBinary.getInstance(LayerManagerEventHandler), this.layerManagerEventListener)
    nothing
end
</xsl:text>
            <xsl:call-template name="globals-listener"><xsl:with-param name="class" select="$class" /></xsl:call-template>
        </xsl:for-each>
    </xsl:template>
    <xsl:template match="conditions" mode="motion-node">
        <xsl:param name="init" select="false()" />
        <xsl:variable name="prefix"><xsl:call-template name="jl-motion-field" /></xsl:variable>
        <xsl:if test="string-length($prefix)">
            <xsl:variable name="field" select="concat($prefix, 'GDNode_', number(substring(generate-id(), 2)) - 65536)" />
            <xsl:choose>
                <xsl:when test="$init">
        <xsl:text>    this.</xsl:text><xsl:value-of select="$field" /><xsl:text> = this.gdNodeUtil.NULL_GDNODE
</xsl:text>
                </xsl:when>
                <xsl:otherwise>
        <xsl:text>    </xsl:text><xsl:value-of select="$field" /><xsl:text>::Any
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
                        <xsl:text>AllBinary.GlobalVariable(this.gdUtil, this.sceneGameGlobals.</xsl:text>
                    </xsl:when>
                    <xsl:otherwise>
                        <xsl:value-of select="$before" /><xsl:text>AllBinary.Variable(this.gdUtil, this.</xsl:text>
                    </xsl:otherwise>
                </xsl:choose>
                <xsl:call-template name="timer-expression"><xsl:with-param name="text" select="substring-after($text, 'Variable(')" /></xsl:call-template>
            </xsl:when>
            <xsl:otherwise><xsl:value-of select="$text" /></xsl:otherwise>
        </xsl:choose>
    </xsl:template>
</xsl:stylesheet>
