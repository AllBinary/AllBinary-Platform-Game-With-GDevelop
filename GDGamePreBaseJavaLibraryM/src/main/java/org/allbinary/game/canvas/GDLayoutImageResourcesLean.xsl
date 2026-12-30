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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment3"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutImageResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD0SpecialAnimationImageResources

def jfields (this : JV) : JM JV := do
    JR.setField this "imageCopyUtil" (&lt;- JR.callStatic "ImageCopyUtil" "getInstance_0" #[])
    JR.setField this "imageScaleUtil" (&lt;- JR.callStatic "ImageScaleUtil" "getInstance_0" #[])
    JR.setField this "imageCache" (&lt;- JR.callStatic "ImageCacheFactory" "getInstance_0" #[])
    JR.setField this "gdResources" (&lt;- JR.callStatic "GDResources" "getInstance_0" #[])
    JR.setField this "platformAssetManager" (&lt;- JR.callStatic "PlatformAssetManager" "getInstance_0" #[])
    JR.setField this "animationInterfaceFactoryInterfaceFactory" (&lt;- JR.callStatic "GD0SpecialAnimationResources" "getInstance_0" #[])
    JR.setField this "EnemyImageArrayList" (&lt;- JR.new "BasicArrayListD" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GD0SpecialAnimationImageResources" "instance" (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstanceOrCreate_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (&lt;- JR.eq (&lt;- JR.getStatic "GD0SpecialAnimationImageResources" "instance") (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "GD0SpecialAnimationImageResources" "instance" (&lt;- JR.new "GD0SpecialAnimationImageResources" #[])
        pure ()
    return (&lt;- JR.getStatic "GD0SpecialAnimationImageResources" "instance")


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (&lt;- JR.getStatic "GD0SpecialAnimationImageResources" "instance")


def m_getEnemyWidth_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_createIndex : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI ((&lt;- JR.call (&lt;- JR.aget ((&lt;- JR.call (&lt;- JR.getField this "EnemyImageArrayList") "get_1" #[l_createIndex])) (JV.int 0)) "getWidth_0" #[])))


def m_getEnemyHeight_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_createIndex : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI ((&lt;- JR.call (&lt;- JR.aget ((&lt;- JR.call (&lt;- JR.getField this "EnemyImageArrayList") "get_1" #[l_createIndex])) (JV.int 0)) "getHeight_0" #[])))


def m_Invader1Width_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField this "Invader1ImageArray") l_index) "getWidth_0" #[]))


def m_Invader1Height_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField this "Invader1ImageArray") l_index) "getHeight_0" #[]))


def m_Invader2Width_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField this "Invader2ImageArray") l_index) "getWidth_0" #[]))


def m_Invader2Height_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField this "Invader2ImageArray") l_index) "getHeight_0" #[]))


def m_Invader3Width_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField this "Invader3ImageArray") l_index) "getWidth_0" #[]))


def m_Invader3Height_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField this "Invader3ImageArray") l_index) "getHeight_0" #[]))


def m_ShipWidth_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField this "ShipImageArray") l_index) "getWidth_0" #[]))


def m_ShipHeight_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField this "ShipImageArray") l_index) "getHeight_0" #[]))


def m_BackgroundWidth_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField this "BackgroundImageArray") l_index) "getWidth_0" #[]))


def m_BackgroundHeight_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField this "BackgroundImageArray") l_index) "getHeight_0" #[]))


def m_BulletWidth_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField this "BulletImageArray") l_index) "getWidth_0" #[]))


def m_BulletHeight_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField this "BulletImageArray") l_index) "getHeight_0" #[]))


def m_LeftWidth_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField this "LeftImageArray") l_index) "getWidth_0" #[]))


def m_LeftHeight_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField this "LeftImageArray") l_index) "getHeight_0" #[]))


def m_RightWidth_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField this "RightImageArray") l_index) "getWidth_0" #[]))


def m_RightHeight_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField this "RightImageArray") l_index) "getHeight_0" #[]))


def m_FireWidth_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField this "FireImageArray") l_index) "getWidth_0" #[]))


def m_FireHeight_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField this "FireImageArray") l_index) "getHeight_0" #[]))


def m_UFOWidth_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField this "UFOImageArray") l_index) "getWidth_0" #[]))


def m_UFOHeight_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField this "UFOImageArray") l_index) "getHeight_0" #[]))


def m_BombWidth_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField this "BombImageArray") l_index) "getWidth_0" #[]))


def m_BombHeight_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField this "BombImageArray") l_index) "getHeight_0" #[]))


def m_BaseWidth_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField this "BaseImageArray") l_index) "getWidth_0" #[]))


def m_BaseHeight_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField this "BaseImageArray") l_index) "getHeight_0" #[]))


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
                let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationImageResources" "logUtil") "put_4" #[(&lt;- JR.call (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call (&lt;- JR.new "StringMaker" #[]) "appendint_1" #[l_index]) "append_1" #[l_name]) "appendint_1" #[(&lt;- JR.call l_image "getWidth_0" #[])]) "append_1" #[(&lt;- JR.getField l_commonSeps "COLON")]) "appendint_1" #[(&lt;- JR.call l_image "getHeight_0" #[])]) "toString_0" #[]), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationImageResources" "commonStrings") "PROCESS"), (&lt;- JR.new "Exception" #[])])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "SpecialAnimation" this #[(&lt;- JR.callStatic "AnimationBehavior" "getInstance_0" #[])]
    let _ &lt;- jfields this
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationImageResources" "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationImageResources" "commonStrings") "CONSTRUCTOR"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationImageResources" "commonStrings") "CONSTRUCTOR")])
    let mut l_pointFactory : JV := (&lt;- JR.callStatic "PointFactory" "getInstance_0" #[])
    let mut l_hashTable : JV := (&lt;- JR.call (&lt;- JR.getField this "imageCache") "getHashtableP_0" #[])
    let mut l_scale : JV := (JR.asF (&lt;- JR.getField (&lt;- JR.callStatic "GD0LayoutUtil" "getInstance_0" #[]) "scale"))
    let mut l_scaleLayout : JV := (JR.asI (JV.int 1))
    let mut l_scaleTouchButtons : JV := (JR.asF (JV.float 1.0))
    let mut l_size : JV := (JR.asI (JV.int 0))
    JR.setField this "Invader1ResourceArray" (&lt;- JR.arrayOf "L" #[(&lt;- JR.getField (&lt;- JR.getField this "gdResources") "A18_25_SPACE_SHIPS_05")])
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    let mut l_Invader1Image0 : JV := (&lt;- JR.call (&lt;- JR.getField this "imageCache") "getWithKey_1" #[(&lt;- JR.aget (&lt;- JR.getField this "Invader1ResourceArray") (JV.int 0))])
    JR.setField this "Invader1ImageArray" (&lt;- JR.arrayOf "L" #[l_Invader1Image0])
    let _ := (&lt;- JR.call l_hashTable "put_2" #[(&lt;- JR.getField (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "INVADER1_IMAGE_ARRAY_NAME"), (&lt;- JR.getField this "Invader1ImageArray")])
    JR.setField this "Invader1Rectangle" (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.getField l_pointFactory "ZERO_ZERO"), (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField this "Invader1ImageArray") (JV.int 0)) "getWidth_0" #[]), (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField this "Invader1ImageArray") (JV.int 0)) "getHeight_0" #[])])
    JR.setField this "Invader2ResourceArray" (&lt;- JR.arrayOf "L" #[(&lt;- JR.getField (&lt;- JR.getField this "gdResources") "A18_25_SPACE_SHIPS_29")])
    let mut l_Invader2Image0 : JV := (&lt;- JR.call (&lt;- JR.getField this "imageCache") "getWithKey_1" #[(&lt;- JR.aget (&lt;- JR.getField this "Invader2ResourceArray") (JV.int 0))])
    JR.setField this "Invader2ImageArray" (&lt;- JR.arrayOf "L" #[l_Invader2Image0])
    let _ := (&lt;- JR.call l_hashTable "put_2" #[(&lt;- JR.getField (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "INVADER2_IMAGE_ARRAY_NAME"), (&lt;- JR.getField this "Invader2ImageArray")])
    JR.setField this "Invader2Rectangle" (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.getField l_pointFactory "ZERO_ZERO"), (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField this "Invader2ImageArray") (JV.int 0)) "getWidth_0" #[]), (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField this "Invader2ImageArray") (JV.int 0)) "getHeight_0" #[])])
    JR.setField this "Invader3ResourceArray" (&lt;- JR.arrayOf "L" #[(&lt;- JR.getField (&lt;- JR.getField this "gdResources") "A18_25_SPACE_SHIPS_44")])
    let mut l_Invader3Image0 : JV := (&lt;- JR.call (&lt;- JR.getField this "imageCache") "getWithKey_1" #[(&lt;- JR.aget (&lt;- JR.getField this "Invader3ResourceArray") (JV.int 0))])
    JR.setField this "Invader3ImageArray" (&lt;- JR.arrayOf "L" #[l_Invader3Image0])
    let _ := (&lt;- JR.call l_hashTable "put_2" #[(&lt;- JR.getField (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "INVADER3_IMAGE_ARRAY_NAME"), (&lt;- JR.getField this "Invader3ImageArray")])
    JR.setField this "Invader3Rectangle" (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.getField l_pointFactory "ZERO_ZERO"), (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField this "Invader3ImageArray") (JV.int 0)) "getWidth_0" #[]), (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField this "Invader3ImageArray") (JV.int 0)) "getHeight_0" #[])])
    JR.setField this "ShipResourceArray" (&lt;- JR.arrayOf "L" #[(&lt;- JR.getField (&lt;- JR.getField this "gdResources") "PLAYER_18_25_SPACE_SHIPS_46")])
    let mut l_ShipImage0 : JV := (&lt;- JR.call (&lt;- JR.getField this "imageCache") "getWithKey_1" #[(&lt;- JR.aget (&lt;- JR.getField this "ShipResourceArray") (JV.int 0))])
    JR.setField this "ShipImageArray" (&lt;- JR.arrayOf "L" #[l_ShipImage0])
    let _ := (&lt;- JR.call l_hashTable "put_2" #[(&lt;- JR.getField (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "SHIP_IMAGE_ARRAY_NAME"), (&lt;- JR.getField this "ShipImageArray")])
    JR.setField this "ShipRectangle" (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.getField l_pointFactory "ZERO_ZERO"), (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField this "ShipImageArray") (JV.int 0)) "getWidth_0" #[]), (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField this "ShipImageArray") (JV.int 0)) "getHeight_0" #[])])
    JR.setField this "BackgroundResourceArray" (&lt;- JR.arrayOf "L" #[(&lt;- JR.getField (&lt;- JR.getField this "gdResources") "BG_2")])
    let mut l_BackgroundImage0 : JV := (&lt;- JR.call (&lt;- JR.getField this "imageCache") "getWithKey_1" #[(&lt;- JR.aget (&lt;- JR.getField this "BackgroundResourceArray") (JV.int 0))])
    JR.setField this "BackgroundImageArray" (&lt;- JR.arrayOf "L" #[l_BackgroundImage0])
    let _ := (&lt;- JR.call l_hashTable "put_2" #[(&lt;- JR.getField (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "BACKGROUND_IMAGE_ARRAY_NAME"), (&lt;- JR.getField this "BackgroundImageArray")])
    JR.setField this "BackgroundRectangle" (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.getField l_pointFactory "ZERO_ZERO"), (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField this "BackgroundImageArray") (JV.int 0)) "getWidth_0" #[]), (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField this "BackgroundImageArray") (JV.int 0)) "getHeight_0" #[])])
    JR.setField this "BulletResourceArray" (&lt;- JR.arrayOf "L" #[(&lt;- JR.getField (&lt;- JR.getField this "gdResources") "LASER")])
    let mut l_BulletImage0 : JV := (&lt;- JR.call (&lt;- JR.getField this "imageCache") "getWithKey_1" #[(&lt;- JR.aget (&lt;- JR.getField this "BulletResourceArray") (JV.int 0))])
    JR.setField this "BulletImageArray" (&lt;- JR.arrayOf "L" #[l_BulletImage0])
    let _ := (&lt;- JR.call l_hashTable "put_2" #[(&lt;- JR.getField (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "BULLET_IMAGE_ARRAY_NAME"), (&lt;- JR.getField this "BulletImageArray")])
    JR.setField this "BulletRectangle" (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.getField l_pointFactory "ZERO_ZERO"), (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField this "BulletImageArray") (JV.int 0)) "getWidth_0" #[]), (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField this "BulletImageArray") (JV.int 0)) "getHeight_0" #[])])
    JR.setField this "LeftResourceArray" (&lt;- JR.arrayOf "L" #[(&lt;- JR.getField (&lt;- JR.getField this "gdResources") "LEFT")])
    let mut l_LeftImage0 : JV := (&lt;- JR.call (&lt;- JR.getField this "imageCache") "getWithKey_1" #[(&lt;- JR.aget (&lt;- JR.getField this "LeftResourceArray") (JV.int 0))])
    JR.setField this "LeftImageArray" (&lt;- JR.arrayOf "L" #[l_LeftImage0])
    let _ := (&lt;- JR.call l_hashTable "put_2" #[(&lt;- JR.getField (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "LEFT_IMAGE_ARRAY_NAME"), (&lt;- JR.getField this "LeftImageArray")])
    JR.setField this "LeftRectangle" (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.getField l_pointFactory "ZERO_ZERO"), (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField this "LeftImageArray") (JV.int 0)) "getWidth_0" #[]), (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField this "LeftImageArray") (JV.int 0)) "getHeight_0" #[])])
    JR.setField this "RightResourceArray" (&lt;- JR.arrayOf "L" #[(&lt;- JR.getField (&lt;- JR.getField this "gdResources") "RIGHT")])
    let mut l_RightImage0 : JV := (&lt;- JR.call (&lt;- JR.getField this "imageCache") "getWithKey_1" #[(&lt;- JR.aget (&lt;- JR.getField this "RightResourceArray") (JV.int 0))])
    JR.setField this "RightImageArray" (&lt;- JR.arrayOf "L" #[l_RightImage0])
    let _ := (&lt;- JR.call l_hashTable "put_2" #[(&lt;- JR.getField (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "RIGHT_IMAGE_ARRAY_NAME"), (&lt;- JR.getField this "RightImageArray")])
    JR.setField this "RightRectangle" (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.getField l_pointFactory "ZERO_ZERO"), (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField this "RightImageArray") (JV.int 0)) "getWidth_0" #[]), (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField this "RightImageArray") (JV.int 0)) "getHeight_0" #[])])
    JR.setField this "FireResourceArray" (&lt;- JR.arrayOf "L" #[(&lt;- JR.getField (&lt;- JR.getField this "gdResources") "FIRE")])
    let mut l_FireImage0 : JV := (&lt;- JR.call (&lt;- JR.getField this "imageCache") "getWithKey_1" #[(&lt;- JR.aget (&lt;- JR.getField this "FireResourceArray") (JV.int 0))])
    JR.setField this "FireImageArray" (&lt;- JR.arrayOf "L" #[l_FireImage0])
    let _ := (&lt;- JR.call l_hashTable "put_2" #[(&lt;- JR.getField (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "FIRE_IMAGE_ARRAY_NAME"), (&lt;- JR.getField this "FireImageArray")])
    JR.setField this "FireRectangle" (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.getField l_pointFactory "ZERO_ZERO"), (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField this "FireImageArray") (JV.int 0)) "getWidth_0" #[]), (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField this "FireImageArray") (JV.int 0)) "getHeight_0" #[])])
    JR.setField this "ScoreTEXTRectangle" (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.getField l_pointFactory "ZERO_ZERO"), (JV.int 0), (JV.int 0)])
    JR.setField this "ScoreNUMRectangle" (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.getField l_pointFactory "ZERO_ZERO"), (JV.int 0), (JV.int 0)])
    JR.setField this "UFOResourceArray" (&lt;- JR.arrayOf "L" #[(&lt;- JR.getField (&lt;- JR.getField this "gdResources") "SPACESTATION_002")])
    let mut l_UFOImage0 : JV := (&lt;- JR.call (&lt;- JR.getField this "imageCache") "getWithKey_1" #[(&lt;- JR.aget (&lt;- JR.getField this "UFOResourceArray") (JV.int 0))])
    JR.setField this "UFOImageArray" (&lt;- JR.arrayOf "L" #[l_UFOImage0])
    let _ := (&lt;- JR.call l_hashTable "put_2" #[(&lt;- JR.getField (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "UFO_IMAGE_ARRAY_NAME"), (&lt;- JR.getField this "UFOImageArray")])
    JR.setField this "UFORectangle" (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.getField l_pointFactory "ZERO_ZERO"), (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField this "UFOImageArray") (JV.int 0)) "getWidth_0" #[]), (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField this "UFOImageArray") (JV.int 0)) "getHeight_0" #[])])
    JR.setField this "BombResourceArray" (&lt;- JR.arrayOf "L" #[(&lt;- JR.getField (&lt;- JR.getField this "gdResources") "BOMB")])
    let mut l_BombImage0 : JV := (&lt;- JR.call (&lt;- JR.getField this "imageCache") "getWithKey_1" #[(&lt;- JR.aget (&lt;- JR.getField this "BombResourceArray") (JV.int 0))])
    JR.setField this "BombImageArray" (&lt;- JR.arrayOf "L" #[l_BombImage0])
    let _ := (&lt;- JR.call l_hashTable "put_2" #[(&lt;- JR.getField (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "BOMB_IMAGE_ARRAY_NAME"), (&lt;- JR.getField this "BombImageArray")])
    JR.setField this "BombRectangle" (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.getField l_pointFactory "ZERO_ZERO"), (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField this "BombImageArray") (JV.int 0)) "getWidth_0" #[]), (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField this "BombImageArray") (JV.int 0)) "getHeight_0" #[])])
    JR.setField this "CountRectangle" (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.getField l_pointFactory "ZERO_ZERO"), (JV.int 0), (JV.int 0)])
    JR.setField this "BombTextNUMRectangle" (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.getField l_pointFactory "ZERO_ZERO"), (JV.int 0), (JV.int 0)])
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>    JR.setField this "BaseResourceArray" (&lt;- JR.arrayOf "L" #[(&lt;- JR.getField (&lt;- JR.getField this "gdResources") "BASE")])
    let mut l_BaseImage0 : JV := (&lt;- JR.call (&lt;- JR.getField this "imageCache") "getWithKey_1" #[(&lt;- JR.aget (&lt;- JR.getField this "BaseResourceArray") (JV.int 0))])
    JR.setField this "BaseImageArray" (&lt;- JR.arrayOf "L" #[l_BaseImage0])
    let _ := (&lt;- JR.call l_hashTable "put_2" #[(&lt;- JR.getField (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "BASE_IMAGE_ARRAY_NAME"), (&lt;- JR.getField this "BaseImageArray")])
    JR.setField this "BaseRectangle" (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.getField l_pointFactory "ZERO_ZERO"), (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField this "BaseImageArray") (JV.int 0)) "getWidth_0" #[]), (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField this "BaseImageArray") (JV.int 0)) "getHeight_0" #[])])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "EnemyImageArrayList") "add_1" #[(&lt;- JR.getField this "Invader1ImageArray")])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "EnemyImageArrayList") "add_1" #[(&lt;- JR.getField this "Invader2ImageArray")])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "EnemyImageArrayList") "add_1" #[(&lt;- JR.getField this "Invader3ImageArray")])
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationImageResources",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationImageResources",
    super := "SpecialAnimation",
    interfaces := #[],
    isInterface := false,
    fields := #[("imageCopyUtil", JV.null), ("imageScaleUtil", JV.null), ("imageCache", JV.null), ("gdResources", JV.null), ("platformAssetManager", JV.null), ("animationInterfaceFactoryInterfaceFactory", JV.null), ("EnemyImageArrayList", JV.null), ("Invader1Rectangle", JV.null), ("Invader1ImageArray", JV.null), ("Invader1ResourceArray", JV.null), ("Invader2Rectangle", JV.null), ("Invader2ImageArray", JV.null), ("Invader2ResourceArray", JV.null), ("Invader3Rectangle", JV.null), ("Invader3ImageArray", JV.null), ("Invader3ResourceArray", JV.null), ("ShipRectangle", JV.null), ("ShipImageArray", JV.null), ("ShipResourceArray", JV.null), ("BackgroundRectangle", JV.null), ("BackgroundImageArray", JV.null), ("BackgroundResourceArray", JV.null), ("BulletRectangle", JV.null), ("BulletImageArray", JV.null), ("BulletResourceArray", JV.null), ("LeftRectangle", JV.null), ("LeftImageArray", JV.null), ("LeftResourceArray", JV.null), ("RightRectangle", JV.null), ("RightImageArray", JV.null), ("RightResourceArray", JV.null), ("FireRectangle", JV.null), ("FireImageArray", JV.null), ("FireResourceArray", JV.null), ("ScoreTEXTRectangle", JV.null), ("ScoreNUMRectangle", JV.null), ("UFORectangle", JV.null), ("UFOImageArray", JV.null), ("UFOResourceArray", JV.null), ("BombRectangle", JV.null), ("BombImageArray", JV.null), ("BombResourceArray", JV.null), ("CountRectangle", JV.null), ("BombTextNUMRectangle", JV.null), ("BaseRectangle", JV.null), ("BaseImageArray", JV.null), ("BaseResourceArray", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstanceOrCreate_0", #[], true, m_getInstanceOrCreate_0), 
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getEnemyWidth_1", #["int"], false, m_getEnemyWidth_1), 
        ("getEnemyHeight_1", #["int"], false, m_getEnemyHeight_1), 
        ("Invader1Width_1", #["int"], false, m_Invader1Width_1), 
        ("Invader1Height_1", #["int"], false, m_Invader1Height_1), 
        ("Invader2Width_1", #["int"], false, m_Invader2Width_1), 
        ("Invader2Height_1", #["int"], false, m_Invader2Height_1), 
        ("Invader3Width_1", #["int"], false, m_Invader3Width_1), 
        ("Invader3Height_1", #["int"], false, m_Invader3Height_1), 
        ("ShipWidth_1", #["int"], false, m_ShipWidth_1), 
        ("ShipHeight_1", #["int"], false, m_ShipHeight_1), 
        ("BackgroundWidth_1", #["int"], false, m_BackgroundWidth_1), 
        ("BackgroundHeight_1", #["int"], false, m_BackgroundHeight_1), 
        ("BulletWidth_1", #["int"], false, m_BulletWidth_1), 
        ("BulletHeight_1", #["int"], false, m_BulletHeight_1), 
        ("LeftWidth_1", #["int"], false, m_LeftWidth_1), 
        ("LeftHeight_1", #["int"], false, m_LeftHeight_1), 
        ("RightWidth_1", #["int"], false, m_RightWidth_1), 
        ("RightHeight_1", #["int"], false, m_RightHeight_1), 
        ("FireWidth_1", #["int"], false, m_FireWidth_1), 
        ("FireHeight_1", #["int"], false, m_FireHeight_1), 
        ("UFOWidth_1", #["int"], false, m_UFOWidth_1), 
        ("UFOHeight_1", #["int"], false, m_UFOHeight_1), 
        ("BombWidth_1", #["int"], false, m_BombWidth_1), 
        ("BombHeight_1", #["int"], false, m_BombHeight_1), 
        ("BaseWidth_1", #["int"], false, m_BaseWidth_1), 
        ("BaseHeight_1", #["int"], false, m_BaseHeight_1), 
        ("validateSprites_3", #["String", "StringArr", "ImageArr"], false, m_validateSprites_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationImageResources


</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD1SpecialAnimationImageResources

def jfields (this : JV) : JM JV := do
    JR.setField this "imageCopyUtil" (&lt;- JR.callStatic "ImageCopyUtil" "getInstance_0" #[])
    JR.setField this "imageScaleUtil" (&lt;- JR.callStatic "ImageScaleUtil" "getInstance_0" #[])
    JR.setField this "imageCache" (&lt;- JR.callStatic "ImageCacheFactory" "getInstance_0" #[])
    JR.setField this "gdResources" (&lt;- JR.callStatic "GDResources" "getInstance_0" #[])
    JR.setField this "platformAssetManager" (&lt;- JR.callStatic "PlatformAssetManager" "getInstance_0" #[])
    JR.setField this "animationInterfaceFactoryInterfaceFactory" (&lt;- JR.callStatic "GD1SpecialAnimationResources" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GD1SpecialAnimationImageResources" "instance" (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstanceOrCreate_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (&lt;- JR.eq (&lt;- JR.getStatic "GD1SpecialAnimationImageResources" "instance") (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "GD1SpecialAnimationImageResources" "instance" (&lt;- JR.new "GD1SpecialAnimationImageResources" #[])
        pure ()
    return (&lt;- JR.getStatic "GD1SpecialAnimationImageResources" "instance")


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (&lt;- JR.getStatic "GD1SpecialAnimationImageResources" "instance")


def m_BackgroundWidth_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField this "BackgroundImageArray") l_index) "getWidth_0" #[]))


def m_BackgroundHeight_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField this "BackgroundImageArray") l_index) "getHeight_0" #[]))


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
                let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimationImageResources" "logUtil") "put_4" #[(&lt;- JR.call (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call (&lt;- JR.new "StringMaker" #[]) "appendint_1" #[l_index]) "append_1" #[l_name]) "appendint_1" #[(&lt;- JR.call l_image "getWidth_0" #[])]) "append_1" #[(&lt;- JR.getField l_commonSeps "COLON")]) "appendint_1" #[(&lt;- JR.call l_image "getHeight_0" #[])]) "toString_0" #[]), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationImageResources" "commonStrings") "PROCESS"), (&lt;- JR.new "Exception" #[])])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "SpecialAnimation" this #[(&lt;- JR.callStatic "AnimationBehavior" "getInstance_0" #[])]
    let _ &lt;- jfields this
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimationImageResources" "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationImageResources" "commonStrings") "CONSTRUCTOR"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationImageResources" "commonStrings") "CONSTRUCTOR")])
    let mut l_pointFactory : JV := (&lt;- JR.callStatic "PointFactory" "getInstance_0" #[])
    let mut l_hashTable : JV := (&lt;- JR.call (&lt;- JR.getField this "imageCache") "getHashtableP_0" #[])
    let mut l_scale : JV := (JR.asF (&lt;- JR.getField (&lt;- JR.callStatic "GD1LayoutUtil" "getInstance_0" #[]) "scale"))
    let mut l_scaleLayout : JV := (JR.asI (JV.int 1))
    let mut l_scaleTouchButtons : JV := (JR.asF (&lt;- JR.call (&lt;- JR.callStatic "GDConfig" "getInstance_0" #[]) "getGameScale_3" #[(JV.float 1.0), (JV.float 1.0), (JV.float 1.0)]))
    let mut l_size : JV := (JR.asI (JV.int 0))
    JR.setField this "BackgroundResourceArray" (&lt;- JR.arrayOf "L" #[(&lt;- JR.getField (&lt;- JR.getField this "gdResources") "BG_2")])
    let mut l_BackgroundImage0 : JV := (&lt;- JR.call (&lt;- JR.getField this "imageCache") "getWithKey_1" #[(&lt;- JR.aget (&lt;- JR.getField this "BackgroundResourceArray") (JV.int 0))])
    JR.setField this "BackgroundImageArray" (&lt;- JR.arrayOf "L" #[l_BackgroundImage0])
    let _ := (&lt;- JR.call l_hashTable "put_2" #[(&lt;- JR.getField (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "BACKGROUND_IMAGE_ARRAY_NAME"), (&lt;- JR.getField this "BackgroundImageArray")])
    JR.setField this "BackgroundRectangle" (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.getField l_pointFactory "ZERO_ZERO"), (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField this "BackgroundImageArray") (JV.int 0)) "getWidth_0" #[]), (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField this "BackgroundImageArray") (JV.int 0)) "getHeight_0" #[])])
    JR.setField this "TitleRectangle" (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.getField l_pointFactory "ZERO_ZERO"), (JV.int 0), (JV.int 0)])
    JR.setField this "Instruction1Rectangle" (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.getField l_pointFactory "ZERO_ZERO"), (JV.int 0), (JV.int 0)])
    JR.setField this "Instruction2Rectangle" (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.getField l_pointFactory "ZERO_ZERO"), (JV.int 0), (JV.int 0)])
    JR.setField this "Instruction1bRectangle" (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.getField l_pointFactory "ZERO_ZERO"), (JV.int 0), (JV.int 0)])
    pure this

initialize JR.registerClass {
    name := "GD1SpecialAnimationImageResources",
    javaName := "org.allbinary.game.canvas.GD1SpecialAnimationImageResources",
    super := "SpecialAnimation",
    interfaces := #[],
    isInterface := false,
    fields := #[("imageCopyUtil", JV.null), ("imageScaleUtil", JV.null), ("imageCache", JV.null), ("gdResources", JV.null), ("platformAssetManager", JV.null), ("animationInterfaceFactoryInterfaceFactory", JV.null), ("BackgroundRectangle", JV.null), ("BackgroundImageArray", JV.null), ("BackgroundResourceArray", JV.null), ("TitleRectangle", JV.null), ("Instruction1Rectangle", JV.null), ("Instruction2Rectangle", JV.null), ("Instruction1bRectangle", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstanceOrCreate_0", #[], true, m_getInstanceOrCreate_0), 
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("BackgroundWidth_1", #["int"], false, m_BackgroundWidth_1), 
        ("BackgroundHeight_1", #["int"], false, m_BackgroundHeight_1), 
        ("validateSprites_3", #["String", "StringArr", "ImageArr"], false, m_validateSprites_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD1SpecialAnimationImageResources


</xsl:text>
</xsl:template>
</xsl:stylesheet>
