<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:output method="text" />
    <xsl:template match="/game">
        <xsl:if test="layouts/objects[type = 'TileMap::TileMap' or type = 'TiledSpriteObject::TiledSprite'] or layouts/objects/behaviors[type = 'PlatformBehavior::PlatformerObjectBehavior'] or .//behaviorsSharedData[type = 'PathfindingBehavior::PathfindingBehavior']">
            <xsl:message terminate="yes">Direct 2D Scala layers do not support tile maps, platform physics or pathfinding yet.</xsl:message>
        </xsl:if>
<xsl:text>// Generated Code Do Not Modify
package org.allbinary.game.layer

import _root_.org.allbinary.animation.{Animation, AnimationInterfaceFactoryInterface, BasicAnimationInterfaceFactoryInterface}
import _root_.org.allbinary.animation.text.TextInterface
import _root_.org.allbinary.game.behavior.topview.TopViewCharacterInterface
import _root_.org.allbinary.game.canvas.*
import _root_.org.allbinary.game.identification.Group
import _root_.org.allbinary.game.layer.form.GDSliderAnimationBehavior
import _root_.org.allbinary.game.layout.{GDObject, GDConfig}
import _root_.org.allbinary.game.multiplayer.layer.RemoteInfo
import _root_.org.allbinary.game.physics.velocity.VelocityProperties
import _root_.org.allbinary.graphics.Rectangle
import _root_.org.allbinary.media.graphics.geography.map.{BasicGeographicMap, GeographicMapCellPosition, GeographicMapCellType}
import _root_.org.allbinary.util.BasicArrayList
import _root_.org.allbinary.view.ViewPosition

class GDCustomGameLayer(index: Int, drawing: Animation, layers: BasicArrayList, destroyed: BasicArrayList,
        behaviors: BasicArrayList, remote: RemoteInfo, groups: Array[Group], name: String,
        animations: Array[AnimationInterfaceFactoryInterface], procedural: Array[BasicAnimationInterfaceFactoryInterface],
        info: Rectangle, masks: Array[Array[Rectangle]], obj: GDObject, behavior: GDAnimationBehaviorBase, resetAnimation: Boolean)
    extends GDGameLayer(drawing, layers, destroyed, behaviors, new VelocityProperties(9600, 9600),
        remote, groups, name, animations, procedural, info, masks, ViewPosition.getInstanceD(), obj, behavior, resetAnimation)
    with TopViewCharacterInterface {

    private val layoutScale = index match {
</xsl:text>
        <xsl:for-each select="layouts">
            <xsl:variable name="i" select="position()-1" />
        case <xsl:value-of select="$i" /> =&gt;
            handleLayout<xsl:value-of select="$i" />()
            GDConfig.getInstance().getScaleThreed(GD<xsl:value-of select="$i" />LayoutUtil.getInstance().scale)
        </xsl:for-each>
        case _ =&gt; throw new IllegalArgumentException("Unknown layout " + index)
    }

    override def onMeasure(): Unit = {
        val text = initIndexedAnimationInterfaceArrayP(0).asInstanceOf[TextInterface]
        gdObject.width = (text.getWidth() / layoutScale).toInt
        gdObject.height = text.getFontHeight()
        setWidth(gdObject.width)
        setHeight(gdObject.height)
    }

    private def slider = getDimensionalBehavior().getAnimationBehavior().asInstanceOf[GDSliderAnimationBehavior]
    override def setValue(value: Int): Unit = slider.setValue(value)
    override def Value(): Int = slider.Value()

    // The plain top-view layer has no movement or terrain hooks.
    override def reset(): Unit = ()
    override def upp(): Unit = ()
    override def leftp(): Unit = ()
    override def rightp(): Unit = ()
    override def terrainMove(maps: Array[BasicGeographicMap], cells: Array[GeographicMapCellType], dx: Int, dy: Int): Unit = ()
    override def terrainEvent(dx: Int, dy: Int, maps: Array[BasicGeographicMap], cells: Array[GeographicMapCellType],
        position: GeographicMapCellPosition): Unit = ()
        <xsl:for-each select="layouts">
    def handleLayout<xsl:value-of select="position()-1" />(): Unit = ()
        </xsl:for-each>
}
    </xsl:template>
</xsl:stylesheet>