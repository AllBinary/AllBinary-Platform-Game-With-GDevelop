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
<xsl:when test="$index=0 and $partition=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=0 and $partition=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:when test="$index=1 and $partition=0"><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$index=1 and $partition=1"><xsl:call-template name="fragment3"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutNExternalActionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas.node.action
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD0ExternalAction0GDNodes

def jfields (this : JV) : JM JV := do
    JR.setField this "stringUtil" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "EMPTY_STRING" (&lt;- JR.getField (&lt;- JR.getField this "stringUtil") "EMPTY_STRING")
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "arrayUtil" (&lt;- JR.callStatic "ArrayUtil" "getInstance_0" #[])
    JR.setField this "basicColorUtil" (&lt;- JR.callStatic "BasicColorUtil" "getInstance_0" #[])
    JR.setField this "smallBasicColorCacheFactory" (&lt;- JR.callStatic "SmallBasicColorCacheFactory" "getInstance_0" #[])
    JR.setField this "pointFactory" (&lt;- JR.callStatic "PointFactory" "getInstance_0" #[])
    JR.setField this "gameTickTimeDelayHelper" (&lt;- JR.callStatic "GameTickTimeDelayHelperFactory" "getInstance_0" #[])
    JR.setField this "gameTickDisplayInfoSingleton" (&lt;- JR.callStatic "GameTickDisplayInfoSingleton" "getInstance_0" #[])
    JR.setField this "smallIntegerSingletonFactory" (&lt;- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[])
    JR.setField this "gameGlobalsFactory" (&lt;- JR.callStatic "GameGlobalsFactory" "getInstance_0" #[])
    JR.setField this "gdBehaviorUtil" (&lt;- JR.callStatic "GDBehaviorUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "gdObjectsFactory" (&lt;- JR.callStatic "GD0GDObjectsFactory" "getInstance_0" #[])
    JR.setField this "imageResources" (&lt;- JR.callStatic "GD0SpecialAnimationImageResources" "getInstance_0" #[])
    JR.setField this "resources" (&lt;- JR.callStatic "GD0SpecialAnimationGDResources" "getInstance_0" #[])
    JR.setField this "abeClientInformation" (&lt;- JR.getStatic "GDGameSoftwareInfo" "TEMP_HACK_CLIENT_INFORMATION")
    JR.setField this "scale" (JR.asF (&lt;- JR.getField (&lt;- JR.callStatic "GD0LayoutUtil" "getInstance_0" #[]) "scale"))
    JR.setField this "halfScale" (JR.asF (&lt;- JR.div ((&lt;- JR.getField this "scale")) (JV.float 2.0)))
    JR.setField this "scaleTouchButtons" (JR.asF (JV.float 1.0))
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GD0ExternalAction0GDNodes" "instance" (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (&lt;- JR.eq (&lt;- JR.getStatic "GD0ExternalAction0GDNodes" "instance") (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "GD0ExternalAction0GDNodes" "instance" (&lt;- JR.new "GD0ExternalAction0GDNodes" #[])
        pure ()
    return (&lt;- JR.getStatic "GD0ExternalAction0GDNodes" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "Object" this #[]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0ExternalAction0GDNodes",
    javaName := "org.allbinary.game.canvas.node.action.GD0ExternalAction0GDNodes",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("stringUtil", JV.null), ("EMPTY_STRING", JV.null), ("nullUtil", JV.null), ("arrayUtil", JV.null), ("basicColorUtil", JV.null), ("smallBasicColorCacheFactory", JV.null), ("pointFactory", JV.null), ("gameTickTimeDelayHelper", JV.null), ("gameTickDisplayInfoSingleton", JV.null), ("smallIntegerSingletonFactory", JV.null), ("gameGlobalsFactory", JV.null), ("gdBehaviorUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("gdObjectsFactory", JV.null), ("imageResources", JV.null), ("resources", JV.null), ("abeClientInformation", JV.null), ("scale", (JV.float 0.0)), ("halfScale", (JV.float 0.0)), ("scaleTouchButtons", (JV.float 0.0))],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0ExternalAction0GDNodes


</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas.node.action
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD0ExternalAction1GDNodes

def jfields (this : JV) : JM JV := do
    JR.setField this "stringUtil" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "EMPTY_STRING" (&lt;- JR.getField (&lt;- JR.getField this "stringUtil") "EMPTY_STRING")
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "arrayUtil" (&lt;- JR.callStatic "ArrayUtil" "getInstance_0" #[])
    JR.setField this "basicColorUtil" (&lt;- JR.callStatic "BasicColorUtil" "getInstance_0" #[])
    JR.setField this "smallBasicColorCacheFactory" (&lt;- JR.callStatic "SmallBasicColorCacheFactory" "getInstance_0" #[])
    JR.setField this "pointFactory" (&lt;- JR.callStatic "PointFactory" "getInstance_0" #[])
    JR.setField this "gameTickTimeDelayHelper" (&lt;- JR.callStatic "GameTickTimeDelayHelperFactory" "getInstance_0" #[])
    JR.setField this "gameTickDisplayInfoSingleton" (&lt;- JR.callStatic "GameTickDisplayInfoSingleton" "getInstance_0" #[])
    JR.setField this "smallIntegerSingletonFactory" (&lt;- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[])
    JR.setField this "gameGlobalsFactory" (&lt;- JR.callStatic "GameGlobalsFactory" "getInstance_0" #[])
    JR.setField this "gdBehaviorUtil" (&lt;- JR.callStatic "GDBehaviorUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "gdObjectsFactory" (&lt;- JR.callStatic "GD0GDObjectsFactory" "getInstance_0" #[])
    JR.setField this "imageResources" (&lt;- JR.callStatic "GD0SpecialAnimationImageResources" "getInstance_0" #[])
    JR.setField this "resources" (&lt;- JR.callStatic "GD0SpecialAnimationGDResources" "getInstance_0" #[])
    JR.setField this "abeClientInformation" (&lt;- JR.getStatic "GDGameSoftwareInfo" "TEMP_HACK_CLIENT_INFORMATION")
    JR.setField this "scale" (JR.asF (&lt;- JR.getField (&lt;- JR.callStatic "GD0LayoutUtil" "getInstance_0" #[]) "scale"))
    JR.setField this "halfScale" (JR.asF (&lt;- JR.div ((&lt;- JR.getField this "scale")) (JV.float 2.0)))
    JR.setField this "scaleTouchButtons" (JR.asF (JV.float 1.0))
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GD0ExternalAction1GDNodes" "instance" (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (&lt;- JR.eq (&lt;- JR.getStatic "GD0ExternalAction1GDNodes" "instance") (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "GD0ExternalAction1GDNodes" "instance" (&lt;- JR.new "GD0ExternalAction1GDNodes" #[])
        pure ()
    return (&lt;- JR.getStatic "GD0ExternalAction1GDNodes" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "Object" this #[]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0ExternalAction1GDNodes",
    javaName := "org.allbinary.game.canvas.node.action.GD0ExternalAction1GDNodes",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("stringUtil", JV.null), ("EMPTY_STRING", JV.null), ("nullUtil", JV.null), ("arrayUtil", JV.null), ("basicColorUtil", JV.null), ("smallBasicColorCacheFactory", JV.null), ("pointFactory", JV.null), ("gameTickTimeDelayHelper", JV.null), ("gameTickDisplayInfoSingleton", JV.null), ("smallIntegerSingletonFactory", JV.null), ("gameGlobalsFactory", JV.null), ("gdBehaviorUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("gdObjectsFactory", JV.null), ("imageResources", JV.null), ("resources", JV.null), ("abeClientInformation", JV.null), ("scale", (JV.float 0.0)), ("halfScale", (JV.float 0.0)), ("scaleTouchButtons", (JV.float 0.0))],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0ExternalAction1GDNodes


</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas.node.action
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD1ExternalAction0GDNodes

def jfields (this : JV) : JM JV := do
    JR.setField this "stringUtil" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "EMPTY_STRING" (&lt;- JR.getField (&lt;- JR.getField this "stringUtil") "EMPTY_STRING")
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "arrayUtil" (&lt;- JR.callStatic "ArrayUtil" "getInstance_0" #[])
    JR.setField this "basicColorUtil" (&lt;- JR.callStatic "BasicColorUtil" "getInstance_0" #[])
    JR.setField this "smallBasicColorCacheFactory" (&lt;- JR.callStatic "SmallBasicColorCacheFactory" "getInstance_0" #[])
    JR.setField this "pointFactory" (&lt;- JR.callStatic "PointFactory" "getInstance_0" #[])
    JR.setField this "gameTickTimeDelayHelper" (&lt;- JR.callStatic "GameTickTimeDelayHelperFactory" "getInstance_0" #[])
    JR.setField this "gameTickDisplayInfoSingleton" (&lt;- JR.callStatic "GameTickDisplayInfoSingleton" "getInstance_0" #[])
    JR.setField this "smallIntegerSingletonFactory" (&lt;- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[])
    JR.setField this "gameGlobalsFactory" (&lt;- JR.callStatic "GameGlobalsFactory" "getInstance_0" #[])
    JR.setField this "gdBehaviorUtil" (&lt;- JR.callStatic "GDBehaviorUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD1SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "gdObjectsFactory" (&lt;- JR.callStatic "GD1GDObjectsFactory" "getInstance_0" #[])
    JR.setField this "imageResources" (&lt;- JR.callStatic "GD1SpecialAnimationImageResources" "getInstance_0" #[])
    JR.setField this "resources" (&lt;- JR.callStatic "GD1SpecialAnimationGDResources" "getInstance_0" #[])
    JR.setField this "abeClientInformation" (&lt;- JR.getStatic "GDGameSoftwareInfo" "TEMP_HACK_CLIENT_INFORMATION")
    JR.setField this "scale" (JR.asF (&lt;- JR.getField (&lt;- JR.callStatic "GD1LayoutUtil" "getInstance_0" #[]) "scale"))
    JR.setField this "halfScale" (JR.asF (&lt;- JR.div ((&lt;- JR.getField this "scale")) (JV.float 2.0)))
    JR.setField this "scaleTouchButtons" (JR.asF (&lt;- JR.call (&lt;- JR.callStatic "GDConfig" "getInstance_0" #[]) "getGameScale_3" #[(JV.float 1.0), (JV.float 1.0), (JV.float 1.0)]))
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GD1ExternalAction0GDNodes" "instance" (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (&lt;- JR.eq (&lt;- JR.getStatic "GD1ExternalAction0GDNodes" "instance") (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "GD1ExternalAction0GDNodes" "instance" (&lt;- JR.new "GD1ExternalAction0GDNodes" #[])
        pure ()
    return (&lt;- JR.getStatic "GD1ExternalAction0GDNodes" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "Object" this #[]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD1ExternalAction0GDNodes",
    javaName := "org.allbinary.game.canvas.node.action.GD1ExternalAction0GDNodes",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("stringUtil", JV.null), ("EMPTY_STRING", JV.null), ("nullUtil", JV.null), ("arrayUtil", JV.null), ("basicColorUtil", JV.null), ("smallBasicColorCacheFactory", JV.null), ("pointFactory", JV.null), ("gameTickTimeDelayHelper", JV.null), ("gameTickDisplayInfoSingleton", JV.null), ("smallIntegerSingletonFactory", JV.null), ("gameGlobalsFactory", JV.null), ("gdBehaviorUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("gdObjectsFactory", JV.null), ("imageResources", JV.null), ("resources", JV.null), ("abeClientInformation", JV.null), ("scale", (JV.float 0.0)), ("halfScale", (JV.float 0.0)), ("scaleTouchButtons", (JV.float 0.0))],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD1ExternalAction0GDNodes


</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas.node.action
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD1ExternalAction1GDNodes

def jfields (this : JV) : JM JV := do
    JR.setField this "stringUtil" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "EMPTY_STRING" (&lt;- JR.getField (&lt;- JR.getField this "stringUtil") "EMPTY_STRING")
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "arrayUtil" (&lt;- JR.callStatic "ArrayUtil" "getInstance_0" #[])
    JR.setField this "basicColorUtil" (&lt;- JR.callStatic "BasicColorUtil" "getInstance_0" #[])
    JR.setField this "smallBasicColorCacheFactory" (&lt;- JR.callStatic "SmallBasicColorCacheFactory" "getInstance_0" #[])
    JR.setField this "pointFactory" (&lt;- JR.callStatic "PointFactory" "getInstance_0" #[])
    JR.setField this "gameTickTimeDelayHelper" (&lt;- JR.callStatic "GameTickTimeDelayHelperFactory" "getInstance_0" #[])
    JR.setField this "gameTickDisplayInfoSingleton" (&lt;- JR.callStatic "GameTickDisplayInfoSingleton" "getInstance_0" #[])
    JR.setField this "smallIntegerSingletonFactory" (&lt;- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[])
    JR.setField this "gameGlobalsFactory" (&lt;- JR.callStatic "GameGlobalsFactory" "getInstance_0" #[])
    JR.setField this "gdBehaviorUtil" (&lt;- JR.callStatic "GDBehaviorUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD1SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "gdObjectsFactory" (&lt;- JR.callStatic "GD1GDObjectsFactory" "getInstance_0" #[])
    JR.setField this "imageResources" (&lt;- JR.callStatic "GD1SpecialAnimationImageResources" "getInstance_0" #[])
    JR.setField this "resources" (&lt;- JR.callStatic "GD1SpecialAnimationGDResources" "getInstance_0" #[])
    JR.setField this "abeClientInformation" (&lt;- JR.getStatic "GDGameSoftwareInfo" "TEMP_HACK_CLIENT_INFORMATION")
    JR.setField this "scale" (JR.asF (&lt;- JR.getField (&lt;- JR.callStatic "GD1LayoutUtil" "getInstance_0" #[]) "scale"))
    JR.setField this "halfScale" (JR.asF (&lt;- JR.div ((&lt;- JR.getField this "scale")) (JV.float 2.0)))
    JR.setField this "scaleTouchButtons" (JR.asF (&lt;- JR.call (&lt;- JR.callStatic "GDConfig" "getInstance_0" #[]) "getGameScale_3" #[(JV.float 1.0), (JV.float 1.0), (JV.float 1.0)]))
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GD1ExternalAction1GDNodes" "instance" (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (&lt;- JR.eq (&lt;- JR.getStatic "GD1ExternalAction1GDNodes" "instance") (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "GD1ExternalAction1GDNodes" "instance" (&lt;- JR.new "GD1ExternalAction1GDNodes" #[])
        pure ()
    return (&lt;- JR.getStatic "GD1ExternalAction1GDNodes" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "Object" this #[]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD1ExternalAction1GDNodes",
    javaName := "org.allbinary.game.canvas.node.action.GD1ExternalAction1GDNodes",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("stringUtil", JV.null), ("EMPTY_STRING", JV.null), ("nullUtil", JV.null), ("arrayUtil", JV.null), ("basicColorUtil", JV.null), ("smallBasicColorCacheFactory", JV.null), ("pointFactory", JV.null), ("gameTickTimeDelayHelper", JV.null), ("gameTickDisplayInfoSingleton", JV.null), ("smallIntegerSingletonFactory", JV.null), ("gameGlobalsFactory", JV.null), ("gdBehaviorUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("gdObjectsFactory", JV.null), ("imageResources", JV.null), ("resources", JV.null), ("abeClientInformation", JV.null), ("scale", (JV.float 0.0)), ("halfScale", (JV.float 0.0)), ("scaleTouchButtons", (JV.float 0.0))],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD1ExternalAction1GDNodes


</xsl:text>
</xsl:template>
</xsl:stylesheet>
