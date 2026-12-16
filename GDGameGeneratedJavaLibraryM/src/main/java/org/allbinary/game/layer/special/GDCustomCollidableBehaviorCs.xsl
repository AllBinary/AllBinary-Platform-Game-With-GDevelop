<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:output method="text" />
    <xsl:param name="mask" select="false()" />

    <xsl:template match="/game">
        <xsl:if test="layouts/objects[type = 'TileMap::TileMap']">
            <xsl:message terminate="yes">Direct 2D C# tile-map collisions are not implemented.</xsl:message>
        </xsl:if>
        <xsl:variable name="class">GDCustom<xsl:if test="$mask">Mask</xsl:if>CollidableBehavior</xsl:variable>
<xsl:text>// Generated Code Do Not Modify
using System;
using org.allbinary.game.collision;
using org.allbinary.game.identification;
using org.allbinary.logic.@string;
using org.allbinary.logic.communication.log;
</xsl:text>
        <xsl:if test="$mask">
<xsl:text>using org.allbinary.graphics;
using org.allbinary.graphics.color;
using org.allbinary.math;
using Graphics = javax.microedition.lcdui.Graphics;
</xsl:text>
        </xsl:if>
<xsl:text>
namespace org.allbinary.game.layer.special;

public class </xsl:text><xsl:value-of select="$class" /> : CollidableBaseBehavior
{
    private readonly StringUtil stringUtil = StringUtil.getInstance();
    public readonly GDConditionWithGroupActions conditionWIthGroupActions;

    public <xsl:value-of select="$class" />(GDConditionWithGroupActions collidableBehavior, bool collidable) : base(collidable)
    {
        this.conditionWIthGroupActions = collidableBehavior;
    }

        <xsl:choose>
            <xsl:when test="$mask"><xsl:call-template name="mask-collision" /></xsl:when>
            <xsl:otherwise>
<xsl:text>    public override bool isCollision(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collisionLayer)
    {
        return base.isCollision(ownerLayer, collisionLayer);
    }

</xsl:text>
            </xsl:otherwise>
        </xsl:choose>
<xsl:text>    public virtual bool isCollision2(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collisionLayer)
    {
</xsl:text>
        <xsl:if test="$mask">
<xsl:text>        if (ownerLayer == collisionLayer) return false;
</xsl:text>
        </xsl:if>
<xsl:text>        var other = (GDCustomCollidableBehavior) collisionLayer.getCollidableInferface();
        return other.conditionWIthGroupActions.groupWithActionsList.size() &gt; 0
            &amp;&amp; ownerLayer.getGroupInterface()[0] != collisionLayer.getGroupInterface()[0]
            &amp;&amp; this.isCollision(ownerLayer, collisionLayer);
    }

    public override void collide(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collisionLayer)
    {
        if (((CollidableDestroyableDamageableLayer) collisionLayer).isDestroyed()) return;
        if (((CollidableDestroyableDamageableLayer) ownerLayer).isDestroyed()) return;
        var groups = this.conditionWIthGroupActions.groupWithActionsList;
        if (groups.size() == 0) return;
        foreach (Group group in collisionLayer.getGroupInterface())
        {
            // GDevelop events dispatch through the condition node. The Java layer rejects
            // this legacy path before invoking a group callback.
            if (groups.indexOf(group) &gt;= 0) throw new SystemException();
        }
    }

    public override bool isCollisionInterface(CollidableCompositeLayer ownerLayer,
        CollidableInterfaceCompositeInterface collidableInterfaceCompositeInterface)
    {
        ForcedLogUtil.log("No Longer Used", this);
        return false;
    }

    public override void collideInterface(CollidableCompositeLayer ownerLayer,
        CollidableInterfaceCompositeInterface collidableInterfaceCompositeInterface)
    {
        ForcedLogUtil.log("No Longer Used", this);
    }

    public virtual string toString(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collisionLayer,
        StringMaker stringBuilder)
    {
        foreach (Group group in ownerLayer.getGroupInterface()) stringBuilder.append(this.stringUtil.toString(group));
        stringBuilder.append(" != ");
        foreach (Group group in collisionLayer.getGroupInterface()) stringBuilder.append(this.stringUtil.toString(group));
        return stringBuilder.ToString();
    }
}
</xsl:text>
    </xsl:template>

    <xsl:template name="mask-collision">
<xsl:text>    private readonly RectangleCollisionUtil rectangleCollisionUtil = RectangleCollisionUtil.getInstance();
    private readonly BasicColor COLLISION_MASK_COLOR = BasicColorFactory.getInstance().YELLOW;
    public readonly BasicColorSetUtil basicColorUtil = BasicColorSetUtil.getInstance();

    public override void update()
    {
        throw new SystemException(this.commonStrings.NOT_IMPLEMENTED);
    }

    private static Rectangle maskFor(GDCustomGameLayer layer)
    {
        int frame = layer.getIndexedAnimationInterface().getFrame();
        return layer.rectangleArrayOfArrays[layer.gdObject.animation][frame];
    }

    public override bool isCollision(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collisionLayer)
    {
        if (ownerLayer == collisionLayer) return false;
        var ownerMask = maskFor((GDCustomGameLayer) ownerLayer);
        var ownerPoint = ownerMask.getPoint();
        var ownerPosition = ownerLayer.getViewPosition();
        int left = ownerPosition.getX() + ownerPoint.getX();
        int top = ownerPosition.getY() + ownerPoint.getY();

        var other = (GDCustomGameLayer) collisionLayer;
        var position = other.getViewPosition();
        int x = position.getX();
        int y = position.getY();
        int width;
        int height;
        if (other.hasCollisionMask())
        {
            var otherMask = maskFor(other);
            var point = otherMask.getPoint();
            x += point.getX();
            y += point.getY();
            width = otherMask.getWidth();
            height = otherMask.getHeight();
        }
        else
        {
            width = other.getWidth();
            height = other.getHeight();
        }
        return this.rectangleCollisionUtil.isCollision(left, top, left + ownerMask.getWidth(),
            top + ownerMask.getHeight(), x, y, x + width, y + height);
    }

    public override void paint(CollidableCompositeLayer ownerLayer, Graphics graphics)
    {
        try
        {
            var mask = maskFor((GDCustomGameLayer) ownerLayer);
            var point = mask.getPoint();
            var position = ownerLayer.getViewPosition();
            this.basicColorUtil.setBasicColorP(graphics, COLLISION_MASK_COLOR);
            graphics.drawRect(position.getX() + point.getX(), position.getY() + point.getY(),
                mask.getWidth(), mask.getHeight());
        }
        catch (Exception e)
        {
            this.logUtil.put(this.commonStrings.EXCEPTION + ownerLayer.getName(), this, this.commonStrings.CONSTRUCTOR, e);
        }
    }

</xsl:text>
    </xsl:template>
</xsl:stylesheet>
