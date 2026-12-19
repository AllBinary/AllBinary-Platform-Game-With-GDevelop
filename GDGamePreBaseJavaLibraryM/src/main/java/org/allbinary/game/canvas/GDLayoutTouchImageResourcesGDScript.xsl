<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources
extends SpecialAnimation

const jinterfaces_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources = " "
const jclassname_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources"
var imageCopyUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources = null
var imageScaleUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources = null
var imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources = null
var gdResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources = null
var animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources = null
static var instance = null
static func jget_instance():
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources()
    return instance
static func jset_instance(value):
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources()
    instance = value
    return value

static var jclinitstate_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources = false
static func jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources():
    if jclinitstate_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources:
        return
    jclinitstate_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources = true
    instance = NullUtil.getInstance_0().NULL_OBJECT

func jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources():
    self.imageCopyUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources = ImageCopyUtil.getInstance_0()
    self.imageScaleUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources = ImageScaleUtil.getInstance_0()
    self.imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources = ImageCacheFactory.getInstance_0()
    self.gdResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources = GDResources.getInstance_0()
    self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.getInstance_0()
    return self

static func getInstanceOrCreate_0():
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources()
    if J.jsame(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.instance, NullUtil.getInstance_0().NULL_OBJECT):
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.instance = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.new().jinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.instance

static func getInstance_0():
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources()
    return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.instance

func jinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources_0():
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources()
    super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance_0())
    self.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.logUtil.putF_3(self.commonStrings.CONSTRUCTOR, self, self.commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var pointFactory = PointFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var hashTable = self.imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.getHashtableP_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var scale = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance_0().scale
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var scaleLayout = 1
    var scaleTouchButtons = 1.0
    var size = 0
    return self

func validateSprites_3(name, resourceArray, imageArray):
    var commonSeps = CommonSeps.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = J.jlen(imageArray)
    var image = null
    if true:
        var index = 0
        while (index &lt; size):
            image = imageArray[index]
            if ((image.getWidth_0() &gt; image.getHeight_0()) and (J.jrem(image.getWidth_0(), image.getHeight_0()) != 0)):
                self.logUtil.put_4(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().appendint_1(index).append_1(name).appendint_1(image.getWidth_0()).append_1(commonSeps.COLON).appendint_1(image.getHeight_0())), self, self.commonStrings.PROCESS, Exception.new().jinit_Exception_0())
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources
extends SpecialAnimation

const jinterfaces_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources = " "
const jclassname_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources"
var imageCopyUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources = null
var imageScaleUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources = null
var imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources = null
var gdResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources = null
var animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources = null
static var instance = null
static func jget_instance():
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources()
    return instance
static func jset_instance(value):
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources()
    instance = value
    return value

static var jclinitstate_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources = false
static func jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources():
    if jclinitstate_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources:
        return
    jclinitstate_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources = true
    instance = NullUtil.getInstance_0().NULL_OBJECT

func jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources():
    self.imageCopyUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources = ImageCopyUtil.getInstance_0()
    self.imageScaleUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources = ImageScaleUtil.getInstance_0()
    self.imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources = ImageCacheFactory.getInstance_0()
    self.gdResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources = GDResources.getInstance_0()
    self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.getInstance_0()
    return self

static func getInstanceOrCreate_0():
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources()
    if J.jsame(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.instance, NullUtil.getInstance_0().NULL_OBJECT):
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.instance = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.new().jinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.instance

static func getInstance_0():
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources()
    return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.instance

func jinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources_0():
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources()
    super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance_0())
    self.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.logUtil.putF_3(self.commonStrings.CONSTRUCTOR, self, self.commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var pointFactory = PointFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var hashTable = self.imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.getHashtableP_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var scale = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance_0().scale
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var scaleLayout = 1
    var scaleTouchButtons = GDConfig.getInstance_0().getGameScale_3(1.0, 1.0, 1.0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var size = 0
    return self

func validateSprites_3(name, resourceArray, imageArray):
    var commonSeps = CommonSeps.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = J.jlen(imageArray)
    var image = null
    if true:
        var index = 0
        while (index &lt; size):
            image = imageArray[index]
            if ((image.getWidth_0() &gt; image.getHeight_0()) and (J.jrem(image.getWidth_0(), image.getHeight_0()) != 0)):
                self.logUtil.put_4(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().appendint_1(index).append_1(name).appendint_1(image.getWidth_0()).append_1(commonSeps.COLON).appendint_1(image.getHeight_0())), self, self.commonStrings.PROCESS, Exception.new().jinit_Exception_0())
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

</xsl:text></xsl:template>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
