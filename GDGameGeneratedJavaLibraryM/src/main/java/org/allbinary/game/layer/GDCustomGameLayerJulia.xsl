<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:output method="text" />
    <xsl:template match="/game">
        <xsl:if test="layouts/objects[type = 'TileMap::TileMap' or type = 'TiledSpriteObject::TiledSprite'] or layouts/objects/behaviors[type = 'PlatformBehavior::PlatformerObjectBehavior'] or .//behaviorsSharedData[type = 'PathfindingBehavior::PathfindingBehavior']">
            <xsl:message terminate="yes">Direct 2D Julia layers do not support tile maps, platform physics or pathfinding yet.</xsl:message>
        </xsl:if>
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.layer
# java-import org.allbinary.animation.Animation
# java-import org.allbinary.game.layout.GDConfig
# java-import org.allbinary.game.layout.GDObject
# java-import org.allbinary.game.multiplayer.layer.RemoteInfo
# java-import org.allbinary.game.canvas.*
# java-import org.allbinary.graphics.Rectangle
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.view.ViewPosition
# java-interfaces GDCustomGameLayer JQualified_org_allbinary_game_behavior_topview_TopViewCharacterInterface
# extends GDGameLayer: top-view scene layer
mutable struct GDCustomGameLayer &lt;: JObject
    layoutScale::Float32
    GDCustomGameLayer() = new(0.0f0)
end

function newGDCustomGameLayer(index, drawing, layers, destroyed, behaviors, remote, groups, name,
        animations, procedural, info, masks, obj, behavior, resetAnimation)
    initializeJavaClass(GDCustomGameLayer)
    this = GDCustomGameLayer()
    initGDCustomGameLayer(this, index, drawing, layers, destroyed, behaviors, remote, groups, name,
        animations, procedural, info, masks, obj, behavior, resetAnimation)
    this
end

function initGDCustomGameLayer(this::GDCustomGameLayer, index, drawing, layers, destroyed, behaviors,
        remote, groups, name, animations, procedural, info, masks, obj, behavior, resetAnimation)
    jInitBase(:GDGameLayer, this, drawing, layers, destroyed, behaviors, AllBinary.newVelocityProperties(Int32(9600), Int32(9600)),
        remote, groups, name, animations, procedural, info, masks, AllBinary.getInstanceD(ViewPosition), obj, behavior, resetAnimation)
</xsl:text>
        <xsl:for-each select="layouts">
            <xsl:variable name="i" select="position()-1" />
    if index == <xsl:value-of select="$i" />
        AllBinary.handleLayout<xsl:value-of select="$i" />(this)
        this.layoutScale = AllBinary.getScaleThreed(AllBinary.getInstance(GDConfig), AllBinary.getInstance(GD<xsl:value-of select="$i" />LayoutUtil).scale)
    end
        </xsl:for-each>
    nothing
end

function onMeasure(this::GDCustomGameLayer)
    text = this.initIndexedAnimationInterfaceArrayP[1]
    this.gdObject.width = jNarrow(Int32, jDivide(AllBinary.getWidth(text), this.layoutScale))
    this.gdObject.height = AllBinary.getFontHeight(text)
    AllBinary.setWidth(this, this.gdObject.width)
    AllBinary.setHeight(this, this.gdObject.height)
    nothing
end
function setValue(this::GDCustomGameLayer, value)
    AllBinary.setValue(AllBinary.getAnimationBehavior(AllBinary.getDimensionalBehavior(this)), value)
end
function Value(this::GDCustomGameLayer)
    AllBinary.Value(AllBinary.getAnimationBehavior(AllBinary.getDimensionalBehavior(this)))
end

# Plain top-view layers have no movement or terrain callbacks.
upp(this::GDCustomGameLayer) = nothing
leftp(this::GDCustomGameLayer) = nothing
rightp(this::GDCustomGameLayer) = nothing
reset(this::GDCustomGameLayer) = nothing
terrainMove(this::GDCustomGameLayer, maps, cells, dx, dy) = nothing
terrainEvent(this::GDCustomGameLayer, dx, dy, maps, cells, position) = nothing
        <xsl:for-each select="layouts">
handleLayout<xsl:value-of select="position()-1" />(this::GDCustomGameLayer) = nothing
        </xsl:for-each>
    </xsl:template>
</xsl:stylesheet>