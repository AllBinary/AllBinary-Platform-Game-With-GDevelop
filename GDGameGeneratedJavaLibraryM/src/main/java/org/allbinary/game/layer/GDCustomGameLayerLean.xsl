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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCustomGameLayer</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDCustomGameLayer

def jfields (this : JV) : JM JV := do
    JR.setField this "basicGeographicMapUtil" (&lt;- JR.callStatic "BasicGeographicMapUtil" "getInstance_0" #[])
    JR.setField this "gdBehaviorUtil" (&lt;- JR.callStatic "GDBehaviorUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "groupCommonFactory" (&lt;- JR.callStatic "GroupCommonFactory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_onMeasure_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_textInterface : JV := ((&lt;- JR.aget (&lt;- JR.getInherited this "GDCustomGameLayer" "initIndexedAnimationInterfaceArrayP") (JV.int 0)))
    JR.setField (&lt;- JR.getInherited this "GDCustomGameLayer" "gdObject") "width" (JR.toI ((&lt;- JR.div (JR.toF (&lt;- JR.call l_textInterface "getWidth_0" #[])) (&lt;- JR.getField this "scale"))))
    JR.setField (&lt;- JR.getInherited this "GDCustomGameLayer" "gdObject") "height" (&lt;- JR.call l_textInterface "getFontHeight_0" #[])
    let _ := (&lt;- JR.callInherited this "GDCustomGameLayer" "setWidth_1" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GDCustomGameLayer" "gdObject") "width")])
    let _ := (&lt;- JR.callInherited this "GDCustomGameLayer" "setHeight_1" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GDCustomGameLayer" "gdObject") "height")])
    pure JV.null


def m_upp_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_leftp_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_rightp_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_terrainMove_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterfaceArray : JV := (JR.arg jargs 0)
    let mut l_geographicMapCellTypeArray : JV := (JR.arg jargs 1)
    let mut l_dx : JV := (JR.asI (JR.arg jargs 2))
    let mut l_dy : JV := (JR.asI (JR.arg jargs 3))
    pure JV.null


def m_terrainEvent_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_dx : JV := (JR.asI (JR.arg jargs 0))
    let mut l_dy : JV := (JR.asI (JR.arg jargs 1))
    let mut l_geographicMapInterfaceArray : JV := (JR.arg jargs 2)
    let mut l_geographicMapCellTypeArray : JV := (JR.arg jargs 3)
    let mut l_geographicMapCellPosition : JV := (JR.arg jargs 4)
    pure JV.null


def m_setValue_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.call ((&lt;- JR.call (&lt;- JR.callInherited this "GDCustomGameLayer" "getDimensionalBehavior_0" #[]) "getAnimationBehavior_0" #[])) "setValue_1" #[l_value])
    pure JV.null


def m_Value_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (&lt;- JR.call ((&lt;- JR.call (&lt;- JR.callInherited this "GDCustomGameLayer" "getDimensionalBehavior_0" #[]) "getAnimationBehavior_0" #[])) "Value_0" #[]))


def m_handleLayout0_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_handleLayout1_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def jinit_15 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layoutIndex : JV := (JR.asI (JR.arg jargs 0))
    let mut l_primitiveDrawing : JV := (JR.arg jargs 1)
    let mut l_gameLayerList : JV := (JR.arg jargs 2)
    let mut l_gameLayerDestroyedList : JV := (JR.arg jargs 3)
    let mut l_behaviorList : JV := (JR.arg jargs 4)
    let mut l_remoteInfo : JV := (JR.arg jargs 5)
    let mut l_groupInterface : JV := (JR.arg jargs 6)
    let mut l_gdName : JV := (JR.arg jargs 7)
    let mut l_animationInterfaceFactoryInterfaceArray : JV := (JR.arg jargs 8)
    let mut l_proceduralAnimationInterfaceFactoryInterfaceArray : JV := (JR.arg jargs 9)
    let mut l_layerInfo : JV := (JR.arg jargs 10)
    let mut l_rectangleArrayOfArrays : JV := (JR.arg jargs 11)
    let mut l_gdObject : JV := (JR.arg jargs 12)
    let mut l_animationBehavior : JV := (JR.arg jargs 13)
    let mut l_resetAnimationBehavior : JV := (JR.arg jargs 14)
    let _ &lt;- JR.superInit "GDGameLayer" this #[l_primitiveDrawing, l_gameLayerList, l_gameLayerDestroyedList, l_behaviorList, (&lt;- JR.new "VelocityProperties" #[(JV.int 9600), (JV.int 9600)]), l_remoteInfo, l_groupInterface, l_gdName, l_animationInterfaceFactoryInterfaceArray, l_proceduralAnimationInterfaceFactoryInterfaceArray, l_layerInfo, l_rectangleArrayOfArrays, (&lt;- JR.callStatic "ViewPosition" "getInstanceD_0" #[]), l_gdObject, l_animationBehavior, l_resetAnimationBehavior]
    let _ &lt;- jfields this
    let mut l_features : JV := (&lt;- JR.callStatic "Features" "getInstance_0" #[])
    let mut l_openGLFeatureFactory : JV := (&lt;- JR.callStatic "OpenGLFeatureFactory" "getInstance_0" #[])
    let mut l_isThreed : JV := (JV.bool false)
    if JR.truth (&lt;- JR.cor (&lt;- JR.call l_features "isFeature_1" #[(&lt;- JR.getField l_openGLFeatureFactory "OPENGL_2D_AND_3D")]) (do pure (&lt;- JR.call l_features "isFeature_1" #[(&lt;- JR.getField l_openGLFeatureFactory "OPENGL_3D")]))) then
        l_isThreed := (JV.bool true)
        pure ()
    if JR.truth (&lt;- JR.eq l_layoutIndex (JV.int 0)) then
        let _ := (&lt;- JR.call this "handleLayout0_0" #[])
        JR.setField this "scale" (JR.asF (&lt;- JR.call (&lt;- JR.callStatic "GDConfig" "getInstance_0" #[]) "getScaleThreed_1" #[(&lt;- JR.getField (&lt;- JR.callStatic "GD0LayoutUtil" "getInstance_0" #[]) "scale")]))
        pure ()
    if JR.truth (&lt;- JR.eq l_layoutIndex (JV.int 1)) then
        let _ := (&lt;- JR.call this "handleLayout1_0" #[])
        JR.setField this "scale" (JR.asF (&lt;- JR.call (&lt;- JR.callStatic "GDConfig" "getInstance_0" #[]) "getScaleThreed_1" #[(&lt;- JR.getField (&lt;- JR.callStatic "GD1LayoutUtil" "getInstance_0" #[]) "scale")]))
        pure ()
    pure this

initialize JR.registerClass {
    name := "GDCustomGameLayer",
    javaName := "org.allbinary.game.layer.GDCustomGameLayer",
    super := "GDGameLayer",
    interfaces := #["org.allbinary.game.behavior.topview.TopViewCharacterInterface"],
    isInterface := false,
    fields := #[("basicGeographicMapUtil", JV.null), ("gdBehaviorUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("groupCommonFactory", JV.null), ("scale", (JV.float 0.0))],
    statics := #[],
    methods := #[
        ("onMeasure_0", #[], false, m_onMeasure_0), 
        ("upp_0", #[], false, m_upp_0), 
        ("leftp_0", #[], false, m_leftp_0), 
        ("rightp_0", #[], false, m_rightp_0), 
        ("reset_0", #[], false, m_reset_0), 
        ("terrainMove_4", #["BasicGeographicMapArr", "GeographicMapCellTypeArr", "int", "int"], false, m_terrainMove_4), 
        ("terrainEvent_5", #["int", "int", "BasicGeographicMapArr", "GeographicMapCellTypeArr", "GeographicMapCellPosition"], false, m_terrainEvent_5), 
        ("setValue_1", #["int"], false, m_setValue_1), 
        ("Value_0", #[], false, m_Value_0), 
        ("handleLayout0_0", #[], false, m_handleLayout0_0), 
        ("handleLayout1_0", #[], false, m_handleLayout1_0), 
        ("jinit_15", #["int", "Animation", "BasicArrayList", "BasicArrayList", "BasicArrayList", "RemoteInfo", "GroupArr", "String", "AnimationInterfaceFactoryInterfaceArr", "BasicAnimationInterfaceFactoryInterfaceArr", "J_org_allbinary_graphics_Rectangle", "RectangleArrArr", "GDObject", "GDAnimationBehaviorBase", "boolean"], false, jinit_15)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDCustomGameLayer


</xsl:text>
</xsl:template>
</xsl:stylesheet>
