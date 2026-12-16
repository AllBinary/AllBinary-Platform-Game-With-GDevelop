<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:output method="text" />
    <xsl:param name="mask" select="false()" />
    <xsl:template match="/game">
        <xsl:if test="layouts/objects[type='TileMap::TileMap']">
            <xsl:message terminate="yes">AngelScript tile-map collisions are not supported yet.</xsl:message>
        </xsl:if>
        <xsl:variable name="name">GDCustom<xsl:if test="$mask">Mask</xsl:if>CollidableBehavior</xsl:variable>
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.layer.special

class </xsl:text><xsl:value-of select="$name" /> : CollidableBaseBehavior
{
    GDConditionWithGroupActions@ conditionWIthGroupActions;

    <xsl:value-of select="$name" />@ jinit_<xsl:value-of select="$name" />(GDConditionWithGroupActions@ actions, bool enabled)
    {
        this.jinit_CollidableBaseBehavior(enabled);
        @this.conditionWIthGroupActions = actions;
        return this;
    }

        <xsl:choose>
            <xsl:when test="$mask">
    Rectangle@ maskFor(GDCustomGameLayer@ layer)
    {
        int frame = layer.getIndexedAnimationInterface().getFrame();
        return layer.rectangleArrayOfArrays[layer.gdObject.animation][frame];
    }

    bool isCollision(CollidableCompositeLayer@ owner, CollidableCompositeLayer@ other)
    {
        if (owner is other) return false;
        GDCustomGameLayer@ target = cast&lt;GDCustomGameLayer&gt;(other);
        Rectangle@ bounds = maskFor(cast&lt;GDCustomGameLayer&gt;(owner));
        int left = owner.getViewPosition().getX() + bounds.getPoint().getX();
        int top = owner.getViewPosition().getY() + bounds.getPoint().getY();
        int x = target.getViewPosition().getX();
        int y = target.getViewPosition().getY();
        int w = target.getWidth();
        int h = target.getHeight();
        if (target.hasCollisionMask())
        {
            Rectangle@ otherBounds = maskFor(target);
            x += otherBounds.getPoint().getX();
            y += otherBounds.getPoint().getY();
            w = otherBounds.getWidth();
            h = otherBounds.getHeight();
        }
        return RectangleCollisionUtil::getInstance().isCollision(left, top, left + bounds.getWidth(), top + bounds.getHeight(),
            x, y, x + w, y + h);
    }

    void paint(CollidableCompositeLayer@ owner, Graphics@ graphics)
    {
        Rectangle@ bounds = maskFor(cast&lt;GDCustomGameLayer&gt;(owner));
        BasicColorSetUtil::getInstance().setBasicColorP(graphics, BasicColorFactory::getInstance().YELLOW);
        graphics.drawRect(owner.getViewPosition().getX() + bounds.getPoint().getX(),
            owner.getViewPosition().getY() + bounds.getPoint().getY(), bounds.getWidth(), bounds.getHeight());
    }
    void update() { jthrow(RuntimeException().jinit_RuntimeException("Mask update not implemented")); }
            </xsl:when>
            <xsl:otherwise>
    bool isCollision(CollidableCompositeLayer@ owner, CollidableCompositeLayer@ other)
    {
        return CollidableBaseBehavior::isCollision(owner, other);
    }
            </xsl:otherwise>
        </xsl:choose>

    bool isCollision2(CollidableCompositeLayer@ owner, CollidableCompositeLayer@ other)
    {
        GDCustomCollidableBehavior@ peer = cast&lt;GDCustomCollidableBehavior&gt;(other.getCollidableInferface());
        return peer.conditionWIthGroupActions.groupWithActionsList.size() &gt; 0
            &amp;&amp; owner.getGroupInterface()[0] !is other.getGroupInterface()[0] &amp;&amp; isCollision(owner, other);
    }

    void collide(CollidableCompositeLayer@ owner, CollidableCompositeLayer@ other)
    {
        if (cast&lt;CollidableDestroyableDamageableLayer&gt;(owner).isDestroyed()) return;
        if (cast&lt;CollidableDestroyableDamageableLayer&gt;(other).isDestroyed()) return;
        BasicArrayList@ actions = this.conditionWIthGroupActions.groupWithActionsList;
        if (actions.size() == 0) return;
        Group@[]@ groups = other.getGroupInterface();
        for (uint i = 0; i &lt; groups.length(); i++)
            if (actions.indexOf(groups[i]) &gt;= 0)
                jthrow(RuntimeException().jinit_RuntimeException("Use GDevelop collision event dispatch"));
    }

    bool isCollisionInterface(CollidableCompositeLayer@ owner, CollidableInterfaceCompositeInterface@ other)
    {
        ForcedLogUtil::log("No Longer Used", this);
        return false;
    }

    void collideInterface(CollidableCompositeLayer@ owner, CollidableInterfaceCompositeInterface@ other)
    {
        ForcedLogUtil::log("No Longer Used", this);
    }

    string toString(CollidableCompositeLayer@ owner, CollidableCompositeLayer@ other, StringMaker@ builder)
    {
        for (uint i = 0; i &lt; owner.getGroupInterface().length(); ++i)
            builder.append(StringUtil::getInstance().toString(owner.getGroupInterface()[i]));
        builder.append(" != ");
        for (uint i = 0; i &lt; other.getGroupInterface().length(); ++i)
            builder.append(StringUtil::getInstance().toString(other.getGroupInterface()[i]));
        return builder.toString();
    }
}
    </xsl:template>
</xsl:stylesheet>