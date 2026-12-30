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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameCommandFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDGameCommandFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "PHASE1_GD_LAYOUT" (&lt;- JR.new "Command" #[(JV.str "Phase1"), (&lt;- JR.getField (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING"), (&lt;- JR.getStatic "Command" "SCREEN"), (JV.int 1)])
    JR.setField this "TITLE_GD_LAYOUT" (&lt;- JR.new "Command" #[(JV.str "Title"), (&lt;- JR.getField (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING"), (&lt;- JR.getStatic "Command" "SCREEN"), (JV.int 1)])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDGameCommandFactory" "instance" (&lt;- JR.new "GDGameCommandFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (&lt;- JR.getStatic "GDGameCommandFactory" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "Object" this #[]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GDGameCommandFactory",
    javaName := "org.allbinary.game.GDGameCommandFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("PHASE1_GD_LAYOUT", JV.null), ("TITLE_GD_LAYOUT", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDGameCommandFactory


</xsl:text>
</xsl:template>
</xsl:stylesheet>
