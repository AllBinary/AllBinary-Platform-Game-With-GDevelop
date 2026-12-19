<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
extends JObject

const jinterfaces_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = " "
const jclassname_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory"
var logUtil = null
var commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = null
var stringUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = null
var pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = null
var basicColorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = null
var gdBehaviorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = null
var gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = null
var gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = null
var gdExtensionGDNodes_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = null
var globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = null
var </xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectFactory = null
var </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectFactory = null
var </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectFactory = null
var </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectFactory = null
var </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectFactory = null
var </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectFactory = null
var </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectFactory = null
var </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectFactory = null
var </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectFactory = null
var </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectFactory = null
var </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectFactory = null
var </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectFactory = null
var </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectFactory = null
var </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectFactory = null
var </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectFactory = null
var </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectFactory = null
var </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectFactoryList = null
static var instance = null
static func jget_instance():
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory()
    return instance
static func jset_instance(value):
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory()
    instance = value
    return value

static var jclinitstate_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = false
static func jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory():
    if jclinitstate_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory:
        return
    jclinitstate_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = true
    instance = NullUtil.getInstance_0().NULL_OBJECT

func jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = CommonStrings.getInstance_0()
    self.stringUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = StringUtil.getInstance_0()
    self.pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = PointFactory.getInstance_0()
    self.basicColorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = BasicColorUtil.getInstance_0()
    self.gdBehaviorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = GDBehaviorUtil.getInstance_0()
    self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = GDUtil.getInstance_0()
    self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = GDGameGlobals.getInstance_0()
    self.gdExtensionGDNodes_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = GDExtensionGDNodes.getInstance_0()
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance_0()
    self.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectFactory = </xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectClassGDObjectFactory.jnew(self).jinit_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectClassGDObjectFactory_0()
    self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectFactory = </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory.jnew(self).jinit_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory_0()
    self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectFactory = </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory.jnew(self).jinit_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory_0()
    self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectFactory = </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory.jnew(self).jinit_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory_0()
    self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectFactory = </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory.jnew(self).jinit_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory_0()
    self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectFactory = </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory.jnew(self).jinit_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory_0()
    self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectFactory = </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory.jnew(self).jinit_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory_0()
    self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectFactory = </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory.jnew(self).jinit_</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory_0()
    self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectFactory = </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory.jnew(self).jinit_</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory_0()
    self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectFactory = </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory.jnew(self).jinit_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory_0()
    self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectFactory = </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory.jnew(self).jinit_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory_0()
    self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectFactory = </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory.jnew(self).jinit_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory_0()
    self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectFactory = </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory.jnew(self).jinit_</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory_0()
    self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectFactory = </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory.jnew(self).jinit_</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory_0()
    self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectFactory = </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory.jnew(self).jinit_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory_0()
    self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectFactory = </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory.jnew(self).jinit_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory_0()
    self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectFactoryList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

static func getInstanceOrCreate_0():
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory()
    if J.jsame(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.instance, NullUtil.getInstance_0().NULL_OBJECT):
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.instance = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.new().jinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.instance

static func getInstance_0():
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory()
    return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.instance

func jinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_0():
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory()
    super.jinit_JObject_0()
    self.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory()
    self.logUtil.putF_3(self.commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.START, self, self.commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectFactoryList.add_1(self.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectFactory)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectFactoryList.add_1(self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectFactory)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectFactoryList.add_1(self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectFactory)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.logUtil.putF_3(self.commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.END, self, self.commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getEnemyIndex_1(name):
    if J.jsame(name, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.INVADER1_OBJECT_NAME):
        return 0
    elif J.jsame(name, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.INVADER2_OBJECT_NAME):
        return 1
    elif J.jsame(name, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.INVADER3_OBJECT_NAME):
        return 2
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1((J.jstrs("Missing index for Name: ") + J.jstrs(name))))
    return 0

func getEnemyName_1(name):
    if J.jsame(name, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.INVADER1_OBJECT_NAME):
        return self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.INVADER1_OBJECT_NAME
    elif J.jsame(name, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.INVADER2_OBJECT_NAME):
        return self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.INVADER2_OBJECT_NAME
    elif J.jsame(name, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.INVADER3_OBJECT_NAME):
        return self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.INVADER3_OBJECT_NAME
    elif J.s_equals_1(name, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.INVADER1_OBJECT_NAME):
        return self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.INVADER1_OBJECT_NAME
    elif J.s_equals_1(name, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.INVADER2_OBJECT_NAME):
        return self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.INVADER2_OBJECT_NAME
    elif J.s_equals_1(name, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.INVADER3_OBJECT_NAME):
        return self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.INVADER3_OBJECT_NAME
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1((J.jstrs("Missing Name: ") + J.jstrs(name))))
    return J.jnil()
class </xsl:text><xsl:value-of select="$name16"/><xsl:text> extends GDObject:
    const jinterfaces_</xsl:text><xsl:value-of select="$name16"/><xsl:text> = " "
    const jclassname_</xsl:text><xsl:value-of select="$name16"/><xsl:text> = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name16"/><xsl:text>"
    var jouter = null
    static func jnew(o):
        var r = </xsl:text><xsl:value-of select="$name16"/><xsl:text>.new()
        r.jouter = o
        return r
    var stringUtil_pEnemy = null
    var tsUtil_pEnemy = null
    
    func jfields_</xsl:text><xsl:value-of select="$name16"/><xsl:text>():
        self.stringUtil_pEnemy = StringUtil.getInstance_0()
        self.tsUtil_pEnemy = TsUtil.getInstance_0()
        return self
    
    func jinit_</xsl:text><xsl:value-of select="$name16"/><xsl:text>_4(width, height, name, type):
        super.jinit_GDObject_4(width, height, name, type)
        self.jfields_</xsl:text><xsl:value-of select="$name16"/><xsl:text>()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func reset_0():
        self.initialVariables.reset_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
class </xsl:text><xsl:value-of select="$name0"/><xsl:text> extends </xsl:text><xsl:value-of select="$name16"/><xsl:text>:
    const jinterfaces_</xsl:text><xsl:value-of select="$name0"/><xsl:text> = " "
    const jclassname_</xsl:text><xsl:value-of select="$name0"/><xsl:text> = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name0"/><xsl:text>"
    # jouter: of the base class
    static func jnew(o):
        var r = </xsl:text><xsl:value-of select="$name0"/><xsl:text>.new()
        r.jouter = o
        return r
    var globals_pInvader1 = null
    var stringUtil_pInvader1 = null
    var tsUtil_pInvader1 = null
    var ANIMATION_NAMES = null
    
    func jfields_</xsl:text><xsl:value-of select="$name0"/><xsl:text>():
        self.globals_pInvader1 = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance_0()
        self.stringUtil_pInvader1 = StringUtil.getInstance_0()
        self.tsUtil_pInvader1 = TsUtil.getInstance_0()
        self.ANIMATION_NAMES = [self.globals_pInvader1.INVADER]
        return self
    
    func jinit_</xsl:text><xsl:value-of select="$name0"/><xsl:text>_3(width, height, name):
        super.jinit_</xsl:text><xsl:value-of select="$name16"/><xsl:text>_4(width, height, name, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance_0().SPRITE)
        self.jfields_</xsl:text><xsl:value-of select="$name0"/><xsl:text>()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func getAnimationFromIndex_1(index):
        return self.ANIMATION_NAMES[index]
    
    func getAnimation_1(animationName):
        var size = J.jlen(self.ANIMATION_NAMES)
        if true:
            var index = 0
            while (index &lt; size):
                if J.jsame(self.ANIMATION_NAMES[index], animationName):
                    return self.ANIMATION_NAMES[index]
                index = J.jint(index + 1)
        if true:
            var index = 0
            while (index &lt; size):
                if (self.tsUtil_pInvader1.compareTo_2(self.ANIMATION_NAMES[index], animationName) == 0):
                    return self.ANIMATION_NAMES[index]
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1(animationName))
        return J.jnil()
    
    func setAnimation_1(animationName):
        var size = J.jlen(self.ANIMATION_NAMES)
        if true:
            var index = 0
            while (index &lt; size):
                if J.jsame(self.ANIMATION_NAMES[index], animationName):
                    if (self.animation != index):
                        self.animation = index
                        return true
                    elif (J.jlen(self.ANIMATION_NAMES) == 1):
                        return true
                    else:
                        return false
                index = J.jint(index + 1)
        return false
class </xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory:
    const jinterfaces_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectClassGDObjectFactory = " "
    const jclassname_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectClassGDObjectFactory = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectClassGDObjectFactory"
    var jouter = null
    static func jnew(o):
        var r = </xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectClassGDObjectFactory.new()
        r.jouter = o
        return r
    
    func jfields_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectClassGDObjectFactory():
        return self
    
    func jinit_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectClassGDObjectFactory_0():
        super.jinit_GDObjectFactory_0()
        self.jfields_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectClassGDObjectFactory()
        return self
    
    func get_3(width, height, name):
        return </xsl:text><xsl:value-of select="$name0"/><xsl:text>.jnew(self).jinit_</xsl:text><xsl:value-of select="$name0"/><xsl:text>_3(width, height, name)
class </xsl:text><xsl:value-of select="$name1"/><xsl:text> extends </xsl:text><xsl:value-of select="$name16"/><xsl:text>:
    const jinterfaces_</xsl:text><xsl:value-of select="$name1"/><xsl:text> = " "
    const jclassname_</xsl:text><xsl:value-of select="$name1"/><xsl:text> = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name1"/><xsl:text>"
    # jouter: of the base class
    static func jnew(o):
        var r = </xsl:text><xsl:value-of select="$name1"/><xsl:text>.new()
        r.jouter = o
        return r
    var globals_pInvader2 = null
    var stringUtil_pInvader2 = null
    var tsUtil_pInvader2 = null
    var ANIMATION_NAMES = null
    
    func jfields_</xsl:text><xsl:value-of select="$name1"/><xsl:text>():
        self.globals_pInvader2 = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance_0()
        self.stringUtil_pInvader2 = StringUtil.getInstance_0()
        self.tsUtil_pInvader2 = TsUtil.getInstance_0()
        self.ANIMATION_NAMES = []
        return self
    
    func jinit_</xsl:text><xsl:value-of select="$name1"/><xsl:text>_3(width, height, name):
        super.jinit_</xsl:text><xsl:value-of select="$name16"/><xsl:text>_4(width, height, name, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance_0().SPRITE)
        self.jfields_</xsl:text><xsl:value-of select="$name1"/><xsl:text>()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func getAnimationFromIndex_1(index):
        return self.stringUtil_pInvader2.EMPTY_STRING
    
    func getAnimation_1(animationName):
        var size = J.jlen(self.ANIMATION_NAMES)
        if true:
            var index = 0
            while (index &lt; size):
                if J.jsame(self.ANIMATION_NAMES[index], animationName):
                    return self.ANIMATION_NAMES[index]
                index = J.jint(index + 1)
        if true:
            var index = 0
            while (index &lt; size):
                if (self.tsUtil_pInvader2.compareTo_2(self.ANIMATION_NAMES[index], animationName) == 0):
                    return self.ANIMATION_NAMES[index]
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1(animationName))
        return J.jnil()
    
    func setAnimation_1(animationName):
        var size = J.jlen(self.ANIMATION_NAMES)
        if true:
            var index = 0
            while (index &lt; size):
                if J.jsame(self.ANIMATION_NAMES[index], animationName):
                    if (self.animation != index):
                        self.animation = index
                        return true
                    elif (J.jlen(self.ANIMATION_NAMES) == 1):
                        return true
                    else:
                        return false
                index = J.jint(index + 1)
        return false
class </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory:
    const jinterfaces_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory = " "
    const jclassname_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory"
    var jouter = null
    static func jnew(o):
        var r = </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory.new()
        r.jouter = o
        return r
    
    func jfields_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory():
        return self
    
    func jinit_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory_0():
        super.jinit_GDObjectFactory_0()
        self.jfields_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory()
        return self
    
    func get_3(width, height, name):
        return </xsl:text><xsl:value-of select="$name1"/><xsl:text>.jnew(self).jinit_</xsl:text><xsl:value-of select="$name1"/><xsl:text>_3(width, height, name)
class </xsl:text><xsl:value-of select="$name2"/><xsl:text> extends </xsl:text><xsl:value-of select="$name16"/><xsl:text>:
    const jinterfaces_</xsl:text><xsl:value-of select="$name2"/><xsl:text> = " "
    const jclassname_</xsl:text><xsl:value-of select="$name2"/><xsl:text> = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name2"/><xsl:text>"
    # jouter: of the base class
    static func jnew(o):
        var r = </xsl:text><xsl:value-of select="$name2"/><xsl:text>.new()
        r.jouter = o
        return r
    var globals_pInvader3 = null
    var stringUtil_pInvader3 = null
    var tsUtil_pInvader3 = null
    var ANIMATION_NAMES = null
    
    func jfields_</xsl:text><xsl:value-of select="$name2"/><xsl:text>():
        self.globals_pInvader3 = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance_0()
        self.stringUtil_pInvader3 = StringUtil.getInstance_0()
        self.tsUtil_pInvader3 = TsUtil.getInstance_0()
        self.ANIMATION_NAMES = []
        return self
    
    func jinit_</xsl:text><xsl:value-of select="$name2"/><xsl:text>_3(width, height, name):
        super.jinit_</xsl:text><xsl:value-of select="$name16"/><xsl:text>_4(width, height, name, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance_0().SPRITE)
        self.jfields_</xsl:text><xsl:value-of select="$name2"/><xsl:text>()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func getAnimationFromIndex_1(index):
        return self.stringUtil_pInvader3.EMPTY_STRING
    
    func getAnimation_1(animationName):
        var size = J.jlen(self.ANIMATION_NAMES)
        if true:
            var index = 0
            while (index &lt; size):
                if J.jsame(self.ANIMATION_NAMES[index], animationName):
                    return self.ANIMATION_NAMES[index]
                index = J.jint(index + 1)
        if true:
            var index = 0
            while (index &lt; size):
                if (self.tsUtil_pInvader3.compareTo_2(self.ANIMATION_NAMES[index], animationName) == 0):
                    return self.ANIMATION_NAMES[index]
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1(animationName))
        return J.jnil()
    
    func setAnimation_1(animationName):
        var size = J.jlen(self.ANIMATION_NAMES)
        if true:
            var index = 0
            while (index &lt; size):
                if J.jsame(self.ANIMATION_NAMES[index], animationName):
                    if (self.animation != index):
                        self.animation = index
                        return true
                    elif (J.jlen(self.ANIMATION_NAMES) == 1):
                        return true
                    else:
                        return false
                index = J.jint(index + 1)
        return false
class </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory:
    const jinterfaces_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory = " "
    const jclassname_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory"
    var jouter = null
    static func jnew(o):
        var r = </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory.new()
        r.jouter = o
        return r
    
    func jfields_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory():
        return self
    
    func jinit_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory_0():
        super.jinit_GDObjectFactory_0()
        self.jfields_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory()
        return self
    
    func get_3(width, height, name):
        return </xsl:text><xsl:value-of select="$name2"/><xsl:text>.jnew(self).jinit_</xsl:text><xsl:value-of select="$name2"/><xsl:text>_3(width, height, name)
class </xsl:text><xsl:value-of select="$name3"/><xsl:text> extends GDObject:
    const jinterfaces_</xsl:text><xsl:value-of select="$name3"/><xsl:text> = " "
    const jclassname_</xsl:text><xsl:value-of select="$name3"/><xsl:text> = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name3"/><xsl:text>"
    var jouter = null
    static func jnew(o):
        var r = </xsl:text><xsl:value-of select="$name3"/><xsl:text>.new()
        r.jouter = o
        return r
    var globals_pShip = null
    var stringUtil_pShip = null
    var tsUtil_pShip = null
    var ANIMATION_NAMES = null
    
    func jfields_</xsl:text><xsl:value-of select="$name3"/><xsl:text>():
        self.globals_pShip = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance_0()
        self.stringUtil_pShip = StringUtil.getInstance_0()
        self.tsUtil_pShip = TsUtil.getInstance_0()
        self.ANIMATION_NAMES = [self.globals_pShip.SHIP]
        return self
    
    func reset_0():
        self.initialVariables.reset_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func jinit_</xsl:text><xsl:value-of select="$name3"/><xsl:text>_3(width, height, name):
        super.jinit_GDObject_4(width, height, name, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance_0().SPRITE)
        self.jfields_</xsl:text><xsl:value-of select="$name3"/><xsl:text>()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func getAnimationFromIndex_1(index):
        return self.ANIMATION_NAMES[index]
    
    func getAnimation_1(animationName):
        var size = J.jlen(self.ANIMATION_NAMES)
        if true:
            var index = 0
            while (index &lt; size):
                if J.jsame(self.ANIMATION_NAMES[index], animationName):
                    return self.ANIMATION_NAMES[index]
                index = J.jint(index + 1)
        if true:
            var index = 0
            while (index &lt; size):
                if (self.tsUtil_pShip.compareTo_2(self.ANIMATION_NAMES[index], animationName) == 0):
                    return self.ANIMATION_NAMES[index]
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1(animationName))
        return J.jnil()
    
    func setAnimation_1(animationName):
        var size = J.jlen(self.ANIMATION_NAMES)
        if true:
            var index = 0
            while (index &lt; size):
                if J.jsame(self.ANIMATION_NAMES[index], animationName):
                    if (self.animation != index):
                        self.animation = index
                        return true
                    elif (J.jlen(self.ANIMATION_NAMES) == 1):
                        return true
                    else:
                        return false
                index = J.jint(index + 1)
        return false
class </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory:
    const jinterfaces_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory = " "
    const jclassname_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory"
    var jouter = null
    static func jnew(o):
        var r = </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory.new()
        r.jouter = o
        return r
    
    func jfields_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory():
        return self
    
    func jinit_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory_0():
        super.jinit_GDObjectFactory_0()
        self.jfields_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory()
        return self
    
    func get_3(width, height, name):
        return </xsl:text><xsl:value-of select="$name3"/><xsl:text>.jnew(self).jinit_</xsl:text><xsl:value-of select="$name3"/><xsl:text>_3(width, height, name)
class </xsl:text><xsl:value-of select="$name4"/><xsl:text> extends GDObject:
    const jinterfaces_</xsl:text><xsl:value-of select="$name4"/><xsl:text> = " "
    const jclassname_</xsl:text><xsl:value-of select="$name4"/><xsl:text> = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name4"/><xsl:text>"
    var jouter = null
    static func jnew(o):
        var r = </xsl:text><xsl:value-of select="$name4"/><xsl:text>.new()
        r.jouter = o
        return r
    var globals_pBackground = null
    var stringUtil_pBackground = null
    var tsUtil_pBackground = null
    var ANIMATION_NAMES = null
    
    func jfields_</xsl:text><xsl:value-of select="$name4"/><xsl:text>():
        self.globals_pBackground = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance_0()
        self.stringUtil_pBackground = StringUtil.getInstance_0()
        self.tsUtil_pBackground = TsUtil.getInstance_0()
        self.ANIMATION_NAMES = []
        return self
    
    func reset_0():
        self.initialVariables.reset_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func jinit_</xsl:text><xsl:value-of select="$name4"/><xsl:text>_3(width, height, name):
        super.jinit_GDObject_4(width, height, name, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance_0().SPRITE)
        self.jfields_</xsl:text><xsl:value-of select="$name4"/><xsl:text>()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func getAnimationFromIndex_1(index):
        return self.stringUtil_pBackground.EMPTY_STRING
    
    func getAnimation_1(animationName):
        var size = J.jlen(self.ANIMATION_NAMES)
        if true:
            var index = 0
            while (index &lt; size):
                if J.jsame(self.ANIMATION_NAMES[index], animationName):
                    return self.ANIMATION_NAMES[index]
                index = J.jint(index + 1)
        if true:
            var index = 0
            while (index &lt; size):
                if (self.tsUtil_pBackground.compareTo_2(self.ANIMATION_NAMES[index], animationName) == 0):
                    return self.ANIMATION_NAMES[index]
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1(animationName))
        return J.jnil()
    
    func setAnimation_1(animationName):
        var size = J.jlen(self.ANIMATION_NAMES)
        if true:
            var index = 0
            while (index &lt; size):
                if J.jsame(self.ANIMATION_NAMES[index], animationName):
                    if (self.animation != index):
                        self.animation = index
                        return true
                    elif (J.jlen(self.ANIMATION_NAMES) == 1):
                        return true
                    else:
                        return false
                index = J.jint(index + 1)
        return false
class </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory:
    const jinterfaces_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory = " "
    const jclassname_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory"
    var jouter = null
    static func jnew(o):
        var r = </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory.new()
        r.jouter = o
        return r
    
    func jfields_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory():
        return self
    
    func jinit_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory_0():
        super.jinit_GDObjectFactory_0()
        self.jfields_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory()
        return self
    
    func get_3(width, height, name):
        return </xsl:text><xsl:value-of select="$name4"/><xsl:text>.jnew(self).jinit_</xsl:text><xsl:value-of select="$name4"/><xsl:text>_3(width, height, name)
class </xsl:text><xsl:value-of select="$name5"/><xsl:text> extends GDObject:
    const jinterfaces_</xsl:text><xsl:value-of select="$name5"/><xsl:text> = " "
    const jclassname_</xsl:text><xsl:value-of select="$name5"/><xsl:text> = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name5"/><xsl:text>"
    var jouter = null
    static func jnew(o):
        var r = </xsl:text><xsl:value-of select="$name5"/><xsl:text>.new()
        r.jouter = o
        return r
    var globals_pBullet = null
    var stringUtil_pBullet = null
    var tsUtil_pBullet = null
    var ANIMATION_NAMES = null
    
    func jfields_</xsl:text><xsl:value-of select="$name5"/><xsl:text>():
        self.globals_pBullet = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance_0()
        self.stringUtil_pBullet = StringUtil.getInstance_0()
        self.tsUtil_pBullet = TsUtil.getInstance_0()
        self.ANIMATION_NAMES = []
        return self
    
    func reset_0():
        self.initialVariables.reset_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func jinit_</xsl:text><xsl:value-of select="$name5"/><xsl:text>_3(width, height, name):
        super.jinit_GDObject_4(width, height, name, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance_0().SPRITE)
        self.jfields_</xsl:text><xsl:value-of select="$name5"/><xsl:text>()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func getAnimationFromIndex_1(index):
        return self.stringUtil_pBullet.EMPTY_STRING
    
    func getAnimation_1(animationName):
        var size = J.jlen(self.ANIMATION_NAMES)
        if true:
            var index = 0
            while (index &lt; size):
                if J.jsame(self.ANIMATION_NAMES[index], animationName):
                    return self.ANIMATION_NAMES[index]
                index = J.jint(index + 1)
        if true:
            var index = 0
            while (index &lt; size):
                if (self.tsUtil_pBullet.compareTo_2(self.ANIMATION_NAMES[index], animationName) == 0):
                    return self.ANIMATION_NAMES[index]
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1(animationName))
        return J.jnil()
    
    func setAnimation_1(animationName):
        var size = J.jlen(self.ANIMATION_NAMES)
        if true:
            var index = 0
            while (index &lt; size):
                if J.jsame(self.ANIMATION_NAMES[index], animationName):
                    if (self.animation != index):
                        self.animation = index
                        return true
                    elif (J.jlen(self.ANIMATION_NAMES) == 1):
                        return true
                    else:
                        return false
                index = J.jint(index + 1)
        return false
class </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory:
    const jinterfaces_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory = " "
    const jclassname_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory"
    var jouter = null
    static func jnew(o):
        var r = </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory.new()
        r.jouter = o
        return r
    
    func jfields_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory():
        return self
    
    func jinit_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory_0():
        super.jinit_GDObjectFactory_0()
        self.jfields_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory()
        return self
    
    func get_3(width, height, name):
        return </xsl:text><xsl:value-of select="$name5"/><xsl:text>.jnew(self).jinit_</xsl:text><xsl:value-of select="$name5"/><xsl:text>_3(width, height, name)
class </xsl:text><xsl:value-of select="$name6"/><xsl:text> extends GDObject:
    const jinterfaces_</xsl:text><xsl:value-of select="$name6"/><xsl:text> = " "
    const jclassname_</xsl:text><xsl:value-of select="$name6"/><xsl:text> = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name6"/><xsl:text>"
    var jouter = null
    static func jnew(o):
        var r = </xsl:text><xsl:value-of select="$name6"/><xsl:text>.new()
        r.jouter = o
        return r
    var globals_pLeft = null
    var stringUtil_pLeft = null
    var tsUtil_pLeft = null
    var ANIMATION_NAMES = null
    
    func jfields_</xsl:text><xsl:value-of select="$name6"/><xsl:text>():
        self.globals_pLeft = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance_0()
        self.stringUtil_pLeft = StringUtil.getInstance_0()
        self.tsUtil_pLeft = TsUtil.getInstance_0()
        self.ANIMATION_NAMES = []
        return self
    
    func reset_0():
        self.initialVariables.reset_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func jinit_</xsl:text><xsl:value-of select="$name6"/><xsl:text>_3(width, height, name):
        super.jinit_GDObject_4(width, height, name, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance_0().SPRITE)
        self.jfields_</xsl:text><xsl:value-of select="$name6"/><xsl:text>()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func getAnimationFromIndex_1(index):
        return self.stringUtil_pLeft.EMPTY_STRING
    
    func getAnimation_1(animationName):
        var size = J.jlen(self.ANIMATION_NAMES)
        if true:
            var index = 0
            while (index &lt; size):
                if J.jsame(self.ANIMATION_NAMES[index], animationName):
                    return self.ANIMATION_NAMES[index]
                index = J.jint(index + 1)
        if true:
            var index = 0
            while (index &lt; size):
                if (self.tsUtil_pLeft.compareTo_2(self.ANIMATION_NAMES[index], animationName) == 0):
                    return self.ANIMATION_NAMES[index]
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1(animationName))
        return J.jnil()
    
    func setAnimation_1(animationName):
        var size = J.jlen(self.ANIMATION_NAMES)
        if true:
            var index = 0
            while (index &lt; size):
                if J.jsame(self.ANIMATION_NAMES[index], animationName):
                    if (self.animation != index):
                        self.animation = index
                        return true
                    elif (J.jlen(self.ANIMATION_NAMES) == 1):
                        return true
                    else:
                        return false
                index = J.jint(index + 1)
        return false
class </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory:
    const jinterfaces_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory = " "
    const jclassname_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory"
    var jouter = null
    static func jnew(o):
        var r = </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory.new()
        r.jouter = o
        return r
    
    func jfields_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory():
        return self
    
    func jinit_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory_0():
        super.jinit_GDObjectFactory_0()
        self.jfields_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory()
        return self
    
    func get_3(width, height, name):
        return </xsl:text><xsl:value-of select="$name6"/><xsl:text>.jnew(self).jinit_</xsl:text><xsl:value-of select="$name6"/><xsl:text>_3(width, height, name)
class </xsl:text><xsl:value-of select="$name7"/><xsl:text> extends GDObject:
    const jinterfaces_</xsl:text><xsl:value-of select="$name7"/><xsl:text> = " "
    const jclassname_</xsl:text><xsl:value-of select="$name7"/><xsl:text> = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name7"/><xsl:text>"
    var jouter = null
    static func jnew(o):
        var r = </xsl:text><xsl:value-of select="$name7"/><xsl:text>.new()
        r.jouter = o
        return r
    var globals_pRight = null
    var stringUtil_pRight = null
    var tsUtil_pRight = null
    var ANIMATION_NAMES = null
    
    func jfields_</xsl:text><xsl:value-of select="$name7"/><xsl:text>():
        self.globals_pRight = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance_0()
        self.stringUtil_pRight = StringUtil.getInstance_0()
        self.tsUtil_pRight = TsUtil.getInstance_0()
        self.ANIMATION_NAMES = []
        return self
    
    func reset_0():
        self.initialVariables.reset_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func jinit_</xsl:text><xsl:value-of select="$name7"/><xsl:text>_3(width, height, name):
        super.jinit_GDObject_4(width, height, name, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance_0().SPRITE)
        self.jfields_</xsl:text><xsl:value-of select="$name7"/><xsl:text>()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func getAnimationFromIndex_1(index):
        return self.stringUtil_pRight.EMPTY_STRING
    
    func getAnimation_1(animationName):
        var size = J.jlen(self.ANIMATION_NAMES)
        if true:
            var index = 0
            while (index &lt; size):
                if J.jsame(self.ANIMATION_NAMES[index], animationName):
                    return self.ANIMATION_NAMES[index]
                index = J.jint(index + 1)
        if true:
            var index = 0
            while (index &lt; size):
                if (self.tsUtil_pRight.compareTo_2(self.ANIMATION_NAMES[index], animationName) == 0):
                    return self.ANIMATION_NAMES[index]
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1(animationName))
        return J.jnil()
    
    func setAnimation_1(animationName):
        var size = J.jlen(self.ANIMATION_NAMES)
        if true:
            var index = 0
            while (index &lt; size):
                if J.jsame(self.ANIMATION_NAMES[index], animationName):
                    if (self.animation != index):
                        self.animation = index
                        return true
                    elif (J.jlen(self.ANIMATION_NAMES) == 1):
                        return true
                    else:
                        return false
                index = J.jint(index + 1)
        return false
class </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory:
    const jinterfaces_</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory = " "
    const jclassname_</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory"
    var jouter = null
    static func jnew(o):
        var r = </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory.new()
        r.jouter = o
        return r
    
    func jfields_</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory():
        return self
    
    func jinit_</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory_0():
        super.jinit_GDObjectFactory_0()
        self.jfields_</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory()
        return self
    
    func get_3(width, height, name):
        return </xsl:text><xsl:value-of select="$name7"/><xsl:text>.jnew(self).jinit_</xsl:text><xsl:value-of select="$name7"/><xsl:text>_3(width, height, name)
class </xsl:text><xsl:value-of select="$name8"/><xsl:text> extends GDObject:
    const jinterfaces_</xsl:text><xsl:value-of select="$name8"/><xsl:text> = " "
    const jclassname_</xsl:text><xsl:value-of select="$name8"/><xsl:text> = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name8"/><xsl:text>"
    var jouter = null
    static func jnew(o):
        var r = </xsl:text><xsl:value-of select="$name8"/><xsl:text>.new()
        r.jouter = o
        return r
    var globals_pFire = null
    var stringUtil_pFire = null
    var tsUtil_pFire = null
    var ANIMATION_NAMES = null
    
    func jfields_</xsl:text><xsl:value-of select="$name8"/><xsl:text>():
        self.globals_pFire = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance_0()
        self.stringUtil_pFire = StringUtil.getInstance_0()
        self.tsUtil_pFire = TsUtil.getInstance_0()
        self.ANIMATION_NAMES = []
        return self
    
    func reset_0():
        self.initialVariables.reset_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func jinit_</xsl:text><xsl:value-of select="$name8"/><xsl:text>_3(width, height, name):
        super.jinit_GDObject_4(width, height, name, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance_0().SPRITE)
        self.jfields_</xsl:text><xsl:value-of select="$name8"/><xsl:text>()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func getAnimationFromIndex_1(index):
        return self.stringUtil_pFire.EMPTY_STRING
    
    func getAnimation_1(animationName):
        var size = J.jlen(self.ANIMATION_NAMES)
        if true:
            var index = 0
            while (index &lt; size):
                if J.jsame(self.ANIMATION_NAMES[index], animationName):
                    return self.ANIMATION_NAMES[index]
                index = J.jint(index + 1)
        if true:
            var index = 0
            while (index &lt; size):
                if (self.tsUtil_pFire.compareTo_2(self.ANIMATION_NAMES[index], animationName) == 0):
                    return self.ANIMATION_NAMES[index]
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1(animationName))
        return J.jnil()
    
    func setAnimation_1(animationName):
        var size = J.jlen(self.ANIMATION_NAMES)
        if true:
            var index = 0
            while (index &lt; size):
                if J.jsame(self.ANIMATION_NAMES[index], animationName):
                    if (self.animation != index):
                        self.animation = index
                        return true
                    elif (J.jlen(self.ANIMATION_NAMES) == 1):
                        return true
                    else:
                        return false
                index = J.jint(index + 1)
        return false
class </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory:
    const jinterfaces_</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory = " "
    const jclassname_</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory"
    var jouter = null
    static func jnew(o):
        var r = </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory.new()
        r.jouter = o
        return r
    
    func jfields_</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory():
        return self
    
    func jinit_</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory_0():
        super.jinit_GDObjectFactory_0()
        self.jfields_</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory()
        return self
    
    func get_3(width, height, name):
        return </xsl:text><xsl:value-of select="$name8"/><xsl:text>.jnew(self).jinit_</xsl:text><xsl:value-of select="$name8"/><xsl:text>_3(width, height, name)
class </xsl:text><xsl:value-of select="$name9"/><xsl:text> extends GDObject:
    const jinterfaces_</xsl:text><xsl:value-of select="$name9"/><xsl:text> = " "
    const jclassname_</xsl:text><xsl:value-of select="$name9"/><xsl:text> = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name9"/><xsl:text>"
    var jouter = null
    static func jnew(o):
        var r = </xsl:text><xsl:value-of select="$name9"/><xsl:text>.new()
        r.jouter = o
        return r
    var globals_pScoreTEXT = null
    var stringUtil_pScoreTEXT = null
    var tsUtil_pScoreTEXT = null
    
    func jfields_</xsl:text><xsl:value-of select="$name9"/><xsl:text>():
        self.globals_pScoreTEXT = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance_0()
        self.stringUtil_pScoreTEXT = StringUtil.getInstance_0()
        self.tsUtil_pScoreTEXT = TsUtil.getInstance_0()
        return self
    
    func reset_0():
        self.initialVariables.reset_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func jinit_</xsl:text><xsl:value-of select="$name9"/><xsl:text>_3(width, height, name):
        super.jinit_GDObject_4(width, height, name, StringUtil.getInstance_0().EMPTY_STRING)
        self.jfields_</xsl:text><xsl:value-of select="$name9"/><xsl:text>()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
class </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory:
    const jinterfaces_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory = " "
    const jclassname_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory"
    var jouter = null
    static func jnew(o):
        var r = </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory.new()
        r.jouter = o
        return r
    
    func jfields_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory():
        return self
    
    func jinit_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory_0():
        super.jinit_GDObjectFactory_0()
        self.jfields_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory()
        return self
    
    func get_3(width, height, name):
        return </xsl:text><xsl:value-of select="$name9"/><xsl:text>.jnew(self).jinit_</xsl:text><xsl:value-of select="$name9"/><xsl:text>_3(width, height, name)
class </xsl:text><xsl:value-of select="$name10"/><xsl:text> extends GDObject:
    const jinterfaces_</xsl:text><xsl:value-of select="$name10"/><xsl:text> = " "
    const jclassname_</xsl:text><xsl:value-of select="$name10"/><xsl:text> = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name10"/><xsl:text>"
    var jouter = null
    static func jnew(o):
        var r = </xsl:text><xsl:value-of select="$name10"/><xsl:text>.new()
        r.jouter = o
        return r
    var globals_pScoreNUM = null
    var stringUtil_pScoreNUM = null
    var tsUtil_pScoreNUM = null
    
    func jfields_</xsl:text><xsl:value-of select="$name10"/><xsl:text>():
        self.globals_pScoreNUM = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance_0()
        self.stringUtil_pScoreNUM = StringUtil.getInstance_0()
        self.tsUtil_pScoreNUM = TsUtil.getInstance_0()
        return self
    
    func reset_0():
        self.initialVariables.reset_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func jinit_</xsl:text><xsl:value-of select="$name10"/><xsl:text>_3(width, height, name):
        super.jinit_GDObject_4(width, height, name, StringUtil.getInstance_0().EMPTY_STRING)
        self.jfields_</xsl:text><xsl:value-of select="$name10"/><xsl:text>()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
class </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory:
    const jinterfaces_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory = " "
    const jclassname_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory"
    var jouter = null
    static func jnew(o):
        var r = </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory.new()
        r.jouter = o
        return r
    
    func jfields_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory():
        return self
    
    func jinit_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory_0():
        super.jinit_GDObjectFactory_0()
        self.jfields_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory()
        return self
    
    func get_3(width, height, name):
        return </xsl:text><xsl:value-of select="$name10"/><xsl:text>.jnew(self).jinit_</xsl:text><xsl:value-of select="$name10"/><xsl:text>_3(width, height, name)
class </xsl:text><xsl:value-of select="$name11"/><xsl:text> extends GDObject:
    const jinterfaces_</xsl:text><xsl:value-of select="$name11"/><xsl:text> = " "
    const jclassname_</xsl:text><xsl:value-of select="$name11"/><xsl:text> = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name11"/><xsl:text>"
    var jouter = null
    static func jnew(o):
        var r = </xsl:text><xsl:value-of select="$name11"/><xsl:text>.new()
        r.jouter = o
        return r
    var globals_pUFO = null
    var stringUtil_pUFO = null
    var tsUtil_pUFO = null
    var ANIMATION_NAMES = null
    
    func jfields_</xsl:text><xsl:value-of select="$name11"/><xsl:text>():
        self.globals_pUFO = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance_0()
        self.stringUtil_pUFO = StringUtil.getInstance_0()
        self.tsUtil_pUFO = TsUtil.getInstance_0()
        self.ANIMATION_NAMES = []
        return self
    
    func reset_0():
        self.initialVariables.reset_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func jinit_</xsl:text><xsl:value-of select="$name11"/><xsl:text>_3(width, height, name):
        super.jinit_GDObject_4(width, height, name, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance_0().SPRITE)
        self.jfields_</xsl:text><xsl:value-of select="$name11"/><xsl:text>()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func getAnimationFromIndex_1(index):
        return self.stringUtil_pUFO.EMPTY_STRING
    
    func getAnimation_1(animationName):
        var size = J.jlen(self.ANIMATION_NAMES)
        if true:
            var index = 0
            while (index &lt; size):
                if J.jsame(self.ANIMATION_NAMES[index], animationName):
                    return self.ANIMATION_NAMES[index]
                index = J.jint(index + 1)
        if true:
            var index = 0
            while (index &lt; size):
                if (self.tsUtil_pUFO.compareTo_2(self.ANIMATION_NAMES[index], animationName) == 0):
                    return self.ANIMATION_NAMES[index]
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1(animationName))
        return J.jnil()
    
    func setAnimation_1(animationName):
        var size = J.jlen(self.ANIMATION_NAMES)
        if true:
            var index = 0
            while (index &lt; size):
                if J.jsame(self.ANIMATION_NAMES[index], animationName):
                    if (self.animation != index):
                        self.animation = index
                        return true
                    elif (J.jlen(self.ANIMATION_NAMES) == 1):
                        return true
                    else:
                        return false
                index = J.jint(index + 1)
        return false
class </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory:
    const jinterfaces_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory = " "
    const jclassname_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory"
    var jouter = null
    static func jnew(o):
        var r = </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory.new()
        r.jouter = o
        return r
    
    func jfields_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory():
        return self
    
    func jinit_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory_0():
        super.jinit_GDObjectFactory_0()
        self.jfields_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory()
        return self
    
    func get_3(width, height, name):
        return </xsl:text><xsl:value-of select="$name11"/><xsl:text>.jnew(self).jinit_</xsl:text><xsl:value-of select="$name11"/><xsl:text>_3(width, height, name)
class </xsl:text><xsl:value-of select="$name12"/><xsl:text> extends GDObject:
    const jinterfaces_</xsl:text><xsl:value-of select="$name12"/><xsl:text> = " "
    const jclassname_</xsl:text><xsl:value-of select="$name12"/><xsl:text> = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name12"/><xsl:text>"
    var jouter = null
    static func jnew(o):
        var r = </xsl:text><xsl:value-of select="$name12"/><xsl:text>.new()
        r.jouter = o
        return r
    var globals_pBomb = null
    var stringUtil_pBomb = null
    var tsUtil_pBomb = null
    var ANIMATION_NAMES = null
    
    func jfields_</xsl:text><xsl:value-of select="$name12"/><xsl:text>():
        self.globals_pBomb = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance_0()
        self.stringUtil_pBomb = StringUtil.getInstance_0()
        self.tsUtil_pBomb = TsUtil.getInstance_0()
        self.ANIMATION_NAMES = []
        return self
    
    func reset_0():
        self.initialVariables.reset_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func jinit_</xsl:text><xsl:value-of select="$name12"/><xsl:text>_3(width, height, name):
        super.jinit_GDObject_4(width, height, name, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance_0().SPRITE)
        self.jfields_</xsl:text><xsl:value-of select="$name12"/><xsl:text>()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func getAnimationFromIndex_1(index):
        return self.stringUtil_pBomb.EMPTY_STRING
    
    func getAnimation_1(animationName):
        var size = J.jlen(self.ANIMATION_NAMES)
        if true:
            var index = 0
            while (index &lt; size):
                if J.jsame(self.ANIMATION_NAMES[index], animationName):
                    return self.ANIMATION_NAMES[index]
                index = J.jint(index + 1)
        if true:
            var index = 0
            while (index &lt; size):
                if (self.tsUtil_pBomb.compareTo_2(self.ANIMATION_NAMES[index], animationName) == 0):
                    return self.ANIMATION_NAMES[index]
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1(animationName))
        return J.jnil()
    
    func setAnimation_1(animationName):
        var size = J.jlen(self.ANIMATION_NAMES)
        if true:
            var index = 0
            while (index &lt; size):
                if J.jsame(self.ANIMATION_NAMES[index], animationName):
                    if (self.animation != index):
                        self.animation = index
                        return true
                    elif (J.jlen(self.ANIMATION_NAMES) == 1):
                        return true
                    else:
                        return false
                index = J.jint(index + 1)
        return false
class </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory:
    const jinterfaces_</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory = " "
    const jclassname_</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory"
    var jouter = null
    static func jnew(o):
        var r = </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory.new()
        r.jouter = o
        return r
    
    func jfields_</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory():
        return self
    
    func jinit_</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory_0():
        super.jinit_GDObjectFactory_0()
        self.jfields_</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory()
        return self
    
    func get_3(width, height, name):
        return </xsl:text><xsl:value-of select="$name12"/><xsl:text>.jnew(self).jinit_</xsl:text><xsl:value-of select="$name12"/><xsl:text>_3(width, height, name)
class </xsl:text><xsl:value-of select="$name13"/><xsl:text> extends GDObject:
    const jinterfaces_</xsl:text><xsl:value-of select="$name13"/><xsl:text> = " "
    const jclassname_</xsl:text><xsl:value-of select="$name13"/><xsl:text> = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name13"/><xsl:text>"
    var jouter = null
    static func jnew(o):
        var r = </xsl:text><xsl:value-of select="$name13"/><xsl:text>.new()
        r.jouter = o
        return r
    var globals_pCount = null
    var stringUtil_pCount = null
    var tsUtil_pCount = null
    
    func jfields_</xsl:text><xsl:value-of select="$name13"/><xsl:text>():
        self.globals_pCount = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance_0()
        self.stringUtil_pCount = StringUtil.getInstance_0()
        self.tsUtil_pCount = TsUtil.getInstance_0()
        return self
    
    func reset_0():
        self.initialVariables.reset_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func jinit_</xsl:text><xsl:value-of select="$name13"/><xsl:text>_3(width, height, name):
        super.jinit_GDObject_4(width, height, name, StringUtil.getInstance_0().EMPTY_STRING)
        self.jfields_</xsl:text><xsl:value-of select="$name13"/><xsl:text>()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
class </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory:
    const jinterfaces_</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory = " "
    const jclassname_</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory"
    var jouter = null
    static func jnew(o):
        var r = </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory.new()
        r.jouter = o
        return r
    
    func jfields_</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory():
        return self
    
    func jinit_</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory_0():
        super.jinit_GDObjectFactory_0()
        self.jfields_</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory()
        return self
    
    func get_3(width, height, name):
        return </xsl:text><xsl:value-of select="$name13"/><xsl:text>.jnew(self).jinit_</xsl:text><xsl:value-of select="$name13"/><xsl:text>_3(width, height, name)
class </xsl:text><xsl:value-of select="$name14"/><xsl:text> extends GDObject:
    const jinterfaces_</xsl:text><xsl:value-of select="$name14"/><xsl:text> = " "
    const jclassname_</xsl:text><xsl:value-of select="$name14"/><xsl:text> = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name14"/><xsl:text>"
    var jouter = null
    static func jnew(o):
        var r = </xsl:text><xsl:value-of select="$name14"/><xsl:text>.new()
        r.jouter = o
        return r
    var globals_pBombTextNUM = null
    var stringUtil_pBombTextNUM = null
    var tsUtil_pBombTextNUM = null
    
    func jfields_</xsl:text><xsl:value-of select="$name14"/><xsl:text>():
        self.globals_pBombTextNUM = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance_0()
        self.stringUtil_pBombTextNUM = StringUtil.getInstance_0()
        self.tsUtil_pBombTextNUM = TsUtil.getInstance_0()
        return self
    
    func reset_0():
        self.initialVariables.reset_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func jinit_</xsl:text><xsl:value-of select="$name14"/><xsl:text>_3(width, height, name):
        super.jinit_GDObject_4(width, height, name, StringUtil.getInstance_0().EMPTY_STRING)
        self.jfields_</xsl:text><xsl:value-of select="$name14"/><xsl:text>()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
class </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory:
    const jinterfaces_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory = " "
    const jclassname_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory"
    var jouter = null
    static func jnew(o):
        var r = </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory.new()
        r.jouter = o
        return r
    
    func jfields_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory():
        return self
    
    func jinit_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory_0():
        super.jinit_GDObjectFactory_0()
        self.jfields_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory()
        return self
    
    func get_3(width, height, name):
        return </xsl:text><xsl:value-of select="$name14"/><xsl:text>.jnew(self).jinit_</xsl:text><xsl:value-of select="$name14"/><xsl:text>_3(width, height, name)
class </xsl:text><xsl:value-of select="$name15"/><xsl:text> extends GDObject:
    const jinterfaces_</xsl:text><xsl:value-of select="$name15"/><xsl:text> = " "
    const jclassname_</xsl:text><xsl:value-of select="$name15"/><xsl:text> = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name15"/><xsl:text>"
    var jouter = null
    static func jnew(o):
        var r = </xsl:text><xsl:value-of select="$name15"/><xsl:text>.new()
        r.jouter = o
        return r
    var globals_pBase = null
    var stringUtil_pBase = null
    var tsUtil_pBase = null
    var ANIMATION_NAMES = null
    
    func jfields_</xsl:text><xsl:value-of select="$name15"/><xsl:text>():
        self.globals_pBase = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance_0()
        self.stringUtil_pBase = StringUtil.getInstance_0()
        self.tsUtil_pBase = TsUtil.getInstance_0()
        self.ANIMATION_NAMES = []
        return self
    
    func reset_0():
        self.initialVariables.reset_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func jinit_</xsl:text><xsl:value-of select="$name15"/><xsl:text>_3(width, height, name):
        super.jinit_GDObject_4(width, height, name, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance_0().SPRITE)
        self.jfields_</xsl:text><xsl:value-of select="$name15"/><xsl:text>()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func getAnimationFromIndex_1(index):
        return self.stringUtil_pBase.EMPTY_STRING
    
    func getAnimation_1(animationName):
        var size = J.jlen(self.ANIMATION_NAMES)
        if true:
            var index = 0
            while (index &lt; size):
                if J.jsame(self.ANIMATION_NAMES[index], animationName):
                    return self.ANIMATION_NAMES[index]
                index = J.jint(index + 1)
        if true:
            var index = 0
            while (index &lt; size):
                if (self.tsUtil_pBase.compareTo_2(self.ANIMATION_NAMES[index], animationName) == 0):
                    return self.ANIMATION_NAMES[index]
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1(animationName))
        return J.jnil()
    
    func setAnimation_1(animationName):
        var size = J.jlen(self.ANIMATION_NAMES)
        if true:
            var index = 0
            while (index &lt; size):
                if J.jsame(self.ANIMATION_NAMES[index], animationName):
                    if (self.animation != index):
                        self.animation = index
                        return true
                    elif (J.jlen(self.ANIMATION_NAMES) == 1):
                        return true
                    else:
                        return false
                index = J.jint(index + 1)
        return false
class </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory:
    const jinterfaces_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory = " "
    const jclassname_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory"
    var jouter = null
    static func jnew(o):
        var r = </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory.new()
        r.jouter = o
        return r
    
    func jfields_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory():
        return self
    
    func jinit_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory_0():
        super.jinit_GDObjectFactory_0()
        self.jfields_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory()
        return self
    
    func get_3(width, height, name):
        return </xsl:text><xsl:value-of select="$name15"/><xsl:text>.jnew(self).jinit_</xsl:text><xsl:value-of select="$name15"/><xsl:text>_3(width, height, name)

</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
extends JObject

const jinterfaces_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = " "
const jclassname_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory"
var logUtil = null
var commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = null
var stringUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = null
var pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = null
var basicColorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = null
var gdBehaviorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = null
var gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = null
var gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = null
var gdExtensionGDNodes_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = null
var globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = null
var </xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectFactory = null
var </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectFactory = null
var </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectFactory = null
var </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectFactory = null
var </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectFactory = null
static var instance = null
static func jget_instance():
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory()
    return instance
static func jset_instance(value):
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory()
    instance = value
    return value

static var jclinitstate_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = false
static func jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory():
    if jclinitstate_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory:
        return
    jclinitstate_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = true
    instance = NullUtil.getInstance_0().NULL_OBJECT

func jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = CommonStrings.getInstance_0()
    self.stringUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = StringUtil.getInstance_0()
    self.pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = PointFactory.getInstance_0()
    self.basicColorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = BasicColorUtil.getInstance_0()
    self.gdBehaviorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = GDBehaviorUtil.getInstance_0()
    self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = GDUtil.getInstance_0()
    self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = GDGameGlobals.getInstance_0()
    self.gdExtensionGDNodes_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = GDExtensionGDNodes.getInstance_0()
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance_0()
    self.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectFactory = </xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectClassGDObjectFactory.jnew(self).jinit_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectClassGDObjectFactory_0()
    self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectFactory = </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory.jnew(self).jinit_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory_0()
    self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectFactory = </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory.jnew(self).jinit_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory_0()
    self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectFactory = </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory.jnew(self).jinit_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory_0()
    self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectFactory = </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory.jnew(self).jinit_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory_0()
    return self

static func getInstanceOrCreate_0():
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory()
    if J.jsame(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.instance, NullUtil.getInstance_0().NULL_OBJECT):
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.instance = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.new().jinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.instance

static func getInstance_0():
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory()
    return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.instance

func jinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_0():
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory()
    super.jinit_JObject_0()
    self.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory()
    self.logUtil.putF_3(self.commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.START, self, self.commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.logUtil.putF_3(self.commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.END, self, self.commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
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
class </xsl:text><xsl:value-of select="$name0"/><xsl:text> extends GDObject:
    const jinterfaces_</xsl:text><xsl:value-of select="$name0"/><xsl:text> = " "
    const jclassname_</xsl:text><xsl:value-of select="$name0"/><xsl:text> = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name0"/><xsl:text>"
    var jouter = null
    static func jnew(o):
        var r = </xsl:text><xsl:value-of select="$name0"/><xsl:text>.new()
        r.jouter = o
        return r
    var globals_pBackground = null
    var stringUtil_pBackground = null
    var tsUtil_pBackground = null
    var ANIMATION_NAMES = null
    
    func jfields_</xsl:text><xsl:value-of select="$name0"/><xsl:text>():
        self.globals_pBackground = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance_0()
        self.stringUtil_pBackground = StringUtil.getInstance_0()
        self.tsUtil_pBackground = TsUtil.getInstance_0()
        self.ANIMATION_NAMES = []
        return self
    
    func reset_0():
        self.initialVariables.reset_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func jinit_</xsl:text><xsl:value-of select="$name0"/><xsl:text>_3(width, height, name):
        super.jinit_GDObject_4(width, height, name, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance_0().SPRITE)
        self.jfields_</xsl:text><xsl:value-of select="$name0"/><xsl:text>()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
    
    func getAnimationFromIndex_1(index):
        return self.stringUtil_pBackground.EMPTY_STRING
    
    func getAnimation_1(animationName):
        var size = J.jlen(self.ANIMATION_NAMES)
        if true:
            var index = 0
            while (index &lt; size):
                if J.jsame(self.ANIMATION_NAMES[index], animationName):
                    return self.ANIMATION_NAMES[index]
                index = J.jint(index + 1)
        if true:
            var index = 0
            while (index &lt; size):
                if (self.tsUtil_pBackground.compareTo_2(self.ANIMATION_NAMES[index], animationName) == 0):
                    return self.ANIMATION_NAMES[index]
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1(animationName))
        return J.jnil()
    
    func setAnimation_1(animationName):
        var size = J.jlen(self.ANIMATION_NAMES)
        if true:
            var index = 0
            while (index &lt; size):
                if J.jsame(self.ANIMATION_NAMES[index], animationName):
                    if (self.animation != index):
                        self.animation = index
                        return true
                    elif (J.jlen(self.ANIMATION_NAMES) == 1):
                        return true
                    else:
                        return false
                index = J.jint(index + 1)
        return false
class </xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory:
    const jinterfaces_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectClassGDObjectFactory = " "
    const jclassname_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectClassGDObjectFactory = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectClassGDObjectFactory"
    var jouter = null
    static func jnew(o):
        var r = </xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectClassGDObjectFactory.new()
        r.jouter = o
        return r
    
    func jfields_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectClassGDObjectFactory():
        return self
    
    func jinit_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectClassGDObjectFactory_0():
        super.jinit_GDObjectFactory_0()
        self.jfields_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectClassGDObjectFactory()
        return self
    
    func get_3(width, height, name):
        return </xsl:text><xsl:value-of select="$name0"/><xsl:text>.jnew(self).jinit_</xsl:text><xsl:value-of select="$name0"/><xsl:text>_3(width, height, name)
class </xsl:text><xsl:value-of select="$name1"/><xsl:text> extends GDObject:
    const jinterfaces_</xsl:text><xsl:value-of select="$name1"/><xsl:text> = " "
    const jclassname_</xsl:text><xsl:value-of select="$name1"/><xsl:text> = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name1"/><xsl:text>"
    var jouter = null
    static func jnew(o):
        var r = </xsl:text><xsl:value-of select="$name1"/><xsl:text>.new()
        r.jouter = o
        return r
    var globals_pTitle = null
    var stringUtil_pTitle = null
    var tsUtil_pTitle = null
    
    func jfields_</xsl:text><xsl:value-of select="$name1"/><xsl:text>():
        self.globals_pTitle = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance_0()
        self.stringUtil_pTitle = StringUtil.getInstance_0()
        self.tsUtil_pTitle = TsUtil.getInstance_0()
        return self
    
    func reset_0():
        self.initialVariables.reset_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func jinit_</xsl:text><xsl:value-of select="$name1"/><xsl:text>_3(width, height, name):
        super.jinit_GDObject_4(width, height, name, StringUtil.getInstance_0().EMPTY_STRING)
        self.jfields_</xsl:text><xsl:value-of select="$name1"/><xsl:text>()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
class </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory:
    const jinterfaces_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory = " "
    const jclassname_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory"
    var jouter = null
    static func jnew(o):
        var r = </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory.new()
        r.jouter = o
        return r
    
    func jfields_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory():
        return self
    
    func jinit_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory_0():
        super.jinit_GDObjectFactory_0()
        self.jfields_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory()
        return self
    
    func get_3(width, height, name):
        return </xsl:text><xsl:value-of select="$name1"/><xsl:text>.jnew(self).jinit_</xsl:text><xsl:value-of select="$name1"/><xsl:text>_3(width, height, name)
class </xsl:text><xsl:value-of select="$name2"/><xsl:text> extends GDObject:
    const jinterfaces_</xsl:text><xsl:value-of select="$name2"/><xsl:text> = " "
    const jclassname_</xsl:text><xsl:value-of select="$name2"/><xsl:text> = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name2"/><xsl:text>"
    var jouter = null
    static func jnew(o):
        var r = </xsl:text><xsl:value-of select="$name2"/><xsl:text>.new()
        r.jouter = o
        return r
    var globals_pInstruction1 = null
    var stringUtil_pInstruction1 = null
    var tsUtil_pInstruction1 = null
    
    func jfields_</xsl:text><xsl:value-of select="$name2"/><xsl:text>():
        self.globals_pInstruction1 = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance_0()
        self.stringUtil_pInstruction1 = StringUtil.getInstance_0()
        self.tsUtil_pInstruction1 = TsUtil.getInstance_0()
        return self
    
    func reset_0():
        self.initialVariables.reset_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func jinit_</xsl:text><xsl:value-of select="$name2"/><xsl:text>_3(width, height, name):
        super.jinit_GDObject_4(width, height, name, StringUtil.getInstance_0().EMPTY_STRING)
        self.jfields_</xsl:text><xsl:value-of select="$name2"/><xsl:text>()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
class </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory:
    const jinterfaces_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory = " "
    const jclassname_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory"
    var jouter = null
    static func jnew(o):
        var r = </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory.new()
        r.jouter = o
        return r
    
    func jfields_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory():
        return self
    
    func jinit_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory_0():
        super.jinit_GDObjectFactory_0()
        self.jfields_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory()
        return self
    
    func get_3(width, height, name):
        return </xsl:text><xsl:value-of select="$name2"/><xsl:text>.jnew(self).jinit_</xsl:text><xsl:value-of select="$name2"/><xsl:text>_3(width, height, name)
class </xsl:text><xsl:value-of select="$name3"/><xsl:text> extends GDObject:
    const jinterfaces_</xsl:text><xsl:value-of select="$name3"/><xsl:text> = " "
    const jclassname_</xsl:text><xsl:value-of select="$name3"/><xsl:text> = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name3"/><xsl:text>"
    var jouter = null
    static func jnew(o):
        var r = </xsl:text><xsl:value-of select="$name3"/><xsl:text>.new()
        r.jouter = o
        return r
    var globals_pInstruction2 = null
    var stringUtil_pInstruction2 = null
    var tsUtil_pInstruction2 = null
    
    func jfields_</xsl:text><xsl:value-of select="$name3"/><xsl:text>():
        self.globals_pInstruction2 = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance_0()
        self.stringUtil_pInstruction2 = StringUtil.getInstance_0()
        self.tsUtil_pInstruction2 = TsUtil.getInstance_0()
        return self
    
    func reset_0():
        self.initialVariables.reset_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func jinit_</xsl:text><xsl:value-of select="$name3"/><xsl:text>_3(width, height, name):
        super.jinit_GDObject_4(width, height, name, StringUtil.getInstance_0().EMPTY_STRING)
        self.jfields_</xsl:text><xsl:value-of select="$name3"/><xsl:text>()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
class </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory:
    const jinterfaces_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory = " "
    const jclassname_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory"
    var jouter = null
    static func jnew(o):
        var r = </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory.new()
        r.jouter = o
        return r
    
    func jfields_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory():
        return self
    
    func jinit_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory_0():
        super.jinit_GDObjectFactory_0()
        self.jfields_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory()
        return self
    
    func get_3(width, height, name):
        return </xsl:text><xsl:value-of select="$name3"/><xsl:text>.jnew(self).jinit_</xsl:text><xsl:value-of select="$name3"/><xsl:text>_3(width, height, name)
class </xsl:text><xsl:value-of select="$name4"/><xsl:text> extends GDObject:
    const jinterfaces_</xsl:text><xsl:value-of select="$name4"/><xsl:text> = " "
    const jclassname_</xsl:text><xsl:value-of select="$name4"/><xsl:text> = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name4"/><xsl:text>"
    var jouter = null
    static func jnew(o):
        var r = </xsl:text><xsl:value-of select="$name4"/><xsl:text>.new()
        r.jouter = o
        return r
    var globals_pInstruction1b = null
    var stringUtil_pInstruction1b = null
    var tsUtil_pInstruction1b = null
    
    func jfields_</xsl:text><xsl:value-of select="$name4"/><xsl:text>():
        self.globals_pInstruction1b = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance_0()
        self.stringUtil_pInstruction1b = StringUtil.getInstance_0()
        self.tsUtil_pInstruction1b = TsUtil.getInstance_0()
        return self
    
    func reset_0():
        self.initialVariables.reset_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func jinit_</xsl:text><xsl:value-of select="$name4"/><xsl:text>_3(width, height, name):
        super.jinit_GDObject_4(width, height, name, StringUtil.getInstance_0().EMPTY_STRING)
        self.jfields_</xsl:text><xsl:value-of select="$name4"/><xsl:text>()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        return self
class </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory:
    const jinterfaces_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory = " "
    const jclassname_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory"
    var jouter = null
    static func jnew(o):
        var r = </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory.new()
        r.jouter = o
        return r
    
    func jfields_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory():
        return self
    
    func jinit_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory_0():
        super.jinit_GDObjectFactory_0()
        self.jfields_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory()
        return self
    
    func get_3(width, height, name):
        return </xsl:text><xsl:value-of select="$name4"/><xsl:text>.jnew(self).jinit_</xsl:text><xsl:value-of select="$name4"/><xsl:text>_3(width, height, name)

</xsl:text></xsl:template>
<xsl:variable name="name0" select="$scene/objects[1]/name"/>
<xsl:variable name="name1" select="$scene/objects[2]/name"/>
<xsl:variable name="name2" select="$scene/objects[3]/name"/>
<xsl:variable name="name3" select="$scene/objects[4]/name"/>
<xsl:variable name="name4" select="$scene/objects[5]/name"/>
<xsl:variable name="name5" select="$scene/objects[6]/name"/>
<xsl:variable name="name6" select="$scene/objects[7]/name"/>
<xsl:variable name="name7" select="$scene/objects[8]/name"/>
<xsl:variable name="name8" select="$scene/objects[9]/name"/>
<xsl:variable name="name9" select="$scene/objects[10]/name"/>
<xsl:variable name="name10" select="$scene/objects[11]/name"/>
<xsl:variable name="name11" select="$scene/objects[12]/name"/>
<xsl:variable name="name12" select="$scene/objects[13]/name"/>
<xsl:variable name="name13" select="$scene/objects[14]/name"/>
<xsl:variable name="name14" select="$scene/objects[15]/name"/>
<xsl:variable name="name15" select="$scene/objects[16]/name"/>
<xsl:variable name="name16" select="$scene/objectsGroups[1]/name"/>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
