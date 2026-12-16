<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:output method="text" />
    <xsl:template match="/game">
        <xsl:if test="layouts/objects[type = 'TileMap::TileMap' or type = 'TiledSpriteObject::TiledSprite'] or layouts/objects/behaviors[type = 'PlatformBehavior::PlatformerObjectBehavior'] or .//behaviorsSharedData[type = 'PathfindingBehavior::PathfindingBehavior']">
            <xsl:message terminate="yes">Direct 2D AngelScript layers do not support tile maps, platform physics or pathfinding yet.</xsl:message>
        </xsl:if>
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.layer

class GDCustomGameLayer : GDGameLayer, TopViewCharacterInterface
{
    float layoutScale;

    GDCustomGameLayer@ jinit_GDCustomGameLayer(int index, Animation@ drawing, BasicArrayList@ layers,
        BasicArrayList@ destroyed, BasicArrayList@ behaviors, RemoteInfo@ remote, Group@[]@ groups, string name,
        AnimationInterfaceFactoryInterface@[]@ animations, BasicAnimationInterfaceFactoryInterface@[]@ procedural,
        Rectangle@ info, Rectangle@[]@[]@ masks, GDObject@ obj, GDAnimationBehaviorBase@ behavior, bool resetAnimation)
    {
        this.jinit_GDGameLayer(drawing, layers, destroyed, behaviors, VelocityProperties().jinit_VelocityProperties(9600, 9600),
            remote, groups, name, animations, procedural, info, masks, ViewPosition::getInstanceD(), obj, behavior, resetAnimation);
</xsl:text>
        <xsl:for-each select="layouts">
            <xsl:variable name="i" select="position()-1" />
        if (index == <xsl:value-of select="$i" />)
        {
            this.handleLayout<xsl:value-of select="$i" />();
            this.layoutScale = GDConfig::getInstance().getScaleThreed(GD<xsl:value-of select="$i" />LayoutUtil::getInstance().scale);
        }
        </xsl:for-each>
        return this;
    }

    void onMeasure()
    {
        TextInterface@ text = cast&lt;TextInterface&gt;(this.initIndexedAnimationInterfaceArrayP[0]);
        this.gdObject.width = int(text.getWidth() / this.layoutScale);
        this.gdObject.height = text.getFontHeight();
        this.setWidth(this.gdObject.width);
        this.setHeight(this.gdObject.height);
    }

    void setValue(int value)
    {
        cast&lt;GDSliderAnimationBehavior&gt;(this.getDimensionalBehavior().getAnimationBehavior()).setValue(value);
    }
    int Value()
    {
        return cast&lt;GDSliderAnimationBehavior&gt;(this.getDimensionalBehavior().getAnimationBehavior()).Value();
    }

    // Top-view scenes without a terrain map do not bind movement hooks.
    void reset() {}
    void upp() {}
    void leftp() {}
    void rightp() {}
    void terrainMove(BasicGeographicMap@[]@ maps, GeographicMapCellType@[]@ cells, int dx, int dy) {}
    void terrainEvent(int dx, int dy, BasicGeographicMap@[]@ maps, GeographicMapCellType@[]@ cells, GeographicMapCellPosition@ position) {}
        <xsl:for-each select="layouts">
    void handleLayout<xsl:value-of select="position()-1" />() {}
        </xsl:for-each>
}
    </xsl:template>
</xsl:stylesheet>