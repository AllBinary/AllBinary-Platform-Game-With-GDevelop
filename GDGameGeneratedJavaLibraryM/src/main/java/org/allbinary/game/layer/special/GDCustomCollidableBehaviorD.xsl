<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:output method="text" />
    <xsl:param name="mask" select="false()" />
    <xsl:template match="/game">
        <xsl:if test="layouts/objects[type='TileMap::TileMap']">
            <xsl:message terminate="yes">D tile-map collisions are not supported yet.</xsl:message>
        </xsl:if>
        <xsl:variable name="name">GDCustom<xsl:if test="$mask">Mask</xsl:if>CollidableBehavior</xsl:variable>
<xsl:text>// Generated Code Do Not Modify
module org_allbinary_game_layer_special_</xsl:text><xsl:value-of select="$name" /><xsl:text>;

import jall;
static import org_allbinary_game_collision_CollidableBaseBehavior;
static import org_allbinary_game_identification_Group;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_graphics_Rectangle;

class </xsl:text><xsl:value-of select="$name" /> : CollidableBaseBehavior
{
    alias Group = org_allbinary_game_identification_Group.Group;
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias toString = org_allbinary_game_collision_CollidableBaseBehavior.CollidableBaseBehavior.toString;
    GDConditionWithGroupActions conditionWIthGroupActions;

    this(GDConditionWithGroupActions actions, bool enabled)
    {
        super(enabled);
        this.conditionWIthGroupActions = actions;
    }

        <xsl:choose>
            <xsl:when test="$mask">
    Rectangle maskFor(GDCustomGameLayer layer)
    {
        int frame = layer.getIndexedAnimationInterface().getFrame();
        return layer.rectangleArrayOfArrays[layer.gdObject.animation][frame];
    }

    override bool isCollision(CollidableCompositeLayer owner, CollidableCompositeLayer other)
    {
        if (owner is other) return false;
        GDCustomGameLayer target = jcast!(GDCustomGameLayer)(other);
        Rectangle bounds = maskFor(jcast!(GDCustomGameLayer)(owner));
        int left = owner.getViewPosition().getX() + bounds.getPoint().getX();
        int top = owner.getViewPosition().getY() + bounds.getPoint().getY();
        int x = target.getViewPosition().getX();
        int y = target.getViewPosition().getY();
        int w = target.getWidth();
        int h = target.getHeight();
        if (target.hasCollisionMask())
        {
            Rectangle otherBounds = maskFor(target);
            x += otherBounds.getPoint().getX();
            y += otherBounds.getPoint().getY();
            w = otherBounds.getWidth();
            h = otherBounds.getHeight();
        }
        return RectangleCollisionUtil.getInstance().isCollision(left, top, left + bounds.getWidth(), top + bounds.getHeight(),
            x, y, x + w, y + h);
    }

    override void paint(CollidableCompositeLayer owner, Graphics graphics)
    {
        Rectangle bounds = maskFor(jcast!(GDCustomGameLayer)(owner));
        BasicColorSetUtil.getInstance().setBasicColorP(graphics, BasicColorFactory.getInstance().YELLOW);
        graphics.drawRect(owner.getViewPosition().getX() + bounds.getPoint().getX(),
            owner.getViewPosition().getY() + bounds.getPoint().getY(), bounds.getWidth(), bounds.getHeight());
    }
    override void update() { throw jthrowable(new JRuntimeException("Mask update not implemented")); }
            </xsl:when>
            <xsl:otherwise>
    override bool isCollision(CollidableCompositeLayer owner, CollidableCompositeLayer other)
    {
        return super.isCollision(owner, other);
    }
            </xsl:otherwise>
        </xsl:choose>

    bool isCollision2(CollidableCompositeLayer owner, CollidableCompositeLayer other)
    {
        GDCustomCollidableBehavior peer = jcast!(GDCustomCollidableBehavior)(other.getCollidableInferface());
        return peer.conditionWIthGroupActions.groupWithActionsList.size() &gt; 0
            &amp;&amp; owner.getGroupInterface()[0] !is other.getGroupInterface()[0] &amp;&amp; isCollision(owner, other);
    }

    override void collide(CollidableCompositeLayer owner, CollidableCompositeLayer other)
    {
        if (jcast!(CollidableDestroyableDamageableLayer)(owner).isDestroyed()) return;
        if (jcast!(CollidableDestroyableDamageableLayer)(other).isDestroyed()) return;
        BasicArrayList actions = this.conditionWIthGroupActions.groupWithActionsList;
        if (actions.size() == 0) return;
        Group[] groups = other.getGroupInterface();
        for (uint i = 0; i &lt; groups.length; i++)
            if (actions.indexOf(groups[i]) &gt;= 0)
                throw jthrowable(new JRuntimeException("Use GDevelop collision event dispatch"));
    }

    override bool isCollisionInterface(CollidableCompositeLayer owner, CollidableInterfaceCompositeInterface other)
    {
        ForcedLogUtil.log("No Longer Used", this);
        return false;
    }

    override void collideInterface(CollidableCompositeLayer owner, CollidableInterfaceCompositeInterface other)
    {
        ForcedLogUtil.log("No Longer Used", this);
    }

    string toString(CollidableCompositeLayer owner, CollidableCompositeLayer other, StringMaker builder)
    {
        for (uint i = 0; i &lt; owner.getGroupInterface().length; ++i)
            builder.append(StringUtil.getInstance().toString(owner.getGroupInterface()[i]));
        builder.append(" != ");
        for (uint i = 0; i &lt; other.getGroupInterface().length; ++i)
            builder.append(StringUtil.getInstance().toString(other.getGroupInterface()[i]));
        return builder.toString();
    }
}
    </xsl:template>
</xsl:stylesheet>