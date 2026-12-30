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
<xsl:variable name="node17091" select="number(substring(generate-id($events[1]),2)) - 65536"/>
<xsl:variable name="node17114" select="number(substring(generate-id($events[2]),2)) - 65536"/>
<xsl:variable name="node17416" select="number(substring(generate-id($events[5]),2)) - 65536"/>
<xsl:variable name="node17461" select="number(substring(generate-id($events[6]),2)) - 65536"/>
<xsl:variable name="node17506" select="number(substring(generate-id($events[7]),2)) - 65536"/>
<xsl:variable name="node17551" select="number(substring(generate-id($events[8]),2)) - 65536"/>
<xsl:variable name="node17626" select="number(substring(generate-id($events[10]),2)) - 65536"/>
<xsl:variable name="node19536" select="number(substring(generate-id($conditions[27]),2)) - 65536"/>
<xsl:variable name="node21119" select="number(substring(generate-id($actions[124]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment5"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutOtherEventGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD0SpecialAnimationOtherEventGDNodes

def jfields (this : JV) : JM JV := do
    JR.setField this "stringUtil" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "arrayUtil" (&lt;- JR.callStatic "ArrayUtil" "getInstance_0" #[])
    JR.setField this "gameTickDisplayInfoSingleton" (&lt;- JR.callStatic "GameTickDisplayInfoSingleton" "getInstance_0" #[])
    JR.setField this "smallIntegerSingletonFactory" (&lt;- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[])
    JR.setField this "objectStrings" (&lt;- JR.callStatic "GDObjectStrings" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "gdObjectsFactory" (&lt;- JR.callStatic "GD0GDObjectsFactory" "getInstance_0" #[])
    JR.setField this "imageResources" (&lt;- JR.callStatic "GD0SpecialAnimationImageResources" "getInstance_0" #[])
    JR.setField this "resources" (&lt;- JR.callStatic "GD0SpecialAnimationGDResources" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GD0SpecialAnimationOtherEventGDNodes" "instance" (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (&lt;- JR.eq (&lt;- JR.getStatic "GD0SpecialAnimationOtherEventGDNodes" "instance") (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "GD0SpecialAnimationOtherEventGDNodes" "instance" (&lt;- JR.new "GD0SpecialAnimationOtherEventGDNodes" #[])
        pure ()
    return (&lt;- JR.getStatic "GD0SpecialAnimationOtherEventGDNodes" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "SpecialAnimation" this #[(&lt;- JR.callStatic "AnimationBehavior" "getInstance_0" #[])]
    let _ &lt;- jfields this
    try
        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationOtherEventGDNodes" "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationOtherEventGDNodes" "commonStrings") "START"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationOtherEventGDNodes" "commonStrings") "CONSTRUCTOR")])
        let mut l_scale : JV := (JR.asF (&lt;- JR.getField (&lt;- JR.callStatic "GD0LayoutUtil" "getInstance_0" #[]) "scale"))
        let mut l_scaleLayout : JV := (JR.asI (JV.int 1))
        let mut l_scaleTouchButtons : JV := (JR.asF (JV.float 1.0))
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "</xsl:text><xsl:value-of select="$node17091"/><xsl:text>")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn0GDNodes" "getInstance_0" #[]) "NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "</xsl:text><xsl:value-of select="$node17114"/><xsl:text>")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn0GDNodes" "getInstance_0" #[]) "NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "</xsl:text><xsl:value-of select="$node17416"/><xsl:text>")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn1GDNodes" "getInstance_0" #[]) "NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "</xsl:text><xsl:value-of select="$node17461"/><xsl:text>")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn0GDNodes" "getInstance_0" #[]) "NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "</xsl:text><xsl:value-of select="$node17506"/><xsl:text>")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn1GDNodes" "getInstance_0" #[]) "NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "</xsl:text><xsl:value-of select="$node17551"/><xsl:text>")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn0GDNodes" "getInstance_0" #[]) "NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "</xsl:text><xsl:value-of select="$node17626"/><xsl:text>")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn1GDNodes" "getInstance_0" #[]) "NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17688")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "17688")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17688") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn1GDNodes" "getInstance_0" #[]) "NODE_17688")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17722")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "17722")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17722") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn0GDNodes" "getInstance_0" #[]) "NODE_17722")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17773")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "17773")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17773") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn0GDNodes" "getInstance_0" #[]) "NODE_17773")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17831")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "17831")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17831") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn0GDNodes" "getInstance_0" #[]) "NODE_17831")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17859")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "17859")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17859") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn1GDNodes" "getInstance_0" #[]) "NODE_17859")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17910")) JV.null) then
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>            throw (&lt;- JR.new "RuntimeException" #[(JV.str "17910")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17910") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn0GDNodes" "getInstance_0" #[]) "NODE_17910")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17956")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "17956")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17956") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn1GDNodes" "getInstance_0" #[]) "NODE_17956")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17979")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "17979")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17979") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn1GDNodes" "getInstance_0" #[]) "NODE_17979")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18127")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18127")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18127") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn1GDNodes" "getInstance_0" #[]) "NODE_18127")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18188")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18188")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18188") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn1GDNodes" "getInstance_0" #[]) "NODE_18188")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18241")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18241")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18241") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn0GDNodes" "getInstance_0" #[]) "NODE_18241")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18301")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18301")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18301") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn0GDNodes" "getInstance_0" #[]) "NODE_18301")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18375")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18375")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18375") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn1GDNodes" "getInstance_0" #[]) "NODE_18375")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18397")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18397")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18397") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn1GDNodes" "getInstance_0" #[]) "NODE_18397")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18456")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18456")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18456") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn1GDNodes" "getInstance_0" #[]) "NODE_18456")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18551")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18551")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18551") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn0GDNodes" "getInstance_0" #[]) "NODE_18551")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18610")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18610")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18610") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn0GDNodes" "getInstance_0" #[]) "NODE_18610")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18701")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18701")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18701") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn0GDNodes" "getInstance_0" #[]) "NODE_18701")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18711")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18711")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18711") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn0GDNodes" "getInstance_0" #[]) "NODE_18711")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18770")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18770")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18770") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn0GDNodes" "getInstance_0" #[]) "NODE_18770")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18890")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18890")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18890") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn0GDNodes" "getInstance_0" #[]) "NODE_18890")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18965")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18965")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18965") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn1GDNodes" "getInstance_0" #[]) "NODE_18965")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18970")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18970")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18970") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn0GDNodes" "getInstance_0" #[]) "NODE_18970")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19029")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19029")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19029") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn1GDNodes" "getInstance_0" #[]) "NODE_19029")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19072")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19072")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19072") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn0GDNodes" "getInstance_0" #[]) "NODE_19072")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19166")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19166")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19166") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn1GDNodes" "getInstance_0" #[]) "NODE_19166")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19236")) JV.null) then
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19236")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19236") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn1GDNodes" "getInstance_0" #[]) "NODE_19236")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19296")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19296")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19296") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn1GDNodes" "getInstance_0" #[]) "NODE_19296")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19356")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19356")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19356") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn1GDNodes" "getInstance_0" #[]) "NODE_19356")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19416")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19416")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19416") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn1GDNodes" "getInstance_0" #[]) "NODE_19416")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19476")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19476")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19476") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn1GDNodes" "getInstance_0" #[]) "NODE_19476")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "</xsl:text><xsl:value-of select="$node19536"/><xsl:text>")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn1GDNodes" "getInstance_0" #[]) "NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19559")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19559")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19559") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn1GDNodes" "getInstance_0" #[]) "NODE_19559")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19652")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19652")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19652") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn0GDNodes" "getInstance_0" #[]) "NODE_19652")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19676")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19676")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19676") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn1GDNodes" "getInstance_0" #[]) "NODE_19676")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19719")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19719")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19719") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn1GDNodes" "getInstance_0" #[]) "NODE_19719")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19743")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19743")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19743") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn0GDNodes" "getInstance_0" #[]) "NODE_19743")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19786")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19786")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19786") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn1GDNodes" "getInstance_0" #[]) "NODE_19786")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19810")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19810")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19810") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn0GDNodes" "getInstance_0" #[]) "NODE_19810")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19883")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19883")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19883") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn0GDNodes" "getInstance_0" #[]) "NODE_19883")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19906")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19906")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19906") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn1GDNodes" "getInstance_0" #[]) "NODE_19906")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19925")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19925")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19925") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn1GDNodes" "getInstance_0" #[]) "NODE_19925")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19968")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19968")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19968") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn1GDNodes" "getInstance_0" #[]) "NODE_19968")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19987")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19987")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19987") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn1GDNodes" "getInstance_0" #[]) "NODE_19987")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20030")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20030")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20030") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn0GDNodes" "getInstance_0" #[]) "NODE_20030")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20049")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20049")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20049") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn1GDNodes" "getInstance_0" #[]) "NODE_20049")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20121")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20121")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20121") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn0GDNodes" "getInstance_0" #[]) "NODE_20121")
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20144")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20144")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20144") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn0GDNodes" "getInstance_0" #[]) "NODE_20144")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20258")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20258")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20258") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn1GDNodes" "getInstance_0" #[]) "NODE_20258")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20354")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20354")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20354") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn0GDNodes" "getInstance_0" #[]) "NODE_20354")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20432")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20432")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20432") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn0GDNodes" "getInstance_0" #[]) "NODE_20432")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20455")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20455")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20455") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn1GDNodes" "getInstance_0" #[]) "NODE_20455")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20497")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20497")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20497") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn1GDNodes" "getInstance_0" #[]) "NODE_20497")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20520")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20520")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20520") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn0GDNodes" "getInstance_0" #[]) "NODE_20520")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20543")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20543")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20543") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn0GDNodes" "getInstance_0" #[]) "NODE_20543")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20603")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20603")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20603") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn0GDNodes" "getInstance_0" #[]) "NODE_20603")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20699")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20699")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20699") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn1GDNodes" "getInstance_0" #[]) "NODE_20699")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20722")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20722")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20722") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn0GDNodes" "getInstance_0" #[]) "NODE_20722")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20744")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20744")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20744") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn0GDNodes" "getInstance_0" #[]) "NODE_20744")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20805")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20805")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20805") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn1GDNodes" "getInstance_0" #[]) "NODE_20805")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20828")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20828")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20828") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn1GDNodes" "getInstance_0" #[]) "NODE_20828")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20877")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20877")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20877") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn1GDNodes" "getInstance_0" #[]) "NODE_20877")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20991")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20991")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20991") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn0GDNodes" "getInstance_0" #[]) "NODE_20991")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21014")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "21014")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21014") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn0GDNodes" "getInstance_0" #[]) "NODE_21014")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21072")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "21072")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21072") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn0GDNodes" "getInstance_0" #[]) "NODE_21072")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21095")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "21095")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21095") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn1GDNodes" "getInstance_0" #[]) "NODE_21095")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "</xsl:text><xsl:value-of select="$node21119"/><xsl:text>")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn1GDNodes" "getInstance_0" #[]) "NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21172")) JV.null) then
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>            throw (&lt;- JR.new "RuntimeException" #[(JV.str "21172")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21172") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn0GDNodes" "getInstance_0" #[]) "NODE_21172")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21241")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "21241")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21241") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn0GDNodes" "getInstance_0" #[]) "NODE_21241")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21267")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "21267")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21267") (&lt;- JR.getField (&lt;- JR.callStatic "GD0BuiltIn1GDNodes" "getInstance_0" #[]) "NODE_21267")
        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationOtherEventGDNodes" "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationOtherEventGDNodes" "commonStrings") "END"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationOtherEventGDNodes" "commonStrings") "CONSTRUCTOR")])
        pure ()
    catch jex0 =&gt;
        if (&lt;- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationOtherEventGDNodes" "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationOtherEventGDNodes" "commonStrings") "EXCEPTION"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationOtherEventGDNodes" "commonStrings") "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex0
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationOtherEventGDNodes",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationOtherEventGDNodes",
    super := "SpecialAnimation",
    interfaces := #[],
    isInterface := false,
    fields := #[("stringUtil", JV.null), ("nullUtil", JV.null), ("arrayUtil", JV.null), ("gameTickDisplayInfoSingleton", JV.null), ("smallIntegerSingletonFactory", JV.null), ("objectStrings", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("gdObjectsFactory", JV.null), ("imageResources", JV.null), ("resources", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationOtherEventGDNodes


</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD1SpecialAnimationOtherEventGDNodes

def jfields (this : JV) : JM JV := do
    JR.setField this "stringUtil" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "arrayUtil" (&lt;- JR.callStatic "ArrayUtil" "getInstance_0" #[])
    JR.setField this "gameTickDisplayInfoSingleton" (&lt;- JR.callStatic "GameTickDisplayInfoSingleton" "getInstance_0" #[])
    JR.setField this "smallIntegerSingletonFactory" (&lt;- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[])
    JR.setField this "objectStrings" (&lt;- JR.callStatic "GDObjectStrings" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD1SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "gdObjectsFactory" (&lt;- JR.callStatic "GD1GDObjectsFactory" "getInstance_0" #[])
    JR.setField this "imageResources" (&lt;- JR.callStatic "GD1SpecialAnimationImageResources" "getInstance_0" #[])
    JR.setField this "resources" (&lt;- JR.callStatic "GD1SpecialAnimationGDResources" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GD1SpecialAnimationOtherEventGDNodes" "instance" (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (&lt;- JR.eq (&lt;- JR.getStatic "GD1SpecialAnimationOtherEventGDNodes" "instance") (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "GD1SpecialAnimationOtherEventGDNodes" "instance" (&lt;- JR.new "GD1SpecialAnimationOtherEventGDNodes" #[])
        pure ()
    return (&lt;- JR.getStatic "GD1SpecialAnimationOtherEventGDNodes" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "SpecialAnimation" this #[(&lt;- JR.callStatic "AnimationBehavior" "getInstance_0" #[])]
    let _ &lt;- jfields this
    try
        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimationOtherEventGDNodes" "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationOtherEventGDNodes" "commonStrings") "START"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationOtherEventGDNodes" "commonStrings") "CONSTRUCTOR")])
        let mut l_scale : JV := (JR.asF (&lt;- JR.getField (&lt;- JR.callStatic "GD1LayoutUtil" "getInstance_0" #[]) "scale"))
        let mut l_scaleLayout : JV := (JR.asI (JV.int 1))
        let mut l_scaleTouchButtons : JV := (JR.asF (&lt;- JR.call (&lt;- JR.callStatic "GDConfig" "getInstance_0" #[]) "getGameScale_3" #[(JV.float 1.0), (JV.float 1.0), (JV.float 1.0)]))
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22250")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "22250")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22250") (&lt;- JR.getField (&lt;- JR.callStatic "GD1BuiltIn0GDNodes" "getInstance_0" #[]) "NODE_22250")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22387")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "22387")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22387") (&lt;- JR.getField (&lt;- JR.callStatic "GD1BuiltIn1GDNodes" "getInstance_0" #[]) "NODE_22387")
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22424")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "22424")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22424") (&lt;- JR.getField (&lt;- JR.callStatic "GD1BuiltIn0GDNodes" "getInstance_0" #[]) "NODE_22424")
        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimationOtherEventGDNodes" "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationOtherEventGDNodes" "commonStrings") "END"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationOtherEventGDNodes" "commonStrings") "CONSTRUCTOR")])
        pure ()
    catch jex0 =&gt;
        if (&lt;- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimationOtherEventGDNodes" "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationOtherEventGDNodes" "commonStrings") "EXCEPTION"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationOtherEventGDNodes" "commonStrings") "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex0
    pure this

initialize JR.registerClass {
    name := "GD1SpecialAnimationOtherEventGDNodes",
    javaName := "org.allbinary.game.canvas.GD1SpecialAnimationOtherEventGDNodes",
    super := "SpecialAnimation",
    interfaces := #[],
    isInterface := false,
    fields := #[("stringUtil", JV.null), ("nullUtil", JV.null), ("arrayUtil", JV.null), ("gameTickDisplayInfoSingleton", JV.null), ("smallIntegerSingletonFactory", JV.null), ("objectStrings", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("gdObjectsFactory", JV.null), ("imageResources", JV.null), ("resources", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD1SpecialAnimationOtherEventGDNodes


</xsl:text>
</xsl:template>
</xsl:stylesheet>
