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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.animation.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "pointFactory" (&lt;- JR.callStatic "PointFactory" "getInstance_0" #[])
    JR.setField this "specialAnimationResources" (&lt;- JR.callStatic "GD0SpecialAnimationResources" "getInstance_0" #[])
    JR.setField this "scale" (JR.asF (&lt;- JR.getField (&lt;- JR.callStatic "GD0LayoutUtil" "getInstance_0" #[]) "scale"))
    JR.setField this "halfScale" (JR.asF (&lt;- JR.div ((&lt;- JR.getField this "scale")) (JV.float 2.0)))
    JR.setField this "scaleTouchButtons" (JR.asF (JV.float 1.0))
    JR.setField this "animationScale" (JR.asI (JV.int 1))
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_level : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.call this "init_2" #[(&lt;- JR.callStatic "ImageCacheFactory" "getInstance_0" #[]), l_level])
    pure JV.null


def m_init_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageCache : JV := (JR.arg jargs 0)
    let mut l_level : JV := (JR.asI (JR.arg jargs 1))
    if JR.truth (&lt;- JR.callInherited this "GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "isInitialized_0" #[]) then
        return JV.null
    try
        let mut l_NaN : JV := (JR.asI (JV.int 0))
        let mut l_angleIncrement : JV := (JR.asS (JV.int 1))
        pure ()
    catch jex0 =&gt;
        if (&lt;- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "commonStrings") "EXCEPTION"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "commonStrings") "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex0
    let _ := (&lt;- JR.callSuper "BaseResourceAnimationInterfaceFactoryInterfaceFactory" this "init_1" #[l_level])
    pure JV.null


def m_isLoadingLevel_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_level : JV := (JR.asI (JR.arg jargs 0))
    if JR.truth (&lt;- JR.eq l_level (JV.int 1)) then
        return (JV.bool true)
    return (JV.bool false)


def m_isFeature_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_features : JV := (&lt;- JR.callStatic "Features" "getInstance_0" #[])
    let mut l_graphicsFeatureFactory : JV := (&lt;- JR.callStatic "GraphicsFeatureFactory" "getInstance_0" #[])
    let mut l_openGLFeatureFactory : JV := (&lt;- JR.callStatic "OpenGLFeatureFactory" "getInstance_0" #[])
    if JR.truth (&lt;- JR.cand (&lt;- JR.cand (&lt;- JR.cand (&lt;- JR.call l_features "isFeature_1" #[(&lt;- JR.getField l_graphicsFeatureFactory "IMAGE_GRAPHICS")]) (do pure (&lt;- JR.call l_features "isFeature_1" #[(&lt;- JR.getField l_graphicsFeatureFactory "IMAGE_TO_ARRAY_GRAPHICS")]))) (do pure (&lt;- JR.call l_features "isDefault_1" #[(&lt;- JR.getField l_openGLFeatureFactory "OPENGL")]))) (do pure ((&lt;- JR.cor (&lt;- JR.call l_features "isFeature_1" #[(&lt;- JR.getField l_openGLFeatureFactory "OPENGL_2D_AND_3D")]) (do pure (&lt;- JR.call l_features "isFeature_1" #[(&lt;- JR.getField l_openGLFeatureFactory "OPENGL_3D")])))))) then
        return (JV.bool true)
    else
        return (JV.bool false)
    pure JV.null


def m_addRectangles_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashtable : JV := (JR.arg jargs 0)
    let mut l_rectangleHashtable : JV := (JR.arg jargs 1)
    let mut l_rectangleArrayHashtable : JV := (JR.arg jargs 2)
    let _ &lt;- JR.superInit "BaseResourceAnimationInterfaceFactoryInterfaceFactory" this #[(JV.str "Game Image Animations"), l_hashtable, l_rectangleHashtable, l_rectangleArrayHashtable]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory",
    javaName := "org.allbinary.animation.image.GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory",
    super := "BaseResourceAnimationInterfaceFactoryInterfaceFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[("pointFactory", JV.null), ("specialAnimationResources", JV.null), ("scale", (JV.float 0.0)), ("halfScale", (JV.float 0.0)), ("scaleTouchButtons", (JV.float 0.0)), ("animationScale", (JV.int 0))],
    statics := #[],
    methods := #[
        ("init_1", #["int"], false, m_init_1), 
        ("init_2", #["ImageCache", "int"], false, m_init_2), 
        ("isLoadingLevel_1", #["int"], false, m_isLoadingLevel_1), 
        ("isFeature_0", #[], false, m_isFeature_0), 
        ("addRectangles_0", #[], false, m_addRectangles_0), 
        ("jinit_3", #["ABHashtable", "ABHashtable", "ABHashtable"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory


</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.animation.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "pointFactory" (&lt;- JR.callStatic "PointFactory" "getInstance_0" #[])
    JR.setField this "specialAnimationResources" (&lt;- JR.callStatic "GD1SpecialAnimationResources" "getInstance_0" #[])
    JR.setField this "scale" (JR.asF (&lt;- JR.getField (&lt;- JR.callStatic "GD1LayoutUtil" "getInstance_0" #[]) "scale"))
    JR.setField this "halfScale" (JR.asF (&lt;- JR.div ((&lt;- JR.getField this "scale")) (JV.float 2.0)))
    JR.setField this "scaleTouchButtons" (JR.asF (&lt;- JR.call (&lt;- JR.callStatic "GDConfig" "getInstance_0" #[]) "getGameScale_3" #[(JV.float 1.0), (JV.float 1.0), (JV.float 1.0)]))
    JR.setField this "animationScale" (JR.asI (JV.int 1))
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_level : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.call this "init_2" #[(&lt;- JR.callStatic "ImageCacheFactory" "getInstance_0" #[]), l_level])
    pure JV.null


def m_init_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageCache : JV := (JR.arg jargs 0)
    let mut l_level : JV := (JR.asI (JR.arg jargs 1))
    if JR.truth (&lt;- JR.callInherited this "GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "isInitialized_0" #[]) then
        return JV.null
    try
        let mut l_NaN : JV := (JR.asI (JV.int 0))
        let mut l_angleIncrement : JV := (JR.asS (JV.int 1))
        pure ()
    catch jex0 =&gt;
        if (&lt;- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "commonStrings") "EXCEPTION"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "commonStrings") "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex0
    let _ := (&lt;- JR.callSuper "BaseResourceAnimationInterfaceFactoryInterfaceFactory" this "init_1" #[l_level])
    pure JV.null


def m_isLoadingLevel_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_level : JV := (JR.asI (JR.arg jargs 0))
    if JR.truth (&lt;- JR.eq l_level (JV.int 1)) then
        return (JV.bool true)
    return (JV.bool false)


def m_isFeature_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_features : JV := (&lt;- JR.callStatic "Features" "getInstance_0" #[])
    let mut l_graphicsFeatureFactory : JV := (&lt;- JR.callStatic "GraphicsFeatureFactory" "getInstance_0" #[])
    let mut l_openGLFeatureFactory : JV := (&lt;- JR.callStatic "OpenGLFeatureFactory" "getInstance_0" #[])
    if JR.truth (&lt;- JR.cand (&lt;- JR.cand (&lt;- JR.cand (&lt;- JR.call l_features "isFeature_1" #[(&lt;- JR.getField l_graphicsFeatureFactory "IMAGE_GRAPHICS")]) (do pure (&lt;- JR.call l_features "isFeature_1" #[(&lt;- JR.getField l_graphicsFeatureFactory "IMAGE_TO_ARRAY_GRAPHICS")]))) (do pure (&lt;- JR.call l_features "isDefault_1" #[(&lt;- JR.getField l_openGLFeatureFactory "OPENGL")]))) (do pure ((&lt;- JR.cor (&lt;- JR.call l_features "isFeature_1" #[(&lt;- JR.getField l_openGLFeatureFactory "OPENGL_2D_AND_3D")]) (do pure (&lt;- JR.call l_features "isFeature_1" #[(&lt;- JR.getField l_openGLFeatureFactory "OPENGL_3D")])))))) then
        return (JV.bool true)
    else
        return (JV.bool false)
    pure JV.null


def m_addRectangles_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashtable : JV := (JR.arg jargs 0)
    let mut l_rectangleHashtable : JV := (JR.arg jargs 1)
    let mut l_rectangleArrayHashtable : JV := (JR.arg jargs 2)
    let _ &lt;- JR.superInit "BaseResourceAnimationInterfaceFactoryInterfaceFactory" this #[(JV.str "Game Image Animations"), l_hashtable, l_rectangleHashtable, l_rectangleArrayHashtable]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory",
    javaName := "org.allbinary.animation.image.GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory",
    super := "BaseResourceAnimationInterfaceFactoryInterfaceFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[("pointFactory", JV.null), ("specialAnimationResources", JV.null), ("scale", (JV.float 0.0)), ("halfScale", (JV.float 0.0)), ("scaleTouchButtons", (JV.float 0.0)), ("animationScale", (JV.int 0))],
    statics := #[],
    methods := #[
        ("init_1", #["int"], false, m_init_1), 
        ("init_2", #["ImageCache", "int"], false, m_init_2), 
        ("isLoadingLevel_1", #["int"], false, m_isLoadingLevel_1), 
        ("isFeature_0", #[], false, m_isFeature_0), 
        ("addRectangles_0", #[], false, m_addRectangles_0), 
        ("jinit_3", #["ABHashtable", "ABHashtable", "ABHashtable"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory


</xsl:text>
</xsl:template>
</xsl:stylesheet>
