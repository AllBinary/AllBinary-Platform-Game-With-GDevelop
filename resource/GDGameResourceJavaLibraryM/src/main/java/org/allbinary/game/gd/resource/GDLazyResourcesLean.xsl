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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLazyResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.gd.resource
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDLazyResources

def jfields (this : JV) : JM JV := do
    JR.setField this "gdResources" (&lt;- JR.callStatic "GDResources" "getInstance_0" #[])
    JR.setField this "imageResourceWidthArray" (&lt;- JR.arrayOf "I" #[(JV.int 32), (JV.int 5), (JV.int 512), (JV.int 512), (JV.int 512), (JV.int 2048), (JV.int 64), (JV.int 2048), (JV.int 48), (JV.int 8), (JV.int 16), (JV.int 48), (JV.int 48), (JV.int 48)])
    JR.setField this "imageResourceHeightArray" (&lt;- JR.arrayOf "I" #[(JV.int 32), (JV.int 8), (JV.int 512), (JV.int 512), (JV.int 512), (JV.int 1365), (JV.int 64), (JV.int 1583), (JV.int 48), (JV.int 8), (JV.int 16), (JV.int 48), (JV.int 48), (JV.int 48)])
    JR.setField this "requiredResourcesBeforeLoadingArray" (&lt;- JR.arrayOf "L" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDLazyResources" "instance" (&lt;- JR.new "GDLazyResources" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (&lt;- JR.getStatic "GDLazyResources" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "Object" this #[]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GDLazyResources",
    javaName := "org.allbinary.game.gd.resource.GDLazyResources",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("gdResources", JV.null), ("imageResourceWidthArray", JV.null), ("imageResourceHeightArray", JV.null), ("requiredResourcesBeforeLoadingArray", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDLazyResources


</xsl:text>
</xsl:template>
</xsl:stylesheet>
