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
<xsl:when test="$GDNAME='BombLaserretro003'"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$GDNAME='Laserretro004'"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:when test="$GDNAME='Lowrandom'"><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$GDNAME='RetroExplosionShort07'"><xsl:call-template name="fragment3"/></xsl:when>
<xsl:when test="$GDNAME='RetroExplosionShort08'"><xsl:call-template name="fragment4"/></xsl:when>
<xsl:when test="$GDNAME='RetroExplosionShort10'"><xsl:call-template name="fragment5"/></xsl:when>
<xsl:when test="$GDNAME='Twotone2'"><xsl:call-template name="fragment6"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDSound</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.gd.resource
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDBombLaserretro003Sound

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDBombLaserretro003Sound" "soundInterface" (&lt;- JR.new "GDBombLaserretro003Sound" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (&lt;- JR.getStatic "GDBombLaserretro003Sound" "soundInterface")


def m_getDuration_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (JV.int 0))


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "CompositeSound" this #[(JV.str "resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GDBombLaserretro003Sound",
    javaName := "org.allbinary.game.gd.resource.GDBombLaserretro003Sound",
    super := "CompositeSound",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("soundInterface", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getDuration_0", #[], false, m_getDuration_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDBombLaserretro003Sound


</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.gd.resource
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDLaserretro004Sound

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDLaserretro004Sound" "soundInterface" (&lt;- JR.new "GDLaserretro004Sound" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (&lt;- JR.getStatic "GDLaserretro004Sound" "soundInterface")


def m_getDuration_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (JV.int 0))


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "CompositeSound" this #[(JV.str "resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GDLaserretro004Sound",
    javaName := "org.allbinary.game.gd.resource.GDLaserretro004Sound",
    super := "CompositeSound",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("soundInterface", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getDuration_0", #[], false, m_getDuration_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDLaserretro004Sound


</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.gd.resource
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDLowrandomSound

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDLowrandomSound" "soundInterface" (&lt;- JR.new "GDLowrandomSound" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (&lt;- JR.getStatic "GDLowrandomSound" "soundInterface")


def m_getDuration_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (JV.int 0))


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "CompositeSound" this #[(JV.str "resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GDLowrandomSound",
    javaName := "org.allbinary.game.gd.resource.GDLowrandomSound",
    super := "CompositeSound",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("soundInterface", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getDuration_0", #[], false, m_getDuration_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDLowrandomSound


</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.gd.resource
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDRetroExplosionShort07Sound

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDRetroExplosionShort07Sound" "soundInterface" (&lt;- JR.new "GDRetroExplosionShort07Sound" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (&lt;- JR.getStatic "GDRetroExplosionShort07Sound" "soundInterface")


def m_getDuration_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (JV.int 0))


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "CompositeSound" this #[(JV.str "resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GDRetroExplosionShort07Sound",
    javaName := "org.allbinary.game.gd.resource.GDRetroExplosionShort07Sound",
    super := "CompositeSound",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("soundInterface", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getDuration_0", #[], false, m_getDuration_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDRetroExplosionShort07Sound


</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.gd.resource
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDRetroExplosionShort08Sound

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDRetroExplosionShort08Sound" "soundInterface" (&lt;- JR.new "GDRetroExplosionShort08Sound" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (&lt;- JR.getStatic "GDRetroExplosionShort08Sound" "soundInterface")


def m_getDuration_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (JV.int 0))


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "CompositeSound" this #[(JV.str "resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GDRetroExplosionShort08Sound",
    javaName := "org.allbinary.game.gd.resource.GDRetroExplosionShort08Sound",
    super := "CompositeSound",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("soundInterface", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getDuration_0", #[], false, m_getDuration_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDRetroExplosionShort08Sound


</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.gd.resource
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDRetroExplosionShort10Sound

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDRetroExplosionShort10Sound" "soundInterface" (&lt;- JR.new "GDRetroExplosionShort10Sound" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (&lt;- JR.getStatic "GDRetroExplosionShort10Sound" "soundInterface")


def m_getDuration_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (JV.int 0))


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "CompositeSound" this #[(JV.str "resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GDRetroExplosionShort10Sound",
    javaName := "org.allbinary.game.gd.resource.GDRetroExplosionShort10Sound",
    super := "CompositeSound",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("soundInterface", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getDuration_0", #[], false, m_getDuration_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDRetroExplosionShort10Sound


</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.gd.resource
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDTwotone2Sound

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDTwotone2Sound" "soundInterface" (&lt;- JR.new "GDTwotone2Sound" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (&lt;- JR.getStatic "GDTwotone2Sound" "soundInterface")


def m_getDuration_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (JV.int 0))


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "CompositeSound" this #[(JV.str "resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GDTwotone2Sound",
    javaName := "org.allbinary.game.gd.resource.GDTwotone2Sound",
    super := "CompositeSound",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("soundInterface", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getDuration_0", #[], false, m_getDuration_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDTwotone2Sound


</xsl:text>
</xsl:template>
</xsl:stylesheet>
