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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDExtensionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDExtensionGDNodes

def jfields (this : JV) : JM JV := do
    JR.setField this "stringUtil" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "arrayUtil" (&lt;- JR.callStatic "ArrayUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdNodeStatsFactory" (&lt;- JR.callStatic "GDNodeStatsFactory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDExtensionGDNodes" "instance" (&lt;- JR.new "GDExtensionGDNodes" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (&lt;- JR.getStatic "GDExtensionGDNodes" "instance")


def m_mod_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asI (JR.arg jargs 0))
    let mut l_mod : JV := (JR.asI (JR.arg jargs 1))
    return (JR.asI (&lt;- JR.rem l_value l_mod))


def m_round_1_int (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI l_value)


def m_round_1_long (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asJ (JR.arg jargs 0))
    return (JR.asJ l_value)


def m_round_1_float (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asF (JR.arg jargs 0))
    return (JR.asF (JR.toF (&lt;- JR.callStatic "Math" "round_1" #[l_value])))


def m_GetArgumentAsNumber_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI l_value)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "SpecialAnimation" this #[(&lt;- JR.callStatic "AnimationBehavior" "getInstance_0" #[])]
    let _ &lt;- jfields this
    try
        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GDExtensionGDNodes" "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GDExtensionGDNodes" "commonStrings") "START"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GDExtensionGDNodes" "commonStrings") "CONSTRUCTOR")])
        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GDExtensionGDNodes" "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GDExtensionGDNodes" "commonStrings") "END"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GDExtensionGDNodes" "commonStrings") "CONSTRUCTOR")])
        pure ()
    catch jex0 =&gt;
        if (&lt;- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GDExtensionGDNodes" "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GDExtensionGDNodes" "commonStrings") "EXCEPTION"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GDExtensionGDNodes" "commonStrings") "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex0
    pure this

initialize JR.registerClass {
    name := "GDExtensionGDNodes",
    javaName := "org.allbinary.game.canvas.GDExtensionGDNodes",
    super := "SpecialAnimation",
    interfaces := #[],
    isInterface := false,
    fields := #[("stringUtil", JV.null), ("nullUtil", JV.null), ("arrayUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdNodeStatsFactory", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("mod_2", #["int", "int"], false, m_mod_2), 
        ("round_1", #["int"], false, m_round_1_int), 
        ("round_1", #["long"], false, m_round_1_long), 
        ("round_1", #["float"], false, m_round_1_float), 
        ("GetArgumentAsNumber_1", #["int"], false, m_GetArgumentAsNumber_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDExtensionGDNodes


</xsl:text>
</xsl:template>
</xsl:stylesheet>
