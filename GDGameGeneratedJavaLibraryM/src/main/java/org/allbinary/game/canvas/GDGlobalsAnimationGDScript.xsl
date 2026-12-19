<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDGlobalsSpecialAnimation
extends GDSpecialAnimation

const jinterfaces_GDGlobalsSpecialAnimation = " "
const jclassname_GDGlobalsSpecialAnimation = "org.allbinary.game.canvas.GDGlobalsSpecialAnimation"
var nullUtil_pGDGlobalsSpecialAnimation = null
var arrayUtil_pGDGlobalsSpecialAnimation = null
var pointFactory_pGDGlobalsSpecialAnimation = null
var gdUtil_pGDGlobalsSpecialAnimation = null
var gameGlobals_pGDGlobalsSpecialAnimation = null
var gdExtensionGDNodes_pGDGlobalsSpecialAnimation = null
static var instance = null
static func jget_instance():
    jclinit_GDGlobalsSpecialAnimation()
    return instance
static func jset_instance(value):
    jclinit_GDGlobalsSpecialAnimation()
    instance = value
    return value

static var jclinitstate_GDGlobalsSpecialAnimation = false
static func jclinit_GDGlobalsSpecialAnimation():
    if jclinitstate_GDGlobalsSpecialAnimation:
        return
    jclinitstate_GDGlobalsSpecialAnimation = true
    instance = GDGlobalsSpecialAnimation.new().jinit_GDGlobalsSpecialAnimation_0()

func jfields_GDGlobalsSpecialAnimation():
    self.nullUtil_pGDGlobalsSpecialAnimation = NullUtil.getInstance_0()
    self.arrayUtil_pGDGlobalsSpecialAnimation = ArrayUtil.getInstance_0()
    self.pointFactory_pGDGlobalsSpecialAnimation = PointFactory.getInstance_0()
    self.gdUtil_pGDGlobalsSpecialAnimation = GDUtil.getInstance_0()
    self.gameGlobals_pGDGlobalsSpecialAnimation = GDGameGlobals.getInstance_0()
    self.gdExtensionGDNodes_pGDGlobalsSpecialAnimation = GDExtensionGDNodes.getInstance_0()
    return self

static func getInstance_0():
    jclinit_GDGlobalsSpecialAnimation()
    return GDGlobalsSpecialAnimation.instance

func jinit_GDGlobalsSpecialAnimation_0():
    jclinit_GDGlobalsSpecialAnimation()
    super.jinit_GDSpecialAnimation_0()
    self.jfields_GDGlobalsSpecialAnimation()
    self.logUtil.putF_3(self.commonStrings.CONSTRUCTOR, self, self.commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func process_1(timeDelta):
    while true:
        var size = 0
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.PROCESS, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func paint_3(graphics, x, y):
    var basicColorUtil = BasicColorSetUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    basicColorUtil.setBasicColorP3_3(graphics, BasicColorFactory.getInstance_0().RED, J.d_intValue_0(BasicColorFactory.getInstance_0().RED))
    if JThrowable.any_pending and JThrowable.pending != null: return

</xsl:text></xsl:template>
<xsl:template match="/game">
<xsl:call-template name="part0"/></xsl:template></xsl:stylesheet>
