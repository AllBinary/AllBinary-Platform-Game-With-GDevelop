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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameSounds</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.media.audio
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDGameSounds

def jfields (this : JV) : JM JV := do
    JR.setField this "soundInterfaceArray" (&lt;- JR.newArray "L" 1 #[(JV.int 0)])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JV.int 0))
    let mut l_list : JV := (&lt;- JR.new "BasicArrayListD" #[])
    let _ := (&lt;- JR.call l_list "add_1" #[(&lt;- JR.callStatic "SelectSound" "getInstance_0" #[])])
    let _ := (&lt;- JR.call l_list "add_1" #[(&lt;- JR.callStatic "ErrorSound" "getInstance_0" #[])])
    let mut l_gd0GameMusicFactory : JV := (&lt;- JR.callStatic "GD0GameMusicFactory" "getInstance_0" #[])
    let _ := (&lt;- JR.call l_list "addAllList_1" #[(&lt;- JR.getField l_gd0GameMusicFactory "soundList")])
    let mut l_gd0GameSoundsFactory : JV := (&lt;- JR.callStatic "GD0GameSoundsFactory" "getInstance_0" #[])
    let _ := (&lt;- JR.call l_list "addAllList_1" #[(&lt;- JR.getField l_gd0GameSoundsFactory "soundList")])
    let mut l_gd1GameMusicFactory : JV := (&lt;- JR.callStatic "GD1GameMusicFactory" "getInstance_0" #[])
    let _ := (&lt;- JR.call l_list "addAllList_1" #[(&lt;- JR.getField l_gd1GameMusicFactory "soundList")])
    let mut l_gd1GameSoundsFactory : JV := (&lt;- JR.callStatic "GD1GameSoundsFactory" "getInstance_0" #[])
    let _ := (&lt;- JR.call l_list "addAllList_1" #[(&lt;- JR.getField l_gd1GameSoundsFactory "soundList")])
    let mut l_size : JV := (JR.asI (&lt;- JR.call l_list "size_0" #[]))
    JR.setField this "soundInterfaceArray" (&lt;- JR.newArray "L" 1 #[l_size])
    if true then
        let mut l_index2 : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index2 l_size)) then break
            JR.aset (&lt;- JR.getField this "soundInterfaceArray") l_index2 (&lt;- JR.call l_list "get_1" #[l_index2])
            l_index2 := (JR.inc l_index2)
            pure ()
        pure ()
    pure JV.null


def m_getSoundInterfaceArray_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (&lt;- JR.getField this "soundInterfaceArray")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "BaseSoundsFactory" this #[]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GDGameSounds",
    javaName := "org.allbinary.media.audio.GDGameSounds",
    super := "BaseSoundsFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[("soundInterfaceArray", JV.null)],
    statics := #[],
    methods := #[
        ("init_0", #[], false, m_init_0), 
        ("getSoundInterfaceArray_0", #[], false, m_getSoundInterfaceArray_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDGameSounds


</xsl:text>
</xsl:template>
</xsl:stylesheet>
