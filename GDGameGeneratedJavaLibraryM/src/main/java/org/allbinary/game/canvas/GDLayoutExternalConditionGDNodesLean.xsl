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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutExternalConditionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD0SpecialAnimationExternalConditionGDNodes

def jfields (this : JV) : JM JV := do
    JR.setField this "stringUtil" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "arrayUtil" (&lt;- JR.callStatic "ArrayUtil" "getInstance_0" #[])
    JR.setField this "rectangleCollisionUtil" (&lt;- JR.callStatic "RectangleCollisionUtil" "getInstance_0" #[])
    JR.setField this "basicColorUtil" (&lt;- JR.callStatic "BasicColorUtil" "getInstance_0" #[])
    JR.setField this "smallBasicColorCacheFactory" (&lt;- JR.callStatic "SmallBasicColorCacheFactory" "getInstance_0" #[])
    JR.setField this "touchScreenFactory" (&lt;- JR.callStatic "TouchScreenFactory" "getInstance_0" #[])
    JR.setField this "touchMotionGestureFactory" (&lt;- JR.callStatic "TouchMotionGestureFactory" "getInstance_0" #[])
    JR.setField this "gameTickDisplayInfoSingleton" (&lt;- JR.callStatic "GameTickDisplayInfoSingleton" "getInstance_0" #[])
    JR.setField this "gameTickTimeDelayHelper" (&lt;- JR.callStatic "GameTickTimeDelayHelperFactory" "getInstance_0" #[])
    JR.setField this "smallIntegerSingletonFactory" (&lt;- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[])
    JR.setField this "groupLayerManagerListener" (&lt;- JR.callStatic "GroupLayerManagerListener" "getInstance_0" #[])
    JR.setField this "gameGlobalsFactory" (&lt;- JR.callStatic "GameGlobalsFactory" "getInstance_0" #[])
    JR.setField this "gdNodes" (&lt;- JR.call (&lt;- JR.callStatic "GDNodeUtil" "getInstance_0" #[]) "getOrCreateInstance_1" #[(JV.int 0)])
    JR.setField this "gdNodeStatsFactory" (&lt;- JR.callStatic "GDNodeStatsFactory" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "gdObjectsFactory" (&lt;- JR.callStatic "GD0GDObjectsFactory" "getInstance_0" #[])
    JR.setField this "imageResources" (&lt;- JR.callStatic "GD0SpecialAnimationImageResources" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GD0SpecialAnimationExternalConditionGDNodes" "instance" (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (&lt;- JR.eq (&lt;- JR.getStatic "GD0SpecialAnimationExternalConditionGDNodes" "instance") (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "GD0SpecialAnimationExternalConditionGDNodes" "instance" (&lt;- JR.new "GD0SpecialAnimationExternalConditionGDNodes" #[])
        pure ()
    return (&lt;- JR.getStatic "GD0SpecialAnimationExternalConditionGDNodes" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "SpecialAnimation" this #[(&lt;- JR.callStatic "AnimationBehavior" "getInstance_0" #[])]
    let _ &lt;- jfields this
    try
        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationExternalConditionGDNodes" "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationExternalConditionGDNodes" "commonStrings") "START"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationExternalConditionGDNodes" "commonStrings") "CONSTRUCTOR")])
        let mut l_scale : JV := (JR.asF (&lt;- JR.getField (&lt;- JR.callStatic "GD0LayoutUtil" "getInstance_0" #[]) "scale"))
        let mut l_scaleLayout : JV := (JR.asI (JV.int 1))
        let mut l_scaleTouchButtons : JV := (JR.asF (JV.float 1.0))
        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationExternalConditionGDNodes" "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationExternalConditionGDNodes" "commonStrings") "END"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationExternalConditionGDNodes" "commonStrings") "CONSTRUCTOR")])
        pure ()
    catch jex0 =&gt;
        if (&lt;- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationExternalConditionGDNodes" "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationExternalConditionGDNodes" "commonStrings") "EXCEPTION"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationExternalConditionGDNodes" "commonStrings") "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex0
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationExternalConditionGDNodes",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationExternalConditionGDNodes",
    super := "SpecialAnimation",
    interfaces := #[],
    isInterface := false,
    fields := #[("stringUtil", JV.null), ("nullUtil", JV.null), ("arrayUtil", JV.null), ("rectangleCollisionUtil", JV.null), ("basicColorUtil", JV.null), ("smallBasicColorCacheFactory", JV.null), ("touchScreenFactory", JV.null), ("touchMotionGestureFactory", JV.null), ("gameTickDisplayInfoSingleton", JV.null), ("gameTickTimeDelayHelper", JV.null), ("smallIntegerSingletonFactory", JV.null), ("groupLayerManagerListener", JV.null), ("gameGlobalsFactory", JV.null), ("gdNodes", JV.null), ("gdNodeStatsFactory", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("gdObjectsFactory", JV.null), ("imageResources", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationExternalConditionGDNodes


</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD1SpecialAnimationExternalConditionGDNodes

def jfields (this : JV) : JM JV := do
    JR.setField this "stringUtil" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "arrayUtil" (&lt;- JR.callStatic "ArrayUtil" "getInstance_0" #[])
    JR.setField this "rectangleCollisionUtil" (&lt;- JR.callStatic "RectangleCollisionUtil" "getInstance_0" #[])
    JR.setField this "basicColorUtil" (&lt;- JR.callStatic "BasicColorUtil" "getInstance_0" #[])
    JR.setField this "smallBasicColorCacheFactory" (&lt;- JR.callStatic "SmallBasicColorCacheFactory" "getInstance_0" #[])
    JR.setField this "touchScreenFactory" (&lt;- JR.callStatic "TouchScreenFactory" "getInstance_0" #[])
    JR.setField this "touchMotionGestureFactory" (&lt;- JR.callStatic "TouchMotionGestureFactory" "getInstance_0" #[])
    JR.setField this "gameTickDisplayInfoSingleton" (&lt;- JR.callStatic "GameTickDisplayInfoSingleton" "getInstance_0" #[])
    JR.setField this "gameTickTimeDelayHelper" (&lt;- JR.callStatic "GameTickTimeDelayHelperFactory" "getInstance_0" #[])
    JR.setField this "smallIntegerSingletonFactory" (&lt;- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[])
    JR.setField this "groupLayerManagerListener" (&lt;- JR.callStatic "GroupLayerManagerListener" "getInstance_0" #[])
    JR.setField this "gameGlobalsFactory" (&lt;- JR.callStatic "GameGlobalsFactory" "getInstance_0" #[])
    JR.setField this "gdNodes" (&lt;- JR.call (&lt;- JR.callStatic "GDNodeUtil" "getInstance_0" #[]) "getOrCreateInstance_1" #[(JV.int 1)])
    JR.setField this "gdNodeStatsFactory" (&lt;- JR.callStatic "GDNodeStatsFactory" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD1SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "gdObjectsFactory" (&lt;- JR.callStatic "GD1GDObjectsFactory" "getInstance_0" #[])
    JR.setField this "imageResources" (&lt;- JR.callStatic "GD1SpecialAnimationImageResources" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GD1SpecialAnimationExternalConditionGDNodes" "instance" (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (&lt;- JR.eq (&lt;- JR.getStatic "GD1SpecialAnimationExternalConditionGDNodes" "instance") (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "GD1SpecialAnimationExternalConditionGDNodes" "instance" (&lt;- JR.new "GD1SpecialAnimationExternalConditionGDNodes" #[])
        pure ()
    return (&lt;- JR.getStatic "GD1SpecialAnimationExternalConditionGDNodes" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "SpecialAnimation" this #[(&lt;- JR.callStatic "AnimationBehavior" "getInstance_0" #[])]
    let _ &lt;- jfields this
    try
        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimationExternalConditionGDNodes" "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationExternalConditionGDNodes" "commonStrings") "START"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationExternalConditionGDNodes" "commonStrings") "CONSTRUCTOR")])
        let mut l_scale : JV := (JR.asF (&lt;- JR.getField (&lt;- JR.callStatic "GD1LayoutUtil" "getInstance_0" #[]) "scale"))
        let mut l_scaleLayout : JV := (JR.asI (JV.int 1))
        let mut l_scaleTouchButtons : JV := (JR.asF (&lt;- JR.call (&lt;- JR.callStatic "GDConfig" "getInstance_0" #[]) "getGameScale_3" #[(JV.float 1.0), (JV.float 1.0), (JV.float 1.0)]))
        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimationExternalConditionGDNodes" "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationExternalConditionGDNodes" "commonStrings") "END"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationExternalConditionGDNodes" "commonStrings") "CONSTRUCTOR")])
        pure ()
    catch jex0 =&gt;
        if (&lt;- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimationExternalConditionGDNodes" "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationExternalConditionGDNodes" "commonStrings") "EXCEPTION"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationExternalConditionGDNodes" "commonStrings") "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex0
    pure this

initialize JR.registerClass {
    name := "GD1SpecialAnimationExternalConditionGDNodes",
    javaName := "org.allbinary.game.canvas.GD1SpecialAnimationExternalConditionGDNodes",
    super := "SpecialAnimation",
    interfaces := #[],
    isInterface := false,
    fields := #[("stringUtil", JV.null), ("nullUtil", JV.null), ("arrayUtil", JV.null), ("rectangleCollisionUtil", JV.null), ("basicColorUtil", JV.null), ("smallBasicColorCacheFactory", JV.null), ("touchScreenFactory", JV.null), ("touchMotionGestureFactory", JV.null), ("gameTickDisplayInfoSingleton", JV.null), ("gameTickTimeDelayHelper", JV.null), ("smallIntegerSingletonFactory", JV.null), ("groupLayerManagerListener", JV.null), ("gameGlobalsFactory", JV.null), ("gdNodes", JV.null), ("gdNodeStatsFactory", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("gdObjectsFactory", JV.null), ("imageResources", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD1SpecialAnimationExternalConditionGDNodes


</xsl:text>
</xsl:template>
</xsl:stylesheet>
