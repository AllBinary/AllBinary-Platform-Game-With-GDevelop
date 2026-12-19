<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDGlobalsGDResources
extends SpecialAnimation

const jinterfaces_GDGlobalsGDResources = " "
const jclassname_GDGlobalsGDResources = "org.allbinary.game.canvas.GDGlobalsGDResources"
var basicColorUtil_pGDGlobalsGDResources = null
var pointFactory_pGDGlobalsGDResources = null
var smallBasicColorCacheFactory_pGDGlobalsGDResources = null
var gdUtil_pGDGlobalsGDResources = null
var gameGlobals_pGDGlobalsGDResources = null
var gdExtensionGDNodes_pGDGlobalsGDResources = null
var specialAnimationResources_pGDGlobalsGDResources = null
var animationInterfaceFactoryInterfaceFactory_pGDGlobalsGDResources = null
static var instance = null
static func jget_instance():
    jclinit_GDGlobalsGDResources()
    return instance
static func jset_instance(value):
    jclinit_GDGlobalsGDResources()
    instance = value
    return value

static var jclinitstate_GDGlobalsGDResources = false
static func jclinit_GDGlobalsGDResources():
    if jclinitstate_GDGlobalsGDResources:
        return
    jclinitstate_GDGlobalsGDResources = true
    instance = NullUtil.getInstance_0().NULL_OBJECT

func jfields_GDGlobalsGDResources():
    self.basicColorUtil_pGDGlobalsGDResources = BasicColorUtil.getInstance_0()
    self.pointFactory_pGDGlobalsGDResources = PointFactory.getInstance_0()
    self.smallBasicColorCacheFactory_pGDGlobalsGDResources = SmallBasicColorCacheFactory.getInstance_0()
    self.gdUtil_pGDGlobalsGDResources = GDUtil.getInstance_0()
    self.gameGlobals_pGDGlobalsGDResources = GDGameGlobals.getInstance_0()
    self.gdExtensionGDNodes_pGDGlobalsGDResources = GDExtensionGDNodes.getInstance_0()
    self.specialAnimationResources_pGDGlobalsGDResources = GDGlobalSpecialAnimationResources.getInstance_0()
    self.animationInterfaceFactoryInterfaceFactory_pGDGlobalsGDResources = GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.new().jinit_GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_0()
    return self

static func getInstanceOrCreate_0():
    jclinit_GDGlobalsGDResources()
    if J.jsame(GDGlobalsGDResources.instance, NullUtil.getInstance_0().NULL_OBJECT):
        GDGlobalsGDResources.instance = GDGlobalsGDResources.new().jinit_GDGlobalsGDResources_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return GDGlobalsGDResources.instance

static func getInstance_0():
    jclinit_GDGlobalsGDResources()
    return GDGlobalsGDResources.instance

func jinit_GDGlobalsGDResources_0():
    jclinit_GDGlobalsGDResources()
    super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance_0())
    self.jfields_GDGlobalsGDResources()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var features = Features.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var openGLFeatureFactory = OpenGLFeatureFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var isThreed = false
    if (features.isFeature_1(openGLFeatureFactory.OPENGL_2D_AND_3D) or features.isFeature_1(openGLFeatureFactory.OPENGL_3D)):
        isThreed = true
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.animationInterfaceFactoryInterfaceFactory_pGDGlobalsGDResources.init_1(J.jint(-1))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var scale = GDConfig.getInstance_0().getGameScale_3(1.0, 1.0, 1.0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var colorAsInt = 0
    var basicColor = null
    var size = 0
    self.logUtil.putF_3(self.commonStrings.END, self, self.commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

</xsl:text></xsl:template>
<xsl:template match="/game">
<xsl:call-template name="part0"/></xsl:template></xsl:stylesheet>
