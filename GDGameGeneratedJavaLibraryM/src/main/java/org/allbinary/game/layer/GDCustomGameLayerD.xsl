<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:output method="text" />
    <xsl:template match="/game">
        <xsl:if test="layouts/objects[type = 'TileMap::TileMap' or type = 'TiledSpriteObject::TiledSprite'] or layouts/objects/behaviors[type = 'PlatformBehavior::PlatformerObjectBehavior'] or .//behaviorsSharedData[type = 'PathfindingBehavior::PathfindingBehavior']">
            <xsl:message terminate="yes">Direct 2D D layers do not support tile maps, platform physics or pathfinding yet.</xsl:message>
        </xsl:if>
<xsl:text>// Generated Code Do Not Modify
module org_allbinary_game_layer_GDCustomGameLayer;

import jall;
static import org_allbinary_game_behavior_topview_TopViewCharacterInterface;
static import org_allbinary_game_identification_Group;
static import org_allbinary_animation_Animation;
static import org_allbinary_graphics_Rectangle;

class GDCustomGameLayer : GDGameLayer, org_allbinary_game_behavior_topview_TopViewCharacterInterface.TopViewCharacterInterface
{
    alias Group = org_allbinary_game_identification_Group.Group;
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    float layoutScale;

    this(int index, Animation drawing, BasicArrayList layers,
        BasicArrayList destroyed, BasicArrayList behaviors, RemoteInfo remote, Group[] groups, string name,
        AnimationInterfaceFactoryInterface[] animations, BasicAnimationInterfaceFactoryInterface[] procedural,
        Rectangle info, Rectangle[][] masks, GDObject obj, GDAnimationBehaviorBase behavior, bool resetAnimation)
    {
        super(drawing, layers, destroyed, behaviors, new VelocityProperties(9600, 9600),
            remote, groups, name, animations, procedural, info, masks, ViewPosition.getInstanceD(), obj, behavior, resetAnimation);
</xsl:text>
        <xsl:for-each select="layouts">
            <xsl:variable name="i" select="position()-1" />
        if (index == <xsl:value-of select="$i" />)
        {
            this.handleLayout<xsl:value-of select="$i" />();
            this.layoutScale = GDConfig.getInstance().getScaleThreed(GD<xsl:value-of select="$i" />LayoutUtil.getInstance().scale);
        }
        </xsl:for-each>
    }

    override void onMeasure()
    {
        TextInterface text = jcast!(TextInterface)(this.initIndexedAnimationInterfaceArrayP[0]);
        this.gdObject.width = jdoubleToInt(text.getWidth() / this.layoutScale);
        this.gdObject.height = text.getFontHeight();
        this.setWidth(this.gdObject.width);
        this.setHeight(this.gdObject.height);
    }

    override void setValue(int value)
    {
        jcast!(GDSliderAnimationBehavior)(this.getDimensionalBehavior().getAnimationBehavior()).setValue(value);
    }
    override int Value()
    {
        return jcast!(GDSliderAnimationBehavior)(this.getDimensionalBehavior().getAnimationBehavior()).Value();
    }

    // Top-view scenes without a terrain map do not bind movement hooks.
    // Expose the inherited movement implementation to D's top-view interface.
    override void move() { super.move(); }
    void reset() {}
    void upp() {}
    void leftp() {}
    void rightp() {}
    void terrainMove(BasicGeographicMap[] maps, GeographicMapCellType[] cells, int dx, int dy) {}
    void terrainEvent(int dx, int dy, BasicGeographicMap[] maps, GeographicMapCellType[] cells, GeographicMapCellPosition position) {}
        <xsl:for-each select="layouts">
    void handleLayout<xsl:value-of select="position()-1" />() {}
        </xsl:for-each>
}
    </xsl:template>
</xsl:stylesheet>