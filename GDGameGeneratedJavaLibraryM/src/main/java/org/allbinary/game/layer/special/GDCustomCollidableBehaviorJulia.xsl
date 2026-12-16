<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:output method="text" />
    <xsl:param name="mask" select="false()" />
    <xsl:template match="/game">
        <xsl:if test="layouts/objects[type='TileMap::TileMap']">
            <xsl:message terminate="yes">Julia tile-map collisions are not supported yet.</xsl:message>
        </xsl:if>
        <xsl:variable name="name">GDCustom<xsl:if test="$mask">Mask</xsl:if>CollidableBehavior</xsl:variable>
        <xsl:variable name="pair">(this::<xsl:value-of select="$name" />, owner::jOverloadType(:CollidableCompositeLayer), other::jOverloadType(:CollidableCompositeLayer))</xsl:variable>
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.layer.special
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.game.collision.CollidableBaseBehavior
# java-import org.allbinary.game.collision.CollidableInterfaceCompositeInterface
# java-import org.allbinary.game.layer.CollidableCompositeLayer
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.graphics.color.BasicColorSetUtil
# java-import org.allbinary.math.RectangleCollisionUtil
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.logic.communication.log.ForcedLogUtil
# extends CollidableBaseBehavior: collision adapter
mutable struct </xsl:text><xsl:value-of select="$name" /> &lt;: JObject
    conditionWIthGroupActions::Any
    <xsl:value-of select="$name" />() = new(nothing)
end

function new<xsl:value-of select="$name" />(actions::jOverloadType(:GDConditionWithGroupActions), enabled)
    initializeJavaClass(<xsl:value-of select="$name" />)
    this = <xsl:value-of select="$name" />()
    init<xsl:value-of select="$name" />(this, actions, enabled)
    this
end

function init<xsl:value-of select="$name" />(this::<xsl:value-of select="$name" />, actions::jOverloadType(:GDConditionWithGroupActions), enabled)
    jInitBase(:CollidableBaseBehavior, this, enabled)
    this.conditionWIthGroupActions = actions
    nothing
end
        <xsl:choose>
            <xsl:when test="$mask">
function gdMaskFor(layer)
    frame = AllBinary.getFrame(AllBinary.getIndexedAnimationInterface(layer))
    layer.rectangleArrayOfArrays[layer.gdObject.animation + 1][frame + 1]
end

function isCollision<xsl:value-of select="$pair" />
    owner === other &amp;&amp; return false
    bounds = gdMaskFor(owner)
    left = AllBinary.getX(AllBinary.getViewPosition(owner)) + AllBinary.getX(AllBinary.getPoint(bounds))
    top = AllBinary.getY(AllBinary.getViewPosition(owner)) + AllBinary.getY(AllBinary.getPoint(bounds))
    x = AllBinary.getX(AllBinary.getViewPosition(other))
    y = AllBinary.getY(AllBinary.getViewPosition(other))
    if AllBinary.hasCollisionMask(other)
        otherBounds = gdMaskFor(other)
        x += AllBinary.getX(AllBinary.getPoint(otherBounds))
        y += AllBinary.getY(AllBinary.getPoint(otherBounds))
        width = AllBinary.getWidth(otherBounds)
        height = AllBinary.getHeight(otherBounds)
    else
        width = AllBinary.getWidth(other)
        height = AllBinary.getHeight(other)
    end
    AllBinary.isCollision(AllBinary.getInstance(RectangleCollisionUtil), left, top,
        left + AllBinary.getWidth(bounds), top + AllBinary.getHeight(bounds), x, y, x + width, y + height)
end

function paint(this::<xsl:value-of select="$name" />, owner::jOverloadType(:CollidableCompositeLayer), graphics::jOverloadType(:Graphics))
    bounds = gdMaskFor(owner)
    AllBinary.setBasicColorP(AllBinary.getInstance(BasicColorSetUtil), graphics, AllBinary.getInstance(BasicColorFactory).YELLOW)
    AllBinary.drawRect(graphics, AllBinary.getX(AllBinary.getViewPosition(owner)) + AllBinary.getX(AllBinary.getPoint(bounds)),
        AllBinary.getY(AllBinary.getViewPosition(owner)) + AllBinary.getY(AllBinary.getPoint(bounds)), AllBinary.getWidth(bounds), AllBinary.getHeight(bounds))
    nothing
end

function update(this::<xsl:value-of select="$name" />)
    throw(jNewException("RuntimeException", "Mask update not implemented"))
end
            </xsl:when>
            <xsl:otherwise>
function isCollision<xsl:value-of select="$pair" />
    jSuperInvoke(AllBinary.isCollision, CollidableBaseBehavior, this, owner, other)
end
            </xsl:otherwise>
        </xsl:choose>

function isCollision2<xsl:value-of select="$pair" />
    peer = AllBinary.getCollidableInferface(other)
    AllBinary.size(peer.conditionWIthGroupActions.groupWithActionsList) &gt; 0 &amp;&amp;
        AllBinary.getGroupInterface(owner)[1] !== AllBinary.getGroupInterface(other)[1] &amp;&amp; AllBinary.isCollision(this, owner, other)
end

function collide<xsl:value-of select="$pair" />
    if AllBinary.isDestroyed(owner) || AllBinary.isDestroyed(other)
        return nothing
    end
    actions = this.conditionWIthGroupActions.groupWithActionsList
    if AllBinary.size(actions) &gt; 0
        for group in AllBinary.getGroupInterface(other)
            if AllBinary.indexOf(actions, group) &gt;= 0
                throw(jNewException("RuntimeException", "Use GDevelop collision event dispatch"))
            end
        end
    end
    nothing
end

function isCollisionInterface(this::<xsl:value-of select="$name" />, owner::jOverloadType(:CollidableCompositeLayer), other::jOverloadType(:CollidableInterfaceCompositeInterface))
    AllBinary.log(ForcedLogUtil, "No Longer Used", this)
    false
end

function collideInterface(this::<xsl:value-of select="$name" />, owner::jOverloadType(:CollidableCompositeLayer), other::jOverloadType(:CollidableInterfaceCompositeInterface))
    AllBinary.log(ForcedLogUtil, "No Longer Used", this)
    nothing
end

function toString(this::<xsl:value-of select="$name" />, owner::jOverloadType(:CollidableCompositeLayer), other::jOverloadType(:CollidableCompositeLayer), builder::jOverloadType(:StringMaker))
    for group in AllBinary.getGroupInterface(owner)
        AllBinary.append(builder, AllBinary.toString(AllBinary.getInstance(StringUtil), group))
    end
    AllBinary.append(builder, " != ")
    for group in AllBinary.getGroupInterface(other)
        AllBinary.append(builder, AllBinary.toString(AllBinary.getInstance(StringUtil), group))
    end
    AllBinary.toString(builder)
end
    </xsl:template>
</xsl:stylesheet>