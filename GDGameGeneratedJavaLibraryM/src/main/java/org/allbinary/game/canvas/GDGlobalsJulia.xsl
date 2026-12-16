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
    <xsl:template match="/game">
        <xsl:variable name="class" select="'GDGameGlobals'" />
        <xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters" />
        <xsl:variable name="count" select="count(//objectsGroups | //objects)" />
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
# java-import org.allbinary.game.layer.GDGameLayer
# java-import org.allbinary.game.layer.GDGameLayerStrings
# java-import org.allbinary.game.score.HighScoresHelperBase
# java-import org.allbinary.game.score.HighScoresHelper2
# java-import org.allbinary.graphics.color.BasicColorUtil
# java-import org.allbinary.graphics.color.SmallBasicColorCacheFactory

# extends GDGlobals: fields supplied by JuliaDesktopClasses
mutable struct GDGameGlobals &lt;: JObject
    logUtil::Any
    stringUtil_pGDGameGlobals::Any
    basicColorUtil_pGDGameGlobals::Any
    smallBasicColorCacheFactory_pGDGameGlobals::Any
    gameLayerStrings_pGDGameGlobals::Any
    highScoresHelper::Any
</xsl:text>
        <xsl:for-each select="$nodes">
            <xsl:text>    </xsl:text><xsl:call-template name="node-field" /><xsl:text>::Int32&#10;</xsl:text>
        </xsl:for-each>
        <xsl:text>    MAX_NODES_pGDGameGlobals::Int32
    nodeArray::Any
    channelSoundArray::Any
</xsl:text>
        <xsl:call-template name="globals-fields" />
        <xsl:text>    eventListenerInterfaceLastPoint::Any
</xsl:text>
        <xsl:call-template name="jl-variables"><xsl:with-param name="declare" select="true()" /></xsl:call-template>
        <xsl:text>    tempGameLayerArray::Any
    creationIndex::Any
    layerManagerEventListener_pGDGameGlobals::Any
    GDGameGlobals() = new()
end

</xsl:text>
        <xsl:call-template name="jl-singleton">
            <xsl:with-param name="class" select="$class" />
            <xsl:with-param name="eager" select="true()" />
        </xsl:call-template>
        <xsl:text>function initFieldsGDGameGlobals(this::GDGameGlobals)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.stringUtil_pGDGameGlobals = AllBinary.getInstance(StringUtil)
    this.basicColorUtil_pGDGameGlobals = AllBinary.getInstance(BasicColorUtil)
    this.smallBasicColorCacheFactory_pGDGameGlobals = AllBinary.getInstance(SmallBasicColorCacheFactory)
    this.gameLayerStrings_pGDGameGlobals = AllBinary.getInstance(GDGameLayerStrings)
    this.highScoresHelper = AllBinary.newHighScoresHelper2()
</xsl:text>
        <xsl:for-each select="$nodes">
            <xsl:variable name="ordinal" select="count(preceding::externalEvents) + count(ancestor::externalEvents) + count(preceding::externalLayouts) + count(ancestor::externalLayouts) + count(preceding::events) + count(ancestor::events) + count(preceding::conditions) + count(ancestor::conditions) + count(preceding::subInstructions) + count(ancestor::subInstructions) + count(preceding::whileConditions) + count(ancestor::whileConditions) + count(preceding::actions) + count(ancestor::actions) + count(preceding::parameters[parent::actions]) + count(ancestor::parameters[parent::actions])" />
            <xsl:text>    this.</xsl:text><xsl:call-template name="node-field" /><xsl:text> = (</xsl:text><xsl:value-of select="$ordinal" /><xsl:text> % Int32)&#10;</xsl:text>
        </xsl:for-each>
        <xsl:text>    this.MAX_NODES_pGDGameGlobals = Int32(</xsl:text><xsl:value-of select="count($nodes)" /><xsl:text>)
    this.nodeArray = jNewArray(Any, this.MAX_NODES_pGDGameGlobals, nothing)
    this.channelSoundArray = jNewArray(Any, Int32(16), nothing)
</xsl:text>
        <xsl:call-template name="globals-init" />
        <xsl:call-template name="jl-variables" />
        <xsl:text>    this.tempGameLayerArray = jNewArray(Any, Int32(</xsl:text><xsl:value-of select="2 * $count + 1" /><xsl:text>), nothing)
    this.creationIndex = jNewArray(Int32, Int32(</xsl:text><xsl:value-of select="$count + 1" /><xsl:text>), Int32(0))
    nothing
end

function initGDGameGlobals(this::GDGameGlobals)
    jInitBase(:GDGlobals, this)
    initFieldsGDGameGlobals(this)
    for i in Base.eachindex(this.channelSoundArray)
        this.channelSoundArray[i] = AllBinary.newBasicArrayListD()
    end
    this.layerManagerEventListener_pGDGameGlobals = AllBinary.newGDGameGlobals_LayerListener(this)
    AllBinary.addListener(AllBinary.getInstance(LayerManagerEventHandler), this.layerManagerEventListener_pGDGameGlobals)
    nothing
end

function reset(this::GDGameGlobals)
</xsl:text>
        <xsl:for-each select="variables[name = 'RandomDungeon' and type = 'boolean']">
        <xsl:text>    this.RandomDungeon = true
</xsl:text>
        </xsl:for-each>
        <xsl:text>    nothing
end
function VariableString(this::GDGameGlobals, value)
    value
end
</xsl:text>
        <xsl:call-template name="globals-listener"><xsl:with-param name="class" select="$class" /></xsl:call-template>
    </xsl:template>
    <xsl:template name="node-field">
        <xsl:if test="self::parameters">PARAM_</xsl:if>
        <xsl:text>NODE_</xsl:text><xsl:value-of select="number(substring(generate-id(), 2)) - 65536" />
    </xsl:template>
</xsl:stylesheet>
