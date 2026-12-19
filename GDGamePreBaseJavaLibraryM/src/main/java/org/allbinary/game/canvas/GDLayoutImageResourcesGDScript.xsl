<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources
extends SpecialAnimation

const jinterfaces_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = " "
const jclassname_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources"
var imageCopyUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = null
var imageScaleUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = null
var imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = null
var gdResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = null
var platformAssetManager_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = null
var animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = null
var </xsl:text><xsl:value-of select="$name0"/><xsl:text>ImageArrayList = null
var </xsl:text><xsl:value-of select="$name1"/><xsl:text>Rectangle = null
var </xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = null
var </xsl:text><xsl:value-of select="$name1"/><xsl:text>ResourceArray = null
var </xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle = null
var </xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = null
var </xsl:text><xsl:value-of select="$name2"/><xsl:text>ResourceArray = null
var </xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle = null
var </xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = null
var </xsl:text><xsl:value-of select="$name3"/><xsl:text>ResourceArray = null
var </xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle = null
var </xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = null
var </xsl:text><xsl:value-of select="$name4"/><xsl:text>ResourceArray = null
var </xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle = null
var </xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = null
var </xsl:text><xsl:value-of select="$name5"/><xsl:text>ResourceArray = null
var </xsl:text><xsl:value-of select="$name6"/><xsl:text>Rectangle = null
var </xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = null
var </xsl:text><xsl:value-of select="$name6"/><xsl:text>ResourceArray = null
var </xsl:text><xsl:value-of select="$name7"/><xsl:text>Rectangle = null
var </xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = null
var </xsl:text><xsl:value-of select="$name7"/><xsl:text>ResourceArray = null
var </xsl:text><xsl:value-of select="$name8"/><xsl:text>Rectangle = null
var </xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = null
var </xsl:text><xsl:value-of select="$name8"/><xsl:text>ResourceArray = null
var </xsl:text><xsl:value-of select="$name9"/><xsl:text>Rectangle = null
var </xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = null
var </xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceArray = null
var </xsl:text><xsl:value-of select="$name10"/><xsl:text>Rectangle = null
var </xsl:text><xsl:value-of select="$name11"/><xsl:text>Rectangle = null
var </xsl:text><xsl:value-of select="$name12"/><xsl:text>Rectangle = null
var </xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = null
var </xsl:text><xsl:value-of select="$name12"/><xsl:text>ResourceArray = null
var </xsl:text><xsl:value-of select="$name13"/><xsl:text>Rectangle = null
var </xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = null
var </xsl:text><xsl:value-of select="$name13"/><xsl:text>ResourceArray = null
var </xsl:text><xsl:value-of select="$name14"/><xsl:text>Rectangle = null
var </xsl:text><xsl:value-of select="$name15"/><xsl:text>Rectangle = null
var </xsl:text><xsl:value-of select="$name16"/><xsl:text>Rectangle = null
var </xsl:text><xsl:value-of select="$name16"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = null
var </xsl:text><xsl:value-of select="$name16"/><xsl:text>ResourceArray = null
static var instance = null
static func jget_instance():
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources()
    return instance
static func jset_instance(value):
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources()
    instance = value
    return value

static var jclinitstate_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = false
static func jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources():
    if jclinitstate_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources:
        return
    jclinitstate_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = true
    instance = NullUtil.getInstance_0().NULL_OBJECT

func jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources():
    self.imageCopyUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = ImageCopyUtil.getInstance_0()
    self.imageScaleUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = ImageScaleUtil.getInstance_0()
    self.imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = ImageCacheFactory.getInstance_0()
    self.gdResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = GDResources.getInstance_0()
    self.platformAssetManager_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = PlatformAssetManager.getInstance_0()
    self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.getInstance_0()
    self.</xsl:text><xsl:value-of select="$name0"/><xsl:text>ImageArrayList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

static func getInstanceOrCreate_0():
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources()
    if J.jsame(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.instance, NullUtil.getInstance_0().NULL_OBJECT):
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.instance = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.new().jinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.instance

static func getInstance_0():
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources()
    return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.instance

func getEnemyWidth_1(createIndex):
    return ((self.</xsl:text><xsl:value-of select="$name0"/><xsl:text>ImageArrayList.get_1(createIndex))[0].getWidth_0())

func getEnemyHeight_1(createIndex):
    return ((self.</xsl:text><xsl:value-of select="$name0"/><xsl:text>ImageArrayList.get_1(createIndex))[0].getHeight_0())

func </xsl:text><xsl:value-of select="$name1"/><xsl:text>Width_1(index):
    return self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[index].getWidth_0()

func </xsl:text><xsl:value-of select="$name1"/><xsl:text>Height_1(index):
    return self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[index].getHeight_0()

func </xsl:text><xsl:value-of select="$name2"/><xsl:text>Width_1(index):
    return self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[index].getWidth_0()

func </xsl:text><xsl:value-of select="$name2"/><xsl:text>Height_1(index):
    return self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[index].getHeight_0()

func </xsl:text><xsl:value-of select="$name3"/><xsl:text>Width_1(index):
    return self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[index].getWidth_0()

func </xsl:text><xsl:value-of select="$name3"/><xsl:text>Height_1(index):
    return self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[index].getHeight_0()

func </xsl:text><xsl:value-of select="$name4"/><xsl:text>Width_1(index):
    return self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[index].getWidth_0()

func </xsl:text><xsl:value-of select="$name4"/><xsl:text>Height_1(index):
    return self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[index].getHeight_0()

func </xsl:text><xsl:value-of select="$name5"/><xsl:text>Width_1(index):
    return self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[index].getWidth_0()

func </xsl:text><xsl:value-of select="$name5"/><xsl:text>Height_1(index):
    return self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[index].getHeight_0()

func </xsl:text><xsl:value-of select="$name6"/><xsl:text>Width_1(index):
    return self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[index].getWidth_0()

func </xsl:text><xsl:value-of select="$name6"/><xsl:text>Height_1(index):
    return self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[index].getHeight_0()

func </xsl:text><xsl:value-of select="$name7"/><xsl:text>Width_1(index):
    return self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[index].getWidth_0()

func </xsl:text><xsl:value-of select="$name7"/><xsl:text>Height_1(index):
    return self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[index].getHeight_0()

func </xsl:text><xsl:value-of select="$name8"/><xsl:text>Width_1(index):
    return self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[index].getWidth_0()

func </xsl:text><xsl:value-of select="$name8"/><xsl:text>Height_1(index):
    return self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[index].getHeight_0()

func </xsl:text><xsl:value-of select="$name9"/><xsl:text>Width_1(index):
    return self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[index].getWidth_0()

func </xsl:text><xsl:value-of select="$name9"/><xsl:text>Height_1(index):
    return self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[index].getHeight_0()

func </xsl:text><xsl:value-of select="$name12"/><xsl:text>Width_1(index):
    return self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[index].getWidth_0()

func </xsl:text><xsl:value-of select="$name12"/><xsl:text>Height_1(index):
    return self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[index].getHeight_0()

func </xsl:text><xsl:value-of select="$name13"/><xsl:text>Width_1(index):
    return self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[index].getWidth_0()

func </xsl:text><xsl:value-of select="$name13"/><xsl:text>Height_1(index):
    return self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[index].getHeight_0()

func </xsl:text><xsl:value-of select="$name16"/><xsl:text>Width_1(index):
    return self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[index].getWidth_0()

func </xsl:text><xsl:value-of select="$name16"/><xsl:text>Height_1(index):
    return self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[index].getHeight_0()

func jinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources_0():
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources()
    super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance_0())
    self.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.logUtil.putF_3(self.commonStrings.CONSTRUCTOR, self, self.commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var pointFactory = PointFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var hashTable = self.imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.getHashtableP_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var scale = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance_0().scale
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var scaleLayout = 1
    var scaleTouchButtons = 1.0
    var size = 0
    self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ResourceArray = [self.gdResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.A18_25_SPACE_SHIPS_05]
    var </xsl:text><xsl:value-of select="$name1"/><xsl:text>Image0 = self.imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.getWithKey_1(self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ResourceArray[0])
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = [</xsl:text><xsl:value-of select="$name1"/><xsl:text>Image0]
    hashTable.put_2(self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.INVADER1_IMAGE_ARRAY_NAME, self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>Rectangle = Rectangle.new().jinit_Rectangle_3(pointFactory.ZERO_ZERO, self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[0].getWidth_0(), self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[0].getHeight_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>ResourceArray = [self.gdResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.A18_25_SPACE_SHIPS_29]
    var </xsl:text><xsl:value-of select="$name2"/><xsl:text>Image0 = self.imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.getWithKey_1(self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>ResourceArray[0])
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = [</xsl:text><xsl:value-of select="$name2"/><xsl:text>Image0]
    hashTable.put_2(self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.INVADER2_IMAGE_ARRAY_NAME, self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle = Rectangle.new().jinit_Rectangle_3(pointFactory.ZERO_ZERO, self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[0].getWidth_0(), self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[0].getHeight_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>ResourceArray = [self.gdResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.A18_25_SPACE_SHIPS_44]
    var </xsl:text><xsl:value-of select="$name3"/><xsl:text>Image0 = self.imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.getWithKey_1(self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>ResourceArray[0])
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = [</xsl:text><xsl:value-of select="$name3"/><xsl:text>Image0]
    hashTable.put_2(self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.INVADER3_IMAGE_ARRAY_NAME, self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle = Rectangle.new().jinit_Rectangle_3(pointFactory.ZERO_ZERO, self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[0].getWidth_0(), self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[0].getHeight_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>ResourceArray = [self.gdResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.PLAYER_18_25_SPACE_SHIPS_46]
    var </xsl:text><xsl:value-of select="$name4"/><xsl:text>Image0 = self.imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.getWithKey_1(self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>ResourceArray[0])
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = [</xsl:text><xsl:value-of select="$name4"/><xsl:text>Image0]
    hashTable.put_2(self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.SHIP_IMAGE_ARRAY_NAME, self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle = Rectangle.new().jinit_Rectangle_3(pointFactory.ZERO_ZERO, self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[0].getWidth_0(), self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[0].getHeight_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>ResourceArray = [self.gdResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.BG_2]
    var </xsl:text><xsl:value-of select="$name5"/><xsl:text>Image0 = self.imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.getWithKey_1(self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>ResourceArray[0])
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = [</xsl:text><xsl:value-of select="$name5"/><xsl:text>Image0]
    hashTable.put_2(self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.BACKGROUND_IMAGE_ARRAY_NAME, self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle = Rectangle.new().jinit_Rectangle_3(pointFactory.ZERO_ZERO, self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[0].getWidth_0(), self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[0].getHeight_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>ResourceArray = [self.gdResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.LASER]
    var </xsl:text><xsl:value-of select="$name6"/><xsl:text>Image0 = self.imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.getWithKey_1(self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>ResourceArray[0])
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = [</xsl:text><xsl:value-of select="$name6"/><xsl:text>Image0]
    hashTable.put_2(self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.BULLET_IMAGE_ARRAY_NAME, self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>Rectangle = Rectangle.new().jinit_Rectangle_3(pointFactory.ZERO_ZERO, self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[0].getWidth_0(), self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[0].getHeight_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>ResourceArray = [self.gdResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.LEFT]
    var </xsl:text><xsl:value-of select="$name7"/><xsl:text>Image0 = self.imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.getWithKey_1(self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>ResourceArray[0])
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = [</xsl:text><xsl:value-of select="$name7"/><xsl:text>Image0]
    hashTable.put_2(self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.LEFT_IMAGE_ARRAY_NAME, self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>Rectangle = Rectangle.new().jinit_Rectangle_3(pointFactory.ZERO_ZERO, self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[0].getWidth_0(), self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[0].getHeight_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>ResourceArray = [self.gdResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.RIGHT]
    var </xsl:text><xsl:value-of select="$name8"/><xsl:text>Image0 = self.imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.getWithKey_1(self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>ResourceArray[0])
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = [</xsl:text><xsl:value-of select="$name8"/><xsl:text>Image0]
    hashTable.put_2(self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.RIGHT_IMAGE_ARRAY_NAME, self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>Rectangle = Rectangle.new().jinit_Rectangle_3(pointFactory.ZERO_ZERO, self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[0].getWidth_0(), self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[0].getHeight_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceArray = [self.gdResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.FIRE]
    var </xsl:text><xsl:value-of select="$name9"/><xsl:text>Image0 = self.imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.getWithKey_1(self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceArray[0])
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = [</xsl:text><xsl:value-of select="$name9"/><xsl:text>Image0]
    hashTable.put_2(self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.FIRE_IMAGE_ARRAY_NAME, self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>Rectangle = Rectangle.new().jinit_Rectangle_3(pointFactory.ZERO_ZERO, self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[0].getWidth_0(), self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[0].getHeight_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>Rectangle = Rectangle.new().jinit_Rectangle_3(pointFactory.ZERO_ZERO, 0, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>Rectangle = Rectangle.new().jinit_Rectangle_3(pointFactory.ZERO_ZERO, 0, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>ResourceArray = [self.gdResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.SPACESTATION_002]
    var </xsl:text><xsl:value-of select="$name12"/><xsl:text>Image0 = self.imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.getWithKey_1(self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>ResourceArray[0])
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = [</xsl:text><xsl:value-of select="$name12"/><xsl:text>Image0]
    hashTable.put_2(self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.</xsl:text><xsl:value-of select="$name12"/><xsl:text>_IMAGE_ARRAY_NAME, self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>Rectangle = Rectangle.new().jinit_Rectangle_3(pointFactory.ZERO_ZERO, self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[0].getWidth_0(), self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[0].getHeight_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>ResourceArray = [self.gdResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.BOMB]
    var </xsl:text><xsl:value-of select="$name13"/><xsl:text>Image0 = self.imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.getWithKey_1(self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>ResourceArray[0])
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = [</xsl:text><xsl:value-of select="$name13"/><xsl:text>Image0]
    hashTable.put_2(self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.BOMB_IMAGE_ARRAY_NAME, self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>Rectangle = Rectangle.new().jinit_Rectangle_3(pointFactory.ZERO_ZERO, self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[0].getWidth_0(), self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[0].getHeight_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>Rectangle = Rectangle.new().jinit_Rectangle_3(pointFactory.ZERO_ZERO, 0, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>Rectangle = Rectangle.new().jinit_Rectangle_3(pointFactory.ZERO_ZERO, 0, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>ResourceArray = [self.gdResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.BASE]
    var </xsl:text><xsl:value-of select="$name16"/><xsl:text>Image0 = self.imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.getWithKey_1(self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>ResourceArray[0])
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = [</xsl:text><xsl:value-of select="$name16"/><xsl:text>Image0]
    hashTable.put_2(self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.BASE_IMAGE_ARRAY_NAME, self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>Rectangle = Rectangle.new().jinit_Rectangle_3(pointFactory.ZERO_ZERO, self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[0].getWidth_0(), self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[0].getHeight_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name0"/><xsl:text>ImageArrayList.add_1(self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name0"/><xsl:text>ImageArrayList.add_1(self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name0"/><xsl:text>ImageArrayList.add_1(self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)
    if JThrowable.any_pending and JThrowable.pending != null: return self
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
class_name GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources
extends SpecialAnimation

const jinterfaces_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = " "
const jclassname_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources"
var imageCopyUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = null
var imageScaleUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = null
var imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = null
var gdResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = null
var platformAssetManager_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = null
var animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = null
var </xsl:text><xsl:value-of select="$name1"/><xsl:text>Rectangle = null
var </xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = null
var </xsl:text><xsl:value-of select="$name1"/><xsl:text>ResourceArray = null
var </xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle = null
var </xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle = null
var </xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle = null
var </xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle = null
static var instance = null
static func jget_instance():
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources()
    return instance
static func jset_instance(value):
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources()
    instance = value
    return value

static var jclinitstate_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = false
static func jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources():
    if jclinitstate_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources:
        return
    jclinitstate_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = true
    instance = NullUtil.getInstance_0().NULL_OBJECT

func jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources():
    self.imageCopyUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = ImageCopyUtil.getInstance_0()
    self.imageScaleUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = ImageScaleUtil.getInstance_0()
    self.imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = ImageCacheFactory.getInstance_0()
    self.gdResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = GDResources.getInstance_0()
    self.platformAssetManager_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = PlatformAssetManager.getInstance_0()
    self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.getInstance_0()
    return self

static func getInstanceOrCreate_0():
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources()
    if J.jsame(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.instance, NullUtil.getInstance_0().NULL_OBJECT):
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.instance = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.new().jinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.instance

static func getInstance_0():
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources()
    return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.instance

func </xsl:text><xsl:value-of select="$name1"/><xsl:text>Width_1(index):
    return self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[index].getWidth_0()

func </xsl:text><xsl:value-of select="$name1"/><xsl:text>Height_1(index):
    return self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[index].getHeight_0()

func jinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources_0():
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources()
    super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance_0())
    self.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.logUtil.putF_3(self.commonStrings.CONSTRUCTOR, self, self.commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var pointFactory = PointFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var hashTable = self.imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.getHashtableP_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var scale = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance_0().scale
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var scaleLayout = 1
    var scaleTouchButtons = GDConfig.getInstance_0().getGameScale_3(1.0, 1.0, 1.0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var size = 0
    self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ResourceArray = [self.gdResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.BG_2]
    var </xsl:text><xsl:value-of select="$name1"/><xsl:text>Image0 = self.imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.getWithKey_1(self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ResourceArray[0])
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = [</xsl:text><xsl:value-of select="$name1"/><xsl:text>Image0]
    hashTable.put_2(self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.BACKGROUND_IMAGE_ARRAY_NAME, self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>Rectangle = Rectangle.new().jinit_Rectangle_3(pointFactory.ZERO_ZERO, self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[0].getWidth_0(), self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[0].getHeight_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle = Rectangle.new().jinit_Rectangle_3(pointFactory.ZERO_ZERO, 0, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle = Rectangle.new().jinit_Rectangle_3(pointFactory.ZERO_ZERO, 0, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle = Rectangle.new().jinit_Rectangle_3(pointFactory.ZERO_ZERO, 0, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle = Rectangle.new().jinit_Rectangle_3(pointFactory.ZERO_ZERO, 0, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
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
<xsl:variable name="name0" select="$scene/objectsGroups[1]/name"/>
<xsl:variable name="name1" select="$scene/objects[1]/name"/>
<xsl:variable name="name2" select="$scene/objects[2]/name"/>
<xsl:variable name="name3" select="$scene/objects[3]/name"/>
<xsl:variable name="name4" select="$scene/objects[4]/name"/>
<xsl:variable name="name5" select="$scene/objects[5]/name"/>
<xsl:variable name="name6" select="$scene/objects[6]/name"/>
<xsl:variable name="name7" select="$scene/objects[7]/name"/>
<xsl:variable name="name8" select="$scene/objects[8]/name"/>
<xsl:variable name="name9" select="$scene/objects[9]/name"/>
<xsl:variable name="name10" select="$scene/objects[10]/name"/>
<xsl:variable name="name11" select="$scene/objects[11]/name"/>
<xsl:variable name="name12" select="$scene/objects[12]/name"/>
<xsl:variable name="name13" select="$scene/objects[13]/name"/>
<xsl:variable name="name14" select="$scene/objects[14]/name"/>
<xsl:variable name="name15" select="$scene/objects[15]/name"/>
<xsl:variable name="name16" select="$scene/objects[16]/name"/>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
