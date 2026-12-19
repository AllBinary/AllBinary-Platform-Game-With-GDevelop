<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDExtensionGDNodes
extends SpecialAnimation

const jinterfaces_GDExtensionGDNodes = " "
const jclassname_GDExtensionGDNodes = "org.allbinary.game.canvas.GDExtensionGDNodes"
var stringUtil_pGDExtensionGDNodes = null
var nullUtil_pGDExtensionGDNodes = null
var arrayUtil_pGDExtensionGDNodes = null
var gdUtil_pGDExtensionGDNodes = null
var gameGlobals_pGDExtensionGDNodes = null
var gdNodeStatsFactory_pGDExtensionGDNodes = null
static var instance = null
static func jget_instance():
    jclinit_GDExtensionGDNodes()
    return instance
static func jset_instance(value):
    jclinit_GDExtensionGDNodes()
    instance = value
    return value

static var jclinitstate_GDExtensionGDNodes = false
static func jclinit_GDExtensionGDNodes():
    if jclinitstate_GDExtensionGDNodes:
        return
    jclinitstate_GDExtensionGDNodes = true
    instance = GDExtensionGDNodes.new().jinit_GDExtensionGDNodes_0()

func jfields_GDExtensionGDNodes():
    self.stringUtil_pGDExtensionGDNodes = StringUtil.getInstance_0()
    self.nullUtil_pGDExtensionGDNodes = NullUtil.getInstance_0()
    self.arrayUtil_pGDExtensionGDNodes = ArrayUtil.getInstance_0()
    self.gdUtil_pGDExtensionGDNodes = GDUtil.getInstance_0()
    self.gameGlobals_pGDExtensionGDNodes = GDGameGlobals.getInstance_0()
    self.gdNodeStatsFactory_pGDExtensionGDNodes = GDNodeStatsFactory.getInstance_0()
    return self

static func getInstance_0():
    jclinit_GDExtensionGDNodes()
    return GDExtensionGDNodes.instance

func jinit_GDExtensionGDNodes_0():
    jclinit_GDExtensionGDNodes()
    super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance_0())
    self.jfields_GDExtensionGDNodes()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    while true:
        self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.logUtil.putF_3(self.commonStrings.END, self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func mod_2(value, mod):
    return J.jrem(value, mod)

func round_1_int(value):
    return value

func round_1_long(value):
    return value

func round_1_float(value):
    return J.jtofloat(Math.round_1(value))

func GetArgumentAsNumber_1(value):
    return value

</xsl:text></xsl:template>
<xsl:template match="/game">
<xsl:call-template name="part0"/></xsl:template></xsl:stylesheet>
