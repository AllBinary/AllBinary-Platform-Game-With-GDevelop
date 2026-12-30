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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameSoftwareInfo</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDGameSoftwareInfo

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDGameSoftwareInfo" "TEMP_HACK_CLIENT_INFORMATION" (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    JR.setStatic "GDGameSoftwareInfo" "SINGLETON" (&lt;- JR.new "SoftwareInformation" #[(JV.str "</xsl:text><xsl:value-of select="/game/properties/packageName"/><xsl:text>.GDGame"), (JV.str "1.2.0"), (JV.str "invaders")])
    pure JV.null


def m_setTempClientInformation_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_clientInformation : JV := (JR.arg jargs 0)
    JR.setStatic "GDGameSoftwareInfo" "TEMP_HACK_CLIENT_INFORMATION" l_clientInformation
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (&lt;- JR.getStatic "GDGameSoftwareInfo" "SINGLETON")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "Object" this #[]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GDGameSoftwareInfo",
    javaName := "org.allbinary.game.canvas.GDGameSoftwareInfo",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("USES_RIGHT_MOUSE_BUTTON", (JV.bool false)), ("TEMP_HACK_CLIENT_INFORMATION", JV.null), ("SINGLETON", JV.null)],
    methods := #[
        ("setTempClientInformation_1", #["ClientInformation"], true, m_setTempClientInformation_1), 
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDGameSoftwareInfo


</xsl:text>
</xsl:template>
</xsl:stylesheet>
