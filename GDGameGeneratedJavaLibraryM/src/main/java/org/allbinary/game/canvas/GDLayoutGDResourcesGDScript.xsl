<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources
extends SpecialAnimation

const jinterfaces_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = " "
const jclassname_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources"
var pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = null
var basicColorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = null
var smallBasicColorCacheFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = null
var globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = null
var specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = null
var animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = null
var </xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerFactoryList = null
var </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = null
var </xsl:text><xsl:value-of select="$name1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = null
var </xsl:text><xsl:value-of select="$name1"/><xsl:text>LayerInfo = null
var </xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleArrayOfArrays = null
var </xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = null
var </xsl:text><xsl:value-of select="$name2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = null
var </xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo = null
var </xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleArrayOfArrays = null
var </xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = null
var </xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = null
var </xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo = null
var </xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays = null
var </xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = null
var </xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = null
var </xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo = null
var </xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays = null
var </xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = null
var </xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = null
var </xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo = null
var </xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays = null
var </xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = null
var </xsl:text><xsl:value-of select="$name6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = null
var </xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo = null
var </xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleArrayOfArrays = null
var </xsl:text><xsl:value-of select="$name7"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = null
var </xsl:text><xsl:value-of select="$name7"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = null
var </xsl:text><xsl:value-of select="$name7"/><xsl:text>LayerInfo = null
var </xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleArrayOfArrays = null
var </xsl:text><xsl:value-of select="$name8"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = null
var </xsl:text><xsl:value-of select="$name8"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = null
var </xsl:text><xsl:value-of select="$name8"/><xsl:text>LayerInfo = null
var </xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleArrayOfArrays = null
var </xsl:text><xsl:value-of select="$name9"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = null
var </xsl:text><xsl:value-of select="$name9"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = null
var </xsl:text><xsl:value-of select="$name9"/><xsl:text>LayerInfo = null
var </xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleArrayOfArrays = null
var </xsl:text><xsl:value-of select="$name10"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = null
var </xsl:text><xsl:value-of select="$name10"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = null
var </xsl:text><xsl:value-of select="$name10"/><xsl:text>LayerInfo = null
var </xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleArrayOfArrays = null
var </xsl:text><xsl:value-of select="$name11"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = null
var </xsl:text><xsl:value-of select="$name11"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = null
var </xsl:text><xsl:value-of select="$name11"/><xsl:text>LayerInfo = null
var </xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleArrayOfArrays = null
var </xsl:text><xsl:value-of select="$name12"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = null
var </xsl:text><xsl:value-of select="$name12"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = null
var </xsl:text><xsl:value-of select="$name12"/><xsl:text>LayerInfo = null
var </xsl:text><xsl:value-of select="$name12"/><xsl:text>RectangleArrayOfArrays = null
var </xsl:text><xsl:value-of select="$name13"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = null
var </xsl:text><xsl:value-of select="$name13"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = null
var </xsl:text><xsl:value-of select="$name13"/><xsl:text>LayerInfo = null
var </xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleArrayOfArrays = null
var </xsl:text><xsl:value-of select="$name14"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = null
var </xsl:text><xsl:value-of select="$name14"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = null
var </xsl:text><xsl:value-of select="$name14"/><xsl:text>LayerInfo = null
var </xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleArrayOfArrays = null
var </xsl:text><xsl:value-of select="$name15"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = null
var </xsl:text><xsl:value-of select="$name15"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = null
var </xsl:text><xsl:value-of select="$name15"/><xsl:text>LayerInfo = null
var </xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleArrayOfArrays = null
var </xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = null
var </xsl:text><xsl:value-of select="$name16"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = null
var </xsl:text><xsl:value-of select="$name16"/><xsl:text>LayerInfo = null
var </xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleArrayOfArrays = null
var </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerFactory = null
var </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactory = null
var </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory = null
var </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory = null
var </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory = null
var </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerFactory = null
var </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerFactory = null
var </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerFactory = null
var </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerFactory = null
var </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerFactory = null
var </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerFactory = null
var </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerFactory = null
var </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerFactory = null
var </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerFactory = null
var </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerFactory = null
var </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerFactory = null
static var instance = null
static func jget_instance():
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources()
    return instance
static func jset_instance(value):
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources()
    instance = value
    return value

static var jclinitstate_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = false
static func jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources():
    if jclinitstate_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:
        return
    jclinitstate_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = true
    instance = NullUtil.getInstance_0().NULL_OBJECT

func jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources():
    self.pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = PointFactory.getInstance_0()
    self.basicColorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = BasicColorUtil.getInstance_0()
    self.smallBasicColorCacheFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = SmallBasicColorCacheFactory.getInstance_0()
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance_0()
    self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.getInstance_0()
    self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.new().jinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_0()
    self.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerFactoryList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.jget_NULL_GD_GAME_LAYER_FACTORY()
    self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.jget_NULL_GD_GAME_LAYER_FACTORY()
    self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.jget_NULL_GD_GAME_LAYER_FACTORY()
    self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.jget_NULL_GD_GAME_LAYER_FACTORY()
    self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.jget_NULL_GD_GAME_LAYER_FACTORY()
    self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.jget_NULL_GD_GAME_LAYER_FACTORY()
    self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.jget_NULL_GD_GAME_LAYER_FACTORY()
    self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.jget_NULL_GD_GAME_LAYER_FACTORY()
    self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.jget_NULL_GD_GAME_LAYER_FACTORY()
    self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.jget_NULL_GD_GAME_LAYER_FACTORY()
    self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.jget_NULL_GD_GAME_LAYER_FACTORY()
    self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.jget_NULL_GD_GAME_LAYER_FACTORY()
    self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.jget_NULL_GD_GAME_LAYER_FACTORY()
    self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.jget_NULL_GD_GAME_LAYER_FACTORY()
    self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.jget_NULL_GD_GAME_LAYER_FACTORY()
    self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.jget_NULL_GD_GAME_LAYER_FACTORY()
    return self

static func getInstanceOrCreate_0():
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources()
    if J.jsame(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.instance, NullUtil.getInstance_0().NULL_OBJECT):
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.instance = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.new().jinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.instance

static func getInstance_0():
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources()
    return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.instance

func jinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_0():
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources()
    super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance_0())
    self.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var scale = GDConfig.getInstance_0().getScaleThreed_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance_0().scale)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.init_1(0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var colorAsInt = 0
    var basicColor = null
    var size = 0
    var animationInterfaceFactoryInterfaceComposite1 = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getBasicAnimationInterfaceFactoryInstance_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.INVADER1_ANIMATION_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite1.getAnimationInterfaceFactoryInterfaceArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var baseAnimationInterfaceFactoryInterfaceComposite1 = (self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getBasicAnimationInterfaceFactoryInstance_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.INVADER1_PROCEDURAL_ANIMATION_NAME))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite1.getBasicAnimationInterfaceFactoryInterfaceArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>LayerInfo = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getRectangle_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.INVADER1_RECTANGLE_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getRectangleArrayOfArrays_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.INVADER1_ANIMATION_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var </xsl:text><xsl:value-of select="$name1"/><xsl:text>BehaviorList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerFactory = GDCustomGameLayerFactory.new().jinit_GDCustomGameLayerFactory_10(NullAnimationFactory.getFactoryInstance_0(), self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerDestroyedList, [self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GroupInterface, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GroupInterface], </xsl:text><xsl:value-of select="$name1"/><xsl:text>BehaviorList, self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>LayerInfo, self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var animationInterfaceFactoryInterfaceComposite2 = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getBasicAnimationInterfaceFactoryInstance_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.INVADER2_ANIMATION_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite2.getAnimationInterfaceFactoryInterfaceArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var baseAnimationInterfaceFactoryInterfaceComposite2 = (self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getBasicAnimationInterfaceFactoryInstance_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.INVADER2_PROCEDURAL_ANIMATION_NAME))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite2.getBasicAnimationInterfaceFactoryInterfaceArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getRectangle_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.INVADER2_RECTANGLE_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getRectangleArrayOfArrays_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.INVADER2_ANIMATION_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var </xsl:text><xsl:value-of select="$name2"/><xsl:text>BehaviorList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactory = GDCustomGameLayerFactory.new().jinit_GDCustomGameLayerFactory_10(NullAnimationFactory.getFactoryInstance_0(), self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList, [self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GroupInterface, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface], </xsl:text><xsl:value-of select="$name2"/><xsl:text>BehaviorList, self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo, self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var animationInterfaceFactoryInterfaceComposite3 = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getBasicAnimationInterfaceFactoryInstance_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.INVADER3_ANIMATION_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite3.getAnimationInterfaceFactoryInterfaceArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var baseAnimationInterfaceFactoryInterfaceComposite3 = (self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getBasicAnimationInterfaceFactoryInstance_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.INVADER3_PROCEDURAL_ANIMATION_NAME))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite3.getBasicAnimationInterfaceFactoryInterfaceArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getRectangle_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.INVADER3_RECTANGLE_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getRectangleArrayOfArrays_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.INVADER3_ANIMATION_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var </xsl:text><xsl:value-of select="$name3"/><xsl:text>BehaviorList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory = GDCustomGameLayerFactory.new().jinit_GDCustomGameLayerFactory_10(NullAnimationFactory.getFactoryInstance_0(), self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList, [self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GroupInterface, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface], </xsl:text><xsl:value-of select="$name3"/><xsl:text>BehaviorList, self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo, self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var animationInterfaceFactoryInterfaceComposite4 = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getBasicAnimationInterfaceFactoryInstance_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.SHIP_ANIMATION_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite4.getAnimationInterfaceFactoryInterfaceArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var baseAnimationInterfaceFactoryInterfaceComposite4 = (self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getBasicAnimationInterfaceFactoryInstance_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.SHIP_PROCEDURAL_ANIMATION_NAME))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite4.getBasicAnimationInterfaceFactoryInterfaceArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getRectangle_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.SHIP_RECTANGLE_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getRectangleArrayOfArrays_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.SHIP_ANIMATION_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var </xsl:text><xsl:value-of select="$name4"/><xsl:text>BehaviorList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory = GDCustomGameLayerFactory.new().jinit_GDCustomGameLayerFactory_10(NullAnimationFactory.getFactoryInstance_0(), self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList, [self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface], </xsl:text><xsl:value-of select="$name4"/><xsl:text>BehaviorList, self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo, self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var animationInterfaceFactoryInterfaceComposite5 = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getBasicAnimationInterfaceFactoryInstance_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.BACKGROUND_ANIMATION_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite5.getAnimationInterfaceFactoryInterfaceArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var baseAnimationInterfaceFactoryInterfaceComposite5 = (self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getBasicAnimationInterfaceFactoryInstance_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.BACKGROUND_PROCEDURAL_ANIMATION_NAME))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite5.getBasicAnimationInterfaceFactoryInterfaceArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getRectangle_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.BACKGROUND_RECTANGLE_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getRectangleArrayOfArrays_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.BACKGROUND_ANIMATION_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var </xsl:text><xsl:value-of select="$name5"/><xsl:text>BehaviorList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory = GDCustomGameLayerFactory.new().jinit_GDCustomGameLayerFactory_10(NullAnimationFactory.getFactoryInstance_0(), self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList, [self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface], </xsl:text><xsl:value-of select="$name5"/><xsl:text>BehaviorList, self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo, self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var animationInterfaceFactoryInterfaceComposite6 = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getBasicAnimationInterfaceFactoryInstance_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.BULLET_ANIMATION_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite6.getAnimationInterfaceFactoryInterfaceArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var baseAnimationInterfaceFactoryInterfaceComposite6 = (self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getBasicAnimationInterfaceFactoryInstance_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.BULLET_PROCEDURAL_ANIMATION_NAME))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite6.getBasicAnimationInterfaceFactoryInterfaceArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getRectangle_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.BULLET_RECTANGLE_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getRectangleArrayOfArrays_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.BULLET_ANIMATION_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var </xsl:text><xsl:value-of select="$name6"/><xsl:text>BehaviorList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerFactory = GDCustomGameLayerFactory.new().jinit_GDCustomGameLayerFactory_10(NullAnimationFactory.getFactoryInstance_0(), self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList, [self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GroupInterface], </xsl:text><xsl:value-of select="$name6"/><xsl:text>BehaviorList, self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo, self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var animationInterfaceFactoryInterfaceComposite7 = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getBasicAnimationInterfaceFactoryInstance_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.LEFT_ANIMATION_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite7.getAnimationInterfaceFactoryInterfaceArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var baseAnimationInterfaceFactoryInterfaceComposite7 = (self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getBasicAnimationInterfaceFactoryInstance_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.LEFT_PROCEDURAL_ANIMATION_NAME))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite7.getBasicAnimationInterfaceFactoryInterfaceArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>LayerInfo = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getRectangle_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.LEFT_RECTANGLE_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getRectangleArrayOfArrays_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.LEFT_ANIMATION_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var </xsl:text><xsl:value-of select="$name7"/><xsl:text>BehaviorList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerFactory = GDCustomGameLayerFactory.new().jinit_GDCustomGameLayerFactory_10(NullAnimationFactory.getFactoryInstance_0(), self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerDestroyedList, [self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GroupInterface], </xsl:text><xsl:value-of select="$name7"/><xsl:text>BehaviorList, self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>LayerInfo, self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var animationInterfaceFactoryInterfaceComposite8 = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getBasicAnimationInterfaceFactoryInstance_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.RIGHT_ANIMATION_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite8.getAnimationInterfaceFactoryInterfaceArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var baseAnimationInterfaceFactoryInterfaceComposite8 = (self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getBasicAnimationInterfaceFactoryInstance_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.RIGHT_PROCEDURAL_ANIMATION_NAME))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite8.getBasicAnimationInterfaceFactoryInterfaceArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>LayerInfo = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getRectangle_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.RIGHT_RECTANGLE_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getRectangleArrayOfArrays_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.RIGHT_ANIMATION_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var </xsl:text><xsl:value-of select="$name8"/><xsl:text>BehaviorList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerFactory = GDCustomGameLayerFactory.new().jinit_GDCustomGameLayerFactory_10(NullAnimationFactory.getFactoryInstance_0(), self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerDestroyedList, [self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GroupInterface], </xsl:text><xsl:value-of select="$name8"/><xsl:text>BehaviorList, self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>LayerInfo, self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var animationInterfaceFactoryInterfaceComposite9 = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getBasicAnimationInterfaceFactoryInstance_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.FIRE_ANIMATION_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite9.getAnimationInterfaceFactoryInterfaceArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var baseAnimationInterfaceFactoryInterfaceComposite9 = (self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getBasicAnimationInterfaceFactoryInstance_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.FIRE_PROCEDURAL_ANIMATION_NAME))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite9.getBasicAnimationInterfaceFactoryInterfaceArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>LayerInfo = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getRectangle_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.FIRE_RECTANGLE_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getRectangleArrayOfArrays_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.FIRE_ANIMATION_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var </xsl:text><xsl:value-of select="$name9"/><xsl:text>BehaviorList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerFactory = GDCustomGameLayerFactory.new().jinit_GDCustomGameLayerFactory_10(NullAnimationFactory.getFactoryInstance_0(), self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerDestroyedList, [self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GroupInterface], </xsl:text><xsl:value-of select="$name9"/><xsl:text>BehaviorList, self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>LayerInfo, self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var animationInterfaceFactoryInterfaceComposite10 = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getBasicAnimationInterfaceFactoryInstance_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.SCORETEXT_ANIMATION_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite10.getAnimationInterfaceFactoryInterfaceArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var baseAnimationInterfaceFactoryInterfaceComposite10 = (self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getBasicAnimationInterfaceFactoryInstance_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.SCORETEXT_PROCEDURAL_ANIMATION_NAME))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite10.getBasicAnimationInterfaceFactoryInterfaceArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>LayerInfo = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getRectangle_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.SCORETEXT_RECTANGLE_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getRectangleArrayOfArrays_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.SCORETEXT_ANIMATION_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var </xsl:text><xsl:value-of select="$name10"/><xsl:text>BehaviorList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    colorAsInt = self.basicColorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getARGB_4(255, 255, 255, 255)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    basicColor = self.smallBasicColorCacheFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getAndOrCreate_1(colorAsInt)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var </xsl:text><xsl:value-of select="$name10"/><xsl:text>CustomTextAnimationFactory = self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>AnimationInterfaceFactoryInterfaceArray[0]
    </xsl:text><xsl:value-of select="$name10"/><xsl:text>CustomTextAnimationFactory.basicColor = basicColor
    self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>LayerInfo.setWidth_1(J.jd2i((J.jtofloat(J.jtofloat(</xsl:text><xsl:value-of select="$name10"/><xsl:text>CustomTextAnimationFactory.getWidth_0()) / scale))))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>LayerInfo.setHeight_1((</xsl:text><xsl:value-of select="$name10"/><xsl:text>CustomTextAnimationFactory.getHeight_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.JAnon1.jnew(self, </xsl:text><xsl:value-of select="$name10"/><xsl:text>CustomTextAnimationFactory, scale).jinit_GDCustomGameLayerFactory_10(NullAnimationFactory.getFactoryInstance_0(), self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerDestroyedList, [self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GroupInterface], </xsl:text><xsl:value-of select="$name10"/><xsl:text>BehaviorList, self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>LayerInfo, self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance_0()).jfields_JAnon1()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var animationInterfaceFactoryInterfaceComposite11 = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getBasicAnimationInterfaceFactoryInstance_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.SCORENUM_ANIMATION_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite11.getAnimationInterfaceFactoryInterfaceArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var baseAnimationInterfaceFactoryInterfaceComposite11 = (self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getBasicAnimationInterfaceFactoryInstance_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.SCORENUM_PROCEDURAL_ANIMATION_NAME))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite11.getBasicAnimationInterfaceFactoryInterfaceArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>LayerInfo = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getRectangle_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.SCORENUM_RECTANGLE_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getRectangleArrayOfArrays_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.SCORENUM_ANIMATION_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var </xsl:text><xsl:value-of select="$name11"/><xsl:text>BehaviorList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    colorAsInt = self.basicColorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getARGB_4(255, 255, 255, 255)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    basicColor = self.smallBasicColorCacheFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getAndOrCreate_1(colorAsInt)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var </xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory = self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>AnimationInterfaceFactoryInterfaceArray[0]
    </xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory.basicColor = basicColor
    self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>LayerInfo.setWidth_1(J.jd2i((J.jtofloat(J.jtofloat(</xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory.getWidth_0()) / scale))))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>LayerInfo.setHeight_1((</xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory.getHeight_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.JAnon2.jnew(self, </xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory, scale).jinit_GDCustomGameLayerFactory_10(NullAnimationFactory.getFactoryInstance_0(), self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerDestroyedList, [self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GroupInterface], </xsl:text><xsl:value-of select="$name11"/><xsl:text>BehaviorList, self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>LayerInfo, self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance_0()).jfields_JAnon2()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var animationInterfaceFactoryInterfaceComposite12 = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getBasicAnimationInterfaceFactoryInstance_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name12"/><xsl:text>_ANIMATION_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite12.getAnimationInterfaceFactoryInterfaceArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var baseAnimationInterfaceFactoryInterfaceComposite12 = (self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getBasicAnimationInterfaceFactoryInstance_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name12"/><xsl:text>_PROCEDURAL_ANIMATION_NAME))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite12.getBasicAnimationInterfaceFactoryInterfaceArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>LayerInfo = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getRectangle_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name12"/><xsl:text>_RECTANGLE_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>RectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getRectangleArrayOfArrays_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name12"/><xsl:text>_ANIMATION_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var </xsl:text><xsl:value-of select="$name12"/><xsl:text>BehaviorList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerFactory = GDCustomGameLayerFactory.new().jinit_GDCustomGameLayerFactory_10(NullAnimationFactory.getFactoryInstance_0(), self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerDestroyedList, [self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GroupInterface], </xsl:text><xsl:value-of select="$name12"/><xsl:text>BehaviorList, self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>LayerInfo, self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var animationInterfaceFactoryInterfaceComposite13 = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getBasicAnimationInterfaceFactoryInstance_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.BOMB_ANIMATION_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite13.getAnimationInterfaceFactoryInterfaceArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var baseAnimationInterfaceFactoryInterfaceComposite13 = (self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getBasicAnimationInterfaceFactoryInstance_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.BOMB_PROCEDURAL_ANIMATION_NAME))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite13.getBasicAnimationInterfaceFactoryInterfaceArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>LayerInfo = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getRectangle_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.BOMB_RECTANGLE_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getRectangleArrayOfArrays_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.BOMB_ANIMATION_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var </xsl:text><xsl:value-of select="$name13"/><xsl:text>BehaviorList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerFactory = GDCustomGameLayerFactory.new().jinit_GDCustomGameLayerFactory_10(NullAnimationFactory.getFactoryInstance_0(), self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerDestroyedList, [self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GroupInterface], </xsl:text><xsl:value-of select="$name13"/><xsl:text>BehaviorList, self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>LayerInfo, self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var animationInterfaceFactoryInterfaceComposite14 = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getBasicAnimationInterfaceFactoryInstance_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.COUNT_ANIMATION_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite14.getAnimationInterfaceFactoryInterfaceArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var baseAnimationInterfaceFactoryInterfaceComposite14 = (self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getBasicAnimationInterfaceFactoryInstance_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.COUNT_PROCEDURAL_ANIMATION_NAME))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite14.getBasicAnimationInterfaceFactoryInterfaceArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>LayerInfo = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getRectangle_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.COUNT_RECTANGLE_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getRectangleArrayOfArrays_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.COUNT_ANIMATION_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var </xsl:text><xsl:value-of select="$name14"/><xsl:text>BehaviorList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    colorAsInt = self.basicColorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getARGB_4(255, 255, 255, 255)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    basicColor = self.smallBasicColorCacheFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getAndOrCreate_1(colorAsInt)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var </xsl:text><xsl:value-of select="$name14"/><xsl:text>CustomTextAnimationFactory = self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>AnimationInterfaceFactoryInterfaceArray[0]
    </xsl:text><xsl:value-of select="$name14"/><xsl:text>CustomTextAnimationFactory.basicColor = basicColor
    self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>LayerInfo.setWidth_1(J.jd2i((J.jtofloat(J.jtofloat(</xsl:text><xsl:value-of select="$name14"/><xsl:text>CustomTextAnimationFactory.getWidth_0()) / scale))))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>LayerInfo.setHeight_1((</xsl:text><xsl:value-of select="$name14"/><xsl:text>CustomTextAnimationFactory.getHeight_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.JAnon3.jnew(self, </xsl:text><xsl:value-of select="$name14"/><xsl:text>CustomTextAnimationFactory, scale).jinit_GDCustomGameLayerFactory_10(NullAnimationFactory.getFactoryInstance_0(), self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerDestroyedList, [self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GroupInterface], </xsl:text><xsl:value-of select="$name14"/><xsl:text>BehaviorList, self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>LayerInfo, self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance_0()).jfields_JAnon3()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var animationInterfaceFactoryInterfaceComposite15 = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getBasicAnimationInterfaceFactoryInstance_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.BOMBTEXTNUM_ANIMATION_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite15.getAnimationInterfaceFactoryInterfaceArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var baseAnimationInterfaceFactoryInterfaceComposite15 = (self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getBasicAnimationInterfaceFactoryInstance_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite15.getBasicAnimationInterfaceFactoryInterfaceArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>LayerInfo = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getRectangle_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.BOMBTEXTNUM_RECTANGLE_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getRectangleArrayOfArrays_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.BOMBTEXTNUM_ANIMATION_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var </xsl:text><xsl:value-of select="$name15"/><xsl:text>BehaviorList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    colorAsInt = self.basicColorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getARGB_4(255, 255, 255, 255)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    basicColor = self.smallBasicColorCacheFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getAndOrCreate_1(colorAsInt)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var </xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory = self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>AnimationInterfaceFactoryInterfaceArray[0]
    </xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory.basicColor = basicColor
    self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>LayerInfo.setWidth_1(J.jd2i((J.jtofloat(J.jtofloat(</xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory.getWidth_0()) / scale))))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>LayerInfo.setHeight_1((</xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory.getHeight_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.JAnon4.jnew(self, </xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory, scale).jinit_GDCustomGameLayerFactory_10(NullAnimationFactory.getFactoryInstance_0(), self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerDestroyedList, [self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GroupInterface], </xsl:text><xsl:value-of select="$name15"/><xsl:text>BehaviorList, self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>LayerInfo, self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance_0()).jfields_JAnon4()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var animationInterfaceFactoryInterfaceComposite16 = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getBasicAnimationInterfaceFactoryInstance_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.BASE_ANIMATION_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite16.getAnimationInterfaceFactoryInterfaceArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var baseAnimationInterfaceFactoryInterfaceComposite16 = (self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getBasicAnimationInterfaceFactoryInstance_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.BASE_PROCEDURAL_ANIMATION_NAME))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite16.getBasicAnimationInterfaceFactoryInterfaceArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>LayerInfo = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getRectangle_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.BASE_RECTANGLE_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getRectangleArrayOfArrays_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.BASE_ANIMATION_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var </xsl:text><xsl:value-of select="$name16"/><xsl:text>BehaviorList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerFactory = GDCustomGameLayerFactory.new().jinit_GDCustomGameLayerFactory_10(NullAnimationFactory.getFactoryInstance_0(), self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerList, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerDestroyedList, [self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name16"/><xsl:text>GroupInterface], </xsl:text><xsl:value-of select="$name16"/><xsl:text>BehaviorList, self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>LayerInfo, self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerFactoryList.add_1(self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerFactory)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerFactoryList.add_1(self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactory)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerFactoryList.add_1(self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.logUtil.putF_3(self.commonStrings.END, self, self.commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

class JAnon1 extends GDCustomGameLayerFactory:
    const jinterfaces_JAnon1 = " "
    const jclassname_JAnon1 = "JAnon1"
    var jouter = null
    var </xsl:text><xsl:value-of select="$name10"/><xsl:text>CustomTextAnimationFactory = null
    var scale = null
    static func jnew(o, </xsl:text><xsl:value-of select="$name10"/><xsl:text>CustomTextAnimationFactory, scale):
        var r = JAnon1.new()
        r.jouter = o
        r.</xsl:text><xsl:value-of select="$name10"/><xsl:text>CustomTextAnimationFactory = </xsl:text><xsl:value-of select="$name10"/><xsl:text>CustomTextAnimationFactory
        r.scale = scale
        return r
    func jfields_JAnon1():
        self.pointFactory = PointFactory.getInstance_0()
        return self
    var pointFactory = null
    
    func init_3(gdObject, scaleX, scaleY):
        var customTextAnimationFactory = self.animationInterfaceFactoryInterfaceArray[0]
        gdObject.width = J.jd2i((J.jtofloat(J.jtofloat(</xsl:text><xsl:value-of select="$name10"/><xsl:text>CustomTextAnimationFactory.getWidth_0()) / scale)))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        gdObject.height = (customTextAnimationFactory.getHeight_0())
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var rectangle = Rectangle.new().jinit_Rectangle_3(self.pointFactory.ZERO_ZERO, (self.layerInfo.getWidth_0()), (self.layerInfo.getHeight_0()))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return rectangle

class JAnon2 extends GDCustomGameLayerFactory:
    const jinterfaces_JAnon2 = " "
    const jclassname_JAnon2 = "JAnon2"
    var jouter = null
    var </xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory = null
    var scale = null
    static func jnew(o, </xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory, scale):
        var r = JAnon2.new()
        r.jouter = o
        r.</xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory = </xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory
        r.scale = scale
        return r
    func jfields_JAnon2():
        self.pointFactory = PointFactory.getInstance_0()
        return self
    var pointFactory = null
    
    func init_3(gdObject, scaleX, scaleY):
        var customTextAnimationFactory = self.animationInterfaceFactoryInterfaceArray[0]
        gdObject.width = J.jd2i((J.jtofloat(J.jtofloat(</xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory.getWidth_0()) / scale)))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        gdObject.height = (customTextAnimationFactory.getHeight_0())
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var rectangle = Rectangle.new().jinit_Rectangle_3(self.pointFactory.ZERO_ZERO, (self.layerInfo.getWidth_0()), (self.layerInfo.getHeight_0()))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return rectangle

class JAnon3 extends GDCustomGameLayerFactory:
    const jinterfaces_JAnon3 = " "
    const jclassname_JAnon3 = "JAnon3"
    var jouter = null
    var </xsl:text><xsl:value-of select="$name14"/><xsl:text>CustomTextAnimationFactory = null
    var scale = null
    static func jnew(o, </xsl:text><xsl:value-of select="$name14"/><xsl:text>CustomTextAnimationFactory, scale):
        var r = JAnon3.new()
        r.jouter = o
        r.</xsl:text><xsl:value-of select="$name14"/><xsl:text>CustomTextAnimationFactory = </xsl:text><xsl:value-of select="$name14"/><xsl:text>CustomTextAnimationFactory
        r.scale = scale
        return r
    func jfields_JAnon3():
        self.pointFactory = PointFactory.getInstance_0()
        return self
    var pointFactory = null
    
    func init_3(gdObject, scaleX, scaleY):
        var customTextAnimationFactory = self.animationInterfaceFactoryInterfaceArray[0]
        gdObject.width = J.jd2i((J.jtofloat(J.jtofloat(</xsl:text><xsl:value-of select="$name14"/><xsl:text>CustomTextAnimationFactory.getWidth_0()) / scale)))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        gdObject.height = (customTextAnimationFactory.getHeight_0())
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var rectangle = Rectangle.new().jinit_Rectangle_3(self.pointFactory.ZERO_ZERO, (self.layerInfo.getWidth_0()), (self.layerInfo.getHeight_0()))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return rectangle

class JAnon4 extends GDCustomGameLayerFactory:
    const jinterfaces_JAnon4 = " "
    const jclassname_JAnon4 = "JAnon4"
    var jouter = null
    var </xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory = null
    var scale = null
    static func jnew(o, </xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory, scale):
        var r = JAnon4.new()
        r.jouter = o
        r.</xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory = </xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory
        r.scale = scale
        return r
    func jfields_JAnon4():
        self.pointFactory = PointFactory.getInstance_0()
        return self
    var pointFactory = null
    
    func init_3(gdObject, scaleX, scaleY):
        var customTextAnimationFactory = self.animationInterfaceFactoryInterfaceArray[0]
        gdObject.width = J.jd2i((J.jtofloat(J.jtofloat(</xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory.getWidth_0()) / scale)))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        gdObject.height = (customTextAnimationFactory.getHeight_0())
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var rectangle = Rectangle.new().jinit_Rectangle_3(self.pointFactory.ZERO_ZERO, (self.layerInfo.getWidth_0()), (self.layerInfo.getHeight_0()))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return rectangle

</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources
extends SpecialAnimation

const jinterfaces_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = " "
const jclassname_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources"
var pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = null
var basicColorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = null
var smallBasicColorCacheFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = null
var globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = null
var specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = null
var animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = null
var </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = null
var </xsl:text><xsl:value-of select="$name1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = null
var </xsl:text><xsl:value-of select="$name1"/><xsl:text>LayerInfo = null
var </xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleArrayOfArrays = null
var </xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = null
var </xsl:text><xsl:value-of select="$name2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = null
var </xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo = null
var </xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleArrayOfArrays = null
var </xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = null
var </xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = null
var </xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo = null
var </xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays = null
var </xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = null
var </xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = null
var </xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo = null
var </xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays = null
var </xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = null
var </xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = null
var </xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo = null
var </xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays = null
var </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerFactory = null
var </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactory = null
var </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory = null
var </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory = null
var </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory = null
static var instance = null
static func jget_instance():
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources()
    return instance
static func jset_instance(value):
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources()
    instance = value
    return value

static var jclinitstate_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = false
static func jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources():
    if jclinitstate_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources:
        return
    jclinitstate_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = true
    instance = NullUtil.getInstance_0().NULL_OBJECT

func jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources():
    self.pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = PointFactory.getInstance_0()
    self.basicColorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = BasicColorUtil.getInstance_0()
    self.smallBasicColorCacheFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = SmallBasicColorCacheFactory.getInstance_0()
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance_0()
    self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.getInstance_0()
    self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.new().jinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_0()
    self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.jget_NULL_GD_GAME_LAYER_FACTORY()
    self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.jget_NULL_GD_GAME_LAYER_FACTORY()
    self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.jget_NULL_GD_GAME_LAYER_FACTORY()
    self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.jget_NULL_GD_GAME_LAYER_FACTORY()
    self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.jget_NULL_GD_GAME_LAYER_FACTORY()
    return self

static func getInstanceOrCreate_0():
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources()
    if J.jsame(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.instance, NullUtil.getInstance_0().NULL_OBJECT):
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.instance = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.new().jinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.instance

static func getInstance_0():
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources()
    return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.instance

func jinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_0():
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources()
    super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance_0())
    self.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var scale = GDConfig.getInstance_0().getScaleThreed_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance_0().scale)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.init_1(1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var colorAsInt = 0
    var basicColor = null
    var size = 0
    var animationInterfaceFactoryInterfaceComposite1 = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getBasicAnimationInterfaceFactoryInstance_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.BACKGROUND_ANIMATION_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite1.getAnimationInterfaceFactoryInterfaceArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var baseAnimationInterfaceFactoryInterfaceComposite1 = (self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getBasicAnimationInterfaceFactoryInstance_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.BACKGROUND_PROCEDURAL_ANIMATION_NAME))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite1.getBasicAnimationInterfaceFactoryInterfaceArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>LayerInfo = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getRectangle_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.BACKGROUND_RECTANGLE_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getRectangleArrayOfArrays_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.BACKGROUND_ANIMATION_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var </xsl:text><xsl:value-of select="$name1"/><xsl:text>BehaviorList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerFactory = GDCustomGameLayerFactory.new().jinit_GDCustomGameLayerFactory_10(NullAnimationFactory.getFactoryInstance_0(), self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerDestroyedList, [self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GroupInterface], </xsl:text><xsl:value-of select="$name1"/><xsl:text>BehaviorList, self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>LayerInfo, self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var animationInterfaceFactoryInterfaceComposite2 = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getBasicAnimationInterfaceFactoryInstance_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.TITLE_ANIMATION_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite2.getAnimationInterfaceFactoryInterfaceArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var baseAnimationInterfaceFactoryInterfaceComposite2 = (self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getBasicAnimationInterfaceFactoryInstance_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.TITLE_PROCEDURAL_ANIMATION_NAME))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite2.getBasicAnimationInterfaceFactoryInterfaceArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getRectangle_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.TITLE_RECTANGLE_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getRectangleArrayOfArrays_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.TITLE_ANIMATION_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var </xsl:text><xsl:value-of select="$name2"/><xsl:text>BehaviorList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    colorAsInt = self.basicColorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getARGB_4(255, 178, 0, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    basicColor = self.smallBasicColorCacheFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getAndOrCreate_1(colorAsInt)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var </xsl:text><xsl:value-of select="$name2"/><xsl:text>CustomTextAnimationFactory = self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray[0]
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>CustomTextAnimationFactory.basicColor = basicColor
    self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo.setWidth_1(J.jd2i((J.jtofloat(J.jtofloat(</xsl:text><xsl:value-of select="$name2"/><xsl:text>CustomTextAnimationFactory.getWidth_0()) / scale))))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo.setHeight_1((</xsl:text><xsl:value-of select="$name2"/><xsl:text>CustomTextAnimationFactory.getHeight_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.JAnon1.jnew(self, </xsl:text><xsl:value-of select="$name2"/><xsl:text>CustomTextAnimationFactory, scale).jinit_GDCustomGameLayerFactory_10(NullAnimationFactory.getFactoryInstance_0(), self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList, [self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface], </xsl:text><xsl:value-of select="$name2"/><xsl:text>BehaviorList, self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo, self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance_0()).jfields_JAnon1()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var animationInterfaceFactoryInterfaceComposite3 = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getBasicAnimationInterfaceFactoryInstance_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.INSTRUCTION1_ANIMATION_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite3.getAnimationInterfaceFactoryInterfaceArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var baseAnimationInterfaceFactoryInterfaceComposite3 = (self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getBasicAnimationInterfaceFactoryInstance_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.INSTRUCTION1_PROCEDURAL_ANIMATION_NAME))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite3.getBasicAnimationInterfaceFactoryInterfaceArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getRectangle_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.INSTRUCTION1_RECTANGLE_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getRectangleArrayOfArrays_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.INSTRUCTION1_ANIMATION_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var </xsl:text><xsl:value-of select="$name3"/><xsl:text>BehaviorList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    colorAsInt = self.basicColorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getARGB_4(255, 250, 251, 133)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    basicColor = self.smallBasicColorCacheFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getAndOrCreate_1(colorAsInt)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var </xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory = self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray[0]
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory.basicColor = basicColor
    self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo.setWidth_1(J.jd2i((J.jtofloat(J.jtofloat(</xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory.getWidth_0()) / scale))))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo.setHeight_1((</xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory.getHeight_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.JAnon2.jnew(self, </xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory, scale).jinit_GDCustomGameLayerFactory_10(NullAnimationFactory.getFactoryInstance_0(), self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList, [self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface], </xsl:text><xsl:value-of select="$name3"/><xsl:text>BehaviorList, self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo, self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance_0()).jfields_JAnon2()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var animationInterfaceFactoryInterfaceComposite4 = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getBasicAnimationInterfaceFactoryInstance_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.INSTRUCTION2_ANIMATION_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite4.getAnimationInterfaceFactoryInterfaceArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var baseAnimationInterfaceFactoryInterfaceComposite4 = (self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getBasicAnimationInterfaceFactoryInstance_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.INSTRUCTION2_PROCEDURAL_ANIMATION_NAME))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite4.getBasicAnimationInterfaceFactoryInterfaceArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getRectangle_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.INSTRUCTION2_RECTANGLE_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getRectangleArrayOfArrays_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.INSTRUCTION2_ANIMATION_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var </xsl:text><xsl:value-of select="$name4"/><xsl:text>BehaviorList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    colorAsInt = self.basicColorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getARGB_4(255, 145, 218, 76)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    basicColor = self.smallBasicColorCacheFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getAndOrCreate_1(colorAsInt)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var </xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory = self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray[0]
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory.basicColor = basicColor
    self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo.setWidth_1(J.jd2i((J.jtofloat(J.jtofloat(</xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory.getWidth_0()) / scale))))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo.setHeight_1((</xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory.getHeight_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.JAnon3.jnew(self, </xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory, scale).jinit_GDCustomGameLayerFactory_10(NullAnimationFactory.getFactoryInstance_0(), self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList, [self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface], </xsl:text><xsl:value-of select="$name4"/><xsl:text>BehaviorList, self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo, self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance_0()).jfields_JAnon3()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var animationInterfaceFactoryInterfaceComposite5 = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getBasicAnimationInterfaceFactoryInstance_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.INSTRUCTION1B_ANIMATION_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite5.getAnimationInterfaceFactoryInterfaceArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var baseAnimationInterfaceFactoryInterfaceComposite5 = (self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getBasicAnimationInterfaceFactoryInstance_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite5.getBasicAnimationInterfaceFactoryInterfaceArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getRectangle_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.INSTRUCTION1B_RECTANGLE_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getRectangleArrayOfArrays_1(self.specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.INSTRUCTION1B_ANIMATION_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var </xsl:text><xsl:value-of select="$name5"/><xsl:text>BehaviorList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    colorAsInt = self.basicColorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getARGB_4(255, 250, 251, 133)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    basicColor = self.smallBasicColorCacheFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getAndOrCreate_1(colorAsInt)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var </xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory = self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray[0]
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory.basicColor = basicColor
    self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo.setWidth_1(J.jd2i((J.jtofloat(J.jtofloat(</xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory.getWidth_0()) / scale))))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo.setHeight_1((</xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory.getHeight_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.JAnon4.jnew(self, </xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory, scale).jinit_GDCustomGameLayerFactory_10(NullAnimationFactory.getFactoryInstance_0(), self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList, [self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface], </xsl:text><xsl:value-of select="$name5"/><xsl:text>BehaviorList, self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo, self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance_0()).jfields_JAnon4()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.logUtil.putF_3(self.commonStrings.END, self, self.commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

class JAnon1 extends GDCustomGameLayerFactory:
    const jinterfaces_JAnon1 = " "
    const jclassname_JAnon1 = "JAnon1"
    var jouter = null
    var </xsl:text><xsl:value-of select="$name2"/><xsl:text>CustomTextAnimationFactory = null
    var scale = null
    static func jnew(o, </xsl:text><xsl:value-of select="$name2"/><xsl:text>CustomTextAnimationFactory, scale):
        var r = JAnon1.new()
        r.jouter = o
        r.</xsl:text><xsl:value-of select="$name2"/><xsl:text>CustomTextAnimationFactory = </xsl:text><xsl:value-of select="$name2"/><xsl:text>CustomTextAnimationFactory
        r.scale = scale
        return r
    func jfields_JAnon1():
        self.pointFactory = PointFactory.getInstance_0()
        return self
    var pointFactory = null
    
    func init_3(gdObject, scaleX, scaleY):
        var customTextAnimationFactory = self.animationInterfaceFactoryInterfaceArray[0]
        gdObject.width = J.jd2i((J.jtofloat(J.jtofloat(</xsl:text><xsl:value-of select="$name2"/><xsl:text>CustomTextAnimationFactory.getWidth_0()) / scale)))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        gdObject.height = (customTextAnimationFactory.getHeight_0())
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var rectangle = Rectangle.new().jinit_Rectangle_3(self.pointFactory.ZERO_ZERO, (self.layerInfo.getWidth_0()), (self.layerInfo.getHeight_0()))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return rectangle

class JAnon2 extends GDCustomGameLayerFactory:
    const jinterfaces_JAnon2 = " "
    const jclassname_JAnon2 = "JAnon2"
    var jouter = null
    var </xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory = null
    var scale = null
    static func jnew(o, </xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory, scale):
        var r = JAnon2.new()
        r.jouter = o
        r.</xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory = </xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory
        r.scale = scale
        return r
    func jfields_JAnon2():
        self.pointFactory = PointFactory.getInstance_0()
        return self
    var pointFactory = null
    
    func init_3(gdObject, scaleX, scaleY):
        var customTextAnimationFactory = self.animationInterfaceFactoryInterfaceArray[0]
        gdObject.width = J.jd2i((J.jtofloat(J.jtofloat(</xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory.getWidth_0()) / scale)))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        gdObject.height = (customTextAnimationFactory.getHeight_0())
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var rectangle = Rectangle.new().jinit_Rectangle_3(self.pointFactory.ZERO_ZERO, (self.layerInfo.getWidth_0()), (self.layerInfo.getHeight_0()))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return rectangle

class JAnon3 extends GDCustomGameLayerFactory:
    const jinterfaces_JAnon3 = " "
    const jclassname_JAnon3 = "JAnon3"
    var jouter = null
    var </xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory = null
    var scale = null
    static func jnew(o, </xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory, scale):
        var r = JAnon3.new()
        r.jouter = o
        r.</xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory = </xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory
        r.scale = scale
        return r
    func jfields_JAnon3():
        self.pointFactory = PointFactory.getInstance_0()
        return self
    var pointFactory = null
    
    func init_3(gdObject, scaleX, scaleY):
        var customTextAnimationFactory = self.animationInterfaceFactoryInterfaceArray[0]
        gdObject.width = J.jd2i((J.jtofloat(J.jtofloat(</xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory.getWidth_0()) / scale)))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        gdObject.height = (customTextAnimationFactory.getHeight_0())
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var rectangle = Rectangle.new().jinit_Rectangle_3(self.pointFactory.ZERO_ZERO, (self.layerInfo.getWidth_0()), (self.layerInfo.getHeight_0()))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return rectangle

class JAnon4 extends GDCustomGameLayerFactory:
    const jinterfaces_JAnon4 = " "
    const jclassname_JAnon4 = "JAnon4"
    var jouter = null
    var </xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory = null
    var scale = null
    static func jnew(o, </xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory, scale):
        var r = JAnon4.new()
        r.jouter = o
        r.</xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory = </xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory
        r.scale = scale
        return r
    func jfields_JAnon4():
        self.pointFactory = PointFactory.getInstance_0()
        return self
    var pointFactory = null
    
    func init_3(gdObject, scaleX, scaleY):
        var customTextAnimationFactory = self.animationInterfaceFactoryInterfaceArray[0]
        gdObject.width = J.jd2i((J.jtofloat(J.jtofloat(</xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory.getWidth_0()) / scale)))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        gdObject.height = (customTextAnimationFactory.getHeight_0())
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var rectangle = Rectangle.new().jinit_Rectangle_3(self.pointFactory.ZERO_ZERO, (self.layerInfo.getWidth_0()), (self.layerInfo.getHeight_0()))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return rectangle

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
