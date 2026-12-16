<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:output method="text" />
    <xsl:template match="/game">
        <xsl:if test="layouts/objects[type = 'TileMap::TileMap' or type = 'TiledSpriteObject::TiledSprite'] or layouts/objects/behaviors[type = 'PlatformBehavior::PlatformerObjectBehavior'] or .//behaviorsSharedData[type = 'PathfindingBehavior::PathfindingBehavior']">
            <xsl:message terminate="yes">Direct 2D C# layers do not yet support tile maps, platform physics or pathfinding.</xsl:message>
        </xsl:if>
<xsl:text>// Generated Code Do Not Modify
using org.allbinary.animation;
using org.allbinary.animation.text;
using org.allbinary.game.canvas;
using org.allbinary.game.identification;
using org.allbinary.game.layer.form;
using org.allbinary.game.layout;
using org.allbinary.game.multiplayer.layer;
using org.allbinary.game.physics.velocity;
using org.allbinary.graphics;
using org.allbinary.media.graphics.geography.map;
using org.allbinary.util;
using org.allbinary.view;

namespace org.allbinary.game.layer;

public class GDCustomGameLayer : GDGameLayer, org.allbinary.game.behavior.topview.TopViewCharacterInterface
{
    private readonly float scale;

    public GDCustomGameLayer(int layoutIndex, Animation primitiveDrawing, BasicArrayList gameLayerList,
        BasicArrayList gameLayerDestroyedList, BasicArrayList behaviorList, RemoteInfo remoteInfo,
        Group[] groupInterface, string gdName, AnimationInterfaceFactoryInterface[] animationInterfaceFactoryInterfaceArray,
        BasicAnimationInterfaceFactoryInterface[] proceduralAnimationInterfaceFactoryInterfaceArray,
        Rectangle layerInfo, Rectangle[][] rectangleArrayOfArrays, GDObject gdObject,
        GDAnimationBehaviorBase animationBehavior, bool resetAnimationBehavior)
        : base(primitiveDrawing, gameLayerList, gameLayerDestroyedList, behaviorList,
            new VelocityProperties(9600, 9600), remoteInfo, groupInterface, gdName,
            animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray,
            layerInfo, rectangleArrayOfArrays, ViewPosition.getInstanceD(), gdObject, animationBehavior, resetAnimationBehavior)
    {
</xsl:text>
        <xsl:for-each select="layouts">
            <xsl:variable name="index" select="position() - 1" />
<xsl:text>        if (layoutIndex == </xsl:text><xsl:value-of select="$index" />)
        {
            this.handleLayout<xsl:value-of select="$index" />();
            this.scale = GDConfig.getInstance().getScaleThreed(GD<xsl:value-of select="$index" />LayoutUtil.getInstance().scale);
        }
</xsl:for-each>
<xsl:text>    }

    public override void onMeasure()
    {
        var text = (TextInterface) this.initIndexedAnimationInterfaceArrayP[0];
        this.gdObject.width = (int) (text.getWidth() / this.scale);
        this.gdObject.height = text.getFontHeight();
        this.setWidth(this.gdObject.width);
        this.setHeight(this.gdObject.height);
    }

    // The plain top-view layer has no player movement or terrain handlers.
    public virtual void upp() {}
    public virtual void leftp() {}
    public virtual void rightp() {}
    public virtual void reset() {}

    public virtual void terrainMove(BasicGeographicMap[] maps, GeographicMapCellType[] cells, int dx, int dy) {}
    public virtual void terrainEvent(int dx, int dy, BasicGeographicMap[] maps, GeographicMapCellType[] cells,
        GeographicMapCellPosition position) {}

    public override void setValue(int value)
    {
        ((GDSliderAnimationBehavior) this.getDimensionalBehavior().getAnimationBehavior()).setValue(value);
    }

    public override int Value()
    {
        return ((GDSliderAnimationBehavior) this.getDimensionalBehavior().getAnimationBehavior()).Value();
    }

</xsl:text>
        <xsl:for-each select="layouts">
<xsl:text>    public virtual void handleLayout</xsl:text><xsl:value-of select="position() - 1" />() {}
</xsl:for-each>
<xsl:text>}
</xsl:text>
    </xsl:template>
</xsl:stylesheet>
