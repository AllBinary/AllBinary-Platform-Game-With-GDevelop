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
        <xsl:variable name="globals"><xsl:choose><xsl:when test="$index = -1">GDGameGlobals</xsl:when><xsl:otherwise><xsl:value-of select="concat('GD', $index, 'SpecialAnimationGlobals')" /></xsl:otherwise></xsl:choose></xsl:variable>
        <xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import org.allbinary.animation.AnimationBehavior
# java-import org.allbinary.animation.special.SpecialAnimation
# java-import org.allbinary.animation.AnimationInterfaceFactoryInterface
# java-import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
# java-import org.allbinary.animation.NullAnimationFactory
# java-import org.allbinary.animation.text.CustomTextAnimationFactory
# java-import org.allbinary.animation.image.</xsl:text><xsl:value-of select="$factory" /><xsl:text>
# java-import org.allbinary.game.identification.Group
# java-import org.allbinary.game.layer.GDGameLayerFactory
# java-import org.allbinary.game.layer.GDCustomGameLayerFactory
# java-import org.allbinary.game.layer.GDRotationBehaviorFactory
# java-import org.allbinary.game.layer.GDAnimationBehaviorBaseFactory
# java-import org.allbinary.game.layer.NullGDGameLayerFactory
# java-import org.allbinary.game.layout.GDConfig
# java-import org.allbinary.game.layout.GDObject
# java-import org.allbinary.graphics.Rectangle
# java-import org.allbinary.graphics.PointFactory
# java-import org.allbinary.graphics.color.BasicColorUtil
# java-import org.allbinary.graphics.color.SmallBasicColorCacheFactory
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD

# extends SpecialAnimation: fields supplied by JuliaDesktopClasses
mutable struct </xsl:text><xsl:value-of select="$class" /><xsl:text> &lt;: JObject
    imageFactory_p</xsl:text><xsl:value-of select="$class" /><xsl:text>::Any
</xsl:text>
        <xsl:for-each select="objectsGroups">
        <xsl:text>    </xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerFactoryList::Any
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="objects">
        <xsl:text>    </xsl:text><xsl:value-of select="name" /><xsl:text>AnimationInterfaceFactoryInterfaceArray::Any
    </xsl:text><xsl:value-of select="name" /><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray::Any
    </xsl:text><xsl:value-of select="name" /><xsl:text>LayerInfo::Any
    </xsl:text><xsl:value-of select="name" /><xsl:text>RectangleArrayOfArrays::Any
    </xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerFactory::Any
</xsl:text>
        </xsl:for-each>
        <xsl:text>    </xsl:text><xsl:value-of select="$class" /><xsl:text>() = new()
end
</xsl:text>
        <xsl:call-template name="jl-singleton"><xsl:with-param name="class" select="$class" /></xsl:call-template>
        <xsl:text>function init</xsl:text><xsl:value-of select="$class" /><xsl:text>(this::</xsl:text><xsl:value-of select="$class" /><xsl:text>)
    jInitBase(:SpecialAnimation, this, AllBinary.getInstance(AnimationBehavior))
    globals = AllBinary.getInstance(</xsl:text><xsl:value-of select="$globals" /><xsl:text>)
    animationKeys = AllBinary.getInstance(</xsl:text><xsl:value-of select="$resources" /><xsl:text>)
    images = AllBinary.new</xsl:text><xsl:value-of select="$factory" /><xsl:text>()
    this.imageFactory_p</xsl:text><xsl:value-of select="$class" /><xsl:text> = images
</xsl:text>
        <xsl:for-each select="objectsGroups">
        <xsl:text>    this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerFactoryList = AllBinary.newBasicArrayListD()
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="objects">
        <xsl:text>    this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerFactory = staticGet_NULL_GD_GAME_LAYER_FACTORY(NullGDGameLayerFactory)
</xsl:text>
        </xsl:for-each>
        <xsl:choose>
            <xsl:when test="$index = -1">
        <xsl:text>    AllBinary.init(images, Int32(-1))
    scale = AllBinary.getGameScale(AllBinary.getInstance(GDConfig), Float32(</xsl:text><xsl:value-of select="translate(properties/scale/android,'f','')" /><xsl:text>), Float32(</xsl:text><xsl:value-of select="translate(properties/scale/html,'f','')" /><xsl:text>), Float32(</xsl:text><xsl:value-of select="translate(properties/scale/j2se,'f','')" /><xsl:text>))
</xsl:text>
            </xsl:when>
            <xsl:otherwise>
        <xsl:text>    scale = AllBinary.getScaleThreed(AllBinary.getInstance(GDConfig), AllBinary.getInstance(GD</xsl:text><xsl:value-of select="$index" /><xsl:text>LayoutUtil).scale)
    AllBinary.init(images, Int32(</xsl:text><xsl:value-of select="$index" /><xsl:text>))
</xsl:text>
            </xsl:otherwise>
        </xsl:choose>
        <xsl:for-each select="objects">
            <xsl:variable name="object" select="name" />
            <xsl:variable name="groups" select="../objectsGroups[objects/name = $object]" />
            <xsl:variable name="key" select="translate(name, $jl-lower, $jl-upper)" />
        <xsl:text>    animations = AllBinary.getBasicAnimationInterfaceFactoryInstance(images, animationKeys.</xsl:text><xsl:value-of select="$key" /><xsl:text>_ANIMATION_NAME)
    this.</xsl:text><xsl:value-of select="name" /><xsl:text>AnimationInterfaceFactoryInterfaceArray = AllBinary.getAnimationInterfaceFactoryInterfaceArray(animations)
    procedural = AllBinary.getBasicAnimationInterfaceFactoryInstance(images, animationKeys.</xsl:text><xsl:value-of select="$key" /><xsl:text>_PROCEDURAL_ANIMATION_NAME)
    this.</xsl:text><xsl:value-of select="name" /><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = AllBinary.getBasicAnimationInterfaceFactoryInterfaceArray(procedural)
    this.</xsl:text><xsl:value-of select="name" /><xsl:text>LayerInfo = AllBinary.getRectangle(images, animationKeys.</xsl:text><xsl:value-of select="$key" /><xsl:text>_RECTANGLE_NAME)
    this.</xsl:text><xsl:value-of select="name" /><xsl:text>RectangleArrayOfArrays = AllBinary.getRectangleArrayOfArrays(images, animationKeys.</xsl:text><xsl:value-of select="$key" /><xsl:text>_ANIMATION_NAME)
    groups = Any[
</xsl:text>
            <xsl:for-each select="$groups">
        <xsl:text>        globals.</xsl:text><xsl:value-of select="name" /><xsl:text>GroupInterface,
</xsl:text>
            </xsl:for-each>
        <xsl:text>        globals.</xsl:text><xsl:value-of select="name" /><xsl:text>GroupInterface
    ]
</xsl:text>
            <xsl:choose>
                <xsl:when test="type = 'TextObject::Text'">
        <xsl:text>    color = AllBinary.getARGB(AllBinary.getInstance(BasicColorUtil), Int32(255), Int32(</xsl:text><xsl:value-of select="color/r" /><xsl:text>), Int32(</xsl:text><xsl:value-of select="color/g" /><xsl:text>), Int32(</xsl:text><xsl:value-of select="color/b" /><xsl:text>))
    text = this.</xsl:text><xsl:value-of select="name" /><xsl:text>AnimationInterfaceFactoryInterfaceArray[1]
    text.basicColor = AllBinary.getAndOrCreate(AllBinary.getInstance(SmallBasicColorCacheFactory), color)
    AllBinary.setWidth(this.</xsl:text><xsl:value-of select="name" /><xsl:text>LayerInfo, jNarrow(Int32, jDivide(AllBinary.getWidth(text), scale)))
    AllBinary.setHeight(this.</xsl:text><xsl:value-of select="name" /><xsl:text>LayerInfo, jNarrow(Int32, AllBinary.getHeight(text)))
    this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerFactory = AllBinary.new</xsl:text><xsl:value-of select="$class" /><xsl:text>_TextFactory(scale,
</xsl:text>
                </xsl:when>
                <xsl:otherwise>
        <xsl:text>    this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerFactory = AllBinary.newGDCustomGameLayerFactory(AllBinary.getFactoryInstance(NullAnimationFactory),
</xsl:text>
                </xsl:otherwise>
            </xsl:choose>
        <xsl:text>        globals.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerList, globals.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerDestroyedList, groups, AllBinary.newBasicArrayListD(),
        this.</xsl:text><xsl:value-of select="name" /><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="name" /><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray,
        this.</xsl:text><xsl:value-of select="name" /><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="name" /><xsl:text>RectangleArrayOfArrays,
</xsl:text>
            <xsl:if test="type != 'TextObject::Text'">
        <xsl:text>        AllBinary.getInstance(GDRotationBehaviorFactory)
</xsl:text>
            </xsl:if>
        <xsl:text>    )
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="objectsGroups/objects">
        <xsl:text>    AllBinary.add(this.</xsl:text><xsl:value-of select="../name" /><xsl:text>GDGameLayerFactoryList, this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerFactory)
</xsl:text>
        </xsl:for-each>
        <xsl:text>    nothing
end

</xsl:text>
        <xsl:if test="objects[type = 'TextObject::Text']">
        <xsl:text># extends GDCustomGameLayerFactory: text measurement
mutable struct </xsl:text><xsl:value-of select="$class" /><xsl:text>_TextFactory &lt;: JObject
    textScale::Float32
    </xsl:text><xsl:value-of select="$class" /><xsl:text>_TextFactory() = new(0.0f0)
end
function new</xsl:text><xsl:value-of select="$class" /><xsl:text>_TextFactory(scale, layers, destroyed, groups, behaviors, animations, procedural, bounds, rectangles)
    initializeJavaClass(</xsl:text><xsl:value-of select="$class" /><xsl:text>_TextFactory)
    this = </xsl:text><xsl:value-of select="$class" /><xsl:text>_TextFactory()
    jInitBase(:GDCustomGameLayerFactory, this, AllBinary.getFactoryInstance(NullAnimationFactory), layers, destroyed,
              groups, behaviors, animations, procedural, bounds, rectangles, AllBinary.getInstance(GDAnimationBehaviorBaseFactory))
    this.textScale = scale
    this
end

function init(this::</xsl:text><xsl:value-of select="$class" /><xsl:text>_TextFactory, gdObject::jOverloadType(:GDObject), scaleX, scaleY)
    text = this.animationInterfaceFactoryInterfaceArray[1]
    gdObject.width = jNarrow(Int32, jDivide(AllBinary.getWidth(text), this.textScale))
    gdObject.height = jNarrow(Int32, AllBinary.getHeight(text))
    AllBinary.newRectangle(AllBinary.getInstance(PointFactory).ZERO_ZERO, AllBinary.getWidth(this.layerInfo), AllBinary.getHeight(this.layerInfo))
end
</xsl:text>
        </xsl:if>
    </xsl:template>
</xsl:stylesheet>
