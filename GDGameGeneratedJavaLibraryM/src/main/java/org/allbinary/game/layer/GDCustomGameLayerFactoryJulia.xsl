<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:output method="text" />
    <xsl:template match="/game">
        <xsl:variable name="reset" select="properties/resetAnimationBehavior" />
        <xsl:if test="$reset and not($reset = 'true' or $reset = 'false')">
            <xsl:message terminate="yes">Invalid resetAnimationBehavior in Julia game properties.</xsl:message>
        </xsl:if>
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.layer
# java-import org.allbinary.game.layer.special.GDConditionWithGroupActions
# java-import org.allbinary.game.layer.special.GDCustomMaskCollidableBehavior
# java-import org.allbinary.game.layer.special.GDCustomCollidableBehavior
# java-import org.allbinary.game.layout.GDObject
# java-import org.allbinary.game.multiplayer.layer.RemoteInfo
# java-import org.allbinary.graphics.PointFactory
# java-import org.allbinary.graphics.Rectangle
# extends GDGameLayerFactory: scene factory
mutable struct GDCustomGameLayerFactory &lt;: JObject
    primitiveDrawingAnimationFactory::Any
    defaultLayerWidth::Int32
    defaultLayerHeight::Int32
    GDCustomGameLayerFactory() = new(nothing, Int32(0), Int32(0))
end

function newGDCustomGameLayerFactory(drawing, layers, destroyed, groups, behaviors, animations, procedural, info, masks, factory)
    initializeJavaClass(GDCustomGameLayerFactory)
    this = GDCustomGameLayerFactory()
    initGDCustomGameLayerFactory(this, drawing, layers, destroyed, groups, behaviors, animations, procedural, info, masks, factory)
    this
end
function initGDCustomGameLayerFactory(this::GDCustomGameLayerFactory, drawing, layers, destroyed, groups, behaviors,
        animations, procedural, info, masks, factory)
    jInitBase(:GDGameLayerFactory, this, layers, destroyed, groups, behaviors, animations, procedural, info, masks,
        factory, </xsl:text><xsl:value-of select="not($reset='false')" />)
    this.primitiveDrawingAnimationFactory = drawing
    this.defaultLayerWidth = AllBinary.getWidth(info)
    this.defaultLayerHeight = AllBinary.getHeight(info)
    nothing
end

function init(this::GDCustomGameLayerFactory, obj::jOverloadType(:GDObject), scaleX, scaleY)
    AllBinary.updateScale(obj, scaleX, scaleY)
    AllBinary.newRectangle(AllBinary.getInstance(PointFactory).ZERO_ZERO,
        jNarrow(Int32, AllBinary.getWidth(this.layerInfo) * scaleX), jNarrow(Int32, AllBinary.getHeight(this.layerInfo) * scaleY))
end

function create(this::GDCustomGameLayerFactory, index, name, obj::jOverloadType(:GDObject),
        scaleX, scaleY, actions::jOverloadType(:GDConditionWithGroupActions))
    width = AllBinary.Width(obj, nothing)
    height = AllBinary.Height(obj, nothing)
    sized = width != 0 &amp;&amp; height != 0
    AllBinary.setWidth(this.layerInfo, sized ? width : this.defaultLayerWidth)
    AllBinary.setHeight(this.layerInfo, sized ? height : this.defaultLayerHeight)
    # Text factories override init to measure content before positioning events.
    bounds = AllBinary.init(this, obj, scaleX, scaleY)
    layer = AllBinary.newGDCustomGameLayer(index, AllBinary.getInstance(this.primitiveDrawingAnimationFactory, Int32(0)),
        this.gameLayerList, this.gameLayerDestroyedList, this.behaviorList, staticGet_REMOTE_INFO(RemoteInfo), this.groupInterface,
        name, this.animationInterfaceFactoryInterfaceArray, this.proceduralAnimationInterfaceFactoryInterfaceArray,
        bounds, this.rectangleArrayOfArrays, obj, AllBinary.create(this.animationBehaviorFactory), this.resetAnimationBehavior)
    if AllBinary.hasCollisionMask(layer)
        AllBinary.setCollidableInferface(layer, AllBinary.newGDCustomMaskCollidableBehavior(actions, true))
    else
        AllBinary.setCollidableInferface(layer, AllBinary.newGDCustomCollidableBehavior(actions, true))
    end
    layer
end
    </xsl:template>
</xsl:stylesheet>