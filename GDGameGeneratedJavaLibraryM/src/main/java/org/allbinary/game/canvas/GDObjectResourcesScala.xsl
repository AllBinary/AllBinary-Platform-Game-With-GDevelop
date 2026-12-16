<?xml version="1.0" encoding="UTF-8"?>
<!--
AllBinary Open License Version 1
Copyright (c) 2011 AllBinary

By agreeing to this license you and any business entity you represent are
legally bound to the AllBinary Open License Version 1 legal agreement.

You may obtain the AllBinary Open License Version 1 legal agreement from
AllBinary or the root directory of AllBinary's AllBinary Platform repository.

Created By: Travis Berthelot
-->
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template name="gd-resources">
        <xsl:param name="index" select="-1" />
        <xsl:param name="class" select="'GDGlobalsGDResources'" />
        <xsl:param name="factory" select="'GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'" />
        <xsl:param name="resources" select="'GDGlobalSpecialAnimationResources'" />
        <xsl:text>// Generated Code Do Not Modify
package org.allbinary.game.canvas

import _root_.org.allbinary.animation.{AnimationBehavior,AnimationInterfaceFactoryInterface,AnimationInterfaceFactoryInterfaceComposite,BasicAnimationInterfaceFactoryInterface,BaseAnimationInterfaceFactoryInterfaceComposite,NullAnimationFactory}
import _root_.org.allbinary.animation.special.SpecialAnimation
import _root_.org.allbinary.animation.text.CustomTextAnimationFactory
import _root_.org.allbinary.animation.image.</xsl:text><xsl:value-of select="$factory" /><xsl:text>
import _root_.org.allbinary.game.identification.Group
import _root_.org.allbinary.game.layer.{GDGameLayerFactory,GDCustomGameLayerFactory,GDRotationBehaviorFactory,GDAnimationBehaviorBaseFactory,NullGDGameLayerFactory}
import _root_.org.allbinary.game.layout.{GDConfig,GDObject}
import _root_.org.allbinary.graphics.{Rectangle,PointFactory}
import _root_.org.allbinary.graphics.color.{BasicColorUtil,SmallBasicColorCacheFactory}
import _root_.org.allbinary.util.{BasicArrayList,BasicArrayListD}

class </xsl:text><xsl:value-of select="$class" /><xsl:text> private() extends SpecialAnimation(AnimationBehavior.getInstance()) {
</xsl:text>
        <xsl:choose>
            <xsl:when test="$index = -1">
        <xsl:text>    private val globals = GDGameGlobals.getInstance()
</xsl:text>
            </xsl:when>
            <xsl:otherwise>
        <xsl:text>    private val globals = GD</xsl:text><xsl:value-of select="$index" /><xsl:text>SpecialAnimationGlobals.getInstance()
</xsl:text>
            </xsl:otherwise>
        </xsl:choose>
        <xsl:text>    private val keys = </xsl:text><xsl:value-of select="$resources" /><xsl:text>.getInstance()
    private val imageFactory = new </xsl:text><xsl:value-of select="$factory" /><xsl:text>()
</xsl:text>
        <xsl:for-each select="objectsGroups">
        <xsl:text>    val </xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerFactoryList: BasicArrayList = new BasicArrayListD()
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="objects">
        <xsl:text>    var </xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerFactory: GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
</xsl:text>
        </xsl:for-each>
        <xsl:choose>
            <xsl:when test="$index = -1">
        <xsl:text>    imageFactory.init(-1)
    private val sceneScale = GDConfig.getInstance().getGameScale(</xsl:text><xsl:value-of select="properties/scale/android" /><xsl:text>, </xsl:text><xsl:value-of select="properties/scale/html" /><xsl:text>, </xsl:text><xsl:value-of select="properties/scale/j2se" /><xsl:text>)
</xsl:text>
            </xsl:when>
            <xsl:otherwise>
        <xsl:text>    private val sceneScale = GDConfig.getInstance().getScaleThreed(GD</xsl:text><xsl:value-of select="$index" /><xsl:text>LayoutUtil.getInstance().scale)
    imageFactory.init(</xsl:text><xsl:value-of select="$index" /><xsl:text>)
</xsl:text>
            </xsl:otherwise>
        </xsl:choose>
        <xsl:for-each select="objects">
            <xsl:variable name="object" select="name" />
            <xsl:variable name="groups" select="../objectsGroups[objects/name = $object]" />
            <xsl:variable name="key" select="translate(name, $scala-lower, $scala-upper)" />
        <xsl:text>    val </xsl:text><xsl:value-of select="name" /><xsl:text>AnimationInterfaceFactoryInterfaceArray: Array[AnimationInterfaceFactoryInterface] =
        imageFactory.getBasicAnimationInterfaceFactoryInstance(keys.</xsl:text><xsl:value-of select="$key" /><xsl:text>_ANIMATION_NAME)
            .asInstanceOf[AnimationInterfaceFactoryInterfaceComposite].getAnimationInterfaceFactoryInterfaceArray()
            .asInstanceOf[Array[AnimationInterfaceFactoryInterface]]
    val </xsl:text><xsl:value-of select="name" /><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray: Array[BasicAnimationInterfaceFactoryInterface] =
        imageFactory.getBasicAnimationInterfaceFactoryInstance(keys.</xsl:text><xsl:value-of select="$key" /><xsl:text>_PROCEDURAL_ANIMATION_NAME)
            .asInstanceOf[BaseAnimationInterfaceFactoryInterfaceComposite].getBasicAnimationInterfaceFactoryInterfaceArray()
            .asInstanceOf[Array[BasicAnimationInterfaceFactoryInterface]]
    val </xsl:text><xsl:value-of select="name" /><xsl:text>LayerInfo: Rectangle = imageFactory.getRectangle(keys.</xsl:text><xsl:value-of select="$key" /><xsl:text>_RECTANGLE_NAME)
    val </xsl:text><xsl:value-of select="name" /><xsl:text>RectangleArrayOfArrays: Array[Array[Rectangle]] = imageFactory.getRectangleArrayOfArrays(keys.</xsl:text><xsl:value-of select="$key" /><xsl:text>_ANIMATION_NAME)
</xsl:text>
            <xsl:if test="type = 'TextObject::Text'">
        <xsl:text>    private val </xsl:text><xsl:value-of select="name" /><xsl:text>TextFactory = </xsl:text><xsl:value-of select="name" /><xsl:text>AnimationInterfaceFactoryInterfaceArray(0).asInstanceOf[CustomTextAnimationFactory]
    </xsl:text><xsl:value-of select="name" /><xsl:text>TextFactory.basicColor = SmallBasicColorCacheFactory.getInstance().getAndOrCreate(
        BasicColorUtil.getInstance().getARGB(255, </xsl:text><xsl:value-of select="color/r" /><xsl:text>, </xsl:text><xsl:value-of select="color/g" /><xsl:text>, </xsl:text><xsl:value-of select="color/b" /><xsl:text>))
    </xsl:text><xsl:value-of select="name" /><xsl:text>LayerInfo.setWidth((</xsl:text><xsl:value-of select="name" /><xsl:text>TextFactory.getWidth() / sceneScale).toInt)
    </xsl:text><xsl:value-of select="name" /><xsl:text>LayerInfo.setHeight(</xsl:text><xsl:value-of select="name" /><xsl:text>TextFactory.getHeight().toInt)
</xsl:text>
            </xsl:if>
        <xsl:text>    </xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerFactory = new GDCustomGameLayerFactory(
        NullAnimationFactory.getFactoryInstance(), globals.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerList, globals.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerDestroyedList,
        Array[Group](
</xsl:text>
            <xsl:for-each select="$groups">
        <xsl:text>            globals.</xsl:text><xsl:value-of select="name" /><xsl:text>GroupInterface,
</xsl:text>
            </xsl:for-each>
        <xsl:text>            globals.</xsl:text><xsl:value-of select="name" /><xsl:text>GroupInterface
        ),
        new BasicArrayListD(), </xsl:text><xsl:value-of select="name" /><xsl:text>AnimationInterfaceFactoryInterfaceArray,
        </xsl:text><xsl:value-of select="name" /><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, </xsl:text><xsl:value-of select="name" /><xsl:text>LayerInfo, </xsl:text><xsl:value-of select="name" /><xsl:text>RectangleArrayOfArrays,
</xsl:text>
            <xsl:choose>
                <xsl:when test="type = 'TextObject::Text'">
        <xsl:text>        GDAnimationBehaviorBaseFactory.getInstance()
    ) {
        override def init(gdObject: GDObject, scaleX: Float, scaleY: Float): Rectangle = {
            val text = animationInterfaceFactoryInterfaceArray(0).asInstanceOf[CustomTextAnimationFactory]
            gdObject.width = (text.getWidth() / </xsl:text><xsl:value-of select="$class" /><xsl:text>.this.sceneScale).toInt
            gdObject.height = text.getHeight().toInt
            new Rectangle(PointFactory.getInstance().ZERO_ZERO, layerInfo.getWidth(), layerInfo.getHeight())
        }
    }
</xsl:text>
                </xsl:when>
                <xsl:otherwise>
        <xsl:text>        GDRotationBehaviorFactory.getInstance()
    )
</xsl:text>
                </xsl:otherwise>
            </xsl:choose>
        </xsl:for-each>
        <xsl:for-each select="objectsGroups/objects">
        <xsl:text>    </xsl:text><xsl:value-of select="../name" /><xsl:text>GDGameLayerFactoryList.add(</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerFactory)
</xsl:text>
        </xsl:for-each>
        <xsl:text>}
</xsl:text>
        <xsl:call-template name="scala-singleton"><xsl:with-param name="class" select="$class" /></xsl:call-template>
    </xsl:template>
</xsl:stylesheet>
