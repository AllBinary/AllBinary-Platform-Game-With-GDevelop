<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:output method="text" />
    <xsl:param name="mask" select="false()" />
    <xsl:template match="/game">
        <xsl:if test="layouts/objects[type='TileMap::TileMap']">
            <xsl:message terminate="yes">Scala tile-map collisions are not supported yet.</xsl:message>
        </xsl:if>
        <xsl:variable name="name">GDCustom<xsl:if test="$mask">Mask</xsl:if>CollidableBehavior</xsl:variable>
<xsl:text>// Generated Code Do Not Modify
package org.allbinary.game.layer.special

import _root_.org.allbinary.game.collision.{CollidableBaseBehavior, CollidableInterfaceCompositeInterface}
import _root_.org.allbinary.game.layer.{CollidableCompositeLayer, GDCustomGameLayer}
import _root_.org.allbinary.logic.communication.log.ForcedLogUtil
import _root_.org.allbinary.logic.string.{StringMaker, StringUtil}
</xsl:text>
        <xsl:if test="$mask">
import _root_.javax.microedition.lcdui.Graphics
import _root_.org.allbinary.graphics.Rectangle
import _root_.org.allbinary.graphics.color.{BasicColorFactory, BasicColorSetUtil}
import _root_.org.allbinary.math.RectangleCollisionUtil
        </xsl:if>

class <xsl:value-of select="$name" />(val conditionWIthGroupActions: GDConditionWithGroupActions, enabled: Boolean)
        extends CollidableBaseBehavior(enabled) {
        <xsl:choose>
            <xsl:when test="$mask">
    private def maskFor(layer: GDCustomGameLayer): Rectangle = {
        val frame = layer.getIndexedAnimationInterface().getFrame()
        layer.rectangleArrayOfArrays(layer.gdObject.animation)(frame)
    }

    override def isCollision(owner: CollidableCompositeLayer, other: CollidableCompositeLayer): Boolean = {
        if (owner eq other) return false
        val target = other.asInstanceOf[GDCustomGameLayer]
        val bounds = maskFor(owner.asInstanceOf[GDCustomGameLayer])
        val left = owner.getViewPosition().getX() + bounds.getPoint().getX()
        val top = owner.getViewPosition().getY() + bounds.getPoint().getY()
        var x = target.getViewPosition().getX()
        var y = target.getViewPosition().getY()
        var w = target.getWidth()
        var h = target.getHeight()
        if (target.hasCollisionMask()) {
            val otherBounds = maskFor(target)
            x += otherBounds.getPoint().getX()
            y += otherBounds.getPoint().getY()
            w = otherBounds.getWidth()
            h = otherBounds.getHeight()
        }
        RectangleCollisionUtil.getInstance().isCollision(left, top,
            left + bounds.getWidth(), top + bounds.getHeight(), x, y, x + w, y + h)
    }

    override def paint(owner: CollidableCompositeLayer, graphics: Graphics): Unit = {
        val bounds = maskFor(owner.asInstanceOf[GDCustomGameLayer])
        BasicColorSetUtil.getInstance().setBasicColorP(graphics, BasicColorFactory.getInstance().YELLOW)
        graphics.drawRect(owner.getViewPosition().getX() + bounds.getPoint().getX(),
            owner.getViewPosition().getY() + bounds.getPoint().getY(), bounds.getWidth(), bounds.getHeight())
    }
    override def update(): Unit = throw new UnsupportedOperationException("Mask update not implemented")
            </xsl:when>
            <xsl:otherwise>
    override def isCollision(owner: CollidableCompositeLayer, other: CollidableCompositeLayer): Boolean =
        super.isCollision(owner, other)
            </xsl:otherwise>
        </xsl:choose>

    def isCollision2(owner: CollidableCompositeLayer, other: CollidableCompositeLayer): Boolean = {
        val peer = other.getCollidableInferface().asInstanceOf[GDCustomCollidableBehavior]
        peer.conditionWIthGroupActions.groupWithActionsList.size() &gt; 0 &amp;&amp;
            (owner.getGroupInterface()(0) ne other.getGroupInterface()(0)) &amp;&amp; isCollision(owner, other)
    }

    override def collide(owner: CollidableCompositeLayer, other: CollidableCompositeLayer): Unit = {
        if (owner.asInstanceOf[CollidableDestroyableDamageableLayer].isDestroyed()) return
        if (other.asInstanceOf[CollidableDestroyableDamageableLayer].isDestroyed()) return
        val actions = conditionWIthGroupActions.groupWithActionsList
        if (actions.size() != 0) {
            for (group &lt;- other.getGroupInterface()) {
                if (actions.indexOf(group) &gt;= 0) throw new IllegalStateException("Use GDevelop collision event dispatch")
            }
        }
    }

    override def isCollisionInterface(owner: CollidableCompositeLayer, other: CollidableInterfaceCompositeInterface): Boolean = {
        ForcedLogUtil.log("No Longer Used", this)
        false
    }

    override def collideInterface(owner: CollidableCompositeLayer, other: CollidableInterfaceCompositeInterface): Unit =
        ForcedLogUtil.log("No Longer Used", this)

    def toString(owner: CollidableCompositeLayer, other: CollidableCompositeLayer, builder: StringMaker): String = {
        for (group &lt;- owner.getGroupInterface()) builder.append(StringUtil.getInstance().toString(group))
        builder.append(" != ")
        for (group &lt;- other.getGroupInterface()) builder.append(StringUtil.getInstance().toString(group))
        builder.toString()
    }
}
    </xsl:template>
</xsl:stylesheet>