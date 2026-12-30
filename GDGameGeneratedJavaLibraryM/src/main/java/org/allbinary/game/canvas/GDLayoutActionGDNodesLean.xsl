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
<xsl:variable name="node17130" select="number(substring(generate-id($actions[1]),2)) - 65536"/>
<xsl:variable name="node17144" select="number(substring(generate-id($actions[2]),2)) - 65536"/>
<xsl:variable name="node17158" select="number(substring(generate-id($actions[3]),2)) - 65536"/>
<xsl:variable name="node17176" select="number(substring(generate-id($actions[4]),2)) - 65536"/>
<xsl:variable name="node17194" select="number(substring(generate-id($actions[5]),2)) - 65536"/>
<xsl:variable name="node17212" select="number(substring(generate-id($actions[6]),2)) - 65536"/>
<xsl:variable name="node17230" select="number(substring(generate-id($actions[7]),2)) - 65536"/>
<xsl:variable name="node17248" select="number(substring(generate-id($actions[8]),2)) - 65536"/>
<xsl:variable name="node17266" select="number(substring(generate-id($actions[9]),2)) - 65536"/>
<xsl:variable name="node17284" select="number(substring(generate-id($actions[10]),2)) - 65536"/>
<xsl:variable name="node17302" select="number(substring(generate-id($actions[11]),2)) - 65536"/>
<xsl:variable name="node17320" select="number(substring(generate-id($actions[12]),2)) - 65536"/>
<xsl:variable name="node17338" select="number(substring(generate-id($actions[13]),2)) - 65536"/>
<xsl:variable name="node17421" select="number(substring(generate-id($actions[14]),2)) - 65536"/>
<xsl:variable name="node17439" select="number(substring(generate-id($actions[15]),2)) - 65536"/>
<xsl:variable name="node17466" select="number(substring(generate-id($actions[16]),2)) - 65536"/>
<xsl:variable name="node17484" select="number(substring(generate-id($actions[17]),2)) - 65536"/>
<xsl:variable name="node17511" select="number(substring(generate-id($actions[18]),2)) - 65536"/>
<xsl:variable name="node17529" select="number(substring(generate-id($actions[19]),2)) - 65536"/>
<xsl:variable name="node17556" select="number(substring(generate-id($actions[20]),2)) - 65536"/>
<xsl:variable name="node17574" select="number(substring(generate-id($actions[21]),2)) - 65536"/>
<xsl:variable name="node17836" select="number(substring(generate-id($conditions[3]),2)) - 65536"/>
<xsl:variable name="node18005" select="number(substring(generate-id($actions[34]),2)) - 65536"/>
<xsl:variable name="node18556" select="number(substring(generate-id($events[27]),2)) - 65536"/>
<xsl:variable name="node18820" select="number(substring(generate-id($events[32]),2)) - 65536"/>
<xsl:variable name="node19766" select="number(substring(generate-id($conditions[32]),2)) - 65536"/>
<xsl:variable name="node20214" select="number(substring(generate-id($conditions[40]),2)) - 65536"/>
<xsl:variable name="node20310" select="number(substring(generate-id($events[64]),2)) - 65536"/>
<xsl:variable name="node21053" select="number(substring(generate-id($conditions[51]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment8"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutActionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD0SpecialAnimationActionGDNodes

def jfields (this : JV) : JM JV := do
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "abeClientInformation" (&lt;- JR.getStatic "GDGameSoftwareInfo" "TEMP_HACK_CLIENT_INFORMATION")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GD0SpecialAnimationActionGDNodes" "instance" (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (&lt;- JR.eq (&lt;- JR.getStatic "GD0SpecialAnimationActionGDNodes" "instance") (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "GD0SpecialAnimationActionGDNodes" "instance" (&lt;- JR.new "GD0SpecialAnimationActionGDNodes" #[])
        pure ()
    return (&lt;- JR.getStatic "GD0SpecialAnimationActionGDNodes" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "SpecialAnimation" this #[(&lt;- JR.callStatic "AnimationBehavior" "getInstance_0" #[])]
    let _ &lt;- jfields this
    try
        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationActionGDNodes" "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationActionGDNodes" "commonStrings") "START"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationActionGDNodes" "commonStrings") "CONSTRUCTOR")])
        let mut l_scale : JV := (JR.asF (&lt;- JR.getField (&lt;- JR.callStatic "GD0LayoutUtil" "getInstance_0" #[]) "scale"))
        let mut l_scaleLayout : JV := (JR.asI (JV.int 1))
        let mut l_scaleTouchButtons : JV := (JR.asF (JV.float 1.0))
        let mut l_globalImageResources : JV := (&lt;- JR.callStatic "GDGlobalSpecialAnimationImageResources" "getInstanceOrCreate_0" #[])
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "</xsl:text><xsl:value-of select="$node17130"/><xsl:text>")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "</xsl:text><xsl:value-of select="$node17144"/><xsl:text>")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "</xsl:text><xsl:value-of select="$node17158"/><xsl:text>")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "</xsl:text><xsl:value-of select="$node17176"/><xsl:text>")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "</xsl:text><xsl:value-of select="$node17194"/><xsl:text>")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "</xsl:text><xsl:value-of select="$node17212"/><xsl:text>")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "</xsl:text><xsl:value-of select="$node17230"/><xsl:text>")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "</xsl:text><xsl:value-of select="$node17248"/><xsl:text>")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "</xsl:text><xsl:value-of select="$node17266"/><xsl:text>")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "</xsl:text><xsl:value-of select="$node17284"/><xsl:text>")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "</xsl:text><xsl:value-of select="$node17302"/><xsl:text>")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "</xsl:text><xsl:value-of select="$node17320"/><xsl:text>")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>")
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "</xsl:text><xsl:value-of select="$node17338"/><xsl:text>")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "</xsl:text><xsl:value-of select="$node17421"/><xsl:text>")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "</xsl:text><xsl:value-of select="$node17439"/><xsl:text>")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "</xsl:text><xsl:value-of select="$node17466"/><xsl:text>")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "</xsl:text><xsl:value-of select="$node17484"/><xsl:text>")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "</xsl:text><xsl:value-of select="$node17511"/><xsl:text>")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "</xsl:text><xsl:value-of select="$node17529"/><xsl:text>")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "</xsl:text><xsl:value-of select="$node17556"/><xsl:text>")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "</xsl:text><xsl:value-of select="$node17574"/><xsl:text>")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17634")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "17634")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17634") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_17634")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17699")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "17699")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17699") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_17699")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17727")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "17727")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17727") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_17727")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17748")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "17748")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17748") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_17748")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17778")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "17778")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17778") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_17778")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "</xsl:text><xsl:value-of select="$node17836"/><xsl:text>")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17864")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "17864")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17864") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_17864")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17885")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "17885")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17885") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_17885")
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17915")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "17915")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17915") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_17915")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17933")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "17933")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17933") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_17933")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "</xsl:text><xsl:value-of select="$node18005"/><xsl:text>")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18027")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18027")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18027") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_18027")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18045")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18045")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18045") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_18045")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18067")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18067")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18067") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_18067")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18085")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18085")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18085") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_18085")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18107")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18107")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18107") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_18107")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18132")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18132")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18132") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_18132")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18150")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18150")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18150") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_18150")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18168")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18168")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18168") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_18168")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18264")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18264")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18264") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_18264")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18282")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18282")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18282") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_18282")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18324")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18324")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18324") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_18324")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18338")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18338")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18338") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_18338")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18350")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18350")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18350") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_18350")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18362")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18362")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18362") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_18362")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18402")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18402")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18402") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_18402")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18420")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18420")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18420") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_18420")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18438")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18438")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18438") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_18438")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18506")) JV.null) then
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18506")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18506") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_18506")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18528")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18528")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18528") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_18528")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "</xsl:text><xsl:value-of select="$node18556"/><xsl:text>")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18574")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18574")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18574") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_18574")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18592")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18592")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18592") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_18592")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18660")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18660")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18660") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_18660")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18682")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18682")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18682") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_18682")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18716")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18716")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18716") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_18716")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18734")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18734")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18734") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_18734")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18752")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18752")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18752") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_18752")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "</xsl:text><xsl:value-of select="$node18820"/><xsl:text>")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18842")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18842")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18842") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_18842")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18860")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18860")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18860") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_18860")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18895")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18895")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18895") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_18895")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18909")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18909")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18909") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_18909")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18993")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18993")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18993") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_18993")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19011")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19011")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19011") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_19011")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19052")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19052")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19052") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_19052")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19095")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19095")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19095") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_19095")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19113")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19113")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19113") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_19113")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19190")) JV.null) then
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19190")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19190") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_19190")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19259")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19259")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19259") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_19259")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19277")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19277")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19277") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_19277")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19319")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19319")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19319") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_19319")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19337")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19337")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19337") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_19337")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19379")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19379")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19379") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_19379")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19397")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19397")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19397") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_19397")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19439")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19439")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19439") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_19439")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19457")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19457")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19457") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_19457")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19499")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19499")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19499") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_19499")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19517")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19517")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19517") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_19517")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19578")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19578")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19578") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_19578")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19592")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19592")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19592") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_19592")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19606")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19606")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19606") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_19606")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19620")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19620")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19620") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_19620")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19634")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19634")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19634") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_19634")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19699")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19699")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19699") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_19699")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "</xsl:text><xsl:value-of select="$node19766"/><xsl:text>")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19833")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19833")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19833") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_19833")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19855")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19855")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19855") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_19855")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19948")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19948")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19948") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_19948")
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20010")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20010")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20010") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_20010")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20072")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20072")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20072") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_20072")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20094")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20094")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20094") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_20094")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20168")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20168")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20168") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_20168")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20182")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20182")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20182") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_20182")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20196")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20196")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20196") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_20196")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "</xsl:text><xsl:value-of select="$node20214"/><xsl:text>")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20232")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20232")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20232") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_20232")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20282")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20282")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20282") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_20282")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20296")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20296")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20296") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_20296")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "</xsl:text><xsl:value-of select="$node20310"/><xsl:text>")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20328")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20328")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20328") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_20328")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20378")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20378")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20378") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_20378")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20392")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20392")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20392") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_20392")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20406")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20406")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20406") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_20406")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20437")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20437")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20437") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_20437")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20478")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20478")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20478") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_20478")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20525")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20525")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20525") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_20525")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20566")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20566")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20566") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_20566")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20580")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20580")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20580") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_20580")
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20627")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20627")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20627") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_20627")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20641")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20641")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20641") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_20641")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20655")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20655")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20655") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_20655")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20673")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20673")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20673") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_20673")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20767")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20767")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20767") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_20767")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20789")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20789")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20789") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_20789")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20810")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20810")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20810") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_20810")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20847")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20847")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20847") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_20847")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20901")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20901")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20901") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_20901")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20915")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20915")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20915") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_20915")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20929")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20929")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20929") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_20929")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20947")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20947")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20947") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_20947")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20965")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20965")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20965") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_20965")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21037")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "21037")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21037") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action1GDNodes" "getInstance_0" #[]) "NODE_21037")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "</xsl:text><xsl:value-of select="$node21053"/><xsl:text>")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21100")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "21100")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21100") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_21100")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21224")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "21224")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21224") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_21224")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21272")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "21272")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21272") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_21272")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21290")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "21290")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21290") (&lt;- JR.getField (&lt;- JR.callStatic "GD0Action0GDNodes" "getInstance_0" #[]) "NODE_21290")
        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationActionGDNodes" "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationActionGDNodes" "commonStrings") "END"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationActionGDNodes" "commonStrings") "CONSTRUCTOR")])
        pure ()
    catch jex0 =&gt;
        if (&lt;- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationActionGDNodes" "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationActionGDNodes" "commonStrings") "EXCEPTION"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationActionGDNodes" "commonStrings") "CONSTRUCTOR"), l_e])
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>            pure ()
        else
            throw jex0
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationActionGDNodes",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationActionGDNodes",
    super := "SpecialAnimation",
    interfaces := #[],
    isInterface := false,
    fields := #[("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("abeClientInformation", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationActionGDNodes


</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD1SpecialAnimationActionGDNodes

def jfields (this : JV) : JM JV := do
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "abeClientInformation" (&lt;- JR.getStatic "GDGameSoftwareInfo" "TEMP_HACK_CLIENT_INFORMATION")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GD1SpecialAnimationActionGDNodes" "instance" (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (&lt;- JR.eq (&lt;- JR.getStatic "GD1SpecialAnimationActionGDNodes" "instance") (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "GD1SpecialAnimationActionGDNodes" "instance" (&lt;- JR.new "GD1SpecialAnimationActionGDNodes" #[])
        pure ()
    return (&lt;- JR.getStatic "GD1SpecialAnimationActionGDNodes" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "SpecialAnimation" this #[(&lt;- JR.callStatic "AnimationBehavior" "getInstance_0" #[])]
    let _ &lt;- jfields this
    try
        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimationActionGDNodes" "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationActionGDNodes" "commonStrings") "START"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationActionGDNodes" "commonStrings") "CONSTRUCTOR")])
        let mut l_scale : JV := (JR.asF (&lt;- JR.getField (&lt;- JR.callStatic "GD1LayoutUtil" "getInstance_0" #[]) "scale"))
        let mut l_scaleLayout : JV := (JR.asI (JV.int 1))
        let mut l_scaleTouchButtons : JV := (JR.asF (&lt;- JR.call (&lt;- JR.callStatic "GDConfig" "getInstance_0" #[]) "getGameScale_3" #[(JV.float 1.0), (JV.float 1.0), (JV.float 1.0)]))
        let mut l_globalImageResources : JV := (&lt;- JR.callStatic "GDGlobalSpecialAnimationImageResources" "getInstanceOrCreate_0" #[])
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22266")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "22266")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22266") (&lt;- JR.getField (&lt;- JR.callStatic "GD1Action1GDNodes" "getInstance_0" #[]) "NODE_22266")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22284")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "22284")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22284") (&lt;- JR.getField (&lt;- JR.callStatic "GD1Action0GDNodes" "getInstance_0" #[]) "NODE_22284")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22302")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "22302")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22302") (&lt;- JR.getField (&lt;- JR.callStatic "GD1Action0GDNodes" "getInstance_0" #[]) "NODE_22302")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22320")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "22320")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22320") (&lt;- JR.getField (&lt;- JR.callStatic "GD1Action0GDNodes" "getInstance_0" #[]) "NODE_22320")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22338")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "22338")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22338") (&lt;- JR.getField (&lt;- JR.callStatic "GD1Action1GDNodes" "getInstance_0" #[]) "NODE_22338")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22406")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "22406")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22406") (&lt;- JR.getField (&lt;- JR.callStatic "GD1Action1GDNodes" "getInstance_0" #[]) "NODE_22406")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22440")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "22440")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22440") (&lt;- JR.getField (&lt;- JR.callStatic "GD1Action0GDNodes" "getInstance_0" #[]) "NODE_22440")
        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimationActionGDNodes" "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationActionGDNodes" "commonStrings") "END"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationActionGDNodes" "commonStrings") "CONSTRUCTOR")])
        pure ()
    catch jex0 =&gt;
        if (&lt;- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimationActionGDNodes" "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationActionGDNodes" "commonStrings") "EXCEPTION"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationActionGDNodes" "commonStrings") "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex0
    pure this

initialize JR.registerClass {
    name := "GD1SpecialAnimationActionGDNodes",
    javaName := "org.allbinary.game.canvas.GD1SpecialAnimationActionGDNodes",
    super := "SpecialAnimation",
    interfaces := #[],
    isInterface := false,
    fields := #[("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("abeClientInformation", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD1SpecialAnimationActionGDNodes


</xsl:text>
</xsl:template>
</xsl:stylesheet>
