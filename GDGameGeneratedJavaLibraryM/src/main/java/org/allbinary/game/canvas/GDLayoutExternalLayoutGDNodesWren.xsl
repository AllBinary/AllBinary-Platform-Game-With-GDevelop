<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../org/allbinary/animation/special/SpecialAnimation" for SpecialAnimation

//LayoutExternalEvent name=Phase1
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes is SpecialAnimation {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = NullUtil.getInstance().NULL_OBJECT
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  globals { _globals }
  globals=(value) { _globals = value }
  layoutNameList { _layoutNameList }
  layoutNameList=(value) { _layoutNameList = value }
  layoutGDNodeList { _layoutGDNodeList }
  layoutGDNodeList=(value) { _layoutGDNodeList = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes() {
    _globals = null
    _layoutNameList = null
    _layoutGDNodeList = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes() {
        _globals = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        _layoutNameList = BasicArrayListD.new()
        _layoutGDNodeList = BasicArrayListD.new()
  }
    

    static getInstance() {
        if ((GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.instance == NullUtil.getInstance().NULL_OBJECT)) {
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.instance = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.new()
        }
        return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.instance
    }
    

    createSpecialAnimationImageResources() {
        var jerror0 = Fiber.new {
            return JR.methodReturn(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.getInstanceOrCreate())
        }.try()
        if (jerror0 != null &amp;&amp; !JR.isMethodReturn(jerror0)) {
            var e = JR.caught(jerror0)
            this.logUtil.put(JR.str(this.commonStrings.EXCEPTION_LABEL) + "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources", this, this.commonStrings.CONSTRUCTOR, e)
        }
        if (JR.isMethodReturn(jerror0)) return jerror0.value
        return null
    }
    

    createSpecialAnimationGDResources() {
        var jerror1 = Fiber.new {
            return JR.methodReturn(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getInstanceOrCreate())
        }.try()
        if (jerror1 != null &amp;&amp; !JR.isMethodReturn(jerror1)) {
            var e = JR.caught(jerror1)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
        }
        if (JR.isMethodReturn(jerror1)) return jerror1.value
        return null
    }
    
    construct new() {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes()
        super(AnimationBehavior.getInstance())
        initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes()
        var jerror2 = Fiber.new {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
            var imageResources = this.createSpecialAnimationImageResources()
            var resources = this.createSpecialAnimationGDResources()
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game0ExternalLinkLayoutGDNode.getInstance().init(imageResources, resources)
            _layoutNameList.add("</xsl:text><xsl:value-of select="$name0"/><xsl:text>")
            _layoutGDNodeList.add(_globals.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDNode)
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game1ExternalLinkLayoutGDNode.getInstance().init(imageResources, resources)
            _layoutNameList.add("</xsl:text><xsl:value-of select="$name1"/><xsl:text>")
            _layoutGDNodeList.add(_globals.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDNode)
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR)
        }.try()
        if (jerror2 != null) {
            var e = JR.caught(jerror2)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
        }
    }
}

import "../../../../org/allbinary/animation/AnimationBehavior" for AnimationBehavior
import "../../../../org/allbinary/logic/NullUtil" for NullUtil
import "../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game0ExternalLinkLayoutGDNode" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game0ExternalLinkLayoutGDNode
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game1ExternalLinkLayoutGDNode" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game1ExternalLinkLayoutGDNode

</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../org/allbinary/animation/special/SpecialAnimation" for SpecialAnimation

//LayoutExternalEvent name=</xsl:text><xsl:value-of select="$name2"/><xsl:text>
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes is SpecialAnimation {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = NullUtil.getInstance().NULL_OBJECT
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  globals { _globals }
  globals=(value) { _globals = value }
  layoutNameList { _layoutNameList }
  layoutNameList=(value) { _layoutNameList = value }
  layoutGDNodeList { _layoutGDNodeList }
  layoutGDNodeList=(value) { _layoutGDNodeList = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes() {
    _globals = null
    _layoutNameList = null
    _layoutGDNodeList = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes() {
        _globals = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        _layoutNameList = BasicArrayListD.new()
        _layoutGDNodeList = BasicArrayListD.new()
  }
    

    static getInstance() {
        if ((GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.instance == NullUtil.getInstance().NULL_OBJECT)) {
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.instance = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.new()
        }
        return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.instance
    }
    

    createSpecialAnimationImageResources() {
        var jerror0 = Fiber.new {
            return JR.methodReturn(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.getInstanceOrCreate())
        }.try()
        if (jerror0 != null &amp;&amp; !JR.isMethodReturn(jerror0)) {
            var e = JR.caught(jerror0)
            this.logUtil.put(JR.str(this.commonStrings.EXCEPTION_LABEL) + "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources", this, this.commonStrings.CONSTRUCTOR, e)
        }
        if (JR.isMethodReturn(jerror0)) return jerror0.value
        return null
    }
    

    createSpecialAnimationGDResources() {
        var jerror1 = Fiber.new {
            return JR.methodReturn(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getInstanceOrCreate())
        }.try()
        if (jerror1 != null &amp;&amp; !JR.isMethodReturn(jerror1)) {
            var e = JR.caught(jerror1)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
        }
        if (JR.isMethodReturn(jerror1)) return jerror1.value
        return null
    }
    
    construct new() {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes()
        super(AnimationBehavior.getInstance())
        initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes()
        var jerror2 = Fiber.new {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
            var imageResources = this.createSpecialAnimationImageResources()
            var resources = this.createSpecialAnimationGDResources()
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR)
        }.try()
        if (jerror2 != null) {
            var e = JR.caught(jerror2)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
        }
    }
}

import "../../../../org/allbinary/animation/AnimationBehavior" for AnimationBehavior
import "../../../../org/allbinary/logic/NullUtil" for NullUtil
import "../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources

</xsl:text></xsl:template>
<xsl:variable name="name0" select="/game/externalLayouts[associatedLayout=$scene/name][1]/name"/>
<xsl:variable name="name1" select="/game/externalLayouts[associatedLayout=$scene/name][2]/name"/>
<xsl:variable name="name2" select="$scene/objects[2]/name"/>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
