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
<xsl:variable name="node17119" select="number(substring(generate-id($conditions[1]),2)) - 65536"/>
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
<xsl:variable name="node17356" select="number(substring(generate-id($events[3]),2)) - 65536"/>
<xsl:variable name="node17386" select="number(substring(generate-id($events[4]),2)) - 65536"/>
<xsl:variable name="node17416" select="number(substring(generate-id($events[5]),2)) - 65536"/>
<xsl:variable name="node17421" select="number(substring(generate-id($actions[14]),2)) - 65536"/>
<xsl:variable name="node17439" select="number(substring(generate-id($actions[15]),2)) - 65536"/>
<xsl:variable name="node17461" select="number(substring(generate-id($events[6]),2)) - 65536"/>
<xsl:variable name="node17466" select="number(substring(generate-id($actions[16]),2)) - 65536"/>
<xsl:variable name="node17484" select="number(substring(generate-id($actions[17]),2)) - 65536"/>
<xsl:variable name="node17506" select="number(substring(generate-id($events[7]),2)) - 65536"/>
<xsl:variable name="node17511" select="number(substring(generate-id($actions[18]),2)) - 65536"/>
<xsl:variable name="node17529" select="number(substring(generate-id($actions[19]),2)) - 65536"/>
<xsl:variable name="node17551" select="number(substring(generate-id($events[8]),2)) - 65536"/>
<xsl:variable name="node17556" select="number(substring(generate-id($actions[20]),2)) - 65536"/>
<xsl:variable name="node17574" select="number(substring(generate-id($actions[21]),2)) - 65536"/>
<xsl:variable name="node17596" select="number(substring(generate-id($events[9]),2)) - 65536"/>
<xsl:variable name="node17626" select="number(substring(generate-id($events[10]),2)) - 65536"/>
<xsl:variable name="node17836" select="number(substring(generate-id($conditions[3]),2)) - 65536"/>
<xsl:variable name="node18005" select="number(substring(generate-id($actions[34]),2)) - 65536"/>
<xsl:variable name="node18556" select="number(substring(generate-id($events[27]),2)) - 65536"/>
<xsl:variable name="node19536" select="number(substring(generate-id($conditions[27]),2)) - 65536"/>
<xsl:variable name="node19766" select="number(substring(generate-id($conditions[32]),2)) - 65536"/>
<xsl:variable name="node20214" select="number(substring(generate-id($conditions[40]),2)) - 65536"/>
<xsl:variable name="node20310" select="number(substring(generate-id($events[64]),2)) - 65536"/>
<xsl:variable name="node21053" select="number(substring(generate-id($conditions[51]),2)) - 65536"/>
<xsl:variable name="node21119" select="number(substring(generate-id($actions[124]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0 and $partition=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/><xsl:call-template name="fragment13"/><xsl:call-template name="fragment14"/><xsl:call-template name="fragment15"/><xsl:call-template name="fragment16"/><xsl:call-template name="fragment17"/><xsl:call-template name="fragment18"/><xsl:call-template name="fragment19"/><xsl:call-template name="fragment20"/><xsl:call-template name="fragment21"/></xsl:when>
<xsl:when test="$index=0 and $partition=1"><xsl:call-template name="fragment22"/><xsl:call-template name="fragment23"/><xsl:call-template name="fragment24"/><xsl:call-template name="fragment25"/><xsl:call-template name="fragment26"/><xsl:call-template name="fragment27"/><xsl:call-template name="fragment28"/><xsl:call-template name="fragment29"/><xsl:call-template name="fragment30"/><xsl:call-template name="fragment31"/><xsl:call-template name="fragment32"/><xsl:call-template name="fragment33"/><xsl:call-template name="fragment34"/><xsl:call-template name="fragment35"/><xsl:call-template name="fragment36"/><xsl:call-template name="fragment37"/><xsl:call-template name="fragment38"/><xsl:call-template name="fragment39"/><xsl:call-template name="fragment40"/><xsl:call-template name="fragment41"/><xsl:call-template name="fragment42"/><xsl:call-template name="fragment43"/><xsl:call-template name="fragment44"/></xsl:when>
<xsl:when test="$index=1 and $partition=0"><xsl:call-template name="fragment45"/><xsl:call-template name="fragment46"/></xsl:when>
<xsl:when test="$index=1 and $partition=1"><xsl:call-template name="fragment47"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDOtherEventGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas.node.builtin
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD0BuiltIn0GDNodes

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (&lt;- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (&lt;- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "arrayUtil" (&lt;- JR.callStatic "ArrayUtil" "getInstance_0" #[])
    JR.setField this "smallIntegerSingletonFactory" (&lt;- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[])
    JR.setField this "gameTickDisplayInfoSingleton" (&lt;- JR.callStatic "GameTickDisplayInfoSingleton" "getInstance_0" #[])
    JR.setField this "gameGlobalsFactory" (&lt;- JR.callStatic "GameGlobalsFactory" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "gdObjectsFactory" (&lt;- JR.callStatic "GD0GDObjectsFactory" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "imageResources" (&lt;- JR.callStatic "GD0SpecialAnimationImageResources" "getInstance_0" #[])
    JR.setField this "NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>" (&lt;- JR.newWith "GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode" this #[] #[])
    JR.setField this "NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>" (&lt;- JR.newWith "GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode" this #[] #[])
    JR.setField this "NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>" (&lt;- JR.newWith "GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode" this #[] #[])
    JR.setField this "NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>" (&lt;- JR.newWith "GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode" this #[] #[])
    JR.setField this "NODE_17722" (&lt;- JR.newWith "GD0BuiltIn0GDNodes_GD17722GDNode" this #[] #[])
    JR.setField this "NODE_17773" (&lt;- JR.newWith "GD0BuiltIn0GDNodes_GD17773GDNode" this #[] #[])
    JR.setField this "NODE_17801" (&lt;- JR.newWith "GD0BuiltIn0GDNodes_GD17801GDNode" this #[] #[])
    JR.setField this "NODE_17831" (&lt;- JR.newWith "GD0BuiltIn0GDNodes_GD17831GDNode" this #[] #[])
    JR.setField this "NODE_17910" (&lt;- JR.newWith "GD0BuiltIn0GDNodes_GD17910GDNode" this #[] #[])
    JR.setField this "NODE_18211" (&lt;- JR.newWith "GD0BuiltIn0GDNodes_GD18211GDNode" this #[] #[])
    JR.setField this "NODE_18241" (&lt;- JR.newWith "GD0BuiltIn0GDNodes_GD18241GDNode" this #[] #[])
    JR.setField this "NODE_18301" (&lt;- JR.newWith "GD0BuiltIn0GDNodes_GD18301GDNode" this #[] #[])
    JR.setField this "NODE_18551" (&lt;- JR.newWith "GD0BuiltIn0GDNodes_GD18551GDNode" this #[] #[])
    JR.setField this "NODE_18610" (&lt;- JR.newWith "GD0BuiltIn0GDNodes_GD18610GDNode" this #[] #[])
    JR.setField this "NODE_18701" (&lt;- JR.newWith "GD0BuiltIn0GDNodes_GD18701GDNode" this #[] #[])
    JR.setField this "NODE_18711" (&lt;- JR.newWith "GD0BuiltIn0GDNodes_GD18711GDNode" this #[] #[])
    JR.setField this "NODE_18770" (&lt;- JR.newWith "GD0BuiltIn0GDNodes_GD18770GDNode" this #[] #[])
    JR.setField this "NODE_18890" (&lt;- JR.newWith "GD0BuiltIn0GDNodes_GD18890GDNode" this #[] #[])
    JR.setField this "NODE_18970" (&lt;- JR.newWith "GD0BuiltIn0GDNodes_GD18970GDNode" this #[] #[])
    JR.setField this "NODE_19072" (&lt;- JR.newWith "GD0BuiltIn0GDNodes_GD19072GDNode" this #[] #[])
    JR.setField this "NODE_19652" (&lt;- JR.newWith "GD0BuiltIn0GDNodes_GD19652GDNode" this #[] #[])
    JR.setField this "NODE_19743" (&lt;- JR.newWith "GD0BuiltIn0GDNodes_GD19743GDNode" this #[] #[])
    JR.setField this "NODE_19810" (&lt;- JR.newWith "GD0BuiltIn0GDNodes_GD19810GDNode" this #[] #[])
    JR.setField this "NODE_19883" (&lt;- JR.newWith "GD0BuiltIn0GDNodes_GD19883GDNode" this #[] #[])
    JR.setField this "NODE_20030" (&lt;- JR.newWith "GD0BuiltIn0GDNodes_GD20030GDNode" this #[] #[])
    JR.setField this "NODE_20121" (&lt;- JR.newWith "GD0BuiltIn0GDNodes_GD20121GDNode" this #[] #[])
    JR.setField this "NODE_20144" (&lt;- JR.newWith "GD0BuiltIn0GDNodes_GD20144GDNode" this #[] #[])
    JR.setField this "NODE_20354" (&lt;- JR.newWith "GD0BuiltIn0GDNodes_GD20354GDNode" this #[] #[])
    JR.setField this "NODE_20432" (&lt;- JR.newWith "GD0BuiltIn0GDNodes_GD20432GDNode" this #[] #[])
    JR.setField this "NODE_20520" (&lt;- JR.newWith "GD0BuiltIn0GDNodes_GD20520GDNode" this #[] #[])
    JR.setField this "NODE_20543" (&lt;- JR.newWith "GD0BuiltIn0GDNodes_GD20543GDNode" this #[] #[])
    JR.setField this "NODE_20603" (&lt;- JR.newWith "GD0BuiltIn0GDNodes_GD20603GDNode" this #[] #[])
    JR.setField this "NODE_20722" (&lt;- JR.newWith "GD0BuiltIn0GDNodes_GD20722GDNode" this #[] #[])
    JR.setField this "NODE_20744" (&lt;- JR.newWith "GD0BuiltIn0GDNodes_GD20744GDNode" this #[] #[])
    JR.setField this "NODE_20991" (&lt;- JR.newWith "GD0BuiltIn0GDNodes_GD20991GDNode" this #[] #[])
    JR.setField this "NODE_21014" (&lt;- JR.newWith "GD0BuiltIn0GDNodes_GD21014GDNode" this #[] #[])
    JR.setField this "NODE_21072" (&lt;- JR.newWith "GD0BuiltIn0GDNodes_GD21072GDNode" this #[] #[])
    JR.setField this "NODE_21142" (&lt;- JR.newWith "GD0BuiltIn0GDNodes_GD21142GDNode" this #[] #[])
    JR.setField this "NODE_21172" (&lt;- JR.newWith "GD0BuiltIn0GDNodes_GD21172GDNode" this #[] #[])
    JR.setField this "NODE_21241" (&lt;- JR.newWith "GD0BuiltIn0GDNodes_GD21241GDNode" this #[] #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GD0BuiltIn0GDNodes" "instance" (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (&lt;- JR.eq (&lt;- JR.getStatic "GD0BuiltIn0GDNodes" "instance") (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "GD0BuiltIn0GDNodes" "instance" (&lt;- JR.new "GD0BuiltIn0GDNodes" #[])
        pure ()
    return (&lt;- JR.getStatic "GD0BuiltIn0GDNodes" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "Object" this #[]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn0GDNodes",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("nullUtil", JV.null), ("arrayUtil", JV.null), ("smallIntegerSingletonFactory", JV.null), ("gameTickDisplayInfoSingleton", JV.null), ("gameGlobalsFactory", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("gdObjectsFactory", JV.null), ("globals", JV.null), ("imageResources", JV.null), ("NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>", JV.null), ("NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>", JV.null), ("NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>", JV.null), ("NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>", JV.null), ("NODE_17722", JV.null), ("NODE_17773", JV.null), ("NODE_17801", JV.null), ("NODE_17831", JV.null), ("NODE_17910", JV.null), ("NODE_18211", JV.null), ("NODE_18241", JV.null), ("NODE_18301", JV.null), ("NODE_18551", JV.null), ("NODE_18610", JV.null), ("NODE_18701", JV.null), ("NODE_18711", JV.null), ("NODE_18770", JV.null), ("NODE_18890", JV.null), ("NODE_18970", JV.null), ("NODE_19072", JV.null), ("NODE_19652", JV.null), ("NODE_19743", JV.null), ("NODE_19810", JV.null), ("NODE_19883", JV.null), ("NODE_20030", JV.null), ("NODE_20121", JV.null), ("NODE_20144", JV.null), ("NODE_20354", JV.null), ("NODE_20432", JV.null), ("NODE_20520", JV.null), ("NODE_20543", JV.null), ("NODE_20603", JV.null), ("NODE_20722", JV.null), ("NODE_20744", JV.null), ("NODE_20991", JV.null), ("NODE_21014", JV.null), ("NODE_21072", JV.null), ("NODE_21142", JV.null), ("NODE_21172", JV.null), ("NODE_21241", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn0GDNodes


namespace jclass_GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>" (JV.str "Event - nodeId=N82627 - </xsl:text><xsl:value-of select="$node17091"/><xsl:text> position=1 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    return (JV.bool true)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int </xsl:text><xsl:value-of select="$node17091"/><xsl:text>)]
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode


namespace jclass_GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>" (JV.str "Event - nodeId=N82650 - </xsl:text><xsl:value-of select="$node17114"/><xsl:text> position=2 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>")) "process_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17688")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17831")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17956")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18127")) "process_0" #[])
        pure ()
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>")) "processIndex_1" #[l_index3]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>")) "processIndex_1" #[l_index3])
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17688")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17831")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17956")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18127")) "processIndex_1" #[l_index3])
        pure ()
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17688")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17831")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17956")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18127")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        pure ()
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>")) "processGD_1" #[l_gameLayerArray]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>")) "processGD_1" #[l_gameLayerArray])
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17688")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17831")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17956")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18127")) "processGD_1" #[l_gameLayerArray])
        pure ()
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>")) "processReleased_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17688")) "processReleased_0" #[])
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17831")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17956")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18127")) "processReleased_0" #[])
        return (JV.bool true)
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int </xsl:text><xsl:value-of select="$node17114"/><xsl:text>)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode


namespace jclass_GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>" (JV.str "Event - nodeId=N82997 - </xsl:text><xsl:value-of select="$node17461"/><xsl:text> position=4 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let mut l_gdGameLayerList : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "RightGDGameLayerList")
    let _ := (&lt;- JR.call this "processList_1" #[l_gdGameLayerList])
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    let mut l_gdGameLayerList : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "RightGDGameLayerList")
    let _ := (&lt;- JR.call this "processList_1" #[l_gdGameLayerList])
    return (JV.bool true)


def m_processList_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdGameLayerList : JV := (JR.arg jargs 0)
    let mut l_RightGDGameLayer : JV := JV.null
    let mut l_index : JV := (JR.asI (JV.int 0))
    repeat
        if !(JR.truth (&lt;- JR.lt l_index (&lt;- JR.call l_gdGameLayerList "size_0" #[]))) then break
        let mut l_initialSize : JV := (JR.asI (&lt;- JR.call l_gdGameLayerList "size_0" #[]))
        l_RightGDGameLayer := (&lt;- JR.call l_gdGameLayerList "get_1" #[l_index])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 11) l_RightGDGameLayer
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        if JR.truth (&lt;- JR.gt l_initialSize (&lt;- JR.call l_gdGameLayerList "size_0" #[])) then
            l_index := (JR.dec l_index)
            pure ()
        l_index := (JR.inc l_index)
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int </xsl:text><xsl:value-of select="$node17461"/><xsl:text>)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processList_1", #["BasicArrayList"], false, m_processList_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode


namespace jclass_GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>" (JV.str "Event - nodeId=N83087 - </xsl:text><xsl:value-of select="$node17551"/><xsl:text> position=6 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let mut l_gdGameLayerList : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "ShipGDGameLayerList")
    let _ := (&lt;- JR.call this "processList_1" #[l_gdGameLayerList])
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    let mut l_gdGameLayerList : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "ShipGDGameLayerList")
    let _ := (&lt;- JR.call this "processList_1" #[l_gdGameLayerList])
    return (JV.bool true)


def m_processList_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdGameLayerList : JV := (JR.arg jargs 0)
    let mut l_ShipGDGameLayer : JV := JV.null
    let mut l_index : JV := (JR.asI (JV.int 0))
    repeat
        if !(JR.truth (&lt;- JR.lt l_index (&lt;- JR.call l_gdGameLayerList "size_0" #[]))) then break
        let mut l_initialSize : JV := (JR.asI (&lt;- JR.call l_gdGameLayerList "size_0" #[]))
        l_ShipGDGameLayer := (&lt;- JR.call l_gdGameLayerList "get_1" #[l_index])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 7) l_ShipGDGameLayer
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        if JR.truth (&lt;- JR.gt l_initialSize (&lt;- JR.call l_gdGameLayerList "size_0" #[])) then
            l_index := (JR.dec l_index)
            pure ()
        l_index := (JR.inc l_index)
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int </xsl:text><xsl:value-of select="$node17551"/><xsl:text>)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode",
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processList_1", #["BasicArrayList"], false, m_processList_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode


namespace jclass_GD0BuiltIn0GDNodes_GD17722GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_17722" (JV.str "Event - nodeId=N83258 - 17722 position=1 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let mut l_gdGameLayerList : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "BackgroundGDGameLayerList")
    let _ := (&lt;- JR.call this "processList_1" #[l_gdGameLayerList])
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    let mut l_gdGameLayerList : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "BackgroundGDGameLayerList")
    let _ := (&lt;- JR.call this "processList_1" #[l_gdGameLayerList])
    return (JV.bool true)


def m_processList_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdGameLayerList : JV := (JR.arg jargs 0)
    let mut l_BackgroundGDGameLayer : JV := JV.null
    let mut l_index : JV := (JR.asI (JV.int 0))
    repeat
        if !(JR.truth (&lt;- JR.lt l_index (&lt;- JR.call l_gdGameLayerList "size_0" #[]))) then break
        let mut l_initialSize : JV := (JR.asI (&lt;- JR.call l_gdGameLayerList "size_0" #[]))
        l_BackgroundGDGameLayer := (&lt;- JR.call l_gdGameLayerList "get_1" #[l_index])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 8) l_BackgroundGDGameLayer
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17727")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17748")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        if JR.truth (&lt;- JR.gt l_initialSize (&lt;- JR.call l_gdGameLayerList "size_0" #[])) then
            l_index := (JR.dec l_index)
            pure ()
        l_index := (JR.inc l_index)
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 17722)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn0GDNodes_GD17722GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD17722GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_17722", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processList_1", #["BasicArrayList"], false, m_processList_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn0GDNodes_GD17722GDNode


namespace jclass_GD0BuiltIn0GDNodes_GD17773GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_17773" (JV.str "Event - nodeId=N83309 - 17773 position=2 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let mut l_gdGameLayerList : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "BaseGDGameLayerList")
    let _ := (&lt;- JR.call this "processList_1" #[l_gdGameLayerList])
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    let mut l_gdGameLayerList : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "BaseGDGameLayerList")
    let _ := (&lt;- JR.call this "processList_1" #[l_gdGameLayerList])
    return (JV.bool true)


def m_processList_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdGameLayerList : JV := (JR.arg jargs 0)
    let mut l_BaseGDGameLayer : JV := JV.null
    let mut l_index : JV := (JR.asI (JV.int 0))
    repeat
        if !(JR.truth (&lt;- JR.lt l_index (&lt;- JR.call l_gdGameLayerList "size_0" #[]))) then break
        let mut l_initialSize : JV := (JR.asI (&lt;- JR.call l_gdGameLayerList "size_0" #[]))
        l_BaseGDGameLayer := (&lt;- JR.call l_gdGameLayerList "get_1" #[l_index])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 19) l_BaseGDGameLayer
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17778")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        if JR.truth (&lt;- JR.gt l_initialSize (&lt;- JR.call l_gdGameLayerList "size_0" #[])) then
            l_index := (JR.dec l_index)
            pure ()
        l_index := (JR.inc l_index)
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 17773)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn0GDNodes_GD17773GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD17773GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_17773", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processList_1", #["BasicArrayList"], false, m_processList_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn0GDNodes_GD17773GDNode


namespace jclass_GD0BuiltIn0GDNodes_GD17801GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 17801)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn0GDNodes_GD17801GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD17801GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn0GDNodes_GD17801GDNode


namespace jclass_GD0BuiltIn0GDNodes_GD17831GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_17831" (JV.str "Event - nodeId=N83367 - 17831 position=12 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>")) "process_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17859")) "process_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17910")) "process_0" #[])
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>")) "processIndex_1" #[l_index3])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17859")) "processIndex_1" #[l_index3])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17910")) "processIndex_1" #[l_index3])
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17859")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17910")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>")) "processGD_1" #[l_gameLayerArray])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17859")) "processGD_1" #[l_gameLayerArray])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17910")) "processGD_1" #[l_gameLayerArray])
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>")) "processReleased_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17859")) "processReleased_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17910")) "processReleased_0" #[])
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 17831)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn0GDNodes_GD17831GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD17831GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_17831", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn0GDNodes_GD17831GDNode


namespace jclass_GD0BuiltIn0GDNodes_GD17910GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_17910" (JV.str "Event - nodeId=N83446 - 17910 position=2 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let mut l_gdGameLayerList : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "BaseGDGameLayerList")
    let _ := (&lt;- JR.call this "processList_1" #[l_gdGameLayerList])
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    let mut l_gdGameLayerList : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "BaseGDGameLayerList")
    let _ := (&lt;- JR.call this "processList_1" #[l_gdGameLayerList])
    return (JV.bool true)


def m_processList_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdGameLayerList : JV := (JR.arg jargs 0)
    let mut l_BaseGDGameLayer : JV := JV.null
    let mut l_index : JV := (JR.asI (JV.int 0))
    repeat
        if !(JR.truth (&lt;- JR.lt l_index (&lt;- JR.call l_gdGameLayerList "size_0" #[]))) then break
        let mut l_initialSize : JV := (JR.asI (&lt;- JR.call l_gdGameLayerList "size_0" #[]))
        l_BaseGDGameLayer := (&lt;- JR.call l_gdGameLayerList "get_1" #[l_index])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 19) l_BaseGDGameLayer
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17915")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17933")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        if JR.truth (&lt;- JR.gt l_initialSize (&lt;- JR.call l_gdGameLayerList "size_0" #[])) then
            l_index := (JR.dec l_index)
            pure ()
        l_index := (JR.inc l_index)
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 17910)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn0GDNodes_GD17910GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD17910GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_17910", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processList_1", #["BasicArrayList"], false, m_processList_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn0GDNodes_GD17910GDNode


namespace jclass_GD0BuiltIn0GDNodes_GD18211GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 18211)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn0GDNodes_GD18211GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD18211GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn0GDNodes_GD18211GDNode


namespace jclass_GD0BuiltIn0GDNodes_GD18241GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_18241" (JV.str "Event - nodeId=N83777 - 18241 position=5 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18246")) "process_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18264")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18282")) "process_0" #[])
        pure ()
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18246")) "processIndex_1" #[l_index3]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18264")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18282")) "processIndex_1" #[l_index3])
        pure ()
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18246")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18264")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18282")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        pure ()
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18246")) "processGD_1" #[l_gameLayerArray]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18264")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18282")) "processGD_1" #[l_gameLayerArray])
        pure ()
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18246")) "processReleased_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18264")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18282")) "processReleased_0" #[])
        return (JV.bool true)
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 18241)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn0GDNodes_GD18241GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD18241GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_18241", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn0GDNodes_GD18241GDNode


namespace jclass_GD0BuiltIn0GDNodes_GD18301GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_18301" (JV.str "Event - nodeId=N83837 - 18301 position=6 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18306")) "process_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18324")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18338")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18350")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18362")) "process_0" #[])
        pure ()
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18306")) "processIndex_1" #[l_index3]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18324")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18338")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18350")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18362")) "processIndex_1" #[l_index3])
        pure ()
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18306")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18324")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18338")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18350")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18362")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        pure ()
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18306")) "processGD_1" #[l_gameLayerArray]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18324")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18338")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18350")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18362")) "processGD_1" #[l_gameLayerArray])
        pure ()
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18306")) "processReleased_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18324")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18338")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18350")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18362")) "processReleased_0" #[])
        return (JV.bool true)
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 18301)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn0GDNodes_GD18301GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD18301GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_18301", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn0GDNodes_GD18301GDNode


namespace jclass_GD0BuiltIn0GDNodes_GD18551GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_18551" (JV.str "Event - nodeId=N84087 - 18551 position=2 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let mut l_gdGameLayerList : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "Invader2GDGameLayerList")
    let _ := (&lt;- JR.call this "processList_1" #[l_gdGameLayerList])
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    let mut l_gdGameLayerList : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "Invader2GDGameLayerList")
    let _ := (&lt;- JR.call this "processList_1" #[l_gdGameLayerList])
    return (JV.bool true)


def m_processList_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdGameLayerList : JV := (JR.arg jargs 0)
    let mut l_Invader2GDGameLayer : JV := JV.null
    let mut l_index : JV := (JR.asI (JV.int 0))
    repeat
        if !(JR.truth (&lt;- JR.lt l_index (&lt;- JR.call l_gdGameLayerList "size_0" #[]))) then break
        let mut l_initialSize : JV := (JR.asI (&lt;- JR.call l_gdGameLayerList "size_0" #[]))
        l_Invader2GDGameLayer := (&lt;- JR.call l_gdGameLayerList "get_1" #[l_index])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 5) l_Invader2GDGameLayer
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18574")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18592")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18610")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18701")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        if JR.truth (&lt;- JR.gt l_initialSize (&lt;- JR.call l_gdGameLayerList "size_0" #[])) then
            l_index := (JR.dec l_index)
            pure ()
        l_index := (JR.inc l_index)
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 18551)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn0GDNodes_GD18551GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD18551GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_18551", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processList_1", #["BasicArrayList"], false, m_processList_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn0GDNodes_GD18551GDNode


namespace jclass_GD0BuiltIn0GDNodes_GD18610GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>    JR.setField this "EVENT_AS_STRING_18610" (JV.str "Event - nodeId=N84146 - 18610 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18615")) "process_0" #[])
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18615")) "processIndex_1" #[l_index3])
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18615")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18615")) "processGD_1" #[l_gameLayerArray])
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18615")) "processReleased_0" #[])
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 18610)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn0GDNodes_GD18610GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD18610GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_18610", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn0GDNodes_GD18610GDNode


namespace jclass_GD0BuiltIn0GDNodes_GD18701GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_18701" (JV.str "Event - nodeId=N84237 - 18701 position=2 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 18701)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn0GDNodes_GD18701GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD18701GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_18701", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn0GDNodes_GD18701GDNode


namespace jclass_GD0BuiltIn0GDNodes_GD18711GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_18711" (JV.str "Event - nodeId=N84247 - 18711 position=3 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let mut l_gdGameLayerList : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "Invader3GDGameLayerList")
    let _ := (&lt;- JR.call this "processList_1" #[l_gdGameLayerList])
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    let mut l_gdGameLayerList : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "Invader3GDGameLayerList")
    let _ := (&lt;- JR.call this "processList_1" #[l_gdGameLayerList])
    return (JV.bool true)


def m_processList_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdGameLayerList : JV := (JR.arg jargs 0)
    let mut l_Invader3GDGameLayer : JV := JV.null
    let mut l_index : JV := (JR.asI (JV.int 0))
    repeat
        if !(JR.truth (&lt;- JR.lt l_index (&lt;- JR.call l_gdGameLayerList "size_0" #[]))) then break
        let mut l_initialSize : JV := (JR.asI (&lt;- JR.call l_gdGameLayerList "size_0" #[]))
        l_Invader3GDGameLayer := (&lt;- JR.call l_gdGameLayerList "get_1" #[l_index])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 6) l_Invader3GDGameLayer
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18716")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18734")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18752")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18770")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        if JR.truth (&lt;- JR.gt l_initialSize (&lt;- JR.call l_gdGameLayerList "size_0" #[])) then
            l_index := (JR.dec l_index)
            pure ()
        l_index := (JR.inc l_index)
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 18711)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn0GDNodes_GD18711GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD18711GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_18711", JV.null)],
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processList_1", #["BasicArrayList"], false, m_processList_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn0GDNodes_GD18711GDNode


namespace jclass_GD0BuiltIn0GDNodes_GD18770GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_18770" (JV.str "Event - nodeId=N84306 - 18770 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18775")) "process_0" #[])
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18775")) "processIndex_1" #[l_index3])
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18775")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18775")) "processGD_1" #[l_gameLayerArray])
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18775")) "processReleased_0" #[])
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 18770)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn0GDNodes_GD18770GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD18770GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_18770", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn0GDNodes_GD18770GDNode


namespace jclass_GD0BuiltIn0GDNodes_GD18890GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_18890" (JV.str "Event - nodeId=N84426 - 18890 position=4 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18895")) "process_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18909")) "process_0" #[])
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18895")) "processIndex_1" #[l_index3])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18909")) "processIndex_1" #[l_index3])
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18895")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18909")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18895")) "processGD_1" #[l_gameLayerArray])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18909")) "processGD_1" #[l_gameLayerArray])
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18895")) "processReleased_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18909")) "processReleased_0" #[])
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 18890)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn0GDNodes_GD18890GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD18890GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_18890", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn0GDNodes_GD18890GDNode


namespace jclass_GD0BuiltIn0GDNodes_GD18970GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_18970" (JV.str "Event - nodeId=N84506 - 18970 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18975")) "process_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18993")) "process_0" #[])
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19011")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19029")) "process_0" #[])
        pure ()
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18975")) "processIndex_1" #[l_index3]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18993")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19011")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19029")) "processIndex_1" #[l_index3])
        pure ()
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18975")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18993")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19011")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19029")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        pure ()
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18975")) "processGD_1" #[l_gameLayerArray]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18993")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19011")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19029")) "processGD_1" #[l_gameLayerArray])
        pure ()
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18975")) "processReleased_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18993")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19011")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19029")) "processReleased_0" #[])
        return (JV.bool true)
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 18970)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn0GDNodes_GD18970GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD18970GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_18970", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn0GDNodes_GD18970GDNode


namespace jclass_GD0BuiltIn0GDNodes_GD19072GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_19072" (JV.str "Event - nodeId=N84608 - 19072 position=2 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19077")) "process_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19095")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19113")) "process_0" #[])
        pure ()
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19077")) "processIndex_1" #[l_index3]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19095")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19113")) "processIndex_1" #[l_index3])
        pure ()
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19077")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19095")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19113")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        pure ()
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19077")) "processGD_1" #[l_gameLayerArray]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19095")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19113")) "processGD_1" #[l_gameLayerArray])
        pure ()
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19077")) "processReleased_0" #[]) then
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19095")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19113")) "processReleased_0" #[])
        return (JV.bool true)
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 19072)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn0GDNodes_GD19072GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD19072GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_19072", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn0GDNodes_GD19072GDNode


namespace jclass_GD0BuiltIn0GDNodes_GD19652GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_19652" (JV.str "Event - nodeId=N85188 - 19652 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19657")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19676")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        pure ()
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19657")) "processGD_1" #[l_gameLayerArray]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19676")) "processGD_1" #[l_gameLayerArray])
        pure ()
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19657")) "processReleased_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19676")) "processReleased_0" #[])
        return (JV.bool true)
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 19652)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn0GDNodes_GD19652GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD19652GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_19652", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn0GDNodes_GD19652GDNode


namespace jclass_GD0BuiltIn0GDNodes_GD19743GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_19743" (JV.str "Event - nodeId=N85279 - 19743 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19748")) "process_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>")) "process_0" #[])
        pure ()
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19748")) "processIndex_1" #[l_index3]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>")) "processIndex_1" #[l_index3])
        pure ()
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19748")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        pure ()
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19748")) "processGD_1" #[l_gameLayerArray]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>")) "processGD_1" #[l_gameLayerArray])
        pure ()
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19748")) "processReleased_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>")) "processReleased_0" #[])
        return (JV.bool true)
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 19743)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn0GDNodes_GD19743GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD19743GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_19743", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn0GDNodes_GD19743GDNode


namespace jclass_GD0BuiltIn0GDNodes_GD19810GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_19810" (JV.str "Event - nodeId=N85346 - 19810 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19815")) "process_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19833")) "processCreate_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19855")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19833")) "processEnd_0" #[])
        pure ()
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19815")) "processIndex_1" #[l_index3]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19833")) "processCreate_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19855")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19833")) "processEnd_0" #[])
        pure ()
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19815")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19833")) "processCreate_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19855")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19833")) "processEnd_0" #[])
        pure ()
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19815")) "processGD_1" #[l_gameLayerArray]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19833")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19855")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19833")) "processEnd_0" #[])
        pure ()
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19815")) "processReleased_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19855")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19833")) "processReleased_0" #[])
        return (JV.bool true)
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 19810)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn0GDNodes_GD19810GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD19810GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_19810", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn0GDNodes_GD19810GDNode


namespace jclass_GD0BuiltIn0GDNodes_GD19883GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_19883" (JV.str "Event - nodeId=N85419 - 19883 position=16 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    return (JV.bool true)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 19883)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn0GDNodes_GD19883GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD19883GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_19883", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
</xsl:text>
</xsl:template>

<xsl:template name="fragment14">
<xsl:text>    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn0GDNodes_GD19883GDNode


namespace jclass_GD0BuiltIn0GDNodes_GD20030GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_20030" (JV.str "Event - nodeId=N85566 - 20030 position=19 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20035")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20049")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        pure ()
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20035")) "processGD_1" #[l_gameLayerArray]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20049")) "processGD_1" #[l_gameLayerArray])
        pure ()
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20035")) "processReleased_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20049")) "processReleased_0" #[])
        return (JV.bool true)
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 20030)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn0GDNodes_GD20030GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD20030GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_20030", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn0GDNodes_GD20030GDNode


namespace jclass_GD0BuiltIn0GDNodes_GD20121GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_20121" (JV.str "Event - nodeId=N85657 - 20121 position=20 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    return (JV.bool true)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 20121)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn0GDNodes_GD20121GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD20121GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_20121", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn0GDNodes_GD20121GDNode


namespace jclass_GD0BuiltIn0GDNodes_GD20144GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_20144" (JV.str "Event - nodeId=N85680 - 20144 position=21 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20149")) "process_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20168")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20182")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20196")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20232")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        pure ()
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20149")) "processIndex_1" #[l_index3]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20168")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20182")) "processIndex_1" #[l_index3])
</xsl:text>
</xsl:template>

<xsl:template name="fragment15">
<xsl:text>        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20196")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20232")) "processIndex_1" #[l_index3])
        pure ()
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20149")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20168")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20182")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20196")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20232")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        pure ()
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20149")) "processGD_1" #[l_gameLayerArray]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20168")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20182")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20196")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20232")) "processGD_1" #[l_gameLayerArray])
        pure ()
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20149")) "processReleased_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20168")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20182")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20196")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20232")) "processReleased_0" #[])
        return (JV.bool true)
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 20144)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn0GDNodes_GD20144GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD20144GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_20144", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn0GDNodes_GD20144GDNode


namespace jclass_GD0BuiltIn0GDNodes_GD20354GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_20354" (JV.str "Event - nodeId=N85890 - 20354 position=23 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20359")) "process_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20378")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20392")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20406")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        pure ()
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20359")) "processIndex_1" #[l_index3]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20378")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20392")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20406")) "processIndex_1" #[l_index3])
        pure ()
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20359")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20378")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
</xsl:text>
</xsl:template>

<xsl:template name="fragment16">
<xsl:text>        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20392")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20406")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        pure ()
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20359")) "processGD_1" #[l_gameLayerArray]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20378")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20392")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20406")) "processGD_1" #[l_gameLayerArray])
        pure ()
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20359")) "processReleased_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20378")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20392")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20406")) "processReleased_0" #[])
        return (JV.bool true)
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 20354)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn0GDNodes_GD20354GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD20354GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_20354", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn0GDNodes_GD20354GDNode


namespace jclass_GD0BuiltIn0GDNodes_GD20432GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_20432" (JV.str "Event - nodeId=N85968 - 20432 position=24 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let mut l_gdGameLayerList : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "BulletGDGameLayerList")
    let _ := (&lt;- JR.call this "processList_1" #[l_gdGameLayerList])
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    let mut l_gdGameLayerList : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "BulletGDGameLayerList")
    let _ := (&lt;- JR.call this "processList_1" #[l_gdGameLayerList])
    return (JV.bool true)


def m_processList_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdGameLayerList : JV := (JR.arg jargs 0)
    let mut l_BulletGDGameLayer : JV := JV.null
    let mut l_index : JV := (JR.asI (JV.int 0))
    repeat
        if !(JR.truth (&lt;- JR.lt l_index (&lt;- JR.call l_gdGameLayerList "size_0" #[]))) then break
        let mut l_initialSize : JV := (JR.asI (&lt;- JR.call l_gdGameLayerList "size_0" #[]))
        l_BulletGDGameLayer := (&lt;- JR.call l_gdGameLayerList "get_1" #[l_index])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 9) l_BulletGDGameLayer
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20437")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20455")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        if JR.truth (&lt;- JR.gt l_initialSize (&lt;- JR.call l_gdGameLayerList "size_0" #[])) then
            l_index := (JR.dec l_index)
            pure ()
        l_index := (JR.inc l_index)
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 20432)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn0GDNodes_GD20432GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD20432GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_20432", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processList_1", #["BasicArrayList"], false, m_processList_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn0GDNodes_GD20432GDNode


namespace jclass_GD0BuiltIn0GDNodes_GD20520GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_20520" (JV.str "Event - nodeId=N86056 - 20520 position=26 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let mut l_gdGameLayerList : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "BombGDGameLayerList")
    let _ := (&lt;- JR.call this "processList_1" #[l_gdGameLayerList])
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    let mut l_gdGameLayerList : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "BombGDGameLayerList")
    let _ := (&lt;- JR.call this "processList_1" #[l_gdGameLayerList])
    return (JV.bool true)


def m_processList_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdGameLayerList : JV := (JR.arg jargs 0)
    let mut l_BombGDGameLayer : JV := JV.null
    let mut l_index : JV := (JR.asI (JV.int 0))
    repeat
        if !(JR.truth (&lt;- JR.lt l_index (&lt;- JR.call l_gdGameLayerList "size_0" #[]))) then break
        let mut l_initialSize : JV := (JR.asI (&lt;- JR.call l_gdGameLayerList "size_0" #[]))
        l_BombGDGameLayer := (&lt;- JR.call l_gdGameLayerList "get_1" #[l_index])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 16) l_BombGDGameLayer
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20525")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
</xsl:text>
</xsl:template>

<xsl:template name="fragment17">
<xsl:text>        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20543")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        if JR.truth (&lt;- JR.gt l_initialSize (&lt;- JR.call l_gdGameLayerList "size_0" #[])) then
            l_index := (JR.dec l_index)
            pure ()
        l_index := (JR.inc l_index)
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 20520)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn0GDNodes_GD20520GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD20520GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_20520", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processList_1", #["BasicArrayList"], false, m_processList_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn0GDNodes_GD20520GDNode


namespace jclass_GD0BuiltIn0GDNodes_GD20543GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_20543" (JV.str "Event - nodeId=N86079 - 20543 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20548")) "process_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20566")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20580")) "process_0" #[])
        pure ()
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20548")) "processIndex_1" #[l_index3]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20566")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20580")) "processIndex_1" #[l_index3])
        pure ()
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20548")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20566")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20580")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        pure ()
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20548")) "processGD_1" #[l_gameLayerArray]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20566")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20580")) "processGD_1" #[l_gameLayerArray])
        pure ()
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20548")) "processReleased_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20566")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20580")) "processReleased_0" #[])
        return (JV.bool true)
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 20543)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn0GDNodes_GD20543GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD20543GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_20543", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn0GDNodes_GD20543GDNode


namespace jclass_GD0BuiltIn0GDNodes_GD20603GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_20603" (JV.str "Event - nodeId=N86139 - 20603 position=27 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20608")) "process_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20627")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20641")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20655")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20673")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        pure ()
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20608")) "processIndex_1" #[l_index3]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20627")) "processIndex_1" #[l_index3])
</xsl:text>
</xsl:template>

<xsl:template name="fragment18">
<xsl:text>        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20641")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20655")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20673")) "processIndex_1" #[l_index3])
        pure ()
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20608")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20627")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20641")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20655")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20673")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        pure ()
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20608")) "processGD_1" #[l_gameLayerArray]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20627")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20641")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20655")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20673")) "processGD_1" #[l_gameLayerArray])
        pure ()
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20608")) "processReleased_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20627")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20641")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20655")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20673")) "processReleased_0" #[])
        return (JV.bool true)
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 20603)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn0GDNodes_GD20603GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD20603GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_20603", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn0GDNodes_GD20603GDNode


namespace jclass_GD0BuiltIn0GDNodes_GD20722GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_20722" (JV.str "Event - nodeId=N86258 - 20722 position=29 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20727")) "process_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20744")) "process_0" #[])
        pure ()
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20727")) "processIndex_1" #[l_index3]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20744")) "processIndex_1" #[l_index3])
        pure ()
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20727")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20744")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        pure ()
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20727")) "processGD_1" #[l_gameLayerArray]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20744")) "processGD_1" #[l_gameLayerArray])
        pure ()
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20727")) "processReleased_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20744")) "processReleased_0" #[])
        return (JV.bool true)
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 20722)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn0GDNodes_GD20722GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD20722GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_20722", JV.null)],
    statics := #[],
</xsl:text>
</xsl:template>

<xsl:template name="fragment19">
<xsl:text>    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn0GDNodes_GD20722GDNode


namespace jclass_GD0BuiltIn0GDNodes_GD20744GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_20744" (JV.str "Event - nodeId=N86280 - 20744 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20749")) "process_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20767")) "processCreate_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20789")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20767")) "processEnd_0" #[])
        pure ()
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20749")) "processIndex_1" #[l_index3]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20767")) "processCreate_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20789")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20767")) "processEnd_0" #[])
        pure ()
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20749")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20767")) "processCreate_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20789")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20767")) "processEnd_0" #[])
        pure ()
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20749")) "processGD_1" #[l_gameLayerArray]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20767")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20789")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20767")) "processEnd_0" #[])
        pure ()
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20749")) "processReleased_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20789")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20767")) "processReleased_0" #[])
        return (JV.bool true)
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 20744)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn0GDNodes_GD20744GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD20744GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_20744", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn0GDNodes_GD20744GDNode


namespace jclass_GD0BuiltIn0GDNodes_GD20991GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_20991" (JV.str "Event - nodeId=N86527 - 20991 position=32 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    return (JV.bool true)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 20991)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn0GDNodes_GD20991GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD20991GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_20991", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }
</xsl:text>
</xsl:template>

<xsl:template name="fragment20">
<xsl:text>
end jclass_GD0BuiltIn0GDNodes_GD20991GDNode


namespace jclass_GD0BuiltIn0GDNodes_GD21014GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_21014" (JV.str "Event - nodeId=N86550 - 21014 position=33 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21019")) "process_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21037")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>")) "process_0" #[])
        pure ()
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21019")) "processIndex_1" #[l_index3]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21037")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>")) "processIndex_1" #[l_index3])
        pure ()
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21019")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21037")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        pure ()
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21019")) "processGD_1" #[l_gameLayerArray]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21037")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>")) "processGD_1" #[l_gameLayerArray])
        pure ()
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21019")) "processReleased_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21037")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>")) "processReleased_0" #[])
        return (JV.bool true)
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 21014)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn0GDNodes_GD21014GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD21014GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_21014", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn0GDNodes_GD21014GDNode


namespace jclass_GD0BuiltIn0GDNodes_GD21072GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_21072" (JV.str "Event - nodeId=N86608 - 21072 position=34 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    return (JV.bool true)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 21072)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn0GDNodes_GD21072GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD21072GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_21072", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn0GDNodes_GD21072GDNode


namespace jclass_GD0BuiltIn0GDNodes_GD21142GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 21142)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn0GDNodes_GD21142GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD21142GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null)],
</xsl:text>
</xsl:template>

<xsl:template name="fragment21">
<xsl:text>    statics := #[],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn0GDNodes_GD21142GDNode


namespace jclass_GD0BuiltIn0GDNodes_GD21172GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_21172" (JV.str "Event - nodeId=N86708 - 21172 position=38 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21177")) "process_0" #[])
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21177")) "processIndex_1" #[l_index3])
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21177")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21177")) "processGD_1" #[l_gameLayerArray])
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21177")) "processReleased_0" #[])
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 21172)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn0GDNodes_GD21172GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD21172GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_21172", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn0GDNodes_GD21172GDNode


namespace jclass_GD0BuiltIn0GDNodes_GD21241GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_21241" (JV.str "Event - nodeId=N86777 - 21241 position=39 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=true")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 21241)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn0GDNodes_GD21241GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD21241GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_21241", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn0GDNodes_GD21241GDNode


</xsl:text>
</xsl:template>

<xsl:template name="fragment22">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas.node.builtin
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD0BuiltIn1GDNodes

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (&lt;- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (&lt;- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "arrayUtil" (&lt;- JR.callStatic "ArrayUtil" "getInstance_0" #[])
    JR.setField this "smallIntegerSingletonFactory" (&lt;- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[])
    JR.setField this "gameTickDisplayInfoSingleton" (&lt;- JR.callStatic "GameTickDisplayInfoSingleton" "getInstance_0" #[])
    JR.setField this "gameGlobalsFactory" (&lt;- JR.callStatic "GameGlobalsFactory" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "gdObjectsFactory" (&lt;- JR.callStatic "GD0GDObjectsFactory" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "imageResources" (&lt;- JR.callStatic "GD0SpecialAnimationImageResources" "getInstance_0" #[])
    JR.setField this "NODE_</xsl:text><xsl:value-of select="$node17356"/><xsl:text>" (&lt;- JR.newWith "GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode" this #[] #[])
    JR.setField this "NODE_</xsl:text><xsl:value-of select="$node17386"/><xsl:text>" (&lt;- JR.newWith "GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode" this #[] #[])
    JR.setField this "NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>" (&lt;- JR.newWith "GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode" this #[] #[])
    JR.setField this "NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>" (&lt;- JR.newWith "GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode" this #[] #[])
    JR.setField this "NODE_</xsl:text><xsl:value-of select="$node17596"/><xsl:text>" (&lt;- JR.newWith "GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode" this #[] #[])
    JR.setField this "NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>" (&lt;- JR.newWith "GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode" this #[] #[])
    JR.setField this "NODE_17658" (&lt;- JR.newWith "GD0BuiltIn1GDNodes_GD17658GDNode" this #[] #[])
    JR.setField this "NODE_17688" (&lt;- JR.newWith "GD0BuiltIn1GDNodes_GD17688GDNode" this #[] #[])
    JR.setField this "NODE_17859" (&lt;- JR.newWith "GD0BuiltIn1GDNodes_GD17859GDNode" this #[] #[])
    JR.setField this "NODE_17956" (&lt;- JR.newWith "GD0BuiltIn1GDNodes_GD17956GDNode" this #[] #[])
    JR.setField this "NODE_17979" (&lt;- JR.newWith "GD0BuiltIn1GDNodes_GD17979GDNode" this #[] #[])
    JR.setField this "NODE_18127" (&lt;- JR.newWith "GD0BuiltIn1GDNodes_GD18127GDNode" this #[] #[])
    JR.setField this "NODE_18188" (&lt;- JR.newWith "GD0BuiltIn1GDNodes_GD18188GDNode" this #[] #[])
    JR.setField this "NODE_18375" (&lt;- JR.newWith "GD0BuiltIn1GDNodes_GD18375GDNode" this #[] #[])
    JR.setField this "NODE_18397" (&lt;- JR.newWith "GD0BuiltIn1GDNodes_GD18397GDNode" this #[] #[])
    JR.setField this "NODE_18456" (&lt;- JR.newWith "GD0BuiltIn1GDNodes_GD18456GDNode" this #[] #[])
    JR.setField this "NODE_18935" (&lt;- JR.newWith "GD0BuiltIn1GDNodes_GD18935GDNode" this #[] #[])
    JR.setField this "NODE_18965" (&lt;- JR.newWith "GD0BuiltIn1GDNodes_GD18965GDNode" this #[] #[])
    JR.setField this "NODE_19029" (&lt;- JR.newWith "GD0BuiltIn1GDNodes_GD19029GDNode" this #[] #[])
    JR.setField this "NODE_19136" (&lt;- JR.newWith "GD0BuiltIn1GDNodes_GD19136GDNode" this #[] #[])
    JR.setField this "NODE_19166" (&lt;- JR.newWith "GD0BuiltIn1GDNodes_GD19166GDNode" this #[] #[])
    JR.setField this "NODE_19206" (&lt;- JR.newWith "GD0BuiltIn1GDNodes_GD19206GDNode" this #[] #[])
    JR.setField this "NODE_19236" (&lt;- JR.newWith "GD0BuiltIn1GDNodes_GD19236GDNode" this #[] #[])
    JR.setField this "NODE_19296" (&lt;- JR.newWith "GD0BuiltIn1GDNodes_GD19296GDNode" this #[] #[])
    JR.setField this "NODE_19356" (&lt;- JR.newWith "GD0BuiltIn1GDNodes_GD19356GDNode" this #[] #[])
    JR.setField this "NODE_19416" (&lt;- JR.newWith "GD0BuiltIn1GDNodes_GD19416GDNode" this #[] #[])
    JR.setField this "NODE_19476" (&lt;- JR.newWith "GD0BuiltIn1GDNodes_GD19476GDNode" this #[] #[])
    JR.setField this "NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>" (&lt;- JR.newWith "GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode" this #[] #[])
    JR.setField this "NODE_19559" (&lt;- JR.newWith "GD0BuiltIn1GDNodes_GD19559GDNode" this #[] #[])
    JR.setField this "NODE_19676" (&lt;- JR.newWith "GD0BuiltIn1GDNodes_GD19676GDNode" this #[] #[])
    JR.setField this "NODE_19719" (&lt;- JR.newWith "GD0BuiltIn1GDNodes_GD19719GDNode" this #[] #[])
    JR.setField this "NODE_19786" (&lt;- JR.newWith "GD0BuiltIn1GDNodes_GD19786GDNode" this #[] #[])
    JR.setField this "NODE_19906" (&lt;- JR.newWith "GD0BuiltIn1GDNodes_GD19906GDNode" this #[] #[])
    JR.setField this "NODE_19925" (&lt;- JR.newWith "GD0BuiltIn1GDNodes_GD19925GDNode" this #[] #[])
    JR.setField this "NODE_19968" (&lt;- JR.newWith "GD0BuiltIn1GDNodes_GD19968GDNode" this #[] #[])
    JR.setField this "NODE_19987" (&lt;- JR.newWith "GD0BuiltIn1GDNodes_GD19987GDNode" this #[] #[])
    JR.setField this "NODE_20049" (&lt;- JR.newWith "GD0BuiltIn1GDNodes_GD20049GDNode" this #[] #[])
    JR.setField this "NODE_20258" (&lt;- JR.newWith "GD0BuiltIn1GDNodes_GD20258GDNode" this #[] #[])
    JR.setField this "NODE_20455" (&lt;- JR.newWith "GD0BuiltIn1GDNodes_GD20455GDNode" this #[] #[])
    JR.setField this "NODE_20497" (&lt;- JR.newWith "GD0BuiltIn1GDNodes_GD20497GDNode" this #[] #[])
    JR.setField this "NODE_20699" (&lt;- JR.newWith "GD0BuiltIn1GDNodes_GD20699GDNode" this #[] #[])
    JR.setField this "NODE_20805" (&lt;- JR.newWith "GD0BuiltIn1GDNodes_GD20805GDNode" this #[] #[])
    JR.setField this "NODE_20828" (&lt;- JR.newWith "GD0BuiltIn1GDNodes_GD20828GDNode" this #[] #[])
    JR.setField this "NODE_20877" (&lt;- JR.newWith "GD0BuiltIn1GDNodes_GD20877GDNode" this #[] #[])
    JR.setField this "NODE_21095" (&lt;- JR.newWith "GD0BuiltIn1GDNodes_GD21095GDNode" this #[] #[])
    JR.setField this "NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>" (&lt;- JR.newWith "GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode" this #[] #[])
    JR.setField this "NODE_21267" (&lt;- JR.newWith "GD0BuiltIn1GDNodes_GD21267GDNode" this #[] #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GD0BuiltIn1GDNodes" "instance" (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (&lt;- JR.eq (&lt;- JR.getStatic "GD0BuiltIn1GDNodes" "instance") (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "GD0BuiltIn1GDNodes" "instance" (&lt;- JR.new "GD0BuiltIn1GDNodes" #[])
        pure ()
    return (&lt;- JR.getStatic "GD0BuiltIn1GDNodes" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "Object" this #[]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn1GDNodes",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("nullUtil", JV.null), ("arrayUtil", JV.null), ("smallIntegerSingletonFactory", JV.null), ("gameTickDisplayInfoSingleton", JV.null), ("gameGlobalsFactory", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("gdObjectsFactory", JV.null), ("globals", JV.null), ("imageResources", JV.null), ("NODE_</xsl:text><xsl:value-of select="$node17356"/><xsl:text>", JV.null), ("NODE_</xsl:text><xsl:value-of select="$node17386"/><xsl:text>", JV.null), ("NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>", JV.null), ("NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>", JV.null), ("NODE_</xsl:text><xsl:value-of select="$node17596"/><xsl:text>", JV.null), ("NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>", JV.null), ("NODE_17658", JV.null), ("NODE_17688", JV.null), ("NODE_17859", JV.null), ("NODE_17956", JV.null), ("NODE_17979", JV.null), ("NODE_18127", JV.null), ("NODE_18188", JV.null), ("NODE_18375", JV.null), ("NODE_18397", JV.null), ("NODE_18456", JV.null), ("NODE_18935", JV.null), ("NODE_18965", JV.null), ("NODE_19029", JV.null), ("NODE_19136", JV.null), ("NODE_19166", JV.null), ("NODE_19206", JV.null), ("NODE_19236", JV.null), ("NODE_19296", JV.null), ("NODE_19356", JV.null), ("NODE_19416", JV.null), ("NODE_19476", JV.null), ("NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>", JV.null), ("NODE_19559", JV.null), ("NODE_19676", JV.null), ("NODE_19719", JV.null), ("NODE_19786", JV.null), ("NODE_19906", JV.null), ("NODE_19925", JV.null), ("NODE_19968", JV.null), ("NODE_19987", JV.null), ("NODE_20049", JV.null), ("NODE_20258", JV.null), ("NODE_20455", JV.null), ("NODE_20497", JV.null), ("NODE_20699", JV.null), ("NODE_20805", JV.null), ("NODE_20828", JV.null), ("NODE_20877", JV.null), ("NODE_21095", JV.null), ("NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>", JV.null), ("NODE_21267", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn1GDNodes


namespace jclass_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null
</xsl:text>
</xsl:template>

<xsl:template name="fragment23">
<xsl:text>

def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int </xsl:text><xsl:value-of select="$node17356"/><xsl:text>)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode


namespace jclass_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int </xsl:text><xsl:value-of select="$node17386"/><xsl:text>)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode


namespace jclass_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>" (JV.str "Event - nodeId=N82952 - </xsl:text><xsl:value-of select="$node17416"/><xsl:text> position=3 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let mut l_gdGameLayerList : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "LeftGDGameLayerList")
    let _ := (&lt;- JR.call this "processList_1" #[l_gdGameLayerList])
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    let mut l_gdGameLayerList : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "LeftGDGameLayerList")
    let _ := (&lt;- JR.call this "processList_1" #[l_gdGameLayerList])
    return (JV.bool true)


def m_processList_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdGameLayerList : JV := (JR.arg jargs 0)
    let mut l_LeftGDGameLayer : JV := JV.null
    let mut l_index : JV := (JR.asI (JV.int 0))
    repeat
        if !(JR.truth (&lt;- JR.lt l_index (&lt;- JR.call l_gdGameLayerList "size_0" #[]))) then break
        let mut l_initialSize : JV := (JR.asI (&lt;- JR.call l_gdGameLayerList "size_0" #[]))
        l_LeftGDGameLayer := (&lt;- JR.call l_gdGameLayerList "get_1" #[l_index])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 10) l_LeftGDGameLayer
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        if JR.truth (&lt;- JR.gt l_initialSize (&lt;- JR.call l_gdGameLayerList "size_0" #[])) then
            l_index := (JR.dec l_index)
            pure ()
        l_index := (JR.inc l_index)
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int </xsl:text><xsl:value-of select="$node17416"/><xsl:text>)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processList_1", #["BasicArrayList"], false, m_processList_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode


namespace jclass_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>" (JV.str "Event - nodeId=N83042 - </xsl:text><xsl:value-of select="$node17506"/><xsl:text> position=5 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let mut l_gdGameLayerList : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "FireGDGameLayerList")
    let _ := (&lt;- JR.call this "processList_1" #[l_gdGameLayerList])
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    let mut l_gdGameLayerList : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "FireGDGameLayerList")
    let _ := (&lt;- JR.call this "processList_1" #[l_gdGameLayerList])
    return (JV.bool true)


def m_processList_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdGameLayerList : JV := (JR.arg jargs 0)
    let mut l_FireGDGameLayer : JV := JV.null
    let mut l_index : JV := (JR.asI (JV.int 0))
    repeat
        if !(JR.truth (&lt;- JR.lt l_index (&lt;- JR.call l_gdGameLayerList "size_0" #[]))) then break
        let mut l_initialSize : JV := (JR.asI (&lt;- JR.call l_gdGameLayerList "size_0" #[]))
        l_FireGDGameLayer := (&lt;- JR.call l_gdGameLayerList "get_1" #[l_index])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 12) l_FireGDGameLayer
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        if JR.truth (&lt;- JR.gt l_initialSize (&lt;- JR.call l_gdGameLayerList "size_0" #[])) then
            l_index := (JR.dec l_index)
            pure ()
        l_index := (JR.inc l_index)
</xsl:text>
</xsl:template>

<xsl:template name="fragment24">
<xsl:text>        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int </xsl:text><xsl:value-of select="$node17506"/><xsl:text>)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processList_1", #["BasicArrayList"], false, m_processList_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode


namespace jclass_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int </xsl:text><xsl:value-of select="$node17596"/><xsl:text>)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode


namespace jclass_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>" (JV.str "Event - nodeId=N83162 - </xsl:text><xsl:value-of select="$node17626"/><xsl:text> position=8 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=true")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int </xsl:text><xsl:value-of select="$node17626"/><xsl:text>)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode


namespace jclass_GD0BuiltIn1GDNodes_GD17658GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 17658)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn1GDNodes_GD17658GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD17658GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn1GDNodes_GD17658GDNode


namespace jclass_GD0BuiltIn1GDNodes_GD17688GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_17688" (JV.str "Event - nodeId=N83224 - 17688 position=10 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=true")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 17688)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn1GDNodes_GD17688GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD17688GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_17688", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn1GDNodes_GD17688GDNode


namespace jclass_GD0BuiltIn1GDNodes_GD17859GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_17859" (JV.str "Event - nodeId=N83395 - 17859 position=1 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let mut l_gdGameLayerList : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "BackgroundGDGameLayerList")
    let _ := (&lt;- JR.call this "processList_1" #[l_gdGameLayerList])
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    let mut l_gdGameLayerList : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "BackgroundGDGameLayerList")
    let _ := (&lt;- JR.call this "processList_1" #[l_gdGameLayerList])
    return (JV.bool true)


def m_processList_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdGameLayerList : JV := (JR.arg jargs 0)
    let mut l_BackgroundGDGameLayer : JV := JV.null
    let mut l_index : JV := (JR.asI (JV.int 0))
    repeat
        if !(JR.truth (&lt;- JR.lt l_index (&lt;- JR.call l_gdGameLayerList "size_0" #[]))) then break
        let mut l_initialSize : JV := (JR.asI (&lt;- JR.call l_gdGameLayerList "size_0" #[]))
        l_BackgroundGDGameLayer := (&lt;- JR.call l_gdGameLayerList "get_1" #[l_index])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 8) l_BackgroundGDGameLayer
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17864")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17885")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        if JR.truth (&lt;- JR.gt l_initialSize (&lt;- JR.call l_gdGameLayerList "size_0" #[])) then
</xsl:text>
</xsl:template>

<xsl:template name="fragment25">
<xsl:text>            l_index := (JR.dec l_index)
            pure ()
        l_index := (JR.inc l_index)
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 17859)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn1GDNodes_GD17859GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD17859GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_17859", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processList_1", #["BasicArrayList"], false, m_processList_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn1GDNodes_GD17859GDNode


namespace jclass_GD0BuiltIn1GDNodes_GD17956GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_17956" (JV.str "Event - nodeId=N83492 - 17956 position=13 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17961")) "process_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17979")) "process_0" #[])
        pure ()
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17961")) "processIndex_1" #[l_index3]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17979")) "processIndex_1" #[l_index3])
        pure ()
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17961")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17979")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        pure ()
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17961")) "processGD_1" #[l_gameLayerArray]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17979")) "processGD_1" #[l_gameLayerArray])
        pure ()
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17961")) "processReleased_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17979")) "processReleased_0" #[])
        return (JV.bool true)
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 17956)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn1GDNodes_GD17956GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD17956GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_17956", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn1GDNodes_GD17956GDNode


namespace jclass_GD0BuiltIn1GDNodes_GD17979GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "gdStrings" (&lt;- JR.callStatic "GDStrings" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_17979" (JV.str "Event - nodeId=N83515 - 17979 position=1 totalRecursions=2 type=BuiltinCommonInstructions::While disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    JR.setField this "iterationTotal" (JR.asJ (JV.long 0))
    repeat
        if !(JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17981")) "process_0" #[])) then break
        JR.setField this "iterationTotal" (JR.inc (&lt;- JR.getField this "iterationTotal"))
        if JR.truth (&lt;- JR.eq (&lt;- JR.rem (&lt;- JR.getField this "iterationTotal") (JV.long 10000)) (JV.long 0)) then
            let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.outer this 1) "logUtil") "putF_3" #[(&lt;- JR.concat (&lt;- JR.concat (&lt;- JR.getField this "EVENT_AS_STRING_17979") (&lt;- JR.getField (&lt;- JR.getField this "gdStrings") "LONG_RUNNING_WHILE_LOOP")) (&lt;- JR.getField this "iterationTotal")), this, (&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.outer this 1) "commonStrings") "PROCESS")])
            pure ()
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>")) "processCreate_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18027")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18045")) "processCreate_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18067")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18085")) "processCreate_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18107")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>")) "processEnd_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18045")) "processEnd_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18085")) "processEnd_0" #[])
        pure ()
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    JR.setField this "iterationTotal" (JR.asJ (JV.long 0))
    repeat
        if !(JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17981")) "processIndex_1" #[l_index3])) then break
</xsl:text>
</xsl:template>

<xsl:template name="fragment26">
<xsl:text>        JR.setField this "iterationTotal" (JR.inc (&lt;- JR.getField this "iterationTotal"))
        if JR.truth (&lt;- JR.eq (&lt;- JR.rem (&lt;- JR.getField this "iterationTotal") (JV.long 10000)) (JV.long 0)) then
            let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.outer this 1) "logUtil") "putF_3" #[(&lt;- JR.concat (&lt;- JR.concat (&lt;- JR.getField this "EVENT_AS_STRING_17979") (&lt;- JR.getField (&lt;- JR.getField this "gdStrings") "LONG_RUNNING_WHILE_LOOP")) (&lt;- JR.getField this "iterationTotal")), this, (&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.outer this 1) "commonStrings") "PROCESS")])
            pure ()
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>")) "processCreate_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18027")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18045")) "processCreate_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18067")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18085")) "processCreate_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18107")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>")) "processEnd_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18045")) "processEnd_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18085")) "processEnd_0" #[])
        pure ()
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    JR.setField this "iterationTotal" (JR.asJ (JV.long 0))
    repeat
        if !(JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17981")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])) then break
        JR.setField this "iterationTotal" (JR.inc (&lt;- JR.getField this "iterationTotal"))
        if JR.truth (&lt;- JR.eq (&lt;- JR.rem (&lt;- JR.getField this "iterationTotal") (JV.long 10000)) (JV.long 0)) then
            let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.outer this 1) "logUtil") "putF_3" #[(&lt;- JR.concat (&lt;- JR.concat (&lt;- JR.getField this "EVENT_AS_STRING_17979") (&lt;- JR.getField (&lt;- JR.getField this "gdStrings") "LONG_RUNNING_WHILE_LOOP")) (&lt;- JR.getField this "iterationTotal")), this, (&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.outer this 1) "commonStrings") "PROCESS")])
            pure ()
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>")) "processCreate_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18027")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18045")) "processCreate_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18067")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18085")) "processCreate_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18107")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>")) "processEnd_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18045")) "processEnd_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18085")) "processEnd_0" #[])
        pure ()
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    JR.setField this "iterationTotal" (JR.asJ (JV.long 0))
    repeat
        if !(JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17981")) "processGD_1" #[l_gameLayerArray])) then break
        JR.setField this "iterationTotal" (JR.inc (&lt;- JR.getField this "iterationTotal"))
        if JR.truth (&lt;- JR.eq (&lt;- JR.rem (&lt;- JR.getField this "iterationTotal") (JV.long 10000)) (JV.long 0)) then
            let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.outer this 1) "logUtil") "putF_3" #[(&lt;- JR.concat (&lt;- JR.concat (&lt;- JR.getField this "EVENT_AS_STRING_17979") (&lt;- JR.getField (&lt;- JR.getField this "gdStrings") "LONG_RUNNING_WHILE_LOOP")) (&lt;- JR.getField this "iterationTotal")), this, (&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.outer this 1) "commonStrings") "PROCESS")])
            pure ()
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18027")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18045")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18067")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18085")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18107")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>")) "processEnd_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18045")) "processEnd_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18085")) "processEnd_0" #[])
        pure ()
    return (JV.bool true)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 17979)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn1GDNodes_GD17979GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD17979GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("gdStrings", JV.null), ("EVENT_AS_STRING_17979", JV.null), ("iterationTotal", (JV.long 0))],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn1GDNodes_GD17979GDNode


namespace jclass_GD0BuiltIn1GDNodes_GD18127GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
</xsl:text>
</xsl:template>

<xsl:template name="fragment27">
<xsl:text>    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_18127" (JV.str "Event - nodeId=N83663 - 18127 position=14 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18132")) "process_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18150")) "process_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18168")) "process_0" #[])
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18132")) "processIndex_1" #[l_index3])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18150")) "processIndex_1" #[l_index3])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18168")) "processIndex_1" #[l_index3])
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18132")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18150")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18168")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18132")) "processGD_1" #[l_gameLayerArray])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18150")) "processGD_1" #[l_gameLayerArray])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18168")) "processGD_1" #[l_gameLayerArray])
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18132")) "processReleased_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18150")) "processReleased_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18168")) "processReleased_0" #[])
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 18127)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn1GDNodes_GD18127GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD18127GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_18127", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn1GDNodes_GD18127GDNode


namespace jclass_GD0BuiltIn1GDNodes_GD18188GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_18188" (JV.str "Event - nodeId=N83724 - 18188 position=3 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    return (JV.bool true)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 18188)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn1GDNodes_GD18188GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD18188GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_18188", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn1GDNodes_GD18188GDNode


namespace jclass_GD0BuiltIn1GDNodes_GD18375GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_18375" (JV.str "Event - nodeId=N83911 - 18375 position=7 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18380")) "process_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18397")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18551")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18711")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18890")) "process_0" #[])
</xsl:text>
</xsl:template>

<xsl:template name="fragment28">
<xsl:text>        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18965")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19166")) "process_0" #[])
        pure ()
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18380")) "processIndex_1" #[l_index3]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18397")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18551")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18711")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18890")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18965")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19166")) "processIndex_1" #[l_index3])
        pure ()
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18380")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18397")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18551")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18711")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18890")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18965")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19166")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        pure ()
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18380")) "processGD_1" #[l_gameLayerArray]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18397")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18551")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18711")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18890")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18965")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19166")) "processGD_1" #[l_gameLayerArray])
        pure ()
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18380")) "processReleased_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18397")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18551")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18711")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18890")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18965")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19166")) "processReleased_0" #[])
        return (JV.bool true)
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 18375)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn1GDNodes_GD18375GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD18375GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_18375", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn1GDNodes_GD18375GDNode


namespace jclass_GD0BuiltIn1GDNodes_GD18397GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_18397" (JV.str "Event - nodeId=N83933 - 18397 position=1 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let mut l_gdGameLayerList : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "Invader1GDGameLayerList")
    let _ := (&lt;- JR.call this "processList_1" #[l_gdGameLayerList])
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    let mut l_gdGameLayerList : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "Invader1GDGameLayerList")
    let _ := (&lt;- JR.call this "processList_1" #[l_gdGameLayerList])
    return (JV.bool true)


def m_processList_1 (this : JV) (jargs : Array JV) : JM JV := do
</xsl:text>
</xsl:template>

<xsl:template name="fragment29">
<xsl:text>    let mut l_gdGameLayerList : JV := (JR.arg jargs 0)
    let mut l_Invader1GDGameLayer : JV := JV.null
    let mut l_index : JV := (JR.asI (JV.int 0))
    repeat
        if !(JR.truth (&lt;- JR.lt l_index (&lt;- JR.call l_gdGameLayerList "size_0" #[]))) then break
        let mut l_initialSize : JV := (JR.asI (&lt;- JR.call l_gdGameLayerList "size_0" #[]))
        l_Invader1GDGameLayer := (&lt;- JR.call l_gdGameLayerList "get_1" #[l_index])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 4) l_Invader1GDGameLayer
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18402")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18420")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18438")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18456")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        if JR.truth (&lt;- JR.gt l_initialSize (&lt;- JR.call l_gdGameLayerList "size_0" #[])) then
            l_index := (JR.dec l_index)
            pure ()
        l_index := (JR.inc l_index)
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 18397)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn1GDNodes_GD18397GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD18397GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_18397", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processList_1", #["BasicArrayList"], false, m_processList_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn1GDNodes_GD18397GDNode


namespace jclass_GD0BuiltIn1GDNodes_GD18456GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_18456" (JV.str "Event - nodeId=N83992 - 18456 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18461")) "process_0" #[])
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18461")) "processIndex_1" #[l_index3])
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18461")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18461")) "processGD_1" #[l_gameLayerArray])
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18461")) "processReleased_0" #[])
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 18456)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn1GDNodes_GD18456GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD18456GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_18456", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn1GDNodes_GD18456GDNode


namespace jclass_GD0BuiltIn1GDNodes_GD18935GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 18935)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn1GDNodes_GD18935GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD18935GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn1GDNodes_GD18935GDNode


namespace jclass_GD0BuiltIn1GDNodes_GD18965GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_18965" (JV.str "Event - nodeId=N84501 - 18965 position=6 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let mut l_size3 : JV := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "EnemyGDGameLayerListOfList") "size_0" #[]))
    if true then
        let mut l_index3 : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index3 l_size3)) then break
            let mut l_gdGameLayerList : JV := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "EnemyGDGameLayerListOfList") "get_1" #[l_index3])
            let _ := (&lt;- JR.call this "processList_1" #[l_gdGameLayerList])
            l_index3 := (JR.inc l_index3)
            pure ()
        pure ()
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    let mut l_size3 : JV := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "EnemyGDGameLayerListOfList") "size_0" #[]))
    if true then
        let mut l_index3 : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index3 l_size3)) then break
            let mut l_gdGameLayerList : JV := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "EnemyGDGameLayerListOfList") "get_1" #[l_index3])
</xsl:text>
</xsl:template>

<xsl:template name="fragment30">
<xsl:text>            let _ := (&lt;- JR.call this "processList_1" #[l_gdGameLayerList])
            l_index3 := (JR.inc l_index3)
            pure ()
        pure ()
    return (JV.bool true)


def m_processList_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdGameLayerList : JV := (JR.arg jargs 0)
    let mut l_EnemyGDGameLayer : JV := JV.null
    let mut l_index : JV := (JR.asI (JV.int 0))
    repeat
        if !(JR.truth (&lt;- JR.lt l_index (&lt;- JR.call l_gdGameLayerList "size_0" #[]))) then break
        let mut l_initialSize : JV := (JR.asI (&lt;- JR.call l_gdGameLayerList "size_0" #[]))
        l_EnemyGDGameLayer := (&lt;- JR.call l_gdGameLayerList "get_1" #[l_index])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 0) l_EnemyGDGameLayer
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18970")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19072")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        if JR.truth (&lt;- JR.gt l_initialSize (&lt;- JR.call l_gdGameLayerList "size_0" #[])) then
            l_index := (JR.dec l_index)
            pure ()
        l_index := (JR.inc l_index)
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 18965)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn1GDNodes_GD18965GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD18965GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_18965", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processList_1", #["BasicArrayList"], false, m_processList_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn1GDNodes_GD18965GDNode


namespace jclass_GD0BuiltIn1GDNodes_GD19029GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_19029" (JV.str "Event - nodeId=N84565 - 19029 position=1 totalRecursions=3 type=BuiltinCommonInstructions::Standard disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19034")) "process_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19052")) "process_0" #[])
        pure ()
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19034")) "processIndex_1" #[l_index3]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19052")) "processIndex_1" #[l_index3])
        pure ()
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19034")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19052")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        pure ()
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19034")) "processGD_1" #[l_gameLayerArray]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19052")) "processGD_1" #[l_gameLayerArray])
        pure ()
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19034")) "processReleased_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19052")) "processReleased_0" #[])
        return (JV.bool true)
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 19029)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn1GDNodes_GD19029GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD19029GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_19029", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn1GDNodes_GD19029GDNode


namespace jclass_GD0BuiltIn1GDNodes_GD19136GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 19136)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn1GDNodes_GD19136GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD19136GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn1GDNodes_GD19136GDNode


namespace jclass_GD0BuiltIn1GDNodes_GD19166GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_19166" (JV.str "Event - nodeId=N84702 - 19166 position=8 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19171")) "process_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19190")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        pure ()
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
</xsl:text>
</xsl:template>

<xsl:template name="fragment31">
<xsl:text>    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19171")) "processIndex_1" #[l_index3]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19190")) "processIndex_1" #[l_index3])
        pure ()
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19171")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19190")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        pure ()
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19171")) "processGD_1" #[l_gameLayerArray]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19190")) "processGD_1" #[l_gameLayerArray])
        pure ()
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19171")) "processReleased_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19190")) "processReleased_0" #[])
        return (JV.bool true)
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 19166)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn1GDNodes_GD19166GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD19166GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_19166", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn1GDNodes_GD19166GDNode


namespace jclass_GD0BuiltIn1GDNodes_GD19206GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 19206)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn1GDNodes_GD19206GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD19206GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn1GDNodes_GD19206GDNode


namespace jclass_GD0BuiltIn1GDNodes_GD19236GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_19236" (JV.str "Event - nodeId=N84772 - 19236 position=9 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19241")) "process_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19259")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19277")) "process_0" #[])
        pure ()
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19241")) "processIndex_1" #[l_index3]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19259")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19277")) "processIndex_1" #[l_index3])
        pure ()
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19241")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19259")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19277")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        pure ()
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19241")) "processGD_1" #[l_gameLayerArray]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19259")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19277")) "processGD_1" #[l_gameLayerArray])
        pure ()
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19241")) "processReleased_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19259")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19277")) "processReleased_0" #[])
        return (JV.bool true)
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 19236)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn1GDNodes_GD19236GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD19236GDNode",
    super := "GDNode",
    interfaces := #[],
</xsl:text>
</xsl:template>

<xsl:template name="fragment32">
<xsl:text>    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_19236", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn1GDNodes_GD19236GDNode


namespace jclass_GD0BuiltIn1GDNodes_GD19296GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_19296" (JV.str "Event - nodeId=N84832 - 19296 position=10 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19301")) "process_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19319")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19337")) "process_0" #[])
        pure ()
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19301")) "processIndex_1" #[l_index3]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19319")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19337")) "processIndex_1" #[l_index3])
        pure ()
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19301")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19319")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19337")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        pure ()
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19301")) "processGD_1" #[l_gameLayerArray]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19319")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19337")) "processGD_1" #[l_gameLayerArray])
        pure ()
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19301")) "processReleased_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19319")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19337")) "processReleased_0" #[])
        return (JV.bool true)
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 19296)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn1GDNodes_GD19296GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD19296GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_19296", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn1GDNodes_GD19296GDNode


namespace jclass_GD0BuiltIn1GDNodes_GD19356GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_19356" (JV.str "Event - nodeId=N84892 - 19356 position=11 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19361")) "process_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19379")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19397")) "process_0" #[])
        pure ()
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19361")) "processIndex_1" #[l_index3]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19379")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19397")) "processIndex_1" #[l_index3])
        pure ()
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19361")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19379")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19397")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        pure ()
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
</xsl:text>
</xsl:template>

<xsl:template name="fragment33">
<xsl:text>    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19361")) "processGD_1" #[l_gameLayerArray]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19379")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19397")) "processGD_1" #[l_gameLayerArray])
        pure ()
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19361")) "processReleased_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19379")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19397")) "processReleased_0" #[])
        return (JV.bool true)
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 19356)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn1GDNodes_GD19356GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD19356GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_19356", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn1GDNodes_GD19356GDNode


namespace jclass_GD0BuiltIn1GDNodes_GD19416GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_19416" (JV.str "Event - nodeId=N84952 - 19416 position=12 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19421")) "process_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19439")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19457")) "process_0" #[])
        pure ()
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19421")) "processIndex_1" #[l_index3]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19439")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19457")) "processIndex_1" #[l_index3])
        pure ()
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19421")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19439")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19457")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        pure ()
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19421")) "processGD_1" #[l_gameLayerArray]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19439")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19457")) "processGD_1" #[l_gameLayerArray])
        pure ()
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19421")) "processReleased_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19439")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19457")) "processReleased_0" #[])
        return (JV.bool true)
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 19416)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn1GDNodes_GD19416GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD19416GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_19416", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn1GDNodes_GD19416GDNode


namespace jclass_GD0BuiltIn1GDNodes_GD19476GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_19476" (JV.str "Event - nodeId=N85012 - 19476 position=13 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19481")) "process_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19499")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19517")) "process_0" #[])
        pure ()
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
</xsl:text>
</xsl:template>

<xsl:template name="fragment34">
<xsl:text>    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19481")) "processIndex_1" #[l_index3]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19499")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19517")) "processIndex_1" #[l_index3])
        pure ()
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19481")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19499")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19517")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        pure ()
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19481")) "processGD_1" #[l_gameLayerArray]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19499")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19517")) "processGD_1" #[l_gameLayerArray])
        pure ()
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19481")) "processReleased_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19499")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19517")) "processReleased_0" #[])
        return (JV.bool true)
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 19476)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn1GDNodes_GD19476GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD19476GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_19476", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn1GDNodes_GD19476GDNode


namespace jclass_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>" (JV.str "Event - nodeId=N85072 - </xsl:text><xsl:value-of select="$node19536"/><xsl:text> position=14 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    return (JV.bool true)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int </xsl:text><xsl:value-of select="$node19536"/><xsl:text>)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode


namespace jclass_GD0BuiltIn1GDNodes_GD19559GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_19559" (JV.str "Event - nodeId=N85095 - 19559 position=15 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19564")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19578")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19592")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19606")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19620")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19634")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
</xsl:text>
</xsl:template>

<xsl:template name="fragment35">
<xsl:text>        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19652")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19719")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19786")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        pure ()
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19564")) "processGD_1" #[l_gameLayerArray]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19578")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19592")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19606")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19620")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19634")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19652")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19719")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19786")) "processGD_1" #[l_gameLayerArray])
        pure ()
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19564")) "processReleased_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19578")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19592")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19606")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19620")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19634")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19652")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19719")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19786")) "processReleased_0" #[])
        return (JV.bool true)
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 19559)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn1GDNodes_GD19559GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD19559GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_19559", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn1GDNodes_GD19559GDNode


namespace jclass_GD0BuiltIn1GDNodes_GD19676GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_19676" (JV.str "Event - nodeId=N85212 - 19676 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19681")) "process_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19699")) "process_0" #[])
        pure ()
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19681")) "processIndex_1" #[l_index3]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19699")) "processIndex_1" #[l_index3])
        pure ()
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19681")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19699")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        pure ()
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19681")) "processGD_1" #[l_gameLayerArray]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19699")) "processGD_1" #[l_gameLayerArray])
        pure ()
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19681")) "processReleased_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19699")) "processReleased_0" #[])
        return (JV.bool true)
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 19676)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn1GDNodes_GD19676GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD19676GDNode",
    super := "GDNode",
    interfaces := #[],
</xsl:text>
</xsl:template>

<xsl:template name="fragment36">
<xsl:text>    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_19676", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn1GDNodes_GD19676GDNode


namespace jclass_GD0BuiltIn1GDNodes_GD19719GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_19719" (JV.str "Event - nodeId=N85255 - 19719 position=2 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19724")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19743")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        pure ()
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19724")) "processGD_1" #[l_gameLayerArray]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19743")) "processGD_1" #[l_gameLayerArray])
        pure ()
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19724")) "processReleased_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19743")) "processReleased_0" #[])
        return (JV.bool true)
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 19719)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn1GDNodes_GD19719GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD19719GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_19719", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn1GDNodes_GD19719GDNode


namespace jclass_GD0BuiltIn1GDNodes_GD19786GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_19786" (JV.str "Event - nodeId=N85322 - 19786 position=3 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19791")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19810")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        pure ()
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19791")) "processGD_1" #[l_gameLayerArray]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19810")) "processGD_1" #[l_gameLayerArray])
        pure ()
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19791")) "processReleased_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19810")) "processReleased_0" #[])
        return (JV.bool true)
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 19786)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn1GDNodes_GD19786GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD19786GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_19786", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn1GDNodes_GD19786GDNode


namespace jclass_GD0BuiltIn1GDNodes_GD19906GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_19906" (JV.str "Event - nodeId=N85442 - 19906 position=17 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
</xsl:text>
</xsl:template>

<xsl:template name="fragment37">
<xsl:text>    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19911")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19925")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        pure ()
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19911")) "processGD_1" #[l_gameLayerArray]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19925")) "processGD_1" #[l_gameLayerArray])
        pure ()
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19911")) "processReleased_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19925")) "processReleased_0" #[])
        return (JV.bool true)
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 19906)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn1GDNodes_GD19906GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD19906GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_19906", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn1GDNodes_GD19906GDNode


namespace jclass_GD0BuiltIn1GDNodes_GD19925GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_19925" (JV.str "Event - nodeId=N85461 - 19925 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19930")) "process_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19948")) "process_0" #[])
        pure ()
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19930")) "processIndex_1" #[l_index3]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19948")) "processIndex_1" #[l_index3])
        pure ()
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19930")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19948")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        pure ()
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19930")) "processGD_1" #[l_gameLayerArray]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19948")) "processGD_1" #[l_gameLayerArray])
        pure ()
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19930")) "processReleased_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19948")) "processReleased_0" #[])
        return (JV.bool true)
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 19925)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn1GDNodes_GD19925GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD19925GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_19925", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn1GDNodes_GD19925GDNode


namespace jclass_GD0BuiltIn1GDNodes_GD19968GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_19968" (JV.str "Event - nodeId=N85504 - 19968 position=18 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19973")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19987")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        pure ()
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19973")) "processGD_1" #[l_gameLayerArray]) then
</xsl:text>
</xsl:template>

<xsl:template name="fragment38">
<xsl:text>        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19987")) "processGD_1" #[l_gameLayerArray])
        pure ()
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19973")) "processReleased_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19987")) "processReleased_0" #[])
        return (JV.bool true)
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 19968)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn1GDNodes_GD19968GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD19968GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_19968", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn1GDNodes_GD19968GDNode


namespace jclass_GD0BuiltIn1GDNodes_GD19987GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_19987" (JV.str "Event - nodeId=N85523 - 19987 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19992")) "process_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20010")) "process_0" #[])
        pure ()
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19992")) "processIndex_1" #[l_index3]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20010")) "processIndex_1" #[l_index3])
        pure ()
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19992")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20010")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        pure ()
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19992")) "processGD_1" #[l_gameLayerArray]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20010")) "processGD_1" #[l_gameLayerArray])
        pure ()
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19992")) "processReleased_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20010")) "processReleased_0" #[])
        return (JV.bool true)
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 19987)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn1GDNodes_GD19987GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD19987GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_19987", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn1GDNodes_GD19987GDNode


namespace jclass_GD0BuiltIn1GDNodes_GD20049GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_20049" (JV.str "Event - nodeId=N85585 - 20049 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20054")) "process_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20072")) "processCreate_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20094")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20072")) "processEnd_0" #[])
        pure ()
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20054")) "processIndex_1" #[l_index3]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20072")) "processCreate_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20094")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20072")) "processEnd_0" #[])
        pure ()
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20054")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20072")) "processCreate_0" #[])
</xsl:text>
</xsl:template>

<xsl:template name="fragment39">
<xsl:text>        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20094")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20072")) "processEnd_0" #[])
        pure ()
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20054")) "processGD_1" #[l_gameLayerArray]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20072")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20094")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20072")) "processEnd_0" #[])
        pure ()
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20054")) "processReleased_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20094")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20072")) "processReleased_0" #[])
        return (JV.bool true)
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 20049)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn1GDNodes_GD20049GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD20049GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_20049", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn1GDNodes_GD20049GDNode


namespace jclass_GD0BuiltIn1GDNodes_GD20258GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_20258" (JV.str "Event - nodeId=N85794 - 20258 position=22 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20263")) "process_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20282")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20296")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20328")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        pure ()
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20263")) "processIndex_1" #[l_index3]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20282")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20296")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20328")) "processIndex_1" #[l_index3])
        pure ()
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20263")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20282")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20296")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20328")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        pure ()
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20263")) "processGD_1" #[l_gameLayerArray]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20282")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20296")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20328")) "processGD_1" #[l_gameLayerArray])
        pure ()
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20263")) "processReleased_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20282")) "processReleased_0" #[])
</xsl:text>
</xsl:template>

<xsl:template name="fragment40">
<xsl:text>        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20296")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20328")) "processReleased_0" #[])
        return (JV.bool true)
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 20258)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn1GDNodes_GD20258GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD20258GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_20258", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn1GDNodes_GD20258GDNode


namespace jclass_GD0BuiltIn1GDNodes_GD20455GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_20455" (JV.str "Event - nodeId=N85991 - 20455 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20460")) "process_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20478")) "process_0" #[])
        pure ()
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20460")) "processIndex_1" #[l_index3]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20478")) "processIndex_1" #[l_index3])
        pure ()
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20460")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20478")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        pure ()
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20460")) "processGD_1" #[l_gameLayerArray]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20478")) "processGD_1" #[l_gameLayerArray])
        pure ()
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20460")) "processReleased_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20478")) "processReleased_0" #[])
        return (JV.bool true)
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 20455)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn1GDNodes_GD20455GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD20455GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_20455", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn1GDNodes_GD20455GDNode


namespace jclass_GD0BuiltIn1GDNodes_GD20497GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_20497" (JV.str "Event - nodeId=N86033 - 20497 position=25 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    return (JV.bool true)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 20497)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn1GDNodes_GD20497GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD20497GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_20497", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn1GDNodes_GD20497GDNode


namespace jclass_GD0BuiltIn1GDNodes_GD20699GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_20699" (JV.str "Event - nodeId=N86235 - 20699 position=28 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
    pure JV.null
</xsl:text>
</xsl:template>

<xsl:template name="fragment41">
<xsl:text>
def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    return (JV.bool true)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 20699)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn1GDNodes_GD20699GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD20699GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_20699", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn1GDNodes_GD20699GDNode


namespace jclass_GD0BuiltIn1GDNodes_GD20805GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_20805" (JV.str "Event - nodeId=N86341 - 20805 position=30 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let mut l_gdGameLayerList : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "UFOGDGameLayerList")
    let _ := (&lt;- JR.call this "processList_1" #[l_gdGameLayerList])
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    let mut l_gdGameLayerList : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "UFOGDGameLayerList")
    let _ := (&lt;- JR.call this "processList_1" #[l_gdGameLayerList])
    return (JV.bool true)


def m_processList_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdGameLayerList : JV := (JR.arg jargs 0)
    let mut l_UFOGDGameLayer : JV := JV.null
    let mut l_index : JV := (JR.asI (JV.int 0))
    repeat
        if !(JR.truth (&lt;- JR.lt l_index (&lt;- JR.call l_gdGameLayerList "size_0" #[]))) then break
        let mut l_initialSize : JV := (JR.asI (&lt;- JR.call l_gdGameLayerList "size_0" #[]))
        l_UFOGDGameLayer := (&lt;- JR.call l_gdGameLayerList "get_1" #[l_index])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 15) l_UFOGDGameLayer
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20810")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20828")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        if JR.truth (&lt;- JR.gt l_initialSize (&lt;- JR.call l_gdGameLayerList "size_0" #[])) then
            l_index := (JR.dec l_index)
            pure ()
        l_index := (JR.inc l_index)
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 20805)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn1GDNodes_GD20805GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD20805GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_20805", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processList_1", #["BasicArrayList"], false, m_processList_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn1GDNodes_GD20805GDNode


namespace jclass_GD0BuiltIn1GDNodes_GD20828GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_20828" (JV.str "Event - nodeId=N86364 - 20828 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20833")) "process_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20847")) "process_0" #[])
        pure ()
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20833")) "processIndex_1" #[l_index3]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20847")) "processIndex_1" #[l_index3])
        pure ()
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20833")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20847")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        pure ()
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20833")) "processGD_1" #[l_gameLayerArray]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20847")) "processGD_1" #[l_gameLayerArray])
        pure ()
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20833")) "processReleased_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20847")) "processReleased_0" #[])
        return (JV.bool true)
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 20828)]
</xsl:text>
</xsl:template>

<xsl:template name="fragment42">
<xsl:text>    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn1GDNodes_GD20828GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD20828GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_20828", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn1GDNodes_GD20828GDNode


namespace jclass_GD0BuiltIn1GDNodes_GD20877GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_20877" (JV.str "Event - nodeId=N86413 - 20877 position=31 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20882")) "process_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20901")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20915")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20929")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20947")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20965")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
        pure ()
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20882")) "processIndex_1" #[l_index3]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20901")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20915")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20929")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20947")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20965")) "processIndex_1" #[l_index3])
        pure ()
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20882")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20901")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20915")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20929")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20947")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20965")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        pure ()
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20882")) "processGD_1" #[l_gameLayerArray]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20901")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20915")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20929")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20947")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20965")) "processGD_1" #[l_gameLayerArray])
        pure ()
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20882")) "processReleased_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20901")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20915")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20929")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20947")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20965")) "processReleased_0" #[])
        return (JV.bool true)
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 20877)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn1GDNodes_GD20877GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD20877GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_20877", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
</xsl:text>
</xsl:template>

<xsl:template name="fragment43">
<xsl:text>        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn1GDNodes_GD20877GDNode


namespace jclass_GD0BuiltIn1GDNodes_GD21095GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_21095" (JV.str "Event - nodeId=N86631 - 21095 position=35 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21100")) "process_0" #[])
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21100")) "processIndex_1" #[l_index3])
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21100")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21100")) "processGD_1" #[l_gameLayerArray])
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21100")) "processReleased_0" #[])
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 21095)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn1GDNodes_GD21095GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD21095GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_21095", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn1GDNodes_GD21095GDNode


namespace jclass_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>" (JV.str "Event - nodeId=N86655 - </xsl:text><xsl:value-of select="$node21119"/><xsl:text> position=36 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    return (JV.bool true)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int </xsl:text><xsl:value-of select="$node21119"/><xsl:text>)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode


namespace jclass_GD0BuiltIn1GDNodes_GD21267GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_21267" (JV.str "Event - nodeId=N86803 - 21267 position=40 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21272")) "process_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21290")) "process_0" #[])
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21272")) "processIndex_1" #[l_index3])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21290")) "processIndex_1" #[l_index3])
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21272")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21290")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21272")) "processGD_1" #[l_gameLayerArray])
</xsl:text>
</xsl:template>

<xsl:template name="fragment44">
<xsl:text>    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21290")) "processGD_1" #[l_gameLayerArray])
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21272")) "processReleased_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21290")) "processReleased_0" #[])
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 21267)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0BuiltIn1GDNodes_GD21267GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD21267GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_21267", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0BuiltIn1GDNodes_GD21267GDNode


</xsl:text>
</xsl:template>

<xsl:template name="fragment45">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas.node.builtin
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD1BuiltIn0GDNodes

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (&lt;- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (&lt;- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "arrayUtil" (&lt;- JR.callStatic "ArrayUtil" "getInstance_0" #[])
    JR.setField this "smallIntegerSingletonFactory" (&lt;- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[])
    JR.setField this "gameTickDisplayInfoSingleton" (&lt;- JR.callStatic "GameTickDisplayInfoSingleton" "getInstance_0" #[])
    JR.setField this "gameGlobalsFactory" (&lt;- JR.callStatic "GameGlobalsFactory" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "gdObjectsFactory" (&lt;- JR.callStatic "GD1GDObjectsFactory" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD1SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "imageResources" (&lt;- JR.callStatic "GD1SpecialAnimationImageResources" "getInstance_0" #[])
    JR.setField this "NODE_22250" (&lt;- JR.newWith "GD1BuiltIn0GDNodes_GD22250GDNode" this #[] #[])
    JR.setField this "NODE_22424" (&lt;- JR.newWith "GD1BuiltIn0GDNodes_GD22424GDNode" this #[] #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GD1BuiltIn0GDNodes" "instance" (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (&lt;- JR.eq (&lt;- JR.getStatic "GD1BuiltIn0GDNodes" "instance") (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "GD1BuiltIn0GDNodes" "instance" (&lt;- JR.new "GD1BuiltIn0GDNodes" #[])
        pure ()
    return (&lt;- JR.getStatic "GD1BuiltIn0GDNodes" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "Object" this #[]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD1BuiltIn0GDNodes",
    javaName := "org.allbinary.game.canvas.node.builtin.GD1BuiltIn0GDNodes",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("nullUtil", JV.null), ("arrayUtil", JV.null), ("smallIntegerSingletonFactory", JV.null), ("gameTickDisplayInfoSingleton", JV.null), ("gameGlobalsFactory", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("gdObjectsFactory", JV.null), ("globals", JV.null), ("imageResources", JV.null), ("NODE_22250", JV.null), ("NODE_22424", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD1BuiltIn0GDNodes


namespace jclass_GD1BuiltIn0GDNodes_GD22250GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD1SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_22250" (JV.str "Event - nodeId=N87786 - 22250 position=1 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22255")) "process_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22266")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22284")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22302")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22320")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22338")) "process_0" #[])
        pure ()
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22255")) "processIndex_1" #[l_index3]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22266")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22284")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22302")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22320")) "processIndex_1" #[l_index3])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22338")) "processIndex_1" #[l_index3])
        pure ()
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22255")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22266")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22284")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22302")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22320")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22338")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        pure ()
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22255")) "processGD_1" #[l_gameLayerArray]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22266")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22284")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22302")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22320")) "processGD_1" #[l_gameLayerArray])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22338")) "processGD_1" #[l_gameLayerArray])
        pure ()
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22255")) "processReleased_0" #[]) then
</xsl:text>
</xsl:template>

<xsl:template name="fragment46">
<xsl:text>        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22266")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22284")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22302")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22320")) "processReleased_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22338")) "processReleased_0" #[])
        return (JV.bool true)
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 22250)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD1BuiltIn0GDNodes_GD22250GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD1BuiltIn0GDNodes$GD22250GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_22250", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD1BuiltIn0GDNodes_GD22250GDNode


namespace jclass_GD1BuiltIn0GDNodes_GD22424GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD1SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_22424" (JV.str "Event - nodeId=N87960 - 22424 position=4 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22429")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22440")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        pure ()
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22429")) "processGD_1" #[l_gameLayerArray]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22440")) "processGD_1" #[l_gameLayerArray])
        pure ()
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22429")) "processReleased_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22440")) "processReleased_0" #[])
        return (JV.bool true)
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 22424)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD1BuiltIn0GDNodes_GD22424GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD1BuiltIn0GDNodes$GD22424GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_22424", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD1BuiltIn0GDNodes_GD22424GDNode


</xsl:text>
</xsl:template>

<xsl:template name="fragment47">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas.node.builtin
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD1BuiltIn1GDNodes

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (&lt;- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (&lt;- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "arrayUtil" (&lt;- JR.callStatic "ArrayUtil" "getInstance_0" #[])
    JR.setField this "smallIntegerSingletonFactory" (&lt;- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[])
    JR.setField this "gameTickDisplayInfoSingleton" (&lt;- JR.callStatic "GameTickDisplayInfoSingleton" "getInstance_0" #[])
    JR.setField this "gameGlobalsFactory" (&lt;- JR.callStatic "GameGlobalsFactory" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "gdObjectsFactory" (&lt;- JR.callStatic "GD1GDObjectsFactory" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD1SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "imageResources" (&lt;- JR.callStatic "GD1SpecialAnimationImageResources" "getInstance_0" #[])
    JR.setField this "NODE_22357" (&lt;- JR.newWith "GD1BuiltIn1GDNodes_GD22357GDNode" this #[] #[])
    JR.setField this "NODE_22387" (&lt;- JR.newWith "GD1BuiltIn1GDNodes_GD22387GDNode" this #[] #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GD1BuiltIn1GDNodes" "instance" (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (&lt;- JR.eq (&lt;- JR.getStatic "GD1BuiltIn1GDNodes" "instance") (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "GD1BuiltIn1GDNodes" "instance" (&lt;- JR.new "GD1BuiltIn1GDNodes" #[])
        pure ()
    return (&lt;- JR.getStatic "GD1BuiltIn1GDNodes" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "Object" this #[]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD1BuiltIn1GDNodes",
    javaName := "org.allbinary.game.canvas.node.builtin.GD1BuiltIn1GDNodes",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("nullUtil", JV.null), ("arrayUtil", JV.null), ("smallIntegerSingletonFactory", JV.null), ("gameTickDisplayInfoSingleton", JV.null), ("gameGlobalsFactory", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("gdObjectsFactory", JV.null), ("globals", JV.null), ("imageResources", JV.null), ("NODE_22357", JV.null), ("NODE_22387", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD1BuiltIn1GDNodes


namespace jclass_GD1BuiltIn1GDNodes_GD22357GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD1SpecialAnimationGlobals" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 22357)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD1BuiltIn1GDNodes_GD22357GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD1BuiltIn1GDNodes$GD22357GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD1BuiltIn1GDNodes_GD22357GDNode


namespace jclass_GD1BuiltIn1GDNodes_GD22387GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD1SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_22387" (JV.str "Event - nodeId=N87923 - 22387 position=3 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    return (JV.bool true)


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22392")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22406")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        pure ()
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22392")) "processGD_1" #[l_gameLayerArray]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22406")) "processGD_1" #[l_gameLayerArray])
        pure ()
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22392")) "processReleased_0" #[]) then
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22406")) "processReleased_0" #[])
        return (JV.bool true)
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this #[(JV.int 22387)]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD1BuiltIn1GDNodes_GD22387GDNode",
    javaName := "org.allbinary.game.canvas.node.builtin.GD1BuiltIn1GDNodes$GD22387GDNode",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("nullUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("EVENT_AS_STRING_22387", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD1BuiltIn1GDNodes_GD22387GDNode


</xsl:text>
</xsl:template>
</xsl:stylesheet>
