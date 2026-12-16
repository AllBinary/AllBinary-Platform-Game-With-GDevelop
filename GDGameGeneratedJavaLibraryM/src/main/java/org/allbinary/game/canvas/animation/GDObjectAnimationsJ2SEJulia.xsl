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
        <xsl:variable name="kind"><xsl:choose>
            <xsl:when test="$global">GlobalGame</xsl:when>
            <xsl:when test="$touch">TouchGame</xsl:when>
            <xsl:otherwise>Game</xsl:otherwise>
        </xsl:choose></xsl:variable>
        <xsl:variable name="class" select="concat('GD', $id, 'Game', $kind, 'ResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory')"/>
        <xsl:variable name="selected" select="objects[(type = 'Sprite' and contains(name, 'btn_') = $touch) or (not($touch) and type = 'TextObject::Text')]"/>
<xsl:choose>
<xsl:when test="not($global or $touch)">
# Generated Code Do Not Modify
# package org.allbinary.animation.image
# java-import javax.microedition.lcdui.Image
# java-import javax.microedition.lcdui.Font
# java-import org.allbinary.animation.AnimationBehaviorFactory
# java-import org.allbinary.animation.AnimationInterfaceFactoryInterface
# java-import org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite
# java-import org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite
# java-import org.allbinary.animation.IndexedAnimationBehaviorFactory
# java-import org.allbinary.animation.NullRotationAnimationFactory
# java-import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
# java-import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
# java-import org.allbinary.animation.compound.SliderAnimationInterfaceFactory
# java-import org.allbinary.animation.compound.SimultaneousCompoundIndexedAnimationInterfaceFactory
# java-import org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory
# java-import org.allbinary.animation.image.LazyImageRotationAnimationFactory
# java-import org.allbinary.animation.image.AllBinaryJ2SEImageRotationAnimationFactory
# java-import org.allbinary.animation.image.sprite.OneRowSpriteIndexedAnimationFactory
# java-import org.allbinary.animation.text.CustomTextAnimationFactory
# java-import org.allbinary.animation.text.CustomTextBoxIndexedAnimationFactory
# java-import org.allbinary.game.canvas.GD<xsl:value-of select="$layout"/>LayoutUtil
# java-import org.allbinary.game.canvas.GD<xsl:value-of select="$layout"/>SpecialAnimationResources
# java-import org.allbinary.game.resource.ResourceLoadingLevelFactory
# java-import org.allbinary.graphics.opengles.OpenGLFeatureFactory
# java-import org.allbinary.game.configuration.feature.Features
# java-import org.allbinary.game.configuration.feature.GraphicsFeatureFactory
# java-import org.allbinary.game.layer.special.GDConditionWithGroupActions
# java-import org.allbinary.graphics.PointFactory
# java-import org.allbinary.graphics.Rectangle
# java-import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
# java-import org.allbinary.image.ImageCache
# java-import org.allbinary.image.ImageCacheFactory
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.logic.math.PrimitiveIntUtil
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.communication.log.LogFactory
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.media.ScaleProperties
# java-import org.allbinary.logic.StdUtil
# java-import org.allbinary.util.ABHashtable
# java-import org.allbinary.AndroidUtil
# java-import org.allbinary.J2MEUtil
# java-import org.allbinary.game.layout.GDConfig

# extends BaseResourceAnimationInterfaceFactoryInterfaceFactory: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory &lt;: JObject
    stringUtil_pGD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::Any
    pointFactory_pGD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::Any
    specialAnimationResources_pGD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::Any
    scale_pGD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::Float32
    halfScale_pGD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::Float32
    scaleTouchButtons_pGD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::Float32
    animationScale_pGD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::Int32
    NaN::Int32
    angleIncrement_pGD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::Int16
    sequenceArray_pGD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::Any
    GD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory() = new(nothing, nothing, nothing, 0.0f0, 0.0f0, 0.0f0, Int32(0), Int32(0), Int16(0), nothing)
end


function initFieldsGD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this::GD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)
    this.stringUtil_pGD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = AllBinary.getInstance(StringUtil)
    this.pointFactory_pGD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = AllBinary.getInstance(PointFactory)
    this.specialAnimationResources_pGD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = AllBinary.getInstance(GD<xsl:value-of select="$layout"/>SpecialAnimationResources)
    this.scale_pGD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = AllBinary.getInstance(GD<xsl:value-of select="$layout"/>LayoutUtil).scale
    this.halfScale_pGD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = jDivide((this.scale_pGD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory), 2.0f0)
    this.scaleTouchButtons_pGD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = 1.0f0
    this.animationScale_pGD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = (1 % Int32)
    this.NaN = (0 % Int32)
    this.angleIncrement_pGD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = (1 % Int32)
    this.sequenceArray_pGD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = Int32[-(1 % Int32)]
    nothing
end


function initGD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this::GD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)
        jInitBase(:BaseResourceAnimationInterfaceFactoryInterfaceFactory, this, "Game Image Animations", AllBinary.createHashtable(AllBinary.getInstance(StdUtil)), AllBinary.createHashtable(AllBinary.getInstance(StdUtil)), AllBinary.createHashtable(AllBinary.getInstance(StdUtil)))
        initFieldsGD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this)
        nothing
end

function newGD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory()
    initializeJavaClass(GD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)
    this = GD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory()
    initGD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this)
    this
end


function init(this::GD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, level)
        AllBinary.init(this, AllBinary.getInstance(ImageCacheFactory), level)
        nothing
end


function init(this::GD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, imageCache::jOverloadType(:ImageCache), level)
        if AllBinary.isInitialized(this)
            return
        end

<xsl:for-each select="$selected">        AllBinary.add<xsl:value-of select="name"/>Animations(this, imageCache)
</xsl:for-each>
        AllBinary.init(AllBinary.newGD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(AllBinary.getHashtable(this), AllBinary.getRectangleHashtable(this), AllBinary.getRectangleArrayOfArraysHashtable(this)), -(1 % Int32))
        jSuperInvoke(AllBinary.init, BaseResourceAnimationInterfaceFactoryInterfaceFactory, this, level)
        nothing
end
function isLoadingLevel(this::GD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, level)
        if level == AllBinary.getLevel(AllBinary.getInstance(ResourceLoadingLevelFactory).LOAD_GAME)
            return true
        else
            return jSuperInvoke(AllBinary.isLoadingLevel, BaseResourceAnimationInterfaceFactoryInterfaceFactory, this, level)
        end
end


function isFeature(this::GD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)
        local features = AllBinary.getInstance(Features)
        if AllBinary.isFeature(features, AllBinary.getInstance(GraphicsFeatureFactory).IMAGE_GRAPHICS) &amp;&amp; AllBinary.isFeature(features, AllBinary.getInstance(GraphicsFeatureFactory).IMAGE_TO_ARRAY_GRAPHICS) &amp;&amp; !AllBinary.isDefault(features, AllBinary.getInstance(OpenGLFeatureFactory).OPENGL)
            return true
        else
            return false
        end
end


function addRectangles(this::GD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)
        nothing
        nothing
end

</xsl:when>
<xsl:when test="$global">
# Generated Code Do Not Modify
# package org.allbinary.animation.image
# java-import javax.microedition.lcdui.Image
# java-import javax.microedition.lcdui.Font
# java-import org.allbinary.animation.AnimationBehaviorFactory
# java-import org.allbinary.animation.AnimationInterfaceFactoryInterface
# java-import org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite
# java-import org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite
# java-import org.allbinary.animation.IndexedAnimationBehaviorFactory
# java-import org.allbinary.animation.NullRotationAnimationFactory
# java-import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
# java-import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
# java-import org.allbinary.animation.compound.SliderAnimationInterfaceFactory
# java-import org.allbinary.animation.compound.SimultaneousCompoundIndexedAnimationInterfaceFactory
# java-import org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory
# java-import org.allbinary.animation.image.LazyImageRotationAnimationFactory
# java-import org.allbinary.animation.image.AllBinaryJ2SEImageRotationAnimationFactory
# java-import org.allbinary.animation.image.sprite.OneRowSpriteIndexedAnimationFactory
# java-import org.allbinary.animation.text.CustomTextAnimationFactory
# java-import org.allbinary.animation.text.CustomTextBoxIndexedAnimationFactory
# java-import org.allbinary.game.canvas.GDGlobalSpecialAnimationResources
# java-import org.allbinary.game.resource.ResourceLoadingLevelFactory
# java-import org.allbinary.graphics.opengles.OpenGLFeatureFactory
# java-import org.allbinary.game.configuration.feature.Features
# java-import org.allbinary.game.configuration.feature.GraphicsFeatureFactory
# java-import org.allbinary.game.layer.special.GDConditionWithGroupActions
# java-import org.allbinary.graphics.PointFactory
# java-import org.allbinary.graphics.Rectangle
# java-import org.allbinary.image.ImageCache
# java-import org.allbinary.image.ImageCacheFactory
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.logic.math.PrimitiveIntUtil
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.communication.log.LogFactory
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.logic.StdUtil
# java-import org.allbinary.util.ABHashtable
# java-import org.allbinary.AndroidUtil
# java-import org.allbinary.J2MEUtil
# java-import org.allbinary.game.layout.GDConfig

# extends BaseResourceAnimationInterfaceFactoryInterfaceFactory: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory &lt;: JObject
    pointFactory_pGDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::Any
    specialAnimationResources_pGDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::Any
    scale::Float32
    NaN::Int32
    angleIncrement_pGDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::Int16
    sequenceArray_pGDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::Any
    GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory() = new(nothing, nothing, 0.0f0, Int32(0), Int16(0), nothing)
end


function initFieldsGDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this::GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)
    this.pointFactory_pGDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = AllBinary.getInstance(PointFactory)
    this.specialAnimationResources_pGDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = AllBinary.getInstance(GDGlobalSpecialAnimationResources)
    this.scale = AllBinary.getGameScale(AllBinary.getInstance(GDConfig), <xsl:value-of select="translate(/game/properties/scale/android,'fF','')"/>f0, <xsl:value-of select="translate(/game/properties/scale/html,'fF','')"/>f0, <xsl:value-of select="translate(/game/properties/scale/j2se,'fF','')"/>f0)
    this.NaN = (0 % Int32)
    this.angleIncrement_pGDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = (1 % Int32)
    this.sequenceArray_pGDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = Int32[-(1 % Int32)]
    nothing
end


function initGDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this::GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)
        jInitBase(:BaseResourceAnimationInterfaceFactoryInterfaceFactory, this, "Game Image Animations", AllBinary.createHashtable(AllBinary.getInstance(StdUtil)), AllBinary.createHashtable(AllBinary.getInstance(StdUtil)), AllBinary.createHashtable(AllBinary.getInstance(StdUtil)))
        initFieldsGDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this)
        nothing
end

function newGDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory()
    initializeJavaClass(GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)
    this = GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory()
    initGDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this)
    this
end


function init(this::GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, level)
        AllBinary.init(this, AllBinary.getInstance(ImageCacheFactory), level)
        nothing
end


function init(this::GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, imageCache::jOverloadType(:ImageCache), level)
        if AllBinary.isInitialized(this)
            return
        end

<xsl:for-each select="$selected">        AllBinary.add<xsl:value-of select="name"/>Animations(this, imageCache)
</xsl:for-each>
        jSuperInvoke(AllBinary.init, BaseResourceAnimationInterfaceFactoryInterfaceFactory, this, level)
        nothing
end
function isLoadingLevel(this::GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, level)
        if level == AllBinary.getLevel(AllBinary.getInstance(ResourceLoadingLevelFactory).LOAD_GAME)
            return true
        else
            return jSuperInvoke(AllBinary.isLoadingLevel, BaseResourceAnimationInterfaceFactoryInterfaceFactory, this, level)
        end
end


function isFeature(this::GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)
        local features = AllBinary.getInstance(Features)
        if AllBinary.isFeature(features, AllBinary.getInstance(GraphicsFeatureFactory).IMAGE_GRAPHICS) &amp;&amp; AllBinary.isFeature(features, AllBinary.getInstance(GraphicsFeatureFactory).IMAGE_TO_ARRAY_GRAPHICS) &amp;&amp; !AllBinary.isDefault(features, AllBinary.getInstance(OpenGLFeatureFactory).OPENGL)
            return true
        else
            return false
        end
end


function addRectangles(this::GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)
        nothing
        nothing
end

</xsl:when>
<xsl:when test="$touch">
# Generated Code Do Not Modify
# package org.allbinary.animation.image
# java-import javax.microedition.lcdui.Image
# java-import org.allbinary.animation.AnimationBehaviorFactory
# java-import org.allbinary.animation.AnimationInterfaceFactoryInterface
# java-import org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite
# java-import org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite
# java-import org.allbinary.animation.IndexedAnimationBehaviorFactory
# java-import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
# java-import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
# java-import org.allbinary.animation.image.LazyImageRotationAnimationFactory
# java-import org.allbinary.animation.image.sprite.OneRowSpriteIndexedAnimationFactory
# java-import org.allbinary.animation.compound.SimultaneousCompoundIndexedAnimationInterfaceFactory
# java-import org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory
# java-import org.allbinary.game.canvas.GD<xsl:value-of select="$layout"/>LayoutUtil
# java-import org.allbinary.game.canvas.GD<xsl:value-of select="$layout"/>SpecialAnimationResources
# java-import org.allbinary.graphics.opengles.OpenGLFeatureFactory
# java-import org.allbinary.game.configuration.feature.Features
# java-import org.allbinary.game.configuration.feature.GraphicsFeatureFactory
# java-import org.allbinary.game.layer.special.GDConditionWithGroupActions
# java-import org.allbinary.graphics.PointFactory
# java-import org.allbinary.graphics.Rectangle
# java-import org.allbinary.image.ImageCache
# java-import org.allbinary.image.ImageCacheFactory
# java-import org.allbinary.image.opengles.OpenGLImageCacheFactory
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.logic.math.PrimitiveIntUtil
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.communication.log.LogFactory
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.media.ScaleProperties
# java-import org.allbinary.logic.StdUtil
# java-import org.allbinary.util.ABHashtable
# java-import org.allbinary.AndroidUtil
# java-import org.allbinary.J2MEUtil
# java-import org.allbinary.game.layout.GDConfig

# extends BaseResourceAnimationInterfaceFactoryInterfaceFactory: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory &lt;: JObject
    pointFactory_pGD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::Any
    specialAnimationResources_pGD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::Any
    scale_pGD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::Float32
    halfScale_pGD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::Float32
    scaleTouchButtons_pGD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::Float32
    animationScale_pGD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::Int32
    GD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory() = new(nothing, nothing, 0.0f0, 0.0f0, 0.0f0, Int32(0))
end


function initFieldsGD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this::GD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)
    this.pointFactory_pGD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = AllBinary.getInstance(PointFactory)
    this.specialAnimationResources_pGD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = AllBinary.getInstance(GD<xsl:value-of select="$layout"/>SpecialAnimationResources)
    this.scale_pGD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = AllBinary.getInstance(GD<xsl:value-of select="$layout"/>LayoutUtil).scale
    this.halfScale_pGD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = jDivide((this.scale_pGD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory), 2.0f0)
    this.scaleTouchButtons_pGD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = 1.0f0
    this.animationScale_pGD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = (1 % Int32)
    nothing
end


function initGD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this::GD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, hashtable::jOverloadType(:ABHashtable), rectangleHashtable::jOverloadType(:ABHashtable), rectangleArrayHashtable::jOverloadType(:ABHashtable))
        jInitBase(:BaseResourceAnimationInterfaceFactoryInterfaceFactory, this, "Game Image Animations", hashtable, rectangleHashtable, rectangleArrayHashtable)
        initFieldsGD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this)
        nothing
end

function newGD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(hashtable::jOverloadType(:ABHashtable), rectangleHashtable::jOverloadType(:ABHashtable), rectangleArrayHashtable::jOverloadType(:ABHashtable))
    initializeJavaClass(GD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)
    this = GD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory()
    initGD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this, hashtable, rectangleHashtable, rectangleArrayHashtable)
    this
end


function init(this::GD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, level)
        AllBinary.init(this, AllBinary.getInstance(ImageCacheFactory), level)
        nothing
end


function init(this::GD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, imageCache::jOverloadType(:ImageCache), level)
        if AllBinary.isInitialized(this)
            return
        end

<xsl:for-each select="$selected">        AllBinary.add<xsl:value-of select="name"/>Animations(this, imageCache)
</xsl:for-each>
        jSuperInvoke(AllBinary.init, BaseResourceAnimationInterfaceFactoryInterfaceFactory, this, level)
        nothing
end
function isLoadingLevel(this::GD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, level)
        if level == (1 % Int32)
            return true
        end
        return false
end


function isFeature(this::GD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)
        local features = AllBinary.getInstance(Features)
        local graphicsFeatureFactory = AllBinary.getInstance(GraphicsFeatureFactory)
        local openGLFeatureFactory = AllBinary.getInstance(OpenGLFeatureFactory)
        if AllBinary.isFeature(features, graphicsFeatureFactory.IMAGE_GRAPHICS) &amp;&amp; AllBinary.isFeature(features, graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS) &amp;&amp; AllBinary.isDefault(features, openGLFeatureFactory.OPENGL) &amp;&amp; (AllBinary.isFeature(features, openGLFeatureFactory.OPENGL_2D_AND_3D) || AllBinary.isFeature(features, openGLFeatureFactory.OPENGL_3D))
            return true
        else
            return false
        end
end


function addRectangles(this::GD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)
        nothing
        nothing
end

</xsl:when>
</xsl:choose>
<xsl:if test="$selected[type='Sprite' and name='Background']">
# extends LazyImageRotationAnimationFactory: Java anonymous class
mutable struct JAnonymous_org_allbinary_animation_image_<xsl:value-of select="$class"/>_1 &lt;: JObject
    JAnonymous_org_allbinary_animation_image_<xsl:value-of select="$class"/>_1() = new()
end
function setInitialScale(this::JAnonymous_org_allbinary_animation_image_<xsl:value-of select="$class"/>_1, original::jOverloadType(:ScaleProperties))
    local copy = AllBinary.newScaleProperties()
    copy.shouldScale = original.shouldScale
    copy.scaleX = jDivide(original.scaleX * (116 % Int32), (100 % Int32))
    copy.scaleY = jDivide(original.scaleY * (116 % Int32), (100 % Int32))
    copy.scaleWidth = jDivide(original.scaleWidth * (116 % Int32), (100 % Int32))
    copy.scaleHeight = jDivide(original.scaleHeight * (116 % Int32), (100 % Int32))
    jSuperInvoke(AllBinary.setInitialScale, LazyImageRotationAnimationFactory, this, copy)
    nothing
end
</xsl:if>
<xsl:for-each select="$selected">
    <xsl:variable name="key" select="translate(name, $lower, $upper)"/>
    <xsl:variable name="name" select="name"/>
    <xsl:variable name="id" select="count(preceding-sibling::objects)"/>
    <xsl:variable name="instance" select="../instances[name = $name][1]"/>
    <xsl:variable name="origin" select="animations[1]/directions[1]/sprites[1]/originPoint"/>
    <xsl:variable name="sheet" select="animations/directions/sprites[2] or /game/properties/custom[name=$name and rotation]"/>
    <xsl:variable name="layoutNumber"><xsl:choose><xsl:when test="$global">0</xsl:when><xsl:otherwise><xsl:value-of select="$layout+1"/></xsl:otherwise></xsl:choose></xsl:variable>
function add<xsl:value-of select="name"/>Animations(this::<xsl:value-of select="$class"/>, imageCache::jOverloadType(:ImageCache))
    local keys = this.specialAnimationResources_p<xsl:value-of select="$class"/>
    local points = this.pointFactory_p<xsl:value-of select="$class"/>
<xsl:choose>
<xsl:when test="type='TextObject::Text'">
    local size = jDivide((<xsl:value-of select="characterSize"/> % Int32) * (3 % Int32), (2 % Int32))
    local animations = Any[AllBinary.newCustomTextAnimationFactory("<xsl:call-template name="escapeString"><xsl:with-param name="text" select="string"/></xsl:call-template>", size, AllBinary.getInstance(AnimationBehaviorFactory))]
    local bounds = AllBinary.newRectangle(AllBinary.createXY(points, Int32(0), Int32(0)), size * Int32(11), size)
</xsl:when>
<xsl:otherwise>
    local images = AllBinary.get(AllBinary.getHashtableP(imageCache), keys.<xsl:value-of select="$key"/>_IMAGE_ARRAY_NAME)
    if images === nothing
        throw(jNewException("Exception", "<xsl:value-of select="$key"/> image array missing"))
    end
    local animations = Any[
<xsl:for-each select="animations">
    <xsl:variable name="img" select="concat('images[',position(),']')"/>
    <xsl:variable name="behavior">AllBinary.newIndexedAnimationBehaviorFactory(Int32(<xsl:choose><xsl:when test="directions[1]/looping='true'">-1</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose>), Int32(<xsl:choose><xsl:when test="directions[1]/timeBetweenFrames"><xsl:value-of select="round(number(directions[1]/timeBetweenFrames) * 1000)"/></xsl:when><xsl:otherwise>1000</xsl:otherwise></xsl:choose>))</xsl:variable>
        <xsl:choose><xsl:when test="$name='Background'">(let obj = JAnonymous_org_allbinary_animation_image_<xsl:value-of select="$class"/>_1()
            jAnonymousInit(obj, :LazyImageRotationAnimationFactory, </xsl:when><xsl:otherwise>AllBinary.newLazyImageRotationAnimationFactory(</xsl:otherwise></xsl:choose>Int32(<xsl:value-of select="$layoutNumber"/>), Int32(<xsl:value-of select="$id"/>),
            <xsl:choose>
            <xsl:when test="$touch">AllBinary.createFactory(OneRowSpriteIndexedAnimationFactory, <xsl:value-of select="$img"/>, <xsl:value-of select="$behavior"/>)</xsl:when>
            <xsl:when test="$sheet">AllBinary.newOneRowSpriteIndexedAnimationFactory(<xsl:value-of select="$img"/>, AllBinary.getArrayInstance(PrimitiveIntUtil), jDivide(AllBinary.getWidth(<xsl:value-of select="$img"/>), Int32(<xsl:value-of select="count(directions[1]/sprites)"/>)), AllBinary.getHeight(<xsl:value-of select="$img"/>), Int32(0), Int32(0), <xsl:value-of select="$behavior"/>)</xsl:when>
            <xsl:otherwise>AllBinary.newAllBinaryJ2SEImageRotationAnimationFactory(<xsl:value-of select="$img"/>, AllBinary.getWidth(<xsl:value-of select="$img"/>), AllBinary.getHeight(<xsl:value-of select="$img"/>), Int16(1), <xsl:value-of select="$behavior"/>, true)</xsl:otherwise>
            </xsl:choose>)<xsl:if test="$name='Background'">
            obj
        end)</xsl:if>,
</xsl:for-each>    ]
    local bounds = AllBinary.newRectangle(AllBinary.createXY(points, <xsl:choose>
        <xsl:when test="$origin/x != 0">Int32(<xsl:value-of select="$origin/x"/> * 36 &#247; 25 - <xsl:value-of select="$origin/x"/>)</xsl:when><xsl:otherwise>Int32(0)</xsl:otherwise></xsl:choose>, <xsl:choose>
        <xsl:when test="$origin/y != 0">Int32(<xsl:value-of select="$origin/y"/> * 36 &#247; 25 - <xsl:value-of select="$origin/y"/>)</xsl:when><xsl:otherwise>Int32(0)</xsl:otherwise></xsl:choose>),
        <xsl:choose>
        <xsl:when test="$instance/width != 0 and $instance/height != 0">Int32(<xsl:value-of select="$instance/width"/>), Int32(<xsl:value-of select="$instance/height"/>)</xsl:when>
        <xsl:when test="$origin/x != 0">Int32(<xsl:value-of select="$origin/x"/>), Int32(<xsl:value-of select="$origin/y"/>)</xsl:when>
        <xsl:when test="not($instance) and $touch">Int32(0), Int32(0)</xsl:when>
        <xsl:when test="not($instance)">AllBinary.getHeight(images[1]), AllBinary.getHeight(images[1])</xsl:when>
        <xsl:otherwise>AllBinary.getWidth(images[1]), AllBinary.getHeight(images[1])</xsl:otherwise></xsl:choose>)
</xsl:otherwise>
</xsl:choose>
    AllBinary.add(this, keys.<xsl:value-of select="$key"/>_ANIMATION_NAME, AllBinary.newAnimationInterfaceFactoryInterfaceComposite(animations))
    AllBinary.add(this, keys.<xsl:value-of select="$key"/>_PROCEDURAL_ANIMATION_NAME, AllBinary.newBaseAnimationInterfaceFactoryInterfaceComposite(Any[]))
    AllBinary.addRectangle(this, keys.<xsl:value-of select="$key"/>_RECTANGLE_NAME, bounds)
<xsl:if test="type='Sprite' and not($touch) and animations[not(string(name)) or ../name = 'Player']">
    <xsl:variable name="mask" select="animations[1]/directions[1]/sprites[1][hasCustomCollisionMask='true']/customCollisionMask[1]"/>
    <xsl:choose><xsl:when test="$mask">
    local factor = <xsl:if test="name='Player'">0.125f0 * </xsl:if>this.scale<xsl:if test="not($global)">_p<xsl:value-of select="$class"/></xsl:if>
    local collision = AllBinary.newRectangle(AllBinary.createXY(points, jToInt32(<xsl:value-of select="$mask/array[1]/x"/> * factor), jToInt32(<xsl:value-of select="$mask/array[1]/y"/> * factor)),
        jToInt32((<xsl:value-of select="$mask/array[3]/x"/> - <xsl:value-of select="$mask/array[1]/x"/>) * factor),
        jToInt32((<xsl:value-of select="$mask/array[4]/y"/> - <xsl:value-of select="$mask/array[1]/y"/>) * factor))
    </xsl:when><xsl:otherwise>
    local w = AllBinary.getWidth(bounds)
    local h = AllBinary.getHeight(bounds)
    local collision = AllBinary.newRectangle(AllBinary.createXY(points, jToInt32((w * 1.44f0 - w) * 1.5f0), jToInt32((h * 1.44f0 - h) * 1.5f0)), w * Int32(3), h * Int32(3))
    </xsl:otherwise></xsl:choose>
    local masks = Vector{Any}[
<xsl:for-each select="animations">        Base.fill!(jNewArray(Any, Int32(<xsl:choose><xsl:when test="$sheet"><xsl:value-of select="count(directions[1]/sprites)"/></xsl:when><xsl:otherwise>360</xsl:otherwise></xsl:choose>), nothing), collision),
</xsl:for-each>    ]
    AllBinary.addRectangleArrayOfArrays(this, keys.<xsl:value-of select="$key"/>_ANIMATION_NAME, masks)
</xsl:if>
    nothing
end
</xsl:for-each>
</xsl:template>
<xsl:template name="escapeString">
    <xsl:param name="text"/>
    <xsl:if test="string-length($text)">
        <xsl:variable name="first" select="substring($text,1,1)"/>
        <xsl:choose>
            <xsl:when test="$first='&quot;' or $first='\' or $first='$'">\<xsl:value-of select="$first"/></xsl:when>
            <xsl:when test="$first='&#10;'">\n</xsl:when>
            <xsl:when test="$first='&#13;'">\r</xsl:when>
            <xsl:otherwise><xsl:value-of select="$first"/></xsl:otherwise>
        </xsl:choose>
        <xsl:call-template name="escapeString"><xsl:with-param name="text" select="substring($text,2)"/></xsl:call-template>
    </xsl:if>
</xsl:template>
</xsl:stylesheet>
