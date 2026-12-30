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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GameSoundsFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.media.audio
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD0GameSoundsFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (&lt;- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (&lt;- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "soundList" (&lt;- JR.new "BasicArrayListD" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GD0GameSoundsFactory" "instance" (&lt;- JR.new "GD0GameSoundsFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (&lt;- JR.getStatic "GD0GameSoundsFactory" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "Object" this #[]
    let _ &lt;- jfields this
    try
        let _ := (&lt;- JR.call (&lt;- JR.getField this "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "CONSTRUCTOR"), this, (&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "CONSTRUCTOR")])
        let _ := (&lt;- JR.call (&lt;- JR.getField this "soundList") "add_1" #[(&lt;- JR.callStatic "GDLowrandomSound" "getInstance_0" #[])])
        let _ := (&lt;- JR.call (&lt;- JR.getField this "soundList") "add_1" #[(&lt;- JR.callStatic "GDLaserretro004Sound" "getInstance_0" #[])])
        let _ := (&lt;- JR.call (&lt;- JR.getField this "soundList") "add_1" #[(&lt;- JR.callStatic "GDBombLaserretro003Sound" "getInstance_0" #[])])
        let _ := (&lt;- JR.call (&lt;- JR.getField this "soundList") "add_1" #[(&lt;- JR.callStatic "GDTwotone2Sound" "getInstance_0" #[])])
        let _ := (&lt;- JR.call (&lt;- JR.getField this "soundList") "add_1" #[(&lt;- JR.callStatic "GDRetroExplosionShort07Sound" "getInstance_0" #[])])
        let _ := (&lt;- JR.call (&lt;- JR.getField this "soundList") "add_1" #[(&lt;- JR.callStatic "GDRetroExplosionShort08Sound" "getInstance_0" #[])])
        let _ := (&lt;- JR.call (&lt;- JR.getField this "soundList") "add_1" #[(&lt;- JR.callStatic "GDRetroExplosionShort10Sound" "getInstance_0" #[])])
        pure ()
    catch jex0 =&gt;
        if (&lt;- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (&lt;- JR.call (&lt;- JR.getField this "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "EXCEPTION"), this, (&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex0
    pure this

initialize JR.registerClass {
    name := "GD0GameSoundsFactory",
    javaName := "org.allbinary.media.audio.GD0GameSoundsFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("soundList", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0GameSoundsFactory


</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.media.audio
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD1GameSoundsFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (&lt;- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (&lt;- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "soundList" (&lt;- JR.new "BasicArrayListD" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GD1GameSoundsFactory" "instance" (&lt;- JR.new "GD1GameSoundsFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (&lt;- JR.getStatic "GD1GameSoundsFactory" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "Object" this #[]
    let _ &lt;- jfields this
    try
        let _ := (&lt;- JR.call (&lt;- JR.getField this "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "CONSTRUCTOR"), this, (&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "CONSTRUCTOR")])
        pure ()
    catch jex0 =&gt;
        if (&lt;- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (&lt;- JR.call (&lt;- JR.getField this "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "EXCEPTION"), this, (&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex0
    pure this

initialize JR.registerClass {
    name := "GD1GameSoundsFactory",
    javaName := "org.allbinary.media.audio.GD1GameSoundsFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("soundList", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD1GameSoundsFactory


</xsl:text>
</xsl:template>
</xsl:stylesheet>
