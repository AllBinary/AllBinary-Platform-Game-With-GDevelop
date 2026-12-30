<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="roots" select="$scene | /game/externalLayouts[associatedLayout = $scene/name] | /game/externalEvents[associatedLayout = $scene/name]"/>
<xsl:variable name="events" select="$roots//events"/>
<xsl:variable name="actions" select="$events/actions"/>
<xsl:variable name="conditions" select="$events/conditions | $events/whileConditions | $events/conditions//subInstructions"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="true()"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGlobalsGDResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDGlobalsGDResources

def jfields (this : JV) : JM JV := do
    JR.setField this "basicColorUtil" (&lt;- JR.callStatic "BasicColorUtil" "getInstance_0" #[])
    JR.setField this "pointFactory" (&lt;- JR.callStatic "PointFactory" "getInstance_0" #[])
    JR.setField this "smallBasicColorCacheFactory" (&lt;- JR.callStatic "SmallBasicColorCacheFactory" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "specialAnimationResources" (&lt;- JR.callStatic "GDGlobalSpecialAnimationResources" "getInstance_0" #[])
    JR.setField this "animationInterfaceFactoryInterfaceFactory" (&lt;- JR.new "GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDGlobalsGDResources" "instance" (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstanceOrCreate_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (&lt;- JR.eq (&lt;- JR.getStatic "GDGlobalsGDResources" "instance") (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "GDGlobalsGDResources" "instance" (&lt;- JR.new "GDGlobalsGDResources" #[])
        pure ()
    return (&lt;- JR.getStatic "GDGlobalsGDResources" "instance")


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (&lt;- JR.getStatic "GDGlobalsGDResources" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "SpecialAnimation" this #[(&lt;- JR.callStatic "AnimationBehavior" "getInstance_0" #[])]
    let _ &lt;- jfields this
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GDGlobalsGDResources" "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GDGlobalsGDResources" "commonStrings") "START"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GDGlobalsGDResources" "commonStrings") "CONSTRUCTOR")])
    let mut l_features : JV := (&lt;- JR.callStatic "Features" "getInstance_0" #[])
    let mut l_openGLFeatureFactory : JV := (&lt;- JR.callStatic "OpenGLFeatureFactory" "getInstance_0" #[])
    let mut l_isThreed : JV := (JV.bool false)
    if JR.truth (&lt;- JR.cor (&lt;- JR.call l_features "isFeature_1" #[(&lt;- JR.getField l_openGLFeatureFactory "OPENGL_2D_AND_3D")]) (do pure (&lt;- JR.call l_features "isFeature_1" #[(&lt;- JR.getField l_openGLFeatureFactory "OPENGL_3D")]))) then
        l_isThreed := (JV.bool true)
        pure ()
    let _ := (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "init_1" #[(JV.int (-1))])
    let mut l_scale : JV := (JR.asF (&lt;- JR.call (&lt;- JR.callStatic "GDConfig" "getInstance_0" #[]) "getGameScale_3" #[(JV.float 1.0), (JV.float 1.0), (JV.float 1.0)]))
    let mut l_colorAsInt : JV := (JR.asI (JV.int 0))
    let mut l_basicColor : JV := JV.null
    let mut l_size : JV := (JR.asI (JV.int 0))
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GDGlobalsGDResources" "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GDGlobalsGDResources" "commonStrings") "END"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GDGlobalsGDResources" "commonStrings") "CONSTRUCTOR")])
    pure this

initialize JR.registerClass {
    name := "GDGlobalsGDResources",
    javaName := "org.allbinary.game.canvas.GDGlobalsGDResources",
    super := "SpecialAnimation",
    interfaces := #[],
    isInterface := false,
    fields := #[("basicColorUtil", JV.null), ("pointFactory", JV.null), ("smallBasicColorCacheFactory", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("specialAnimationResources", JV.null), ("animationInterfaceFactoryInterfaceFactory", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstanceOrCreate_0", #[], true, m_getInstanceOrCreate_0), 
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDGlobalsGDResources


</xsl:text>
</xsl:template>
</xsl:stylesheet>
