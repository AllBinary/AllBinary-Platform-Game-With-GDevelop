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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.gd.resource
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDResources

def jfields (this : JV) : JM JV := do
    JR.setField this "BLANK" (JV.str "blank.png")
    JR.setField this "BASE" (JV.str "base.png")
    JR.setField this "LEFT" (JV.str "left.png")
    JR.setField this "RIGHT" (JV.str "right.png")
    JR.setField this "FIRE" (JV.str "fire.png")
    JR.setField this "BG_2" (JV.str "bg_2.png")
    JR.setField this "SPACESTATION_002" (JV.str "spacestation_002.png")
    JR.setField this "BALACTIC_BACKGROUND_H_01_VH" (JV.str "balactic_background_h_01_vh.png")
    JR.setField this "PLAYER_18_25_SPACE_SHIPS_46" (JV.str "player_18_25_space_ships_46.png")
    JR.setField this "LASER" (JV.str "laser.png")
    JR.setField this "BOMB" (JV.str "bomb.png")
    JR.setField this "A18_25_SPACE_SHIPS_05" (JV.str "a18_25_space_ships_05.png")
    JR.setField this "A18_25_SPACE_SHIPS_29" (JV.str "a18_25_space_ships_29.png")
    JR.setField this "A18_25_SPACE_SHIPS_44" (JV.str "a18_25_space_ships_44.png")
    JR.setField this "resourceStringArray" (&lt;- JR.arrayOf "L" #[(&lt;- JR.getField this "BLANK"), (&lt;- JR.getField this "BASE"), (&lt;- JR.getField this "LEFT"), (&lt;- JR.getField this "RIGHT"), (&lt;- JR.getField this "FIRE"), (&lt;- JR.getField this "BG_2"), (&lt;- JR.getField this "SPACESTATION_002"), (&lt;- JR.getField this "BALACTIC_BACKGROUND_H_01_VH"), (&lt;- JR.getField this "PLAYER_18_25_SPACE_SHIPS_46"), (&lt;- JR.getField this "LASER"), (&lt;- JR.getField this "BOMB"), (&lt;- JR.getField this "A18_25_SPACE_SHIPS_05"), (&lt;- JR.getField this "A18_25_SPACE_SHIPS_29"), (&lt;- JR.getField this "A18_25_SPACE_SHIPS_44")])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDResources" "instance" (&lt;- JR.new "GDResources" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (&lt;- JR.getStatic "GDResources" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "Object" this #[]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GDResources",
    javaName := "org.allbinary.game.gd.resource.GDResources",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("currentLayoutRequiredTotal", (JV.int 0)), ("BLANK", JV.null), ("BASE", JV.null), ("LEFT", JV.null), ("RIGHT", JV.null), ("FIRE", JV.null), ("BG_2", JV.null), ("SPACESTATION_002", JV.null), ("BALACTIC_BACKGROUND_H_01_VH", JV.null), ("PLAYER_18_25_SPACE_SHIPS_46", JV.null), ("LASER", JV.null), ("BOMB", JV.null), ("A18_25_SPACE_SHIPS_05", JV.null), ("A18_25_SPACE_SHIPS_29", JV.null), ("A18_25_SPACE_SHIPS_44", JV.null), ("resourceStringArray", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDResources


</xsl:text>
</xsl:template>
</xsl:stylesheet>
