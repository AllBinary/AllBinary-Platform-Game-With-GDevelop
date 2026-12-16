<?xml version="1.0" encoding="UTF-8"?>
<!-- AllBinary Open License Version 1. Copyright (c) 2011 AllBinary. -->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:output method="text" encoding="UTF-8"/>
    <xsl:variable name="lower" select="'abcdefghijklmnopqrstuvwxyz'"/>
    <xsl:variable name="upper" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZ'"/>

    <xsl:template name="lazyJ2seFactory">
        <xsl:param name="layout" select="'Global'"/>
        <xsl:param name="touch" select="false()"/>
        <xsl:variable name="global" select="$layout = 'Global'"/>
        <xsl:variable name="id"><xsl:if test="not($global)"><xsl:value-of select="$layout"/></xsl:if></xsl:variable>
        <xsl:variable name="selected" select="objects[(type = 'Sprite' and contains(name, 'btn_') = $touch) or (not($touch) and type = 'TextObject::Text')]"/>
<xsl:choose>
<xsl:when test="not($global or $touch)">
/* Generated Code Do Not Modify */
package org.allbinary.animation.image

import _root_.javax.microedition.lcdui.Image
import _root_.javax.microedition.lcdui.Font
import _root_.org.allbinary.animation.AnimationBehaviorFactory
import _root_.org.allbinary.animation.AnimationInterfaceFactoryInterface
import _root_.org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite
import _root_.org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite
import _root_.org.allbinary.animation.IndexedAnimationBehaviorFactory
import _root_.org.allbinary.animation.NullRotationAnimationFactory
import _root_.org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
import _root_.org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
import _root_.org.allbinary.animation.compound.SliderAnimationInterfaceFactory
import _root_.org.allbinary.animation.compound.SimultaneousCompoundIndexedAnimationInterfaceFactory
import _root_.org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory
import _root_.org.allbinary.animation.image.LazyImageRotationAnimationFactory
import _root_.org.allbinary.animation.image.AllBinaryJ2SEImageRotationAnimationFactory
import _root_.org.allbinary.animation.image.sprite.OneRowSpriteIndexedAnimationFactory
import _root_.org.allbinary.animation.text.CustomTextAnimationFactory
import _root_.org.allbinary.animation.text.CustomTextBoxIndexedAnimationFactory
import _root_.org.allbinary.game.canvas.GD<xsl:value-of select="$layout"/>LayoutUtil
import _root_.org.allbinary.game.canvas.GD<xsl:value-of select="$layout"/>SpecialAnimationResources
import _root_.org.allbinary.game.resource.ResourceLoadingLevelFactory
import _root_.org.allbinary.graphics.opengles.OpenGLFeatureFactory
import _root_.org.allbinary.game.configuration.feature.Features
import _root_.org.allbinary.game.configuration.feature.GraphicsFeatureFactory
import _root_.org.allbinary.game.layer.special.GDConditionWithGroupActions
import _root_.org.allbinary.graphics.PointFactory
import _root_.org.allbinary.graphics.Rectangle
import _root_.org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
import _root_.org.allbinary.image.ImageCache
import _root_.org.allbinary.image.ImageCacheFactory
import _root_.org.allbinary.string.CommonStrings
import _root_.org.allbinary.logic.math.PrimitiveIntUtil
import _root_.org.allbinary.logic.string.StringMaker
import _root_.org.allbinary.logic.communication.log.LogFactory
import _root_.org.allbinary.logic.communication.log.LogUtil
import _root_.org.allbinary.logic.string.StringUtil
import _root_.org.allbinary.media.ScaleProperties
import _root_.org.allbinary.logic.StdUtil
import _root_.org.allbinary.util.ABHashtable
import _root_.org.allbinary.AndroidUtil
import _root_.org.allbinary.J2MEUtil
import _root_.org.allbinary.game.layout.GDConfig

class GD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory() extends BaseResourceAnimationInterfaceFactoryInterfaceFactory("Game Image Animations", StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable()) {

    private val stringUtil : StringUtil = StringUtil.getInstance()

    private val pointFactory : PointFactory = PointFactory.getInstance()

    private val specialAnimationResources : GD<xsl:value-of select="$layout"/>SpecialAnimationResources = GD<xsl:value-of select="$layout"/>SpecialAnimationResources.getInstance()
    private val scale : Float = GD<xsl:value-of select="$layout"/>LayoutUtil.getInstance().scale

    private val halfScale : Float = (this.scale.toFloat) / 2
    private val scaleTouchButtons : Float = 1

    private val animationScale : Int = 1
    val NaN : Int = 0

    private val angleIncrement : Short = 1

    private val sequenceArray : Array[Int] = Array[Int](-1)

    override def init(level : Int) : Unit = {
        this.init(ImageCacheFactory.getInstance(), level)
    }

    def init(imageCache : ImageCache, level : Int) : Unit = {
        if (this.isInitialized()) {
            return
        }

<xsl:for-each select="$selected">        this.add<xsl:value-of select="name"/>Animations(imageCache)
</xsl:for-each>
        new GD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.getHashtable(), this.getRectangleHashtable(), this.getRectangleArrayOfArraysHashtable()).init(-1)
        super.init(level)
    }
    override def isLoadingLevel(level : Int) : Boolean = {
        if (level == ResourceLoadingLevelFactory.getInstance().LOAD_GAME.getLevel()) {
            return true
        } else {
            return super.isLoadingLevel(level)
        }
        throw new IllegalStateException()
    }

    override def isFeature() : Boolean = {
        var features : Features = Features.getInstance()
        if ((features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_GRAPHICS) &amp;&amp; features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_TO_ARRAY_GRAPHICS)) &amp;&amp; !features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL)) {
            return true
        } else {
            return false
        }
        throw new IllegalStateException()
    }

</xsl:when>
<xsl:when test="$global">
/* Generated Code Do Not Modify */
package org.allbinary.animation.image

import _root_.javax.microedition.lcdui.Image
import _root_.javax.microedition.lcdui.Font
import _root_.org.allbinary.animation.AnimationBehaviorFactory
import _root_.org.allbinary.animation.AnimationInterfaceFactoryInterface
import _root_.org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite
import _root_.org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite
import _root_.org.allbinary.animation.IndexedAnimationBehaviorFactory
import _root_.org.allbinary.animation.NullRotationAnimationFactory
import _root_.org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
import _root_.org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
import _root_.org.allbinary.animation.compound.SliderAnimationInterfaceFactory
import _root_.org.allbinary.animation.compound.SimultaneousCompoundIndexedAnimationInterfaceFactory
import _root_.org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory
import _root_.org.allbinary.animation.image.LazyImageRotationAnimationFactory
import _root_.org.allbinary.animation.image.AllBinaryJ2SEImageRotationAnimationFactory
import _root_.org.allbinary.animation.image.sprite.OneRowSpriteIndexedAnimationFactory
import _root_.org.allbinary.animation.text.CustomTextAnimationFactory
import _root_.org.allbinary.animation.text.CustomTextBoxIndexedAnimationFactory
import _root_.org.allbinary.game.canvas.GDGlobalSpecialAnimationResources
import _root_.org.allbinary.game.resource.ResourceLoadingLevelFactory
import _root_.org.allbinary.graphics.opengles.OpenGLFeatureFactory
import _root_.org.allbinary.game.configuration.feature.Features
import _root_.org.allbinary.game.configuration.feature.GraphicsFeatureFactory
import _root_.org.allbinary.game.layer.special.GDConditionWithGroupActions
import _root_.org.allbinary.graphics.PointFactory
import _root_.org.allbinary.graphics.Rectangle
import _root_.org.allbinary.image.ImageCache
import _root_.org.allbinary.image.ImageCacheFactory
import _root_.org.allbinary.string.CommonStrings
import _root_.org.allbinary.logic.math.PrimitiveIntUtil
import _root_.org.allbinary.logic.string.StringMaker
import _root_.org.allbinary.logic.communication.log.LogFactory
import _root_.org.allbinary.logic.communication.log.LogUtil
import _root_.org.allbinary.logic.string.StringUtil
import _root_.org.allbinary.logic.StdUtil
import _root_.org.allbinary.util.ABHashtable
import _root_.org.allbinary.AndroidUtil
import _root_.org.allbinary.J2MEUtil
import _root_.org.allbinary.game.layout.GDConfig

class GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory() extends BaseResourceAnimationInterfaceFactoryInterfaceFactory("Game Image Animations", StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable()) {

    private val pointFactory : PointFactory = PointFactory.getInstance()

    private val specialAnimationResources : GDGlobalSpecialAnimationResources = GDGlobalSpecialAnimationResources.getInstance()
    val scale : Float = GDConfig.getInstance().getGameScale(<xsl:value-of select="/game/properties/scale/android"/>, <xsl:value-of select="/game/properties/scale/html"/>, <xsl:value-of select="/game/properties/scale/j2se"/>)
    val NaN : Int = 0

    private val angleIncrement : Short = 1

    private val sequenceArray : Array[Int] = Array[Int](-1)

    override def init(level : Int) : Unit = {
        this.init(ImageCacheFactory.getInstance(), level)
    }

    def init(imageCache : ImageCache, level : Int) : Unit = {
        if (this.isInitialized()) {
            return
        }

<xsl:for-each select="$selected">        this.add<xsl:value-of select="name"/>Animations(imageCache)
</xsl:for-each>
        super.init(level)
    }
    override def isLoadingLevel(level : Int) : Boolean = {
        if (level == ResourceLoadingLevelFactory.getInstance().LOAD_GAME.getLevel()) {
            return true
        } else {
            return super.isLoadingLevel(level)
        }
        throw new IllegalStateException()
    }

    override def isFeature() : Boolean = {
        var features : Features = Features.getInstance()
        if ((features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_GRAPHICS) &amp;&amp; features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_TO_ARRAY_GRAPHICS)) &amp;&amp; !features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL)) {
            return true
        } else {
            return false
        }
        throw new IllegalStateException()
    }

</xsl:when>
<xsl:when test="$touch">
/* Generated Code Do Not Modify */
package org.allbinary.animation.image

import _root_.javax.microedition.lcdui.Image
import _root_.org.allbinary.animation.AnimationBehaviorFactory
import _root_.org.allbinary.animation.AnimationInterfaceFactoryInterface
import _root_.org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite
import _root_.org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite
import _root_.org.allbinary.animation.IndexedAnimationBehaviorFactory
import _root_.org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
import _root_.org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
import _root_.org.allbinary.animation.image.LazyImageRotationAnimationFactory
import _root_.org.allbinary.animation.image.sprite.OneRowSpriteIndexedAnimationFactory
import _root_.org.allbinary.animation.compound.SimultaneousCompoundIndexedAnimationInterfaceFactory
import _root_.org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory
import _root_.org.allbinary.game.canvas.GD<xsl:value-of select="$layout"/>LayoutUtil
import _root_.org.allbinary.game.canvas.GD<xsl:value-of select="$layout"/>SpecialAnimationResources
import _root_.org.allbinary.graphics.opengles.OpenGLFeatureFactory
import _root_.org.allbinary.game.configuration.feature.Features
import _root_.org.allbinary.game.configuration.feature.GraphicsFeatureFactory
import _root_.org.allbinary.game.layer.special.GDConditionWithGroupActions
import _root_.org.allbinary.graphics.PointFactory
import _root_.org.allbinary.graphics.Rectangle
import _root_.org.allbinary.image.ImageCache
import _root_.org.allbinary.image.ImageCacheFactory
import _root_.org.allbinary.image.opengles.OpenGLImageCacheFactory
import _root_.org.allbinary.string.CommonStrings
import _root_.org.allbinary.logic.math.PrimitiveIntUtil
import _root_.org.allbinary.logic.string.StringMaker
import _root_.org.allbinary.logic.communication.log.LogFactory
import _root_.org.allbinary.logic.communication.log.LogUtil
import _root_.org.allbinary.media.ScaleProperties
import _root_.org.allbinary.logic.StdUtil
import _root_.org.allbinary.util.ABHashtable
import _root_.org.allbinary.AndroidUtil
import _root_.org.allbinary.J2MEUtil
import _root_.org.allbinary.game.layout.GDConfig

class GD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(param_hashtable : ABHashtable[Object, Object], param_rectangleHashtable : ABHashtable[Object, Object], param_rectangleArrayHashtable : ABHashtable[Object, Object]) extends BaseResourceAnimationInterfaceFactoryInterfaceFactory("Game Image Animations", param_hashtable, param_rectangleHashtable, param_rectangleArrayHashtable) {

    private val pointFactory : PointFactory = PointFactory.getInstance()

    private val specialAnimationResources : GD<xsl:value-of select="$layout"/>SpecialAnimationResources = GD<xsl:value-of select="$layout"/>SpecialAnimationResources.getInstance()
    private val scale : Float = GD<xsl:value-of select="$layout"/>LayoutUtil.getInstance().scale

    private val halfScale : Float = (this.scale.toFloat) / 2
    private val scaleTouchButtons : Float = 1

    private val animationScale : Int = 1
    {
        val hashtable : ABHashtable[Object, Object] = param_hashtable
        val rectangleHashtable : ABHashtable[Object, Object] = param_rectangleHashtable
        val rectangleArrayHashtable : ABHashtable[Object, Object] = param_rectangleArrayHashtable
    }

    override def init(level : Int) : Unit = {
        this.init(ImageCacheFactory.getInstance(), level)
    }

    def init(imageCache : ImageCache, level : Int) : Unit = {
        if (this.isInitialized()) {
            return
        }

<xsl:for-each select="$selected">        this.add<xsl:value-of select="name"/>Animations(imageCache)
</xsl:for-each>
        super.init(level)
    }
    override def isLoadingLevel(level : Int) : Boolean = {
        if (level == 1) {
            return true
        }
        return false
    }

    override def isFeature() : Boolean = {
        val features : Features = Features.getInstance()
        val graphicsFeatureFactory : GraphicsFeatureFactory = GraphicsFeatureFactory.getInstance()
        val openGLFeatureFactory : OpenGLFeatureFactory = OpenGLFeatureFactory.getInstance()
        if (((features.isFeature(graphicsFeatureFactory.IMAGE_GRAPHICS) &amp;&amp; features.isFeature(graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS)) &amp;&amp; features.isDefault(openGLFeatureFactory.OPENGL)) &amp;&amp; (features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D))) {
            return true
        } else {
            return false
        }
        throw new IllegalStateException()
    }

</xsl:when>
</xsl:choose>
        <xsl:for-each select="$selected">
            <xsl:variable name="key" select="translate(name, $lower, $upper)"/>
            <xsl:variable name="layoutNumber"><xsl:choose><xsl:when test="$global">0</xsl:when><xsl:otherwise><xsl:value-of select="$layout + 1"/></xsl:otherwise></xsl:choose></xsl:variable>
    private def add<xsl:value-of select="name"/>Animations(imageCache: ImageCache): Unit = {
<xsl:choose>
    <xsl:when test="type='TextObject::Text'">        val size = <xsl:value-of select="characterSize"/> * 3 / 2
        val animations = Array[AnimationInterfaceFactoryInterface](
            new CustomTextAnimationFactory("<xsl:call-template name="quoteText"><xsl:with-param name="text" select="string"/></xsl:call-template>", size, AnimationBehaviorFactory.getInstance())
        )
        val bounds = new Rectangle(this.pointFactory.createXY(0, 0), size * 11, size)
</xsl:when>
    <xsl:otherwise>
        <xsl:call-template name="lazySprite">
            <xsl:with-param name="key" select="$key"/>
            <xsl:with-param name="layout" select="$layoutNumber"/>
            <xsl:with-param name="touch" select="$touch"/>
        </xsl:call-template>
    </xsl:otherwise>
</xsl:choose>        this.add(this.specialAnimationResources.<xsl:value-of select="$key"/>_ANIMATION_NAME,
            new AnimationInterfaceFactoryInterfaceComposite(animations))
        this.add(this.specialAnimationResources.<xsl:value-of select="$key"/>_PROCEDURAL_ANIMATION_NAME,
            new BaseAnimationInterfaceFactoryInterfaceComposite(Array.empty[BasicAnimationInterfaceFactoryInterface]))
        this.addRectangle(this.specialAnimationResources.<xsl:value-of select="$key"/>_RECTANGLE_NAME, bounds)
<xsl:if test="type='Sprite' and not($touch) and animations[not(string(name)) or ../name = 'Player']">
    <xsl:call-template name="collisionMasks"><xsl:with-param name="key" select="$key"/></xsl:call-template>
</xsl:if>    }
</xsl:for-each>}
    </xsl:template>

    <xsl:template name="quoteText">
        <xsl:param name="text"/>
        <xsl:choose>
            <xsl:when test="contains($text, '&quot;')">
                <xsl:value-of select="substring-before($text, '&quot;')"/><xsl:text>\"</xsl:text>
                <xsl:call-template name="quoteText"><xsl:with-param name="text" select="substring-after($text, '&quot;')"/></xsl:call-template>
            </xsl:when>
            <xsl:otherwise><xsl:value-of select="$text"/></xsl:otherwise>
        </xsl:choose>
    </xsl:template>

    <xsl:template name="lazySprite">
        <xsl:param name="key"/>
        <xsl:param name="layout"/>
        <xsl:param name="touch"/>
        <xsl:variable name="name" select="name"/>
        <xsl:variable name="id" select="count(preceding-sibling::objects)"/>
        <xsl:variable name="instance" select="../instances[name = $name][1]"/>
        <xsl:variable name="origin" select="animations[1]/directions[1]/sprites[1]/originPoint"/>
        <xsl:variable name="sheet" select="animations/directions/sprites[2] or /game/properties/custom[name=$name and rotation]"/>
        <xsl:variable name="factory"><xsl:choose>
            <xsl:when test="$name='Background'">LazyImageRotationAnimationFactory</xsl:when>
            <xsl:otherwise>LazyImageRotationAnimationFactory</xsl:otherwise>
        </xsl:choose></xsl:variable>
        val images = imageCache.getHashtableP().get(this.specialAnimationResources.<xsl:value-of select="$key"/>_IMAGE_ARRAY_NAME).asInstanceOf[Array[Image]]
        if (images == null) throw new IllegalStateException("<xsl:value-of select="$key"/> image array is missing")
        val animations = Array[AnimationInterfaceFactoryInterface](
<xsl:for-each select="animations">
    <xsl:variable name="image" select="concat('images(', position() - 1, ')')"/>
    <xsl:variable name="behavior">new IndexedAnimationBehaviorFactory(<xsl:choose><xsl:when test="directions[1]/looping='true'">-1</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose>, <xsl:choose><xsl:when test="directions[1]/timeBetweenFrames"><xsl:value-of select="round(number(directions[1]/timeBetweenFrames) * 1000)"/></xsl:when><xsl:otherwise>1000</xsl:otherwise></xsl:choose>)</xsl:variable>
            new <xsl:value-of select="$factory"/>(<xsl:value-of select="$layout"/>, <xsl:value-of select="$id"/>,
                <xsl:choose>
                    <xsl:when test="$touch">OneRowSpriteIndexedAnimationFactory.createFactory(<xsl:value-of select="$image"/>, <xsl:value-of select="$behavior"/>)</xsl:when>
                    <xsl:when test="$sheet">new OneRowSpriteIndexedAnimationFactory(<xsl:value-of select="$image"/>,
                    _root_.org.allbinary.logic.math.PrimitiveIntUtil.getArrayInstance(),
                    <xsl:value-of select="$image"/>.getWidth() / <xsl:value-of select="count(directions[1]/sprites)"/>, <xsl:value-of select="$image"/>.getHeight(), 0, 0, <xsl:value-of select="$behavior"/>)</xsl:when>
                    <xsl:otherwise>new AllBinaryJ2SEImageRotationAnimationFactory(<xsl:value-of select="$image"/>,
                    <xsl:value-of select="$image"/>.getWidth(), <xsl:value-of select="$image"/>.getHeight(), 1, <xsl:value-of select="$behavior"/>, true)</xsl:otherwise>
                </xsl:choose>)<xsl:if test="$name='Background'"> {
                override def setInitialScale(original: ScaleProperties): Unit = {
                    val copy = new ScaleProperties()
                    copy.shouldScale = original.shouldScale
                    copy.scaleX = original.scaleX * 116 / 100
                    copy.scaleY = original.scaleY * 116 / 100
                    copy.scaleWidth = original.scaleWidth * 116 / 100
                    copy.scaleHeight = original.scaleHeight * 116 / 100
                    super.setInitialScale(copy)
                }
            }</xsl:if><xsl:if test="position()!=last()">,</xsl:if>
</xsl:for-each>        )
        val bounds = new Rectangle(this.pointFactory.createXY(<xsl:choose>
            <xsl:when test="$origin/x and number($origin/x) != 0"><xsl:value-of select="$origin/x"/> * 36 / 25 - <xsl:value-of select="$origin/x"/></xsl:when>
            <xsl:otherwise>0</xsl:otherwise>
        </xsl:choose>, <xsl:choose>
            <xsl:when test="$origin/y and number($origin/y) != 0"><xsl:value-of select="$origin/y"/> * 36 / 25 - <xsl:value-of select="$origin/y"/></xsl:when>
            <xsl:otherwise>0</xsl:otherwise>
        </xsl:choose>),
            <xsl:choose>
                <xsl:when test="$instance/width != 0 and $instance/height != 0"><xsl:value-of select="$instance/width"/>, <xsl:value-of select="$instance/height"/></xsl:when>
                <xsl:when test="$origin/x != 0"><xsl:value-of select="$origin/x"/>, <xsl:value-of select="$origin/y"/></xsl:when>
                <xsl:when test="not($instance) and $touch">0, 0</xsl:when>
                <xsl:when test="not($instance)">images(0).getHeight(), images(0).getHeight()</xsl:when>
                <xsl:otherwise>images(0).getWidth(), images(0).getHeight()</xsl:otherwise>
            </xsl:choose>)
    </xsl:template>

    <xsl:template name="collisionMasks">
        <xsl:param name="key"/>
        <xsl:variable name="name" select="name"/>
        <xsl:variable name="sheet" select="animations/directions/sprites[2] or /game/properties/custom[name=$name and rotation]"/>
        <xsl:variable name="mask" select="animations[1]/directions[1]/sprites[1][hasCustomCollisionMask='true']/customCollisionMask[1]"/>
        def toInt(value: Float): Int = value.toInt
        val masks = new Array[Array[Rectangle]](animations.length)
<xsl:choose>
    <xsl:when test="$mask">        val factor = <xsl:if test="name='Player'">0.125f * </xsl:if>this.scale
        val collision = new Rectangle(this.pointFactory.createXY(
            toInt(<xsl:value-of select="$mask/array[1]/x"/>f * factor), toInt(<xsl:value-of select="$mask/array[1]/y"/>f * factor)),
            toInt((<xsl:value-of select="$mask/array[3]/x"/>f - <xsl:value-of select="$mask/array[1]/x"/>f) * factor),
            toInt((<xsl:value-of select="$mask/array[4]/y"/>f - <xsl:value-of select="$mask/array[1]/y"/>f) * factor))
</xsl:when>
    <xsl:otherwise>        val newX = (bounds.getWidth() * 1.44f - bounds.getWidth()) / 2
        val newY = (bounds.getHeight() * 1.44f - bounds.getHeight()) / 2
        val collision = new Rectangle(this.pointFactory.createXY(toInt(newX * 3), toInt(newY * 3)),
            bounds.getWidth() * 3, bounds.getHeight() * 3)
</xsl:otherwise>
</xsl:choose>
<xsl:choose>
    <xsl:when test="$sheet"><xsl:for-each select="animations">        masks(<xsl:value-of select="position()-1"/>) = Array.fill[Rectangle](<xsl:value-of select="count(directions[1]/sprites)"/>)(collision)
</xsl:for-each></xsl:when>
    <xsl:otherwise>        for (i &lt;- animations.indices) {
            masks(i) = Array.fill[Rectangle](360)(collision)
        }
</xsl:otherwise>
</xsl:choose>        this.addRectangleArrayOfArrays(this.specialAnimationResources.<xsl:value-of select="$key"/>_ANIMATION_NAME, masks)
    </xsl:template>
</xsl:stylesheet>
