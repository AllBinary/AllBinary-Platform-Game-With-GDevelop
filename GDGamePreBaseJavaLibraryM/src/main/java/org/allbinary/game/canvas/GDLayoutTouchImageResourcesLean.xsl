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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutTouchImageResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD0SpecialAnimationTouchImageResources

def jfields (this : JV) : JM JV := do
    JR.setField this "imageCopyUtil" (&lt;- JR.callStatic "ImageCopyUtil" "getInstance_0" #[])
    JR.setField this "imageScaleUtil" (&lt;- JR.callStatic "ImageScaleUtil" "getInstance_0" #[])
    JR.setField this "imageCache" (&lt;- JR.callStatic "ImageCacheFactory" "getInstance_0" #[])
    JR.setField this "gdResources" (&lt;- JR.callStatic "GDResources" "getInstance_0" #[])
    JR.setField this "animationInterfaceFactoryInterfaceFactory" (&lt;- JR.callStatic "GD0SpecialAnimationResources" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GD0SpecialAnimationTouchImageResources" "instance" (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstanceOrCreate_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (&lt;- JR.eq (&lt;- JR.getStatic "GD0SpecialAnimationTouchImageResources" "instance") (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "GD0SpecialAnimationTouchImageResources" "instance" (&lt;- JR.new "GD0SpecialAnimationTouchImageResources" #[])
        pure ()
    return (&lt;- JR.getStatic "GD0SpecialAnimationTouchImageResources" "instance")


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (&lt;- JR.getStatic "GD0SpecialAnimationTouchImageResources" "instance")


def m_validateSprites_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_resourceArray : JV := (JR.arg jargs 1)
    let mut l_imageArray : JV := (JR.arg jargs 2)
    let mut l_commonSeps : JV := (&lt;- JR.callStatic "CommonSeps" "getInstance_0" #[])
    let mut l_size : JV := (JR.asI (&lt;- JR.alen l_imageArray))
    let mut l_image : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            l_image := (&lt;- JR.aget l_imageArray l_index)
            if JR.truth (&lt;- JR.cand (&lt;- JR.gt (&lt;- JR.call l_image "getWidth_0" #[]) (&lt;- JR.call l_image "getHeight_0" #[])) (do pure (&lt;- JR.ne (&lt;- JR.rem (&lt;- JR.call l_image "getWidth_0" #[]) (&lt;- JR.call l_image "getHeight_0" #[])) (JV.int 0)))) then
                let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationTouchImageResources" "logUtil") "put_4" #[(&lt;- JR.call (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call (&lt;- JR.new "StringMaker" #[]) "appendint_1" #[l_index]) "append_1" #[l_name]) "appendint_1" #[(&lt;- JR.call l_image "getWidth_0" #[])]) "append_1" #[(&lt;- JR.getField l_commonSeps "COLON")]) "appendint_1" #[(&lt;- JR.call l_image "getHeight_0" #[])]) "toString_0" #[]), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationTouchImageResources" "commonStrings") "PROCESS"), (&lt;- JR.new "Exception" #[])])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "SpecialAnimation" this #[(&lt;- JR.callStatic "AnimationBehavior" "getInstance_0" #[])]
    let _ &lt;- jfields this
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationTouchImageResources" "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationTouchImageResources" "commonStrings") "CONSTRUCTOR"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationTouchImageResources" "commonStrings") "CONSTRUCTOR")])
    let mut l_pointFactory : JV := (&lt;- JR.callStatic "PointFactory" "getInstance_0" #[])
    let mut l_hashTable : JV := (&lt;- JR.call (&lt;- JR.getField this "imageCache") "getHashtableP_0" #[])
    let mut l_scale : JV := (JR.asF (&lt;- JR.getField (&lt;- JR.callStatic "GD0LayoutUtil" "getInstance_0" #[]) "scale"))
    let mut l_scaleLayout : JV := (JR.asI (JV.int 1))
    let mut l_scaleTouchButtons : JV := (JR.asF (JV.float 1.0))
    let mut l_size : JV := (JR.asI (JV.int 0))
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationTouchImageResources",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationTouchImageResources",
    super := "SpecialAnimation",
    interfaces := #[],
    isInterface := false,
    fields := #[("imageCopyUtil", JV.null), ("imageScaleUtil", JV.null), ("imageCache", JV.null), ("gdResources", JV.null), ("animationInterfaceFactoryInterfaceFactory", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstanceOrCreate_0", #[], true, m_getInstanceOrCreate_0), 
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("validateSprites_3", #["String", "StringArr", "ImageArr"], false, m_validateSprites_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationTouchImageResources


</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD1SpecialAnimationTouchImageResources

def jfields (this : JV) : JM JV := do
    JR.setField this "imageCopyUtil" (&lt;- JR.callStatic "ImageCopyUtil" "getInstance_0" #[])
    JR.setField this "imageScaleUtil" (&lt;- JR.callStatic "ImageScaleUtil" "getInstance_0" #[])
    JR.setField this "imageCache" (&lt;- JR.callStatic "ImageCacheFactory" "getInstance_0" #[])
    JR.setField this "gdResources" (&lt;- JR.callStatic "GDResources" "getInstance_0" #[])
    JR.setField this "animationInterfaceFactoryInterfaceFactory" (&lt;- JR.callStatic "GD1SpecialAnimationResources" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GD1SpecialAnimationTouchImageResources" "instance" (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstanceOrCreate_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (&lt;- JR.eq (&lt;- JR.getStatic "GD1SpecialAnimationTouchImageResources" "instance") (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "GD1SpecialAnimationTouchImageResources" "instance" (&lt;- JR.new "GD1SpecialAnimationTouchImageResources" #[])
        pure ()
    return (&lt;- JR.getStatic "GD1SpecialAnimationTouchImageResources" "instance")


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (&lt;- JR.getStatic "GD1SpecialAnimationTouchImageResources" "instance")


def m_validateSprites_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_resourceArray : JV := (JR.arg jargs 1)
    let mut l_imageArray : JV := (JR.arg jargs 2)
    let mut l_commonSeps : JV := (&lt;- JR.callStatic "CommonSeps" "getInstance_0" #[])
    let mut l_size : JV := (JR.asI (&lt;- JR.alen l_imageArray))
    let mut l_image : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            l_image := (&lt;- JR.aget l_imageArray l_index)
            if JR.truth (&lt;- JR.cand (&lt;- JR.gt (&lt;- JR.call l_image "getWidth_0" #[]) (&lt;- JR.call l_image "getHeight_0" #[])) (do pure (&lt;- JR.ne (&lt;- JR.rem (&lt;- JR.call l_image "getWidth_0" #[]) (&lt;- JR.call l_image "getHeight_0" #[])) (JV.int 0)))) then
                let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimationTouchImageResources" "logUtil") "put_4" #[(&lt;- JR.call (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call (&lt;- JR.new "StringMaker" #[]) "appendint_1" #[l_index]) "append_1" #[l_name]) "appendint_1" #[(&lt;- JR.call l_image "getWidth_0" #[])]) "append_1" #[(&lt;- JR.getField l_commonSeps "COLON")]) "appendint_1" #[(&lt;- JR.call l_image "getHeight_0" #[])]) "toString_0" #[]), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationTouchImageResources" "commonStrings") "PROCESS"), (&lt;- JR.new "Exception" #[])])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "SpecialAnimation" this #[(&lt;- JR.callStatic "AnimationBehavior" "getInstance_0" #[])]
    let _ &lt;- jfields this
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimationTouchImageResources" "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationTouchImageResources" "commonStrings") "CONSTRUCTOR"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationTouchImageResources" "commonStrings") "CONSTRUCTOR")])
    let mut l_pointFactory : JV := (&lt;- JR.callStatic "PointFactory" "getInstance_0" #[])
    let mut l_hashTable : JV := (&lt;- JR.call (&lt;- JR.getField this "imageCache") "getHashtableP_0" #[])
    let mut l_scale : JV := (JR.asF (&lt;- JR.getField (&lt;- JR.callStatic "GD1LayoutUtil" "getInstance_0" #[]) "scale"))
    let mut l_scaleLayout : JV := (JR.asI (JV.int 1))
    let mut l_scaleTouchButtons : JV := (JR.asF (&lt;- JR.call (&lt;- JR.callStatic "GDConfig" "getInstance_0" #[]) "getGameScale_3" #[(JV.float 1.0), (JV.float 1.0), (JV.float 1.0)]))
    let mut l_size : JV := (JR.asI (JV.int 0))
    pure this

initialize JR.registerClass {
    name := "GD1SpecialAnimationTouchImageResources",
    javaName := "org.allbinary.game.canvas.GD1SpecialAnimationTouchImageResources",
    super := "SpecialAnimation",
    interfaces := #[],
    isInterface := false,
    fields := #[("imageCopyUtil", JV.null), ("imageScaleUtil", JV.null), ("imageCache", JV.null), ("gdResources", JV.null), ("animationInterfaceFactoryInterfaceFactory", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstanceOrCreate_0", #[], true, m_getInstanceOrCreate_0), 
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("validateSprites_3", #["String", "StringArr", "ImageArr"], false, m_validateSprites_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD1SpecialAnimationTouchImageResources


</xsl:text>
</xsl:template>
</xsl:stylesheet>
