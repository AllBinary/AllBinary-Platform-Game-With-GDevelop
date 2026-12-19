<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDGlobalsGDObjectsFactory
extends JObject

const jinterfaces_GDGlobalsGDObjectsFactory = " "
const jclassname_GDGlobalsGDObjectsFactory = "org.allbinary.game.canvas.GDGlobalsGDObjectsFactory"
var logUtil = null
var stringUtil_pGDGlobalsGDObjectsFactory = null
var gdBehaviorUtil_pGDGlobalsGDObjectsFactory = null
var gdUtil_pGDGlobalsGDObjectsFactory = null
var gameGlobals_pGDGlobalsGDObjectsFactory = null
var gdExtensionGDNodes_pGDGlobalsGDObjectsFactory = null
static var instance = null
static func jget_instance():
    jclinit_GDGlobalsGDObjectsFactory()
    return instance
static func jset_instance(value):
    jclinit_GDGlobalsGDObjectsFactory()
    instance = value
    return value

static var jclinitstate_GDGlobalsGDObjectsFactory = false
static func jclinit_GDGlobalsGDObjectsFactory():
    if jclinitstate_GDGlobalsGDObjectsFactory:
        return
    jclinitstate_GDGlobalsGDObjectsFactory = true
    instance = GDGlobalsGDObjectsFactory.new().jinit_GDGlobalsGDObjectsFactory_0()

func jfields_GDGlobalsGDObjectsFactory():
    self.logUtil = LogUtil.getInstance_0()
    self.stringUtil_pGDGlobalsGDObjectsFactory = StringUtil.getInstance_0()
    self.gdBehaviorUtil_pGDGlobalsGDObjectsFactory = GDBehaviorUtil.getInstance_0()
    self.gdUtil_pGDGlobalsGDObjectsFactory = GDUtil.getInstance_0()
    self.gameGlobals_pGDGlobalsGDObjectsFactory = GDGameGlobals.getInstance_0()
    self.gdExtensionGDNodes_pGDGlobalsGDObjectsFactory = GDExtensionGDNodes.getInstance_0()
    return self

static func getInstanceOrCreate_0():
    jclinit_GDGlobalsGDObjectsFactory()
    return GDGlobalsGDObjectsFactory.instance

static func getInstance_0():
    jclinit_GDGlobalsGDObjectsFactory()
    return GDGlobalsGDObjectsFactory.instance

func jinit_GDGlobalsGDObjectsFactory_0():
    jclinit_GDGlobalsGDObjectsFactory()
    super.jinit_JObject_0()
    self.jfields_GDGlobalsGDObjectsFactory()
    pass
    return self
class Enemy extends GDObject:
    const jinterfaces_Enemy = " "
    const jclassname_Enemy = "org.allbinary.game.canvas.Enemy"
    var jouter = null
    static func jnew(o):
        var r = Enemy.new()
        r.jouter = o
        return r
    var stringUtil_pEnemy = null
    var tsUtil_pEnemy = null
    
    func jfields_Enemy():
        self.stringUtil_pEnemy = StringUtil.getInstance_0()
        self.tsUtil_pEnemy = TsUtil.getInstance_0()
        return self
    
    func jinit_Enemy_4(width, height, name, type):
        super.jinit_GDObject_4(width, height, name, type)
        self.jfields_Enemy()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func reset_0():
        self.initialVariables.reset_0()
        if JThrowable.any_pending and JThrowable.pending != null: return

</xsl:text></xsl:template>
<xsl:template match="/game">
<xsl:call-template name="part0"/></xsl:template></xsl:stylesheet>
