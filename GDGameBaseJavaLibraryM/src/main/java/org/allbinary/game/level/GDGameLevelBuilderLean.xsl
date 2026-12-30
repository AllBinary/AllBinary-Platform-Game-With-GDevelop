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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameLevelBuilder</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.level
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDGamePhase1LevelBuilder

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (&lt;- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (&lt;- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "commonSeps" (&lt;- JR.callStatic "CommonSeps" "getInstance_0" #[])
    JR.setField this "COLORS" (&lt;- JR.arrayOf "L" #[(&lt;- JR.getField (&lt;- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "RED"), (&lt;- JR.getField (&lt;- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "GREEN")])
    JR.setField this "gdResources" (&lt;- JR.callStatic "GDResources" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_scale : JV := (JR.asF (&lt;- JR.getField (&lt;- JR.callStatic "GD0LayoutUtil" "getInstance_0" #[]) "scale"))
    let mut l_scaleLayout : JV := (JR.asI (JV.int 1))
    let mut l_scaleTouchButtons : JV := (JR.asF (JV.float 1.0))
    let mut l_layerInterfaceFactory : JV := (&lt;- JR.callStatic "LayerInterfaceFactory" "getInstance_0" #[])
    let _ := (&lt;- JR.call l_layerInterfaceFactory "init_0" #[])
    JR.setField (&lt;- JR.callStatic "TempMovementBehaviorFactory" "getInstance_0" #[]) "movementBehavior" (&lt;- JR.callStatic "TempNoMapMovementBehavior" "getInstance_0" #[])
    let mut l_artificialIntelligenceInterfaceFactoryInterfaceFactory : JV := (&lt;- JR.callStatic "ArtificialIntelligenceInterfaceFactoryInterfaceFactory" "getInstance_0" #[])
    let _ := (&lt;- JR.call l_artificialIntelligenceInterfaceFactoryInterfaceFactory "clear_0" #[])
    pure JV.null


def m_build_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.call this "init_0" #[])
    pure JV.null


def m_visit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layerInterface : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.call l_layerInterface "setVisible_1" #[(JV.bool true)])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "layerManager") "append_1" #[l_layerInterface])
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layerManager : JV := (JR.arg jargs 0)
    let _ &lt;- JR.superInit "Object" this #[]
    let _ &lt;- jfields this
    JR.setField this "layerManager" l_layerManager
    pure this

initialize JR.registerClass {
    name := "GDGamePhase1LevelBuilder",
    javaName := "org.allbinary.game.level.GDGamePhase1LevelBuilder",
    super := "Object",
    interfaces := #["LayerInterfaceVisitor"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("commonSeps", JV.null), ("COLORS", JV.null), ("gdResources", JV.null), ("layerManager", JV.null), ("generatedWidth", (JV.int 0)), ("generatedHeight", (JV.int 0))],
    statics := #[],
    methods := #[
        ("init_0", #[], false, m_init_0), 
        ("build_0", #[], false, m_build_0), 
        ("visit_1", #["AllBinaryLayer"], false, m_visit_1), 
        ("jinit_1", #["AllBinaryGameLayerManager"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDGamePhase1LevelBuilder


</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.level
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDGameTitleLevelBuilder

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (&lt;- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (&lt;- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "commonSeps" (&lt;- JR.callStatic "CommonSeps" "getInstance_0" #[])
    JR.setField this "COLORS" (&lt;- JR.arrayOf "L" #[(&lt;- JR.getField (&lt;- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "RED"), (&lt;- JR.getField (&lt;- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "GREEN")])
    JR.setField this "gdResources" (&lt;- JR.callStatic "GDResources" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_scale : JV := (JR.asF (&lt;- JR.getField (&lt;- JR.callStatic "GD1LayoutUtil" "getInstance_0" #[]) "scale"))
    let mut l_scaleLayout : JV := (JR.asI (JV.int 1))
    let mut l_scaleTouchButtons : JV := (JR.asF (&lt;- JR.call (&lt;- JR.callStatic "GDConfig" "getInstance_0" #[]) "getGameScale_3" #[(JV.float 1.0), (JV.float 1.0), (JV.float 1.0)]))
    let mut l_layerInterfaceFactory : JV := (&lt;- JR.callStatic "LayerInterfaceFactory" "getInstance_0" #[])
    let _ := (&lt;- JR.call l_layerInterfaceFactory "init_0" #[])
    JR.setField (&lt;- JR.callStatic "TempMovementBehaviorFactory" "getInstance_0" #[]) "movementBehavior" (&lt;- JR.callStatic "TempNoMapMovementBehavior" "getInstance_0" #[])
    let mut l_artificialIntelligenceInterfaceFactoryInterfaceFactory : JV := (&lt;- JR.callStatic "ArtificialIntelligenceInterfaceFactoryInterfaceFactory" "getInstance_0" #[])
    let _ := (&lt;- JR.call l_artificialIntelligenceInterfaceFactoryInterfaceFactory "clear_0" #[])
    pure JV.null


def m_build_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.call this "init_0" #[])
    pure JV.null


def m_visit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layerInterface : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.call l_layerInterface "setVisible_1" #[(JV.bool true)])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "layerManager") "append_1" #[l_layerInterface])
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layerManager : JV := (JR.arg jargs 0)
    let _ &lt;- JR.superInit "Object" this #[]
    let _ &lt;- jfields this
    JR.setField this "layerManager" l_layerManager
    pure this

initialize JR.registerClass {
    name := "GDGameTitleLevelBuilder",
    javaName := "org.allbinary.game.level.GDGameTitleLevelBuilder",
    super := "Object",
    interfaces := #["LayerInterfaceVisitor"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("commonSeps", JV.null), ("COLORS", JV.null), ("gdResources", JV.null), ("layerManager", JV.null), ("generatedWidth", (JV.int 0)), ("generatedHeight", (JV.int 0))],
    statics := #[],
    methods := #[
        ("init_0", #[], false, m_init_0), 
        ("build_0", #[], false, m_build_0), 
        ("visit_1", #["AllBinaryLayer"], false, m_visit_1), 
        ("jinit_1", #["AllBinaryGameLayerManager"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDGameTitleLevelBuilder


</xsl:text>
</xsl:template>
</xsl:stylesheet>
