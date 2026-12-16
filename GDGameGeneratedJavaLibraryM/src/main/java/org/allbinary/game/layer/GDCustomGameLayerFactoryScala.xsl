<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:output method="text" />
    <xsl:template match="/game">
        <xsl:variable name="reset" select="properties/resetAnimationBehavior" />
        <xsl:if test="$reset and not($reset = 'true' or $reset = 'false')">
            <xsl:message terminate="yes">Invalid resetAnimationBehavior in Scala game properties.</xsl:message>
        </xsl:if>
<xsl:text>// Generated Code Do Not Modify
package org.allbinary.game.layer

import _root_.org.allbinary.animation.{AnimationInterfaceFactoryInterface, BasicAnimationInterfaceFactoryInterface}
import _root_.org.allbinary.game.identification.Group
import _root_.org.allbinary.game.layer.special.{GDCustomCollidableBehavior, GDCustomMaskCollidableBehavior, GDConditionWithGroupActions}
import _root_.org.allbinary.game.layout.GDObject
import _root_.org.allbinary.game.multiplayer.layer.RemoteInfo
import _root_.org.allbinary.graphics.{PointFactory, Rectangle}
import _root_.org.allbinary.util.BasicArrayList

class GDCustomGameLayerFactory(drawing: AnimationInterfaceFactoryInterface, layers: BasicArrayList,
        destroyed: BasicArrayList, groups: Array[Group], behaviors: BasicArrayList,
        animations: Array[AnimationInterfaceFactoryInterface], procedural: Array[BasicAnimationInterfaceFactoryInterface],
        info: Rectangle, masks: Array[Array[Rectangle]], factory: GDAnimationBehaviorBaseFactory)
    extends GDGameLayerFactory(layers, destroyed, groups, behaviors, animations, procedural, info, masks,
        factory, </xsl:text><xsl:value-of select="not($reset='false')" />) {
    private val defaultWidth = info.getWidth()
    private val defaultHeight = info.getHeight()

    def init(obj: GDObject, sx: Float, sy: Float): Rectangle = {
        obj.updateScale(sx, sy)
        new Rectangle(PointFactory.getInstance().ZERO_ZERO,
            (layerInfo.getWidth() * sx).toInt, (layerInfo.getHeight() * sy).toInt)
    }

    override def create(index: Int, name: String, obj: GDObject, sx: Float, sy: Float,
                        actions: GDConditionWithGroupActions): GDGameLayer = {
        val width = obj.Width(null)
        val height = obj.Height(null)
        val sized = width != 0 &amp;&amp; height != 0
        layerInfo.setWidth(if (sized) width else defaultWidth)
        layerInfo.setHeight(if (sized) height else defaultHeight)
        val bounds = init(obj, sx, sy)
        val layer = new GDCustomGameLayer(index, drawing.getInstance(0),
            gameLayerList, gameLayerDestroyedList, behaviorList, RemoteInfo.REMOTE_INFO, groupInterface,
            name, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray,
            bounds, rectangleArrayOfArrays, obj, animationBehaviorFactory.create(), resetAnimationBehavior)
        if (layer.hasCollisionMask()) {
            layer.setCollidableInferface(new GDCustomMaskCollidableBehavior(actions, true))
        } else {
            layer.setCollidableInferface(new GDCustomCollidableBehavior(actions, true))
        }
        layer
    }
}
    </xsl:template>
</xsl:stylesheet>