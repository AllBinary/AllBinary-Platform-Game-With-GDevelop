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
class_name GD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
extends BaseResourceAnimationInterfaceFactoryInterfaceFactory

const jinterfaces_GD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = " "
const jclassname_GD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = "org.allbinary.animation.image.GD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory"
var stringUtil_pGD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = null
var pointFactory_pGD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = null
var specialAnimationResources_pGD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = null
var scale_pGD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = 0.0
var halfScale_pGD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = 0.0
var scaleTouchButtons_pGD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = 1.0
var animationScale_pGD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = 1
var NaN = 0
var angleIncrement_pGD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = 1
var sequenceArray_pGD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = null

func jfields_GD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory():
    self.stringUtil_pGD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = StringUtil.getInstance_0()
    self.pointFactory_pGD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = PointFactory.getInstance_0()
    self.specialAnimationResources_pGD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = GD<xsl:value-of select="$layout"/>SpecialAnimationResources.getInstance_0()
    self.scale_pGD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = GD<xsl:value-of select="$layout"/>LayoutUtil.getInstance_0().scale
    self.halfScale_pGD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = J.jtofloat((self.scale_pGD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) / 2.0)
    self.sequenceArray_pGD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = [J.jint(-1)]
    return self

func jinit_GD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_0():
    super.jinit_BaseResourceAnimationInterfaceFactoryInterfaceFactory_4("Game Image Animations", StdUtil.getInstance_0().createHashtable_0(), StdUtil.getInstance_0().createHashtable_0(), StdUtil.getInstance_0().createHashtable_0())
    self.jfields_GD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func init_1(level):
    init_2(ImageCacheFactory.getInstance_0(), level)
    if JThrowable.any_pending and JThrowable.pending != null: return

func init_2(imageCache, level):
<xsl:for-each select="$selected"><xsl:text>    add</xsl:text><xsl:value-of select="name"/>Animations_1(imageCache)
</xsl:for-each>    GD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.new().jinit_GD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_3(getHashtable_0(), getRectangleHashtable_0(), getRectangleArrayOfArraysHashtable_0()).init_1(J.jint(-1))
    super.init_1(level)

func isLoadingLevel_1(level):
    if (level == ResourceLoadingLevelFactory.getInstance_0().LOAD_GAME.getLevel_0()):
        return true
    else:
        return super.isLoadingLevel_1(level)
    if JThrowable.any_pending and JThrowable.pending != null: return false

func isFeature_0():
    var features = Features.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if ((features.isFeature_1(GraphicsFeatureFactory.getInstance_0().IMAGE_GRAPHICS) and features.isFeature_1(GraphicsFeatureFactory.getInstance_0().IMAGE_TO_ARRAY_GRAPHICS)) and (not features.isDefault_1(OpenGLFeatureFactory.getInstance_0().OPENGL))):
        return true
    else:
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func addRectangles_0():
    pass

class JAnon1 extends LazyImageRotationAnimationFactory:
    const jinterfaces_JAnon1 = " "
    const jclassname_JAnon1 = "JAnon1"
    var jouter = null
    static func jnew(o):
        var r = JAnon1.new()
        r.jouter = o
        return r
    func jfields_JAnon1():
        return self
    
    func setInitialScale_1(scaleProperties):
        var scaleProperties1 = ScaleProperties.new().jinit_ScaleProperties_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        scaleProperties1.shouldScale = scaleProperties.shouldScale
        scaleProperties1.scaleX = J.jtofloat(J.jtofloat(scaleProperties.scaleX * 116.0) / 100.0)
        scaleProperties1.scaleY = J.jtofloat(J.jtofloat(scaleProperties.scaleY * 116.0) / 100.0)
        scaleProperties1.scaleWidth = J.jdiv((((int(scaleProperties.scaleWidth * 116) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), 100)
        scaleProperties1.scaleHeight = J.jdiv((((int(scaleProperties.scaleHeight * 116) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), 100)
        super.setInitialScale_1(scaleProperties1)
        if JThrowable.any_pending and JThrowable.pending != null: return

</xsl:when>
<xsl:when test="$global">
# Generated Code Do Not Modify
# package org.allbinary.animation.image
class_name GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
extends BaseResourceAnimationInterfaceFactoryInterfaceFactory

const jinterfaces_GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = " "
const jclassname_GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = "org.allbinary.animation.image.GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory"
var pointFactory_pGDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = null
var specialAnimationResources_pGDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = null
var scale = 0.0
var NaN = 0
var angleIncrement_pGDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = 1
var sequenceArray_pGDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = null

func jfields_GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory():
    self.pointFactory_pGDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = PointFactory.getInstance_0()
    self.specialAnimationResources_pGDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = GDGlobalSpecialAnimationResources.getInstance_0()
    self.scale = GDConfig.getInstance_0().getGameScale_3(<xsl:value-of select="translate(/game/properties/scale/android,'fF','')"/>, <xsl:value-of select="translate(/game/properties/scale/html,'fF','')"/>, <xsl:value-of select="translate(/game/properties/scale/j2se,'fF','')"/>)
    self.sequenceArray_pGDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = [J.jint(-1)]
    return self

func jinit_GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_0():
    super.jinit_BaseResourceAnimationInterfaceFactoryInterfaceFactory_4("Game Image Animations", StdUtil.getInstance_0().createHashtable_0(), StdUtil.getInstance_0().createHashtable_0(), StdUtil.getInstance_0().createHashtable_0())
    self.jfields_GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func init_1(level):
    init_2(ImageCacheFactory.getInstance_0(), level)
    if JThrowable.any_pending and JThrowable.pending != null: return

func init_2(imageCache, level):
<xsl:for-each select="$selected"><xsl:text>    add</xsl:text><xsl:value-of select="name"/>Animations_1(imageCache)
</xsl:for-each>    super.init_1(level)

func isLoadingLevel_1(level):
    if (level == ResourceLoadingLevelFactory.getInstance_0().LOAD_GAME.getLevel_0()):
        return true
    else:
        return super.isLoadingLevel_1(level)
    if JThrowable.any_pending and JThrowable.pending != null: return false

func isFeature_0():
    var features = Features.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if ((features.isFeature_1(GraphicsFeatureFactory.getInstance_0().IMAGE_GRAPHICS) and features.isFeature_1(GraphicsFeatureFactory.getInstance_0().IMAGE_TO_ARRAY_GRAPHICS)) and (not features.isDefault_1(OpenGLFeatureFactory.getInstance_0().OPENGL))):
        return true
    else:
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func addRectangles_0():
    pass

</xsl:when>
<xsl:when test="$touch">
# Generated Code Do Not Modify
# package org.allbinary.animation.image
class_name GD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
extends BaseResourceAnimationInterfaceFactoryInterfaceFactory

const jinterfaces_GD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = " "
const jclassname_GD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = "org.allbinary.animation.image.GD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory"
var pointFactory_pGD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = null
var specialAnimationResources_pGD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = null
var scale_pGD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = 0.0
var halfScale_pGD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = 0.0
var scaleTouchButtons_pGD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = 1.0
var animationScale_pGD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = 1

func jfields_GD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory():
    self.pointFactory_pGD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = PointFactory.getInstance_0()
    self.specialAnimationResources_pGD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = GD<xsl:value-of select="$layout"/>SpecialAnimationResources.getInstance_0()
    self.scale_pGD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = GD<xsl:value-of select="$layout"/>LayoutUtil.getInstance_0().scale
    self.halfScale_pGD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = J.jtofloat((self.scale_pGD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) / 2.0)
    return self

func jinit_GD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_3(hashtable, rectangleHashtable, rectangleArrayHashtable):
    super.jinit_BaseResourceAnimationInterfaceFactoryInterfaceFactory_4("Game Image Animations", hashtable, rectangleHashtable, rectangleArrayHashtable)
    self.jfields_GD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func init_1(level):
    init_2(ImageCacheFactory.getInstance_0(), level)
    if JThrowable.any_pending and JThrowable.pending != null: return

func init_2(imageCache, level):
<xsl:for-each select="$selected"><xsl:text>    add</xsl:text><xsl:value-of select="name"/>Animations_1(imageCache)
</xsl:for-each>    super.init_1(level)

func isLoadingLevel_1(level):
    if (level == 1):
        return true
    return false

func isFeature_0():
    var features = Features.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var graphicsFeatureFactory = GraphicsFeatureFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var openGLFeatureFactory = OpenGLFeatureFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (((features.isFeature_1(graphicsFeatureFactory.IMAGE_GRAPHICS) and features.isFeature_1(graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS)) and features.isDefault_1(openGLFeatureFactory.OPENGL)) and ((features.isFeature_1(openGLFeatureFactory.OPENGL_2D_AND_3D) or features.isFeature_1(openGLFeatureFactory.OPENGL_3D)))):
        return true
    else:
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func addRectangles_0():
    pass

</xsl:when>
</xsl:choose>
<xsl:for-each select="$selected">
    <xsl:variable name="key" select="translate(name, $lower, $upper)"/>
    <xsl:variable name="name" select="name"/>
    <xsl:variable name="id" select="count(preceding-sibling::objects)"/>
    <xsl:variable name="instance" select="../instances[name = $name][1]"/>
    <xsl:variable name="origin" select="animations[1]/directions[1]/sprites[1]/originPoint"/>
    <xsl:variable name="sheet" select="animations/directions/sprites[2] or /game/properties/custom[name=$name and rotation]"/>
    <xsl:variable name="layoutNumber"><xsl:choose><xsl:when test="$global">0</xsl:when><xsl:otherwise><xsl:value-of select="$layout+1"/></xsl:otherwise></xsl:choose></xsl:variable>
func add<xsl:value-of select="name"/>Animations_1(imageCache):
    var keys = self.specialAnimationResources_p<xsl:value-of select="$class"/>
    var points = self.pointFactory_p<xsl:value-of select="$class"/>
<xsl:choose>
<xsl:when test="type='TextObject::Text'">
    var font_size = int(<xsl:value-of select="characterSize"/> * 1.5)
    var animations = [CustomTextAnimationFactory.new().jinit_CustomTextAnimationFactory_3("<xsl:call-template name="escapeString"><xsl:with-param name="text" select="string"/></xsl:call-template>", font_size, AnimationBehaviorFactory.getInstance_0())]
    var bounds = Rectangle.new().jinit_Rectangle_3(points.createXY_2(0, 0), font_size * 11, font_size)
</xsl:when>
<xsl:otherwise>
    var images = imageCache.getHashtableP_0().get_1(keys.<xsl:value-of select="$key"/>_IMAGE_ARRAY_NAME)
    var animations = [
<xsl:for-each select="animations">
    <xsl:variable name="img" select="concat('images[',position()-1,']')"/>
    <xsl:variable name="behavior">IndexedAnimationBehaviorFactory.new().jinit_IndexedAnimationBehaviorFactory_2(<xsl:choose><xsl:when test="directions[1]/looping='true'">-1</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose>, <xsl:choose><xsl:when test="directions[1]/timeBetweenFrames"><xsl:value-of select="round(number(directions[1]/timeBetweenFrames) * 1000)"/></xsl:when><xsl:otherwise>1000</xsl:otherwise></xsl:choose>)</xsl:variable>
        <xsl:choose><xsl:when test="$name='Background' and not($global or $touch)">JAnon1.jnew(self)</xsl:when><xsl:otherwise>LazyImageRotationAnimationFactory.new()</xsl:otherwise></xsl:choose>.jinit_LazyImageRotationAnimationFactory_3(<xsl:value-of select="$layoutNumber"/>, <xsl:value-of select="$id"/>,
            <xsl:choose>
            <xsl:when test="$touch">OneRowSpriteIndexedAnimationFactory.createFactory_2(<xsl:value-of select="$img"/>, <xsl:value-of select="$behavior"/>)</xsl:when>
            <xsl:when test="$sheet">OneRowSpriteIndexedAnimationFactory.new().jinit_OneRowSpriteIndexedAnimationFactory_7(<xsl:value-of select="$img"/>, PrimitiveIntUtil.getArrayInstance_0(), int(<xsl:value-of select="$img"/>.getWidth_0() / <xsl:value-of select="count(directions[1]/sprites)"/>), <xsl:value-of select="$img"/>.getHeight_0(), 0, 0, <xsl:value-of select="$behavior"/>)</xsl:when>
            <xsl:otherwise>AllBinaryJ2SEImageRotationAnimationFactory.new().jinit_AllBinaryJ2SEImageRotationAnimationFactory_6(<xsl:value-of select="$img"/>, <xsl:value-of select="$img"/>.getWidth_0(), <xsl:value-of select="$img"/>.getHeight_0(), 1, <xsl:value-of select="$behavior"/>, true)</xsl:otherwise>
            </xsl:choose>)<xsl:if test="$name='Background' and not($global or $touch)">.jfields_JAnon1()</xsl:if>,
</xsl:for-each>    ]
    var bounds = Rectangle.new().jinit_Rectangle_3(points.createXY_2(<xsl:choose><xsl:when test="$origin/x != 0"><xsl:value-of select="floor($origin/x * 1.44)-$origin/x"/></xsl:when><xsl:otherwise>0</xsl:otherwise></xsl:choose>, <xsl:choose><xsl:when test="$origin/y != 0"><xsl:value-of select="floor($origin/y * 1.44)-$origin/y"/></xsl:when><xsl:otherwise>0</xsl:otherwise></xsl:choose>),
        <xsl:choose>
        <xsl:when test="$instance/width != 0 and $instance/height != 0"><xsl:value-of select="$instance/width"/>, <xsl:value-of select="$instance/height"/></xsl:when>
        <xsl:when test="$origin/x != 0"><xsl:value-of select="$origin/x"/>, <xsl:value-of select="$origin/y"/></xsl:when>
        <xsl:when test="not($instance) and $touch">0, 0</xsl:when>
        <xsl:when test="not($instance)">images[0].getHeight_0(), images[0].getHeight_0()</xsl:when>
        <xsl:otherwise>images[0].getWidth_0(), images[0].getHeight_0()</xsl:otherwise></xsl:choose>)
</xsl:otherwise>
</xsl:choose>
    add_2(keys.<xsl:value-of select="$key"/>_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite.new().jinit_AnimationInterfaceFactoryInterfaceComposite_1(animations))
    add_2(keys.<xsl:value-of select="$key"/>_PROCEDURAL_ANIMATION_NAME, BaseAnimationInterfaceFactoryInterfaceComposite.new().jinit_BaseAnimationInterfaceFactoryInterfaceComposite_1([]))
    addRectangle_2(keys.<xsl:value-of select="$key"/>_RECTANGLE_NAME, bounds)
<xsl:if test="type='Sprite' and not($touch) and animations[not(string(name)) or ../name = 'Player']">
    <xsl:variable name="mask" select="animations[1]/directions[1]/sprites[1][hasCustomCollisionMask='true']/customCollisionMask[1]"/>
    <xsl:choose><xsl:when test="$mask">
    var factor = <xsl:if test="name='Player'">0.125 * </xsl:if>self.scale<xsl:if test="not($global)">_p<xsl:value-of select="$class"/></xsl:if>
    var collision = Rectangle.new().jinit_Rectangle_3(points.createXY_2(int(<xsl:value-of select="$mask/array[1]/x"/> * factor), int(<xsl:value-of select="$mask/array[1]/y"/> * factor)),
        int((<xsl:value-of select="$mask/array[3]/x"/> - <xsl:value-of select="$mask/array[1]/x"/>) * factor),
        int((<xsl:value-of select="$mask/array[4]/y"/> - <xsl:value-of select="$mask/array[1]/y"/>) * factor))
    </xsl:when><xsl:otherwise>
    var w = bounds.getWidth_0()
    var h = bounds.getHeight_0()
    var collision = Rectangle.new().jinit_Rectangle_3(points.createXY_2(int(w * 0.66), int(h * 0.66)), w * 3, h * 3)
    </xsl:otherwise></xsl:choose>
    var masks = [
<xsl:for-each select="animations">        J.jnewarray(<xsl:choose><xsl:when test="$sheet"><xsl:value-of select="count(directions[1]/sprites)"/></xsl:when><xsl:otherwise>360</xsl:otherwise></xsl:choose>, collision),
</xsl:for-each>    ]
    addRectangleArrayOfArrays_2(keys.<xsl:value-of select="$key"/>_ANIMATION_NAME, masks)
</xsl:if>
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
