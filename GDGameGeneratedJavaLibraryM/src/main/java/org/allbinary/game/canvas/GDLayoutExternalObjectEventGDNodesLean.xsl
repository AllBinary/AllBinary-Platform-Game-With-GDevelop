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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutExternalObjectEventGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD0SpecialAnimationExternalObjectEventGDNodes

def jfields (this : JV) : JM JV := do
    JR.setField this "stringUtil" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "arrayUtil" (&lt;- JR.callStatic "ArrayUtil" "getInstance_0" #[])
    JR.setField this "gameTickDisplayInfoSingleton" (&lt;- JR.callStatic "GameTickDisplayInfoSingleton" "getInstance_0" #[])
    JR.setField this "smallIntegerSingletonFactory" (&lt;- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[])
    JR.setField this "objectStrings" (&lt;- JR.callStatic "GDObjectStrings" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GD0SpecialAnimationExternalObjectEventGDNodes" "instance" (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (&lt;- JR.eq (&lt;- JR.getStatic "GD0SpecialAnimationExternalObjectEventGDNodes" "instance") (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "GD0SpecialAnimationExternalObjectEventGDNodes" "instance" (&lt;- JR.new "GD0SpecialAnimationExternalObjectEventGDNodes" #[])
        pure ()
    return (&lt;- JR.getStatic "GD0SpecialAnimationExternalObjectEventGDNodes" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "SpecialAnimation" this #[(&lt;- JR.callStatic "AnimationBehavior" "getInstance_0" #[])]
    let _ &lt;- jfields this
    try
        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationExternalObjectEventGDNodes" "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationExternalObjectEventGDNodes" "commonStrings") "START"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationExternalObjectEventGDNodes" "commonStrings") "CONSTRUCTOR")])
        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationExternalObjectEventGDNodes" "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationExternalObjectEventGDNodes" "commonStrings") "END"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationExternalObjectEventGDNodes" "commonStrings") "CONSTRUCTOR")])
        pure ()
    catch jex0 =&gt;
        if (&lt;- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationExternalObjectEventGDNodes" "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationExternalObjectEventGDNodes" "commonStrings") "EXCEPTION"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationExternalObjectEventGDNodes" "commonStrings") "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex0
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationExternalObjectEventGDNodes",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationExternalObjectEventGDNodes",
    super := "SpecialAnimation",
    interfaces := #[],
    isInterface := false,
    fields := #[("stringUtil", JV.null), ("nullUtil", JV.null), ("arrayUtil", JV.null), ("gameTickDisplayInfoSingleton", JV.null), ("smallIntegerSingletonFactory", JV.null), ("objectStrings", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationExternalObjectEventGDNodes


</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD1SpecialAnimationExternalObjectEventGDNodes

def jfields (this : JV) : JM JV := do
    JR.setField this "stringUtil" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "arrayUtil" (&lt;- JR.callStatic "ArrayUtil" "getInstance_0" #[])
    JR.setField this "gameTickDisplayInfoSingleton" (&lt;- JR.callStatic "GameTickDisplayInfoSingleton" "getInstance_0" #[])
    JR.setField this "smallIntegerSingletonFactory" (&lt;- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[])
    JR.setField this "objectStrings" (&lt;- JR.callStatic "GDObjectStrings" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD1SpecialAnimationGlobals" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GD1SpecialAnimationExternalObjectEventGDNodes" "instance" (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (&lt;- JR.eq (&lt;- JR.getStatic "GD1SpecialAnimationExternalObjectEventGDNodes" "instance") (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "GD1SpecialAnimationExternalObjectEventGDNodes" "instance" (&lt;- JR.new "GD1SpecialAnimationExternalObjectEventGDNodes" #[])
        pure ()
    return (&lt;- JR.getStatic "GD1SpecialAnimationExternalObjectEventGDNodes" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "SpecialAnimation" this #[(&lt;- JR.callStatic "AnimationBehavior" "getInstance_0" #[])]
    let _ &lt;- jfields this
    try
        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimationExternalObjectEventGDNodes" "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationExternalObjectEventGDNodes" "commonStrings") "START"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationExternalObjectEventGDNodes" "commonStrings") "CONSTRUCTOR")])
        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimationExternalObjectEventGDNodes" "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationExternalObjectEventGDNodes" "commonStrings") "END"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationExternalObjectEventGDNodes" "commonStrings") "CONSTRUCTOR")])
        pure ()
    catch jex0 =&gt;
        if (&lt;- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimationExternalObjectEventGDNodes" "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationExternalObjectEventGDNodes" "commonStrings") "EXCEPTION"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationExternalObjectEventGDNodes" "commonStrings") "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex0
    pure this

initialize JR.registerClass {
    name := "GD1SpecialAnimationExternalObjectEventGDNodes",
    javaName := "org.allbinary.game.canvas.GD1SpecialAnimationExternalObjectEventGDNodes",
    super := "SpecialAnimation",
    interfaces := #[],
    isInterface := false,
    fields := #[("stringUtil", JV.null), ("nullUtil", JV.null), ("arrayUtil", JV.null), ("gameTickDisplayInfoSingleton", JV.null), ("smallIntegerSingletonFactory", JV.null), ("objectStrings", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD1SpecialAnimationExternalObjectEventGDNodes


</xsl:text>
</xsl:template>
</xsl:stylesheet>
