<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:template match="/game">
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="instance" select="number($GD_CREATE_INSTANCE_INDEX)"/>
<xsl:variable name="external" select="number($GD_EXTERNAL_LAYOUT_INDEX)"/>
<xsl:variable name="scene" select="layouts[position()=$index+1]"/>
<xsl:variable name="externals" select="externalLayouts[associatedLayout=$scene/name]"/>
<xsl:for-each select="$externals[position()=$external+1]"><xsl:variable name="id" select="number(substring(generate-id(),2))-65536"/><xsl:text># Generated Code Do Not Modify
</xsl:text><xsl:text># package org.allbinary.game.canvas
</xsl:text><xsl:text>class_name GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode
</xsl:text><xsl:text>extends JObject
</xsl:text><xsl:text>
</xsl:text><xsl:text>const jinterfaces_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode = " "
</xsl:text><xsl:text>const jclassname_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode"
</xsl:text><xsl:text>var logUtil = null
</xsl:text><xsl:text>var commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode = null
</xsl:text><xsl:text>var stringUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode = null
</xsl:text><xsl:text>var nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode = null
</xsl:text><xsl:text>var arrayUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode = null
</xsl:text><xsl:text>var gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode = null
</xsl:text><xsl:text>var gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode = null
</xsl:text><xsl:text>var globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode = null
</xsl:text><xsl:text>var gdObjectsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode = null
</xsl:text><xsl:text>static var instance = null
</xsl:text><xsl:text>static func jget_instance():
</xsl:text><xsl:text>    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode()
</xsl:text><xsl:text>    return instance
</xsl:text><xsl:text>static func jset_instance(value):
</xsl:text><xsl:text>    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode()
</xsl:text><xsl:text>    instance = value
</xsl:text><xsl:text>    return value
</xsl:text><xsl:text>
</xsl:text><xsl:text>static var jclinitstate_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode = false
</xsl:text><xsl:text>static func jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode():
</xsl:text><xsl:text>    if jclinitstate_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode:
</xsl:text><xsl:text>        return
</xsl:text><xsl:text>    jclinitstate_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode = true
</xsl:text><xsl:text>    instance = NullUtil.getInstance_0().NULL_OBJECT
</xsl:text><xsl:text>
</xsl:text><xsl:text>func jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode():
</xsl:text><xsl:text>    self.logUtil = LogUtil.getInstance_0()
</xsl:text><xsl:text>    self.commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode = CommonStrings.getInstance_0()
</xsl:text><xsl:text>    self.stringUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode = StringUtil.getInstance_0()
</xsl:text><xsl:text>    self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode = NullUtil.getInstance_0()
</xsl:text><xsl:text>    self.arrayUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode = ArrayUtil.getInstance_0()
</xsl:text><xsl:text>    self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode = GDUtil.getInstance_0()
</xsl:text><xsl:text>    self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode = GDGameGlobals.getInstance_0()
</xsl:text><xsl:text>    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance_0()
</xsl:text><xsl:text>    self.gdObjectsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.getInstance_0()
</xsl:text><xsl:text>    return self
</xsl:text><xsl:text>
</xsl:text><xsl:text>static func getInstance_0():
</xsl:text><xsl:text>    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode()
</xsl:text><xsl:text>    if J.jsame(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.instance, NullUtil.getInstance_0().NULL_OBJECT):
</xsl:text><xsl:text>        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.instance = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.new().jinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode_0()
</xsl:text><xsl:text>        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
</xsl:text><xsl:text>    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
</xsl:text><xsl:text>    return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.instance
</xsl:text><xsl:text>
</xsl:text><xsl:text>func jinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode_0():
</xsl:text><xsl:text>    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode()
</xsl:text><xsl:text>    super.jinit_JObject_0()
</xsl:text><xsl:text>    self.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode()
</xsl:text><xsl:text>    pass
</xsl:text><xsl:text>    return self
</xsl:text><xsl:text>
</xsl:text><xsl:text>func init_2(imageResources, resources):
</xsl:text><xsl:text>    while true:
</xsl:text><xsl:text>        self.logUtil.putF_3(self.commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.START, self, self.commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.CONSTRUCTOR)
</xsl:text><xsl:text>        if JThrowable.any_pending and JThrowable.pending != null: break
</xsl:text><xsl:text>        var scale = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance_0().scale
</xsl:text><xsl:text>        if JThrowable.any_pending and JThrowable.pending != null: break
</xsl:text><xsl:text>        var scaleLayout = 1
</xsl:text><xsl:text>        var scaleTouchButtons = 1.0
</xsl:text><xsl:text>        if (self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.NODE_</xsl:text><xsl:value-of select="$id"/><xsl:text>] != null):
</xsl:text><xsl:text>            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id"/><xsl:text>"))
</xsl:text><xsl:text>            break
</xsl:text><xsl:text>        if JThrowable.any_pending and JThrowable.pending != null: break
</xsl:text><xsl:text>        var NODE_</xsl:text><xsl:value-of select="$id"/><xsl:text> = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.JAnon1.jnew(self).jinit_GDNode_1(</xsl:text><xsl:value-of select="$id"/><xsl:text>).jfields_JAnon1()
</xsl:text><xsl:text>        if JThrowable.any_pending and JThrowable.pending != null: break
</xsl:text><xsl:text>        self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.NODE_</xsl:text><xsl:value-of select="$id"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id"/><xsl:text>
</xsl:text><xsl:text>        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.</xsl:text><xsl:value-of select="name"/><xsl:text>GDNode = NODE_</xsl:text><xsl:value-of select="$id"/><xsl:text>
</xsl:text><xsl:text>        self.logUtil.putF_3(self.commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.END, self, self.commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.CONSTRUCTOR)
</xsl:text><xsl:text>        if JThrowable.any_pending and JThrowable.pending != null: break
</xsl:text><xsl:text>        break
</xsl:text><xsl:text>    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
</xsl:text><xsl:text>        var e = JThrowable.take()
</xsl:text><xsl:text>        self.logUtil.put_4(self.commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.EXCEPTION, self, self.commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.CONSTRUCTOR, e)
</xsl:text><xsl:text>        if JThrowable.any_pending and JThrowable.pending != null: return
</xsl:text><xsl:text>    if JThrowable.any_pending and JThrowable.pending != null: return
</xsl:text><xsl:text>
</xsl:text><xsl:text>class JAnon1 extends GDNode:
</xsl:text><xsl:text>    const jinterfaces_JAnon1 = " "
</xsl:text><xsl:text>    const jclassname_JAnon1 = "JAnon1"
</xsl:text><xsl:text>    var jouter = null
</xsl:text><xsl:text>    static func jnew(o):
</xsl:text><xsl:text>        var r = JAnon1.new()
</xsl:text><xsl:text>        r.jouter = o
</xsl:text><xsl:text>        return r
</xsl:text><xsl:text>    func jfields_JAnon1():
</xsl:text><xsl:text>        self.imageResources = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.getInstance_0()
</xsl:text><xsl:text>        self.resources = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getInstance_0()
</xsl:text><xsl:text>        return self
</xsl:text><xsl:text>    var imageResources = null
</xsl:text><xsl:text>    var resources = null
</xsl:text><xsl:text>    var EVENT_AS_STRING_</xsl:text><xsl:value-of select="$id"/><xsl:text> = "Event - nodeId=</xsl:text><xsl:value-of select="generate-id()"/><xsl:text> - </xsl:text><xsl:value-of select="$id"/><xsl:text> position=</xsl:text><xsl:value-of select="$external+1"/><xsl:text> totalRecursions=-1 type= disable="
</xsl:text><xsl:text>    
</xsl:text><xsl:text>    func process_0():
</xsl:text><xsl:text>        jouter.logUtil.putF_3((J.jstrs(self.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$id"/><xsl:text>) + J.jstrs("</xsl:text><xsl:value-of select="name"/><xsl:text>")), self, jouter.commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.PROCESS)
</xsl:text><xsl:text>        if JThrowable.any_pending and JThrowable.pending != null: return false
</xsl:text><xsl:for-each select="instances"><xsl:text>        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="position()-1"/><xsl:text>CreateInstance.getInstance_0().init_2(self.imageResources, self.resources)
        if JThrowable.any_pending and JThrowable.pending != null: return false
</xsl:text></xsl:for-each>
<xsl:text>        return true
</xsl:text></xsl:for-each></xsl:template>
</xsl:stylesheet>
