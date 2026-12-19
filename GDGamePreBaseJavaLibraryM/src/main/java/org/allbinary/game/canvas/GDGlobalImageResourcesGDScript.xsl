<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDGlobalSpecialAnimationImageResources
extends SpecialAnimation

const jinterfaces_GDGlobalSpecialAnimationImageResources = " "
const jclassname_GDGlobalSpecialAnimationImageResources = "org.allbinary.game.canvas.GDGlobalSpecialAnimationImageResources"
var imageCopyUtil_pGDGlobalSpecialAnimationImageResources = null
var imageScaleUtil_pGDGlobalSpecialAnimationImageResources = null
var imageCache_pGDGlobalSpecialAnimationImageResources = null
var gdResources_pGDGlobalSpecialAnimationImageResources = null
var animationInterfaceFactoryInterfaceFactory_pGDGlobalSpecialAnimationImageResources = null
var platformAssetManager_pGDGlobalSpecialAnimationImageResources = null
static var instance = null
static func jget_instance():
    jclinit_GDGlobalSpecialAnimationImageResources()
    return instance
static func jset_instance(value):
    jclinit_GDGlobalSpecialAnimationImageResources()
    instance = value
    return value

static var jclinitstate_GDGlobalSpecialAnimationImageResources = false
static func jclinit_GDGlobalSpecialAnimationImageResources():
    if jclinitstate_GDGlobalSpecialAnimationImageResources:
        return
    jclinitstate_GDGlobalSpecialAnimationImageResources = true
    instance = NullUtil.getInstance_0().NULL_OBJECT

func jfields_GDGlobalSpecialAnimationImageResources():
    self.imageCopyUtil_pGDGlobalSpecialAnimationImageResources = ImageCopyUtil.getInstance_0()
    self.imageScaleUtil_pGDGlobalSpecialAnimationImageResources = ImageScaleUtil.getInstance_0()
    self.imageCache_pGDGlobalSpecialAnimationImageResources = ImageCacheFactory.getInstance_0()
    self.gdResources_pGDGlobalSpecialAnimationImageResources = GDResources.getInstance_0()
    self.animationInterfaceFactoryInterfaceFactory_pGDGlobalSpecialAnimationImageResources = GDGlobalSpecialAnimationResources.getInstance_0()
    self.platformAssetManager_pGDGlobalSpecialAnimationImageResources = PlatformAssetManager.getInstance_0()
    return self

static func getInstanceOrCreate_0():
    jclinit_GDGlobalSpecialAnimationImageResources()
    if J.jsame(GDGlobalSpecialAnimationImageResources.instance, NullUtil.getInstance_0().NULL_OBJECT):
        GDGlobalSpecialAnimationImageResources.instance = GDGlobalSpecialAnimationImageResources.new().jinit_GDGlobalSpecialAnimationImageResources_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return GDGlobalSpecialAnimationImageResources.instance

static func getInstance_0():
    jclinit_GDGlobalSpecialAnimationImageResources()
    return GDGlobalSpecialAnimationImageResources.instance

func jinit_GDGlobalSpecialAnimationImageResources_0():
    jclinit_GDGlobalSpecialAnimationImageResources()
    super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance_0())
    self.jfields_GDGlobalSpecialAnimationImageResources()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.logUtil.putF_3(self.commonStrings.CONSTRUCTOR, self, self.commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var pointFactory = PointFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var hashTable = self.imageCache_pGDGlobalSpecialAnimationImageResources.getHashtableP_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var scale = GDConfig.getInstance_0().getGameScale_3(1.0, 1.0, 1.0)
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
<xsl:call-template name="part0"/></xsl:template></xsl:stylesheet>
