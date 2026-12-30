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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGlobalsAnimation</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDGlobalsSpecialAnimation

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "arrayUtil" (&lt;- JR.callStatic "ArrayUtil" "getInstance_0" #[])
    JR.setField this "pointFactory" (&lt;- JR.callStatic "PointFactory" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDGlobalsSpecialAnimation" "instance" (&lt;- JR.new "GDGlobalsSpecialAnimation" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (&lt;- JR.getStatic "GDGlobalsSpecialAnimation" "instance")


def m_process_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_timeDelta : JV := (JR.asJ (JR.arg jargs 0))
    try
        let mut l_size : JV := (JR.asI (JV.int 0))
        pure ()
    catch jex0 =&gt;
        if (&lt;- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GDGlobalsSpecialAnimation" "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GDGlobalsSpecialAnimation" "commonStrings") "EXCEPTION"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GDGlobalsSpecialAnimation" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def m_paint_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_basicColorUtil : JV := (&lt;- JR.callStatic "BasicColorSetUtil" "getInstance_0" #[])
    let _ := (&lt;- JR.call l_basicColorUtil "setBasicColorP3_3" #[l_graphics, (&lt;- JR.getField (&lt;- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "RED"), (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "RED") "intValue_0" #[])])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDSpecialAnimation" this #[]
    let _ &lt;- jfields this
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GDGlobalsSpecialAnimation" "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GDGlobalsSpecialAnimation" "commonStrings") "CONSTRUCTOR"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GDGlobalsSpecialAnimation" "commonStrings") "CONSTRUCTOR")])
    pure this

initialize JR.registerClass {
    name := "GDGlobalsSpecialAnimation",
    javaName := "org.allbinary.game.canvas.GDGlobalsSpecialAnimation",
    super := "GDSpecialAnimation",
    interfaces := #[],
    isInterface := false,
    fields := #[("nullUtil", JV.null), ("arrayUtil", JV.null), ("pointFactory", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("process_1", #["long"], false, m_process_1), 
        ("paint_3", #["Graphics", "int", "int"], false, m_paint_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDGlobalsSpecialAnimation


</xsl:text>
</xsl:template>
</xsl:stylesheet>
