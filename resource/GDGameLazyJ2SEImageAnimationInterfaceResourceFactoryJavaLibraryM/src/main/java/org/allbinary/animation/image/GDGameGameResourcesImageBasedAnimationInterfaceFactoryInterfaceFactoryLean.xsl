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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.animation.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "stringUtil" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "pointFactory" (&lt;- JR.callStatic "PointFactory" "getInstance_0" #[])
    JR.setField this "specialAnimationResources" (&lt;- JR.callStatic "GD0SpecialAnimationResources" "getInstance_0" #[])
    JR.setField this "scale" (JR.asF (&lt;- JR.getField (&lt;- JR.callStatic "GD0LayoutUtil" "getInstance_0" #[]) "scale"))
    JR.setField this "halfScale" (JR.asF (&lt;- JR.div ((&lt;- JR.getField this "scale")) (JV.float 2.0)))
    JR.setField this "scaleTouchButtons" (JR.asF (JV.float 1.0))
    JR.setField this "animationScale" (JR.asI (JV.int 1))
    JR.setField this "NaN" (JR.asI (JV.int 0))
    JR.setField this "angleIncrement" (JR.asS (JV.int 1))
    JR.setField this "sequenceArray" (&lt;- JR.arrayOf "I" #[(JV.int (-1))])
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
    if JR.truth (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "isInitialized_0" #[]) then
        return JV.null
    try
        let mut l_gameTickDisplayInfoSingleton : JV := (&lt;- JR.callStatic "GameTickDisplayInfoSingleton" "getInstance_0" #[])
        let _ := (&lt;- JR.call this "addInvader1SpriteAnimations_1" #[l_imageCache])
        let _ := (&lt;- JR.call this "addInvader2SpriteAnimations_1" #[l_imageCache])
        let _ := (&lt;- JR.call this "addInvader3SpriteAnimations_1" #[l_imageCache])
        let _ := (&lt;- JR.call this "addShipSpriteAnimations_1" #[l_imageCache])
        let _ := (&lt;- JR.call this "addBackgroundSpriteAnimations_1" #[l_imageCache])
        let _ := (&lt;- JR.call this "addBulletSpriteAnimations_1" #[l_imageCache])
        let _ := (&lt;- JR.call this "addLeftSpriteAnimations_1" #[l_imageCache])
        let _ := (&lt;- JR.call this "addRightSpriteAnimations_1" #[l_imageCache])
        let _ := (&lt;- JR.call this "addFireSpriteAnimations_1" #[l_imageCache])
        let _ := (&lt;- JR.call this "addScoreTEXTTextObjectAnimations_1" #[l_imageCache])
        let _ := (&lt;- JR.call this "addScoreNUMTextObjectAnimations_1" #[l_imageCache])
        let _ := (&lt;- JR.call this "addUFOSpriteAnimations_1" #[l_imageCache])
        let _ := (&lt;- JR.call this "addBombSpriteAnimations_1" #[l_imageCache])
        let _ := (&lt;- JR.call this "addCountTextObjectAnimations_1" #[l_imageCache])
        let _ := (&lt;- JR.call this "addBombTextNUMTextObjectAnimations_1" #[l_imageCache])
        let _ := (&lt;- JR.call this "addBaseSpriteAnimations_1" #[l_imageCache])
        let _ := (&lt;- JR.call (&lt;- JR.new "GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" #[(&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "getHashtable_0" #[]), (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "getRectangleHashtable_0" #[]), (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "getRectangleArrayOfArraysHashtable_0" #[])]) "init_1" #[(JV.int (-1))])
        pure ()
    catch jex0 =&gt;
        if (&lt;- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "commonStrings") "EXCEPTION"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "commonStrings") "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex0
    let _ := (&lt;- JR.callSuper "BaseResourceAnimationInterfaceFactoryInterfaceFactory" this "init_1" #[l_level])
    pure JV.null


def m_addInvader1SpriteAnimations_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageCache : JV := (JR.arg jargs 0)
    let mut l_Invader1ImageArray : JV := (&lt;- JR.call (&lt;- JR.call l_imageCache "getHashtableP_0" #[]) "get_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "INVADER1_IMAGE_ARRAY_NAME")])
    if JR.truth (&lt;- JR.eq l_Invader1ImageArray JV.null) then
        throw (&lt;- JR.new "Exception" #[(JV.str "Invader1ImageArray was null (This happens 1 time during the initial loading)")])
    else
        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "logUtil") "putF_3" #[(JV.str "Invader1ImageArray found"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "commonStrings") "INIT")])
        pure ()
    let mut l_Invader1AnimationInterfaceFactoryInterfaceArray : JV := (&lt;- JR.arrayOf "L" #[(&lt;- JR.new "LazyImageRotationAnimationFactory" #[(JV.int 1), (JV.int 0), (&lt;- JR.new "AllBinaryJ2SEImageRotationAnimationFactory" #[(&lt;- JR.aget l_Invader1ImageArray (JV.int 0)), (&lt;- JR.call (&lt;- JR.aget l_Invader1ImageArray (JV.int 0)) "getWidth_0" #[]), (&lt;- JR.call (&lt;- JR.aget l_Invader1ImageArray (JV.int 0)) "getHeight_0" #[]), (&lt;- JR.getField this "angleIncrement"), (&lt;- JR.new "IndexedAnimationBehaviorFactory" #[(JV.int (-1)), (JV.int 1000)]), (JV.bool true)])])])
    let mut l_Invader1ProceduralAnimationInterfaceFactoryInterfaceArray : JV := (&lt;- JR.newArray "L" 1 #[(JV.int 0)])
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "add_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "INVADER1_ANIMATION_NAME"), (&lt;- JR.new "AnimationInterfaceFactoryInterfaceComposite" #[l_Invader1AnimationInterfaceFactoryInterfaceArray])])
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "add_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "INVADER1_PROCEDURAL_ANIMATION_NAME"), (&lt;- JR.new "BaseAnimationInterfaceFactoryInterfaceComposite" #[l_Invader1ProceduralAnimationInterfaceFactoryInterfaceArray])])
    let mut l_Invader1LayerInfo : JV := (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.call (&lt;- JR.getField this "pointFactory") "createXY_2" #[(JV.int 0), (JV.int 0)]), (&lt;- JR.call (&lt;- JR.aget l_Invader1ImageArray (JV.int 0)) "getHeight_0" #[]), (&lt;- JR.call (&lt;- JR.aget l_Invader1ImageArray (JV.int 0)) "getHeight_0" #[])])
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "addRectangle_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "INVADER1_RECTANGLE_NAME"), l_Invader1LayerInfo])
    pure JV.null


def m_addInvader2SpriteAnimations_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageCache : JV := (JR.arg jargs 0)
    let mut l_Invader2ImageArray : JV := (&lt;- JR.call (&lt;- JR.call l_imageCache "getHashtableP_0" #[]) "get_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "INVADER2_IMAGE_ARRAY_NAME")])
    if JR.truth (&lt;- JR.eq l_Invader2ImageArray JV.null) then
        throw (&lt;- JR.new "Exception" #[(JV.str "Invader2ImageArray was null (This happens 1 time during the initial loading)")])
    else
        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "logUtil") "putF_3" #[(JV.str "Invader2ImageArray found"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "commonStrings") "INIT")])
        pure ()
    let mut l_Invader2AnimationInterfaceFactoryInterfaceArray : JV := (&lt;- JR.arrayOf "L" #[(&lt;- JR.new "LazyImageRotationAnimationFactory" #[(JV.int 1), (JV.int 1), (&lt;- JR.new "AllBinaryJ2SEImageRotationAnimationFactory" #[(&lt;- JR.aget l_Invader2ImageArray (JV.int 0)), (&lt;- JR.call (&lt;- JR.aget l_Invader2ImageArray (JV.int 0)) "getWidth_0" #[]), (&lt;- JR.call (&lt;- JR.aget l_Invader2ImageArray (JV.int 0)) "getHeight_0" #[]), (&lt;- JR.getField this "angleIncrement"), (&lt;- JR.new "IndexedAnimationBehaviorFactory" #[(JV.int 1), (JV.int 1000)]), (JV.bool true)])])])
    let mut l_Invader2ProceduralAnimationInterfaceFactoryInterfaceArray : JV := (&lt;- JR.newArray "L" 1 #[(JV.int 0)])
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "add_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "INVADER2_ANIMATION_NAME"), (&lt;- JR.new "AnimationInterfaceFactoryInterfaceComposite" #[l_Invader2AnimationInterfaceFactoryInterfaceArray])])
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "add_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "INVADER2_PROCEDURAL_ANIMATION_NAME"), (&lt;- JR.new "BaseAnimationInterfaceFactoryInterfaceComposite" #[l_Invader2ProceduralAnimationInterfaceFactoryInterfaceArray])])
    let mut l_Invader2LayerInfo : JV := (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.call (&lt;- JR.getField this "pointFactory") "createXY_2" #[(JV.int 0), (JV.int 0)]), (&lt;- JR.call (&lt;- JR.aget l_Invader2ImageArray (JV.int 0)) "getHeight_0" #[]), (&lt;- JR.call (&lt;- JR.aget l_Invader2ImageArray (JV.int 0)) "getHeight_0" #[])])
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "addRectangle_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "INVADER2_RECTANGLE_NAME"), l_Invader2LayerInfo])
    let mut l_rectangleArrayOfArrays : JV := (&lt;- JR.newArray "L" 2 #[(JV.int 1), (JV.int 360)])
    let mut l_hackScale : JV := (JR.asF (&lt;- JR.getField this "scale"))
    let mut l_Invader21CollisionMask : JV := (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.call (&lt;- JR.getField this "pointFactory") "createXY_2" #[(JR.toI ((&lt;- JR.mul (JV.float 0.0) l_hackScale))), (JR.toI ((&lt;- JR.mul (JV.float 0.0) l_hackScale)))]), (JR.toI ((&lt;- JR.mul (JR.toF ((&lt;- JR.sub (JV.int 48) (JV.int 0)))) l_hackScale))), (JR.toI ((&lt;- JR.mul (JR.toF ((&lt;- JR.sub (JV.int 48) (JV.int 0)))) l_hackScale)))])
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    if true then
        let mut l_index2 : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index2 (JV.int 1))) then break
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (&lt;- JR.lt l_index (JV.int 360))) then break
                    JR.aset (&lt;- JR.aget l_rectangleArrayOfArrays l_index2) l_index l_Invader21CollisionMask
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            l_index2 := (JR.inc l_index2)
            pure ()
        pure ()
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "addRectangleArrayOfArrays_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "INVADER2_ANIMATION_NAME"), l_rectangleArrayOfArrays])
    pure JV.null


def m_addInvader3SpriteAnimations_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageCache : JV := (JR.arg jargs 0)
    let mut l_Invader3ImageArray : JV := (&lt;- JR.call (&lt;- JR.call l_imageCache "getHashtableP_0" #[]) "get_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "INVADER3_IMAGE_ARRAY_NAME")])
    if JR.truth (&lt;- JR.eq l_Invader3ImageArray JV.null) then
        throw (&lt;- JR.new "Exception" #[(JV.str "Invader3ImageArray was null (This happens 1 time during the initial loading)")])
    else
        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "logUtil") "putF_3" #[(JV.str "Invader3ImageArray found"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "commonStrings") "INIT")])
        pure ()
    let mut l_Invader3AnimationInterfaceFactoryInterfaceArray : JV := (&lt;- JR.arrayOf "L" #[(&lt;- JR.new "LazyImageRotationAnimationFactory" #[(JV.int 1), (JV.int 2), (&lt;- JR.new "AllBinaryJ2SEImageRotationAnimationFactory" #[(&lt;- JR.aget l_Invader3ImageArray (JV.int 0)), (&lt;- JR.call (&lt;- JR.aget l_Invader3ImageArray (JV.int 0)) "getWidth_0" #[]), (&lt;- JR.call (&lt;- JR.aget l_Invader3ImageArray (JV.int 0)) "getHeight_0" #[]), (&lt;- JR.getField this "angleIncrement"), (&lt;- JR.new "IndexedAnimationBehaviorFactory" #[(JV.int 1), (JV.int 1000)]), (JV.bool true)])])])
    let mut l_Invader3ProceduralAnimationInterfaceFactoryInterfaceArray : JV := (&lt;- JR.newArray "L" 1 #[(JV.int 0)])
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "add_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "INVADER3_ANIMATION_NAME"), (&lt;- JR.new "AnimationInterfaceFactoryInterfaceComposite" #[l_Invader3AnimationInterfaceFactoryInterfaceArray])])
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "add_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "INVADER3_PROCEDURAL_ANIMATION_NAME"), (&lt;- JR.new "BaseAnimationInterfaceFactoryInterfaceComposite" #[l_Invader3ProceduralAnimationInterfaceFactoryInterfaceArray])])
    let mut l_Invader3LayerInfo : JV := (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.call (&lt;- JR.getField this "pointFactory") "createXY_2" #[(JV.int 0), (JV.int 0)]), (&lt;- JR.call (&lt;- JR.aget l_Invader3ImageArray (JV.int 0)) "getHeight_0" #[]), (&lt;- JR.call (&lt;- JR.aget l_Invader3ImageArray (JV.int 0)) "getHeight_0" #[])])
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "addRectangle_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "INVADER3_RECTANGLE_NAME"), l_Invader3LayerInfo])
    let mut l_rectangleArrayOfArrays : JV := (&lt;- JR.newArray "L" 2 #[(JV.int 1), (JV.int 360)])
    let mut l_hackScale : JV := (JR.asF (&lt;- JR.getField this "scale"))
    let mut l_Invader31CollisionMask : JV := (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.call (&lt;- JR.getField this "pointFactory") "createXY_2" #[(JR.toI ((&lt;- JR.mul (JV.float 0.0) l_hackScale))), (JR.toI ((&lt;- JR.mul (JV.float 0.0) l_hackScale)))]), (JR.toI ((&lt;- JR.mul (JR.toF ((&lt;- JR.sub (JV.int 48) (JV.int 0)))) l_hackScale))), (JR.toI ((&lt;- JR.mul (JR.toF ((&lt;- JR.sub (JV.int 48) (JV.int 0)))) l_hackScale)))])
    if true then
        let mut l_index2 : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index2 (JV.int 1))) then break
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (&lt;- JR.lt l_index (JV.int 360))) then break
                    JR.aset (&lt;- JR.aget l_rectangleArrayOfArrays l_index2) l_index l_Invader31CollisionMask
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            l_index2 := (JR.inc l_index2)
            pure ()
        pure ()
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "addRectangleArrayOfArrays_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "INVADER3_ANIMATION_NAME"), l_rectangleArrayOfArrays])
    pure JV.null


def m_addShipSpriteAnimations_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageCache : JV := (JR.arg jargs 0)
    let mut l_ShipImageArray : JV := (&lt;- JR.call (&lt;- JR.call l_imageCache "getHashtableP_0" #[]) "get_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "SHIP_IMAGE_ARRAY_NAME")])
    if JR.truth (&lt;- JR.eq l_ShipImageArray JV.null) then
        throw (&lt;- JR.new "Exception" #[(JV.str "ShipImageArray was null (This happens 1 time during the initial loading)")])
    else
        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "logUtil") "putF_3" #[(JV.str "ShipImageArray found"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "commonStrings") "INIT")])
        pure ()
    let mut l_ShipAnimationInterfaceFactoryInterfaceArray : JV := (&lt;- JR.arrayOf "L" #[(&lt;- JR.new "LazyImageRotationAnimationFactory" #[(JV.int 1), (JV.int 3), (&lt;- JR.new "AllBinaryJ2SEImageRotationAnimationFactory" #[(&lt;- JR.aget l_ShipImageArray (JV.int 0)), (&lt;- JR.call (&lt;- JR.aget l_ShipImageArray (JV.int 0)) "getWidth_0" #[]), (&lt;- JR.call (&lt;- JR.aget l_ShipImageArray (JV.int 0)) "getHeight_0" #[]), (&lt;- JR.getField this "angleIncrement"), (&lt;- JR.new "IndexedAnimationBehaviorFactory" #[(JV.int 1), (JV.int 1000)]), (JV.bool true)])])])
    let mut l_ShipProceduralAnimationInterfaceFactoryInterfaceArray : JV := (&lt;- JR.newArray "L" 1 #[(JV.int 0)])
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "add_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "SHIP_ANIMATION_NAME"), (&lt;- JR.new "AnimationInterfaceFactoryInterfaceComposite" #[l_ShipAnimationInterfaceFactoryInterfaceArray])])
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "add_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "SHIP_PROCEDURAL_ANIMATION_NAME"), (&lt;- JR.new "BaseAnimationInterfaceFactoryInterfaceComposite" #[l_ShipProceduralAnimationInterfaceFactoryInterfaceArray])])
    let mut l_ShipLayerInfo : JV := (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.call (&lt;- JR.getField this "pointFactory") "createXY_2" #[(JV.int 0), (JV.int 0)]), (&lt;- JR.call (&lt;- JR.aget l_ShipImageArray (JV.int 0)) "getWidth_0" #[]), (&lt;- JR.call (&lt;- JR.aget l_ShipImageArray (JV.int 0)) "getHeight_0" #[])])
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "addRectangle_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "SHIP_RECTANGLE_NAME"), l_ShipLayerInfo])
    pure JV.null


def m_addBackgroundSpriteAnimations_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageCache : JV := (JR.arg jargs 0)
    let mut l_BackgroundImageArray : JV := (&lt;- JR.call (&lt;- JR.call l_imageCache "getHashtableP_0" #[]) "get_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "BACKGROUND_IMAGE_ARRAY_NAME")])
    if JR.truth (&lt;- JR.eq l_BackgroundImageArray JV.null) then
        throw (&lt;- JR.new "Exception" #[(JV.str "BackgroundImageArray was null (This happens 1 time during the initial loading)")])
    else
        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "logUtil") "putF_3" #[(JV.str "BackgroundImageArray found"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "commonStrings") "INIT")])
        pure ()
    let mut l_BackgroundAnimationInterfaceFactoryInterfaceArray : JV := (&lt;- JR.arrayOf "L" #[(&lt;- JR.newWith "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_jAnon1" this #[] #[(JV.int 1), (JV.int 4), (&lt;- JR.new "AllBinaryJ2SEImageRotationAnimationFactory" #[(&lt;- JR.aget l_BackgroundImageArray (JV.int 0)), (&lt;- JR.call (&lt;- JR.aget l_BackgroundImageArray (JV.int 0)) "getWidth_0" #[]), (&lt;- JR.call (&lt;- JR.aget l_BackgroundImageArray (JV.int 0)) "getHeight_0" #[]), (&lt;- JR.getField this "angleIncrement"), (&lt;- JR.new "IndexedAnimationBehaviorFactory" #[(JV.int 1), (JV.int 1000)]), (JV.bool true)])])])
    let mut l_BackgroundProceduralAnimationInterfaceFactoryInterfaceArray : JV := (&lt;- JR.newArray "L" 1 #[(JV.int 0)])
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "add_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "BACKGROUND_ANIMATION_NAME"), (&lt;- JR.new "AnimationInterfaceFactoryInterfaceComposite" #[l_BackgroundAnimationInterfaceFactoryInterfaceArray])])
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "add_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "BACKGROUND_PROCEDURAL_ANIMATION_NAME"), (&lt;- JR.new "BaseAnimationInterfaceFactoryInterfaceComposite" #[l_BackgroundProceduralAnimationInterfaceFactoryInterfaceArray])])
    let mut l_BackgroundLayerInfo : JV := (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.call (&lt;- JR.getField this "pointFactory") "createXY_2" #[(JV.int 0), (JV.int 0)]), (JV.int 1000), (JV.int 600)])
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "addRectangle_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "BACKGROUND_RECTANGLE_NAME"), l_BackgroundLayerInfo])
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>    let mut l_rectangleArrayOfArrays : JV := (&lt;- JR.newArray "L" 2 #[(JV.int 1), (JV.int 360)])
    let mut l_autoScale : JV := (JR.asF (JV.float 1.0))
    let mut l_newX : JV := (JR.asF (&lt;- JR.div ((&lt;- JR.sub (&lt;- JR.mul (JR.toF (&lt;- JR.call l_BackgroundLayerInfo "getWidth_0" #[])) (JV.float 1.44)) (JR.toF (&lt;- JR.call l_BackgroundLayerInfo "getWidth_0" #[])))) (JV.float 2.0)))
    let mut l_newY : JV := (JR.asF (&lt;- JR.div ((&lt;- JR.sub (&lt;- JR.mul (JR.toF (&lt;- JR.call l_BackgroundLayerInfo "getHeight_0" #[])) (JV.float 1.44)) (JR.toF (&lt;- JR.call l_BackgroundLayerInfo "getHeight_0" #[])))) (JV.float 2.0)))
    let mut l_BackgroundRotationCollisionMask : JV := (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.call (&lt;- JR.getField this "pointFactory") "createXY_2" #[(JR.toI ((&lt;- JR.mul (&lt;- JR.mul l_newX (JV.float 3.0)) l_autoScale))), (JR.toI ((&lt;- JR.mul (&lt;- JR.mul l_newY (JV.float 3.0)) l_autoScale)))]), (JR.toI ((&lt;- JR.mul (JR.toF (&lt;- JR.mul (&lt;- JR.call l_BackgroundLayerInfo "getWidth_0" #[]) (JV.int 3))) l_autoScale))), (JR.toI ((&lt;- JR.mul (JR.toF (&lt;- JR.mul (&lt;- JR.call l_BackgroundLayerInfo "getHeight_0" #[]) (JV.int 3))) l_autoScale)))])
    if true then
        let mut l_index2 : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index2 (JV.int 1))) then break
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (&lt;- JR.lt l_index (JV.int 360))) then break
                    JR.aset (&lt;- JR.aget l_rectangleArrayOfArrays l_index2) l_index l_BackgroundRotationCollisionMask
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            l_index2 := (JR.inc l_index2)
            pure ()
        pure ()
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "addRectangleArrayOfArrays_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "BACKGROUND_ANIMATION_NAME"), l_rectangleArrayOfArrays])
    pure JV.null


def m_addBulletSpriteAnimations_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageCache : JV := (JR.arg jargs 0)
    let mut l_BulletImageArray : JV := (&lt;- JR.call (&lt;- JR.call l_imageCache "getHashtableP_0" #[]) "get_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "BULLET_IMAGE_ARRAY_NAME")])
    if JR.truth (&lt;- JR.eq l_BulletImageArray JV.null) then
        throw (&lt;- JR.new "Exception" #[(JV.str "BulletImageArray was null (This happens 1 time during the initial loading)")])
    else
        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "logUtil") "putF_3" #[(JV.str "BulletImageArray found"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "commonStrings") "INIT")])
        pure ()
    let mut l_BulletAnimationInterfaceFactoryInterfaceArray : JV := (&lt;- JR.arrayOf "L" #[(&lt;- JR.new "LazyImageRotationAnimationFactory" #[(JV.int 1), (JV.int 5), (&lt;- JR.new "AllBinaryJ2SEImageRotationAnimationFactory" #[(&lt;- JR.aget l_BulletImageArray (JV.int 0)), (&lt;- JR.call (&lt;- JR.aget l_BulletImageArray (JV.int 0)) "getWidth_0" #[]), (&lt;- JR.call (&lt;- JR.aget l_BulletImageArray (JV.int 0)) "getHeight_0" #[]), (&lt;- JR.getField this "angleIncrement"), (&lt;- JR.new "IndexedAnimationBehaviorFactory" #[(JV.int 1), (JV.int 1000)]), (JV.bool true)])])])
    let mut l_BulletProceduralAnimationInterfaceFactoryInterfaceArray : JV := (&lt;- JR.newArray "L" 1 #[(JV.int 0)])
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "add_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "BULLET_ANIMATION_NAME"), (&lt;- JR.new "AnimationInterfaceFactoryInterfaceComposite" #[l_BulletAnimationInterfaceFactoryInterfaceArray])])
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "add_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "BULLET_PROCEDURAL_ANIMATION_NAME"), (&lt;- JR.new "BaseAnimationInterfaceFactoryInterfaceComposite" #[l_BulletProceduralAnimationInterfaceFactoryInterfaceArray])])
    let mut l_BulletLayerInfo : JV := (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.call (&lt;- JR.getField this "pointFactory") "createXY_2" #[(JV.int 0), (JV.int 0)]), (&lt;- JR.call (&lt;- JR.aget l_BulletImageArray (JV.int 0)) "getHeight_0" #[]), (&lt;- JR.call (&lt;- JR.aget l_BulletImageArray (JV.int 0)) "getHeight_0" #[])])
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "addRectangle_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "BULLET_RECTANGLE_NAME"), l_BulletLayerInfo])
    let mut l_rectangleArrayOfArrays : JV := (&lt;- JR.newArray "L" 2 #[(JV.int 1), (JV.int 360)])
    let mut l_hackScale : JV := (JR.asF (&lt;- JR.getField this "scale"))
    let mut l_Bullet1CollisionMask : JV := (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.call (&lt;- JR.getField this "pointFactory") "createXY_2" #[(JR.toI ((&lt;- JR.mul (JV.float 0.0) l_hackScale))), (JR.toI ((&lt;- JR.mul (JV.float 0.0) l_hackScale)))]), (JR.toI ((&lt;- JR.mul (JR.toF ((&lt;- JR.sub (JV.int 8) (JV.int 0)))) l_hackScale))), (JR.toI ((&lt;- JR.mul (JR.toF ((&lt;- JR.sub (JV.int 8) (JV.int 0)))) l_hackScale)))])
    if true then
        let mut l_index2 : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index2 (JV.int 1))) then break
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (&lt;- JR.lt l_index (JV.int 360))) then break
                    JR.aset (&lt;- JR.aget l_rectangleArrayOfArrays l_index2) l_index l_Bullet1CollisionMask
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            l_index2 := (JR.inc l_index2)
            pure ()
        pure ()
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "addRectangleArrayOfArrays_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "BULLET_ANIMATION_NAME"), l_rectangleArrayOfArrays])
    pure JV.null


def m_addLeftSpriteAnimations_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageCache : JV := (JR.arg jargs 0)
    let mut l_LeftImageArray : JV := (&lt;- JR.call (&lt;- JR.call l_imageCache "getHashtableP_0" #[]) "get_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "LEFT_IMAGE_ARRAY_NAME")])
    if JR.truth (&lt;- JR.eq l_LeftImageArray JV.null) then
        throw (&lt;- JR.new "Exception" #[(JV.str "LeftImageArray was null (This happens 1 time during the initial loading)")])
    else
        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "logUtil") "putF_3" #[(JV.str "LeftImageArray found"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "commonStrings") "INIT")])
        pure ()
    let mut l_LeftAnimationInterfaceFactoryInterfaceArray : JV := (&lt;- JR.arrayOf "L" #[(&lt;- JR.new "LazyImageRotationAnimationFactory" #[(JV.int 1), (JV.int 6), (&lt;- JR.new "AllBinaryJ2SEImageRotationAnimationFactory" #[(&lt;- JR.aget l_LeftImageArray (JV.int 0)), (&lt;- JR.call (&lt;- JR.aget l_LeftImageArray (JV.int 0)) "getWidth_0" #[]), (&lt;- JR.call (&lt;- JR.aget l_LeftImageArray (JV.int 0)) "getHeight_0" #[]), (&lt;- JR.getField this "angleIncrement"), (&lt;- JR.new "IndexedAnimationBehaviorFactory" #[(JV.int 1), (JV.int 1000)]), (JV.bool true)])])])
    let mut l_LeftProceduralAnimationInterfaceFactoryInterfaceArray : JV := (&lt;- JR.newArray "L" 1 #[(JV.int 0)])
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "add_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "LEFT_ANIMATION_NAME"), (&lt;- JR.new "AnimationInterfaceFactoryInterfaceComposite" #[l_LeftAnimationInterfaceFactoryInterfaceArray])])
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "add_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "LEFT_PROCEDURAL_ANIMATION_NAME"), (&lt;- JR.new "BaseAnimationInterfaceFactoryInterfaceComposite" #[l_LeftProceduralAnimationInterfaceFactoryInterfaceArray])])
    let mut l_LeftLayerInfo : JV := (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.call (&lt;- JR.getField this "pointFactory") "createXY_2" #[(JV.int 0), (JV.int 0)]), (JV.int 128), (JV.int 128)])
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "addRectangle_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "LEFT_RECTANGLE_NAME"), l_LeftLayerInfo])
    let mut l_rectangleArrayOfArrays : JV := (&lt;- JR.newArray "L" 2 #[(JV.int 1), (JV.int 360)])
    let mut l_autoScale : JV := (JR.asF (JV.float 1.0))
    let mut l_newX : JV := (JR.asF (&lt;- JR.div ((&lt;- JR.sub (&lt;- JR.mul (JR.toF (&lt;- JR.call l_LeftLayerInfo "getWidth_0" #[])) (JV.float 1.44)) (JR.toF (&lt;- JR.call l_LeftLayerInfo "getWidth_0" #[])))) (JV.float 2.0)))
    let mut l_newY : JV := (JR.asF (&lt;- JR.div ((&lt;- JR.sub (&lt;- JR.mul (JR.toF (&lt;- JR.call l_LeftLayerInfo "getHeight_0" #[])) (JV.float 1.44)) (JR.toF (&lt;- JR.call l_LeftLayerInfo "getHeight_0" #[])))) (JV.float 2.0)))
    let mut l_LeftRotationCollisionMask : JV := (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.call (&lt;- JR.getField this "pointFactory") "createXY_2" #[(JR.toI ((&lt;- JR.mul (&lt;- JR.mul l_newX (JV.float 3.0)) l_autoScale))), (JR.toI ((&lt;- JR.mul (&lt;- JR.mul l_newY (JV.float 3.0)) l_autoScale)))]), (JR.toI ((&lt;- JR.mul (JR.toF (&lt;- JR.mul (&lt;- JR.call l_LeftLayerInfo "getWidth_0" #[]) (JV.int 3))) l_autoScale))), (JR.toI ((&lt;- JR.mul (JR.toF (&lt;- JR.mul (&lt;- JR.call l_LeftLayerInfo "getHeight_0" #[]) (JV.int 3))) l_autoScale)))])
    if true then
        let mut l_index2 : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index2 (JV.int 1))) then break
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (&lt;- JR.lt l_index (JV.int 360))) then break
                    JR.aset (&lt;- JR.aget l_rectangleArrayOfArrays l_index2) l_index l_LeftRotationCollisionMask
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            l_index2 := (JR.inc l_index2)
            pure ()
        pure ()
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "addRectangleArrayOfArrays_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "LEFT_ANIMATION_NAME"), l_rectangleArrayOfArrays])
    pure JV.null


def m_addRightSpriteAnimations_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageCache : JV := (JR.arg jargs 0)
    let mut l_RightImageArray : JV := (&lt;- JR.call (&lt;- JR.call l_imageCache "getHashtableP_0" #[]) "get_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "RIGHT_IMAGE_ARRAY_NAME")])
    if JR.truth (&lt;- JR.eq l_RightImageArray JV.null) then
        throw (&lt;- JR.new "Exception" #[(JV.str "RightImageArray was null (This happens 1 time during the initial loading)")])
    else
        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "logUtil") "putF_3" #[(JV.str "RightImageArray found"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "commonStrings") "INIT")])
        pure ()
    let mut l_RightAnimationInterfaceFactoryInterfaceArray : JV := (&lt;- JR.arrayOf "L" #[(&lt;- JR.new "LazyImageRotationAnimationFactory" #[(JV.int 1), (JV.int 7), (&lt;- JR.new "AllBinaryJ2SEImageRotationAnimationFactory" #[(&lt;- JR.aget l_RightImageArray (JV.int 0)), (&lt;- JR.call (&lt;- JR.aget l_RightImageArray (JV.int 0)) "getWidth_0" #[]), (&lt;- JR.call (&lt;- JR.aget l_RightImageArray (JV.int 0)) "getHeight_0" #[]), (&lt;- JR.getField this "angleIncrement"), (&lt;- JR.new "IndexedAnimationBehaviorFactory" #[(JV.int 1), (JV.int 1000)]), (JV.bool true)])])])
    let mut l_RightProceduralAnimationInterfaceFactoryInterfaceArray : JV := (&lt;- JR.newArray "L" 1 #[(JV.int 0)])
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "add_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "RIGHT_ANIMATION_NAME"), (&lt;- JR.new "AnimationInterfaceFactoryInterfaceComposite" #[l_RightAnimationInterfaceFactoryInterfaceArray])])
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "add_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "RIGHT_PROCEDURAL_ANIMATION_NAME"), (&lt;- JR.new "BaseAnimationInterfaceFactoryInterfaceComposite" #[l_RightProceduralAnimationInterfaceFactoryInterfaceArray])])
    let mut l_RightLayerInfo : JV := (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.call (&lt;- JR.getField this "pointFactory") "createXY_2" #[(JV.int 0), (JV.int 0)]), (JV.int 128), (JV.int 128)])
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "addRectangle_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "RIGHT_RECTANGLE_NAME"), l_RightLayerInfo])
    let mut l_rectangleArrayOfArrays : JV := (&lt;- JR.newArray "L" 2 #[(JV.int 1), (JV.int 360)])
    let mut l_hackScale : JV := (JR.asF (&lt;- JR.getField this "scale"))
    let mut l_Right1CollisionMask : JV := (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.call (&lt;- JR.getField this "pointFactory") "createXY_2" #[(JR.toI ((&lt;- JR.mul (JV.float 0.0) l_hackScale))), (JR.toI ((&lt;- JR.mul (JV.float 0.0) l_hackScale)))]), (JR.toI ((&lt;- JR.mul (JR.toF ((&lt;- JR.sub (JV.int 512) (JV.int 0)))) l_hackScale))), (JR.toI ((&lt;- JR.mul (JR.toF ((&lt;- JR.sub (JV.int 512) (JV.int 0)))) l_hackScale)))])
    if true then
        let mut l_index2 : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index2 (JV.int 1))) then break
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (&lt;- JR.lt l_index (JV.int 360))) then break
                    JR.aset (&lt;- JR.aget l_rectangleArrayOfArrays l_index2) l_index l_Right1CollisionMask
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            l_index2 := (JR.inc l_index2)
            pure ()
        pure ()
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "addRectangleArrayOfArrays_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "RIGHT_ANIMATION_NAME"), l_rectangleArrayOfArrays])
    pure JV.null


def m_addFireSpriteAnimations_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageCache : JV := (JR.arg jargs 0)
    let mut l_FireImageArray : JV := (&lt;- JR.call (&lt;- JR.call l_imageCache "getHashtableP_0" #[]) "get_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "FIRE_IMAGE_ARRAY_NAME")])
    if JR.truth (&lt;- JR.eq l_FireImageArray JV.null) then
        throw (&lt;- JR.new "Exception" #[(JV.str "FireImageArray was null (This happens 1 time during the initial loading)")])
    else
        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "logUtil") "putF_3" #[(JV.str "FireImageArray found"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "commonStrings") "INIT")])
        pure ()
    let mut l_FireAnimationInterfaceFactoryInterfaceArray : JV := (&lt;- JR.arrayOf "L" #[(&lt;- JR.new "LazyImageRotationAnimationFactory" #[(JV.int 1), (JV.int 8), (&lt;- JR.new "AllBinaryJ2SEImageRotationAnimationFactory" #[(&lt;- JR.aget l_FireImageArray (JV.int 0)), (&lt;- JR.call (&lt;- JR.aget l_FireImageArray (JV.int 0)) "getWidth_0" #[]), (&lt;- JR.call (&lt;- JR.aget l_FireImageArray (JV.int 0)) "getHeight_0" #[]), (&lt;- JR.getField this "angleIncrement"), (&lt;- JR.new "IndexedAnimationBehaviorFactory" #[(JV.int 1), (JV.int 1000)]), (JV.bool true)])])])
    let mut l_FireProceduralAnimationInterfaceFactoryInterfaceArray : JV := (&lt;- JR.newArray "L" 1 #[(JV.int 0)])
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "add_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "FIRE_ANIMATION_NAME"), (&lt;- JR.new "AnimationInterfaceFactoryInterfaceComposite" #[l_FireAnimationInterfaceFactoryInterfaceArray])])
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "add_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "FIRE_PROCEDURAL_ANIMATION_NAME"), (&lt;- JR.new "BaseAnimationInterfaceFactoryInterfaceComposite" #[l_FireProceduralAnimationInterfaceFactoryInterfaceArray])])
    let mut l_FireLayerInfo : JV := (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.call (&lt;- JR.getField this "pointFactory") "createXY_2" #[(JV.int 0), (JV.int 0)]), (JV.int 128), (JV.int 128)])
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "addRectangle_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "FIRE_RECTANGLE_NAME"), l_FireLayerInfo])
    let mut l_rectangleArrayOfArrays : JV := (&lt;- JR.newArray "L" 2 #[(JV.int 1), (JV.int 360)])
    let mut l_autoScale : JV := (JR.asF (JV.float 1.0))
    let mut l_newX : JV := (JR.asF (&lt;- JR.div ((&lt;- JR.sub (&lt;- JR.mul (JR.toF (&lt;- JR.call l_FireLayerInfo "getWidth_0" #[])) (JV.float 1.44)) (JR.toF (&lt;- JR.call l_FireLayerInfo "getWidth_0" #[])))) (JV.float 2.0)))
    let mut l_newY : JV := (JR.asF (&lt;- JR.div ((&lt;- JR.sub (&lt;- JR.mul (JR.toF (&lt;- JR.call l_FireLayerInfo "getHeight_0" #[])) (JV.float 1.44)) (JR.toF (&lt;- JR.call l_FireLayerInfo "getHeight_0" #[])))) (JV.float 2.0)))
    let mut l_FireRotationCollisionMask : JV := (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.call (&lt;- JR.getField this "pointFactory") "createXY_2" #[(JR.toI ((&lt;- JR.mul (&lt;- JR.mul l_newX (JV.float 3.0)) l_autoScale))), (JR.toI ((&lt;- JR.mul (&lt;- JR.mul l_newY (JV.float 3.0)) l_autoScale)))]), (JR.toI ((&lt;- JR.mul (JR.toF (&lt;- JR.mul (&lt;- JR.call l_FireLayerInfo "getWidth_0" #[]) (JV.int 3))) l_autoScale))), (JR.toI ((&lt;- JR.mul (JR.toF (&lt;- JR.mul (&lt;- JR.call l_FireLayerInfo "getHeight_0" #[]) (JV.int 3))) l_autoScale)))])
    if true then
        let mut l_index2 : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index2 (JV.int 1))) then break
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (&lt;- JR.lt l_index (JV.int 360))) then break
                    JR.aset (&lt;- JR.aget l_rectangleArrayOfArrays l_index2) l_index l_FireRotationCollisionMask
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            l_index2 := (JR.inc l_index2)
            pure ()
        pure ()
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "addRectangleArrayOfArrays_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "FIRE_ANIMATION_NAME"), l_rectangleArrayOfArrays])
    pure JV.null


def m_addScoreTEXTTextObjectAnimations_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageCache : JV := (JR.arg jargs 0)
    let mut l_ScoreTEXTTextAnimationSize : JV := (JR.asI ((&lt;- JR.div (&lt;- JR.mul (JV.int 20) (JV.int 3)) (JV.int 2))))
    let mut l_ScoreTEXTAnimationInterfaceFactoryInterfaceArray : JV := (&lt;- JR.arrayOf "L" #[(&lt;- JR.new "CustomTextAnimationFactory" #[(JV.str "SCORE:"), l_ScoreTEXTTextAnimationSize, (&lt;- JR.callStatic "AnimationBehaviorFactory" "getInstance_0" #[])])])
    let mut l_ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray : JV := (&lt;- JR.newArray "L" 1 #[(JV.int 0)])
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "add_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "SCORETEXT_ANIMATION_NAME"), (&lt;- JR.new "AnimationInterfaceFactoryInterfaceComposite" #[l_ScoreTEXTAnimationInterfaceFactoryInterfaceArray])])
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "add_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "SCORETEXT_PROCEDURAL_ANIMATION_NAME"), (&lt;- JR.new "BaseAnimationInterfaceFactoryInterfaceComposite" #[l_ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray])])
    let mut l_ScoreTEXTLayerInfo : JV := (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.call (&lt;- JR.getField this "pointFactory") "createXY_2" #[(JV.int 0), (JV.int 0)]), (&lt;- JR.mul l_ScoreTEXTTextAnimationSize ((&lt;- JR.sub (JV.int 12) (JV.int 1)))), l_ScoreTEXTTextAnimationSize])
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "addRectangle_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "SCORETEXT_RECTANGLE_NAME"), l_ScoreTEXTLayerInfo])
    pure JV.null


def m_addScoreNUMTextObjectAnimations_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageCache : JV := (JR.arg jargs 0)
    let mut l_ScoreNUMTextAnimationSize : JV := (JR.asI ((&lt;- JR.div (&lt;- JR.mul (JV.int 20) (JV.int 3)) (JV.int 2))))
    let mut l_ScoreNUMAnimationInterfaceFactoryInterfaceArray : JV := (&lt;- JR.arrayOf "L" #[(&lt;- JR.new "CustomTextAnimationFactory" #[(JV.str "00000"), l_ScoreNUMTextAnimationSize, (&lt;- JR.callStatic "AnimationBehaviorFactory" "getInstance_0" #[])])])
    let mut l_ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray : JV := (&lt;- JR.newArray "L" 1 #[(JV.int 0)])
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "add_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "SCORENUM_ANIMATION_NAME"), (&lt;- JR.new "AnimationInterfaceFactoryInterfaceComposite" #[l_ScoreNUMAnimationInterfaceFactoryInterfaceArray])])
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "add_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "SCORENUM_PROCEDURAL_ANIMATION_NAME"), (&lt;- JR.new "BaseAnimationInterfaceFactoryInterfaceComposite" #[l_ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray])])
    let mut l_ScoreNUMLayerInfo : JV := (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.call (&lt;- JR.getField this "pointFactory") "createXY_2" #[(JV.int 0), (JV.int 0)]), (&lt;- JR.mul l_ScoreNUMTextAnimationSize ((&lt;- JR.sub (JV.int 12) (JV.int 1)))), l_ScoreNUMTextAnimationSize])
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "addRectangle_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "SCORENUM_RECTANGLE_NAME"), l_ScoreNUMLayerInfo])
    pure JV.null


def m_addUFOSpriteAnimations_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageCache : JV := (JR.arg jargs 0)
    let mut l_UFOImageArray : JV := (&lt;- JR.call (&lt;- JR.call l_imageCache "getHashtableP_0" #[]) "get_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "UFO_IMAGE_ARRAY_NAME")])
    if JR.truth (&lt;- JR.eq l_UFOImageArray JV.null) then
        throw (&lt;- JR.new "Exception" #[(JV.str "UFOImageArray was null (This happens 1 time during the initial loading)")])
    else
        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "logUtil") "putF_3" #[(JV.str "UFOImageArray found"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "commonStrings") "INIT")])
        pure ()
    let mut l_UFOAnimationInterfaceFactoryInterfaceArray : JV := (&lt;- JR.arrayOf "L" #[(&lt;- JR.new "LazyImageRotationAnimationFactory" #[(JV.int 1), (JV.int 11), (&lt;- JR.new "AllBinaryJ2SEImageRotationAnimationFactory" #[(&lt;- JR.aget l_UFOImageArray (JV.int 0)), (&lt;- JR.call (&lt;- JR.aget l_UFOImageArray (JV.int 0)) "getWidth_0" #[]), (&lt;- JR.call (&lt;- JR.aget l_UFOImageArray (JV.int 0)) "getHeight_0" #[]), (&lt;- JR.getField this "angleIncrement"), (&lt;- JR.new "IndexedAnimationBehaviorFactory" #[(JV.int 1), (JV.int 1000)]), (JV.bool true)])])])
    let mut l_UFOProceduralAnimationInterfaceFactoryInterfaceArray : JV := (&lt;- JR.newArray "L" 1 #[(JV.int 0)])
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "add_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "UFO_ANIMATION_NAME"), (&lt;- JR.new "AnimationInterfaceFactoryInterfaceComposite" #[l_UFOAnimationInterfaceFactoryInterfaceArray])])
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "add_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "UFO_PROCEDURAL_ANIMATION_NAME"), (&lt;- JR.new "BaseAnimationInterfaceFactoryInterfaceComposite" #[l_UFOProceduralAnimationInterfaceFactoryInterfaceArray])])
    let mut l_UFOLayerInfo : JV := (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.call (&lt;- JR.getField this "pointFactory") "createXY_2" #[(JV.int 0), (JV.int 0)]), (&lt;- JR.call (&lt;- JR.aget l_UFOImageArray (JV.int 0)) "getHeight_0" #[]), (&lt;- JR.call (&lt;- JR.aget l_UFOImageArray (JV.int 0)) "getHeight_0" #[])])
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "addRectangle_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "UFO_RECTANGLE_NAME"), l_UFOLayerInfo])
    let mut l_rectangleArrayOfArrays : JV := (&lt;- JR.newArray "L" 2 #[(JV.int 1), (JV.int 360)])
    let mut l_hackScale : JV := (JR.asF (&lt;- JR.getField this "scale"))
    let mut l_UFO1CollisionMask : JV := (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.call (&lt;- JR.getField this "pointFactory") "createXY_2" #[(JR.toI ((&lt;- JR.mul (JV.float 0.0) l_hackScale))), (JR.toI ((&lt;- JR.mul (JV.float 0.0) l_hackScale)))]), (JR.toI ((&lt;- JR.mul (JR.toF ((&lt;- JR.sub (JV.int 64) (JV.int 0)))) l_hackScale))), (JR.toI ((&lt;- JR.mul (JR.toF ((&lt;- JR.sub (JV.int 64) (JV.int 0)))) l_hackScale)))])
    if true then
        let mut l_index2 : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index2 (JV.int 1))) then break
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (&lt;- JR.lt l_index (JV.int 360))) then break
                    JR.aset (&lt;- JR.aget l_rectangleArrayOfArrays l_index2) l_index l_UFO1CollisionMask
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            l_index2 := (JR.inc l_index2)
            pure ()
        pure ()
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "addRectangleArrayOfArrays_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "UFO_ANIMATION_NAME"), l_rectangleArrayOfArrays])
    pure JV.null


def m_addBombSpriteAnimations_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageCache : JV := (JR.arg jargs 0)
    let mut l_BombImageArray : JV := (&lt;- JR.call (&lt;- JR.call l_imageCache "getHashtableP_0" #[]) "get_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "BOMB_IMAGE_ARRAY_NAME")])
    if JR.truth (&lt;- JR.eq l_BombImageArray JV.null) then
        throw (&lt;- JR.new "Exception" #[(JV.str "BombImageArray was null (This happens 1 time during the initial loading)")])
    else
        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "logUtil") "putF_3" #[(JV.str "BombImageArray found"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "commonStrings") "INIT")])
        pure ()
    let mut l_BombAnimationInterfaceFactoryInterfaceArray : JV := (&lt;- JR.arrayOf "L" #[(&lt;- JR.new "LazyImageRotationAnimationFactory" #[(JV.int 1), (JV.int 12), (&lt;- JR.new "AllBinaryJ2SEImageRotationAnimationFactory" #[(&lt;- JR.aget l_BombImageArray (JV.int 0)), (&lt;- JR.call (&lt;- JR.aget l_BombImageArray (JV.int 0)) "getWidth_0" #[]), (&lt;- JR.call (&lt;- JR.aget l_BombImageArray (JV.int 0)) "getHeight_0" #[]), (&lt;- JR.getField this "angleIncrement"), (&lt;- JR.new "IndexedAnimationBehaviorFactory" #[(JV.int 1), (JV.int 1000)]), (JV.bool true)])])])
    let mut l_BombProceduralAnimationInterfaceFactoryInterfaceArray : JV := (&lt;- JR.newArray "L" 1 #[(JV.int 0)])
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "add_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "BOMB_ANIMATION_NAME"), (&lt;- JR.new "AnimationInterfaceFactoryInterfaceComposite" #[l_BombAnimationInterfaceFactoryInterfaceArray])])
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "add_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "BOMB_PROCEDURAL_ANIMATION_NAME"), (&lt;- JR.new "BaseAnimationInterfaceFactoryInterfaceComposite" #[l_BombProceduralAnimationInterfaceFactoryInterfaceArray])])
    let mut l_BombLayerInfo : JV := (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.call (&lt;- JR.getField this "pointFactory") "createXY_2" #[(JV.int 0), (JV.int 0)]), (&lt;- JR.call (&lt;- JR.aget l_BombImageArray (JV.int 0)) "getHeight_0" #[]), (&lt;- JR.call (&lt;- JR.aget l_BombImageArray (JV.int 0)) "getHeight_0" #[])])
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "addRectangle_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "BOMB_RECTANGLE_NAME"), l_BombLayerInfo])
    let mut l_rectangleArrayOfArrays : JV := (&lt;- JR.newArray "L" 2 #[(JV.int 1), (JV.int 360)])
    let mut l_hackScale : JV := (JR.asF (&lt;- JR.getField this "scale"))
    let mut l_Bomb1CollisionMask : JV := (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.call (&lt;- JR.getField this "pointFactory") "createXY_2" #[(JR.toI ((&lt;- JR.mul (JV.float 0.0) l_hackScale))), (JR.toI ((&lt;- JR.mul (JV.float 0.0) l_hackScale)))]), (JR.toI ((&lt;- JR.mul (JR.toF ((&lt;- JR.sub (JV.int 16) (JV.int 0)))) l_hackScale))), (JR.toI ((&lt;- JR.mul (JR.toF ((&lt;- JR.sub (JV.int 16) (JV.int 0)))) l_hackScale)))])
    if true then
        let mut l_index2 : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index2 (JV.int 1))) then break
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (&lt;- JR.lt l_index (JV.int 360))) then break
                    JR.aset (&lt;- JR.aget l_rectangleArrayOfArrays l_index2) l_index l_Bomb1CollisionMask
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            l_index2 := (JR.inc l_index2)
            pure ()
        pure ()
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "addRectangleArrayOfArrays_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "BOMB_ANIMATION_NAME"), l_rectangleArrayOfArrays])
    pure JV.null
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>

def m_addCountTextObjectAnimations_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageCache : JV := (JR.arg jargs 0)
    let mut l_CountTextAnimationSize : JV := (JR.asI ((&lt;- JR.div (&lt;- JR.mul (JV.int 20) (JV.int 3)) (JV.int 2))))
    let mut l_CountAnimationInterfaceFactoryInterfaceArray : JV := (&lt;- JR.arrayOf "L" #[(&lt;- JR.new "CustomTextAnimationFactory" #[(JV.str "24"), l_CountTextAnimationSize, (&lt;- JR.callStatic "AnimationBehaviorFactory" "getInstance_0" #[])])])
    let mut l_CountProceduralAnimationInterfaceFactoryInterfaceArray : JV := (&lt;- JR.newArray "L" 1 #[(JV.int 0)])
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "add_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "COUNT_ANIMATION_NAME"), (&lt;- JR.new "AnimationInterfaceFactoryInterfaceComposite" #[l_CountAnimationInterfaceFactoryInterfaceArray])])
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "add_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "COUNT_PROCEDURAL_ANIMATION_NAME"), (&lt;- JR.new "BaseAnimationInterfaceFactoryInterfaceComposite" #[l_CountProceduralAnimationInterfaceFactoryInterfaceArray])])
    let mut l_CountLayerInfo : JV := (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.call (&lt;- JR.getField this "pointFactory") "createXY_2" #[(JV.int 0), (JV.int 0)]), (&lt;- JR.mul l_CountTextAnimationSize ((&lt;- JR.sub (JV.int 12) (JV.int 1)))), l_CountTextAnimationSize])
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "addRectangle_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "COUNT_RECTANGLE_NAME"), l_CountLayerInfo])
    pure JV.null


def m_addBombTextNUMTextObjectAnimations_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageCache : JV := (JR.arg jargs 0)
    let mut l_BombTextNUMTextAnimationSize : JV := (JR.asI ((&lt;- JR.div (&lt;- JR.mul (JV.int 20) (JV.int 3)) (JV.int 2))))
    let mut l_BombTextNUMAnimationInterfaceFactoryInterfaceArray : JV := (&lt;- JR.arrayOf "L" #[(&lt;- JR.new "CustomTextAnimationFactory" #[(JV.str "Text"), l_BombTextNUMTextAnimationSize, (&lt;- JR.callStatic "AnimationBehaviorFactory" "getInstance_0" #[])])])
    let mut l_BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray : JV := (&lt;- JR.newArray "L" 1 #[(JV.int 0)])
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "add_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "BOMBTEXTNUM_ANIMATION_NAME"), (&lt;- JR.new "AnimationInterfaceFactoryInterfaceComposite" #[l_BombTextNUMAnimationInterfaceFactoryInterfaceArray])])
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "add_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME"), (&lt;- JR.new "BaseAnimationInterfaceFactoryInterfaceComposite" #[l_BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray])])
    let mut l_BombTextNUMLayerInfo : JV := (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.call (&lt;- JR.getField this "pointFactory") "createXY_2" #[(JV.int 0), (JV.int 0)]), (&lt;- JR.mul l_BombTextNUMTextAnimationSize ((&lt;- JR.sub (JV.int 12) (JV.int 1)))), l_BombTextNUMTextAnimationSize])
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "addRectangle_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "BOMBTEXTNUM_RECTANGLE_NAME"), l_BombTextNUMLayerInfo])
    pure JV.null


def m_addBaseSpriteAnimations_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageCache : JV := (JR.arg jargs 0)
    let mut l_BaseImageArray : JV := (&lt;- JR.call (&lt;- JR.call l_imageCache "getHashtableP_0" #[]) "get_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "BASE_IMAGE_ARRAY_NAME")])
    if JR.truth (&lt;- JR.eq l_BaseImageArray JV.null) then
        throw (&lt;- JR.new "Exception" #[(JV.str "BaseImageArray was null (This happens 1 time during the initial loading)")])
    else
        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "logUtil") "putF_3" #[(JV.str "BaseImageArray found"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "commonStrings") "INIT")])
        pure ()
    let mut l_BaseAnimationInterfaceFactoryInterfaceArray : JV := (&lt;- JR.arrayOf "L" #[(&lt;- JR.new "LazyImageRotationAnimationFactory" #[(JV.int 1), (JV.int 15), (&lt;- JR.new "AllBinaryJ2SEImageRotationAnimationFactory" #[(&lt;- JR.aget l_BaseImageArray (JV.int 0)), (&lt;- JR.call (&lt;- JR.aget l_BaseImageArray (JV.int 0)) "getWidth_0" #[]), (&lt;- JR.call (&lt;- JR.aget l_BaseImageArray (JV.int 0)) "getHeight_0" #[]), (&lt;- JR.getField this "angleIncrement"), (&lt;- JR.new "IndexedAnimationBehaviorFactory" #[(JV.int 1), (JV.int 1000)]), (JV.bool true)])])])
    let mut l_BaseProceduralAnimationInterfaceFactoryInterfaceArray : JV := (&lt;- JR.newArray "L" 1 #[(JV.int 0)])
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "add_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "BASE_ANIMATION_NAME"), (&lt;- JR.new "AnimationInterfaceFactoryInterfaceComposite" #[l_BaseAnimationInterfaceFactoryInterfaceArray])])
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "add_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "BASE_PROCEDURAL_ANIMATION_NAME"), (&lt;- JR.new "BaseAnimationInterfaceFactoryInterfaceComposite" #[l_BaseProceduralAnimationInterfaceFactoryInterfaceArray])])
    let mut l_BaseLayerInfo : JV := (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.call (&lt;- JR.getField this "pointFactory") "createXY_2" #[(JV.int 0), (JV.int 0)]), (&lt;- JR.call (&lt;- JR.aget l_BaseImageArray (JV.int 0)) "getHeight_0" #[]), (&lt;- JR.call (&lt;- JR.aget l_BaseImageArray (JV.int 0)) "getHeight_0" #[])])
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "addRectangle_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "BASE_RECTANGLE_NAME"), l_BaseLayerInfo])
    let mut l_rectangleArrayOfArrays : JV := (&lt;- JR.newArray "L" 2 #[(JV.int 1), (JV.int 360)])
    let mut l_hackScale : JV := (JR.asF (&lt;- JR.getField this "scale"))
    let mut l_Base1CollisionMask : JV := (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.call (&lt;- JR.getField this "pointFactory") "createXY_2" #[(JR.toI ((&lt;- JR.mul (JV.float 0.0) l_hackScale))), (JR.toI ((&lt;- JR.mul (JV.float 0.0) l_hackScale)))]), (JR.toI ((&lt;- JR.mul (JR.toF ((&lt;- JR.sub (JV.int 5) (JV.int 0)))) l_hackScale))), (JR.toI ((&lt;- JR.mul (JR.toF ((&lt;- JR.sub (JV.int 8) (JV.int 0)))) l_hackScale)))])
    if true then
        let mut l_index2 : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index2 (JV.int 1))) then break
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (&lt;- JR.lt l_index (JV.int 360))) then break
                    JR.aset (&lt;- JR.aget l_rectangleArrayOfArrays l_index2) l_index l_Base1CollisionMask
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            l_index2 := (JR.inc l_index2)
            pure ()
        pure ()
    let _ := (&lt;- JR.callInherited this "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "addRectangleArrayOfArrays_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "BASE_ANIMATION_NAME"), l_rectangleArrayOfArrays])
    pure JV.null


def m_isLoadingLevel_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_level : JV := (JR.asI (JR.arg jargs 0))
    if JR.truth (&lt;- JR.eq l_level (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.callStatic "ResourceLoadingLevelFactory" "getInstance_0" #[]) "LOAD_GAME") "getLevel_0" #[])) then
        return (JV.bool true)
    else
        return (&lt;- JR.callSuper "BaseResourceAnimationInterfaceFactoryInterfaceFactory" this "isLoadingLevel_1" #[l_level])
    pure JV.null


def m_isFeature_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_features : JV := (&lt;- JR.callStatic "Features" "getInstance_0" #[])
    if JR.truth (&lt;- JR.cand (&lt;- JR.cand (&lt;- JR.call l_features "isFeature_1" #[(&lt;- JR.getField (&lt;- JR.callStatic "GraphicsFeatureFactory" "getInstance_0" #[]) "IMAGE_GRAPHICS")]) (do pure (&lt;- JR.call l_features "isFeature_1" #[(&lt;- JR.getField (&lt;- JR.callStatic "GraphicsFeatureFactory" "getInstance_0" #[]) "IMAGE_TO_ARRAY_GRAPHICS")]))) (do pure (JR.not (&lt;- JR.call l_features "isDefault_1" #[(&lt;- JR.getField (&lt;- JR.callStatic "OpenGLFeatureFactory" "getInstance_0" #[]) "OPENGL")])))) then
        return (JV.bool true)
    else
        return (JV.bool false)
    pure JV.null


def m_addRectangles_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "BaseResourceAnimationInterfaceFactoryInterfaceFactory" this #[(JV.str "Game Image Animations"), (&lt;- JR.call (&lt;- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashtable_0" #[]), (&lt;- JR.call (&lt;- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashtable_0" #[]), (&lt;- JR.call (&lt;- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashtable_0" #[])]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory",
    javaName := "org.allbinary.animation.image.GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory",
    super := "BaseResourceAnimationInterfaceFactoryInterfaceFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[("stringUtil", JV.null), ("pointFactory", JV.null), ("specialAnimationResources", JV.null), ("scale", (JV.float 0.0)), ("halfScale", (JV.float 0.0)), ("scaleTouchButtons", (JV.float 0.0)), ("animationScale", (JV.int 0)), ("NaN", (JV.int 0)), ("angleIncrement", (JV.short 0)), ("sequenceArray", JV.null)],
    statics := #[],
    methods := #[
        ("init_1", #["int"], false, m_init_1), 
        ("init_2", #["ImageCache", "int"], false, m_init_2), 
        ("addInvader1SpriteAnimations_1", #["ImageCache"], false, m_addInvader1SpriteAnimations_1), 
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>        ("addInvader2SpriteAnimations_1", #["ImageCache"], false, m_addInvader2SpriteAnimations_1), 
        ("addInvader3SpriteAnimations_1", #["ImageCache"], false, m_addInvader3SpriteAnimations_1), 
        ("addShipSpriteAnimations_1", #["ImageCache"], false, m_addShipSpriteAnimations_1), 
        ("addBackgroundSpriteAnimations_1", #["ImageCache"], false, m_addBackgroundSpriteAnimations_1), 
        ("addBulletSpriteAnimations_1", #["ImageCache"], false, m_addBulletSpriteAnimations_1), 
        ("addLeftSpriteAnimations_1", #["ImageCache"], false, m_addLeftSpriteAnimations_1), 
        ("addRightSpriteAnimations_1", #["ImageCache"], false, m_addRightSpriteAnimations_1), 
        ("addFireSpriteAnimations_1", #["ImageCache"], false, m_addFireSpriteAnimations_1), 
        ("addScoreTEXTTextObjectAnimations_1", #["ImageCache"], false, m_addScoreTEXTTextObjectAnimations_1), 
        ("addScoreNUMTextObjectAnimations_1", #["ImageCache"], false, m_addScoreNUMTextObjectAnimations_1), 
        ("addUFOSpriteAnimations_1", #["ImageCache"], false, m_addUFOSpriteAnimations_1), 
        ("addBombSpriteAnimations_1", #["ImageCache"], false, m_addBombSpriteAnimations_1), 
        ("addCountTextObjectAnimations_1", #["ImageCache"], false, m_addCountTextObjectAnimations_1), 
        ("addBombTextNUMTextObjectAnimations_1", #["ImageCache"], false, m_addBombTextNUMTextObjectAnimations_1), 
        ("addBaseSpriteAnimations_1", #["ImageCache"], false, m_addBaseSpriteAnimations_1), 
        ("isLoadingLevel_1", #["int"], false, m_isLoadingLevel_1), 
        ("isFeature_0", #[], false, m_isFeature_0), 
        ("addRectangles_0", #[], false, m_addRectangles_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory


namespace jclass_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_jAnon1

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setInitialScale_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_scaleProperties : JV := (JR.arg jargs 0)
    let mut l_scaleProperties1 : JV := (&lt;- JR.new "ScaleProperties" #[])
    JR.setField l_scaleProperties1 "shouldScale" (&lt;- JR.getField l_scaleProperties "shouldScale")
    JR.setField l_scaleProperties1 "scaleX" (&lt;- JR.div (&lt;- JR.mul (&lt;- JR.getField l_scaleProperties "scaleX") (JV.int 116)) (JV.int 100))
    JR.setField l_scaleProperties1 "scaleY" (&lt;- JR.div (&lt;- JR.mul (&lt;- JR.getField l_scaleProperties "scaleY") (JV.int 116)) (JV.int 100))
    JR.setField l_scaleProperties1 "scaleWidth" (&lt;- JR.div (&lt;- JR.mul (&lt;- JR.getField l_scaleProperties "scaleWidth") (JV.int 116)) (JV.int 100))
    JR.setField l_scaleProperties1 "scaleHeight" (&lt;- JR.div (&lt;- JR.mul (&lt;- JR.getField l_scaleProperties "scaleHeight") (JV.int 116)) (JV.int 100))
    let _ := (&lt;- JR.callSuper "LazyImageRotationAnimationFactory" this "setInitialScale_1" #[l_scaleProperties1])
    pure JV.null


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "LazyImageRotationAnimationFactory" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_jAnon1",
    javaName := "org.allbinary.animation.image.GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory$1",
    super := "LazyImageRotationAnimationFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("setInitialScale_1", #["ScaleProperties"], false, m_setInitialScale_1), 
        ("jinit_3", #["Object", "Object", "Object"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_jAnon1


</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.animation.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "stringUtil" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "pointFactory" (&lt;- JR.callStatic "PointFactory" "getInstance_0" #[])
    JR.setField this "specialAnimationResources" (&lt;- JR.callStatic "GD1SpecialAnimationResources" "getInstance_0" #[])
    JR.setField this "scale" (JR.asF (&lt;- JR.getField (&lt;- JR.callStatic "GD1LayoutUtil" "getInstance_0" #[]) "scale"))
    JR.setField this "halfScale" (JR.asF (&lt;- JR.div ((&lt;- JR.getField this "scale")) (JV.float 2.0)))
    JR.setField this "scaleTouchButtons" (JR.asF (&lt;- JR.call (&lt;- JR.callStatic "GDConfig" "getInstance_0" #[]) "getGameScale_3" #[(JV.float 1.0), (JV.float 1.0), (JV.float 1.0)]))
    JR.setField this "animationScale" (JR.asI (JV.int 1))
    JR.setField this "NaN" (JR.asI (JV.int 0))
    JR.setField this "angleIncrement" (JR.asS (JV.int 1))
    JR.setField this "sequenceArray" (&lt;- JR.arrayOf "I" #[(JV.int (-1))])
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
    if JR.truth (&lt;- JR.callInherited this "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "isInitialized_0" #[]) then
        return JV.null
    try
        let mut l_gameTickDisplayInfoSingleton : JV := (&lt;- JR.callStatic "GameTickDisplayInfoSingleton" "getInstance_0" #[])
        let _ := (&lt;- JR.call this "addBackgroundSpriteAnimations_1" #[l_imageCache])
        let _ := (&lt;- JR.call this "addTitleTextObjectAnimations_1" #[l_imageCache])
        let _ := (&lt;- JR.call this "addInstruction1TextObjectAnimations_1" #[l_imageCache])
        let _ := (&lt;- JR.call this "addInstruction2TextObjectAnimations_1" #[l_imageCache])
        let _ := (&lt;- JR.call this "addInstruction1bTextObjectAnimations_1" #[l_imageCache])
        let _ := (&lt;- JR.call (&lt;- JR.new "GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" #[(&lt;- JR.callInherited this "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "getHashtable_0" #[]), (&lt;- JR.callInherited this "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "getRectangleHashtable_0" #[]), (&lt;- JR.callInherited this "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "getRectangleArrayOfArraysHashtable_0" #[])]) "init_1" #[(JV.int (-1))])
        pure ()
    catch jex0 =&gt;
        if (&lt;- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "commonStrings") "EXCEPTION"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "commonStrings") "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex0
    let _ := (&lt;- JR.callSuper "BaseResourceAnimationInterfaceFactoryInterfaceFactory" this "init_1" #[l_level])
    pure JV.null


def m_addBackgroundSpriteAnimations_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageCache : JV := (JR.arg jargs 0)
    let mut l_BackgroundImageArray : JV := (&lt;- JR.call (&lt;- JR.call l_imageCache "getHashtableP_0" #[]) "get_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "BACKGROUND_IMAGE_ARRAY_NAME")])
    if JR.truth (&lt;- JR.eq l_BackgroundImageArray JV.null) then
        throw (&lt;- JR.new "Exception" #[(JV.str "BackgroundImageArray was null (This happens 1 time during the initial loading)")])
    else
        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "logUtil") "putF_3" #[(JV.str "BackgroundImageArray found"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "commonStrings") "INIT")])
        pure ()
    let mut l_BackgroundAnimationInterfaceFactoryInterfaceArray : JV := (&lt;- JR.arrayOf "L" #[(&lt;- JR.newWith "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_jAnon1" this #[] #[(JV.int 2), (JV.int 0), (&lt;- JR.new "AllBinaryJ2SEImageRotationAnimationFactory" #[(&lt;- JR.aget l_BackgroundImageArray (JV.int 0)), (&lt;- JR.call (&lt;- JR.aget l_BackgroundImageArray (JV.int 0)) "getWidth_0" #[]), (&lt;- JR.call (&lt;- JR.aget l_BackgroundImageArray (JV.int 0)) "getHeight_0" #[]), (&lt;- JR.getField this "angleIncrement"), (&lt;- JR.new "IndexedAnimationBehaviorFactory" #[(JV.int 1), (JV.int 1000)]), (JV.bool true)])])])
    let mut l_BackgroundProceduralAnimationInterfaceFactoryInterfaceArray : JV := (&lt;- JR.newArray "L" 1 #[(JV.int 0)])
    let _ := (&lt;- JR.callInherited this "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "add_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "BACKGROUND_ANIMATION_NAME"), (&lt;- JR.new "AnimationInterfaceFactoryInterfaceComposite" #[l_BackgroundAnimationInterfaceFactoryInterfaceArray])])
    let _ := (&lt;- JR.callInherited this "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "add_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "BACKGROUND_PROCEDURAL_ANIMATION_NAME"), (&lt;- JR.new "BaseAnimationInterfaceFactoryInterfaceComposite" #[l_BackgroundProceduralAnimationInterfaceFactoryInterfaceArray])])
    let mut l_BackgroundLayerInfo : JV := (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.call (&lt;- JR.getField this "pointFactory") "createXY_2" #[(JV.int 0), (JV.int 0)]), (JV.int 1077), (JV.int 557)])
    let _ := (&lt;- JR.callInherited this "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "addRectangle_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "BACKGROUND_RECTANGLE_NAME"), l_BackgroundLayerInfo])
    let mut l_rectangleArrayOfArrays : JV := (&lt;- JR.newArray "L" 2 #[(JV.int 1), (JV.int 360)])
    let mut l_hackScale : JV := (JR.asF (&lt;- JR.getField this "scale"))
    let mut l_Background1CollisionMask : JV := (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.call (&lt;- JR.getField this "pointFactory") "createXY_2" #[(JR.toI ((&lt;- JR.mul (JV.float 0.0) l_hackScale))), (JR.toI ((&lt;- JR.mul (JV.float 0.0) l_hackScale)))]), (JR.toI ((&lt;- JR.mul (JR.toF ((&lt;- JR.sub (JV.int 2250) (JV.int 0)))) l_hackScale))), (JR.toI ((&lt;- JR.mul (JR.toF ((&lt;- JR.sub (JV.int 1500) (JV.int 0)))) l_hackScale)))])
    if true then
        let mut l_index2 : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index2 (JV.int 1))) then break
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (&lt;- JR.lt l_index (JV.int 360))) then break
                    JR.aset (&lt;- JR.aget l_rectangleArrayOfArrays l_index2) l_index l_Background1CollisionMask
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            l_index2 := (JR.inc l_index2)
            pure ()
        pure ()
    let _ := (&lt;- JR.callInherited this "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "addRectangleArrayOfArrays_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "BACKGROUND_ANIMATION_NAME"), l_rectangleArrayOfArrays])
    pure JV.null


def m_addTitleTextObjectAnimations_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageCache : JV := (JR.arg jargs 0)
    let mut l_TitleTextAnimationSize : JV := (JR.asI ((&lt;- JR.div (&lt;- JR.mul (JV.int 34) (JV.int 3)) (JV.int 2))))
    let mut l_TitleAnimationInterfaceFactoryInterfaceArray : JV := (&lt;- JR.arrayOf "L" #[(&lt;- JR.new "CustomTextAnimationFactory" #[(JV.str "Mini Space Invaders"), l_TitleTextAnimationSize, (&lt;- JR.callStatic "AnimationBehaviorFactory" "getInstance_0" #[])])])
    let mut l_TitleProceduralAnimationInterfaceFactoryInterfaceArray : JV := (&lt;- JR.newArray "L" 1 #[(JV.int 0)])
    let _ := (&lt;- JR.callInherited this "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "add_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "TITLE_ANIMATION_NAME"), (&lt;- JR.new "AnimationInterfaceFactoryInterfaceComposite" #[l_TitleAnimationInterfaceFactoryInterfaceArray])])
    let _ := (&lt;- JR.callInherited this "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "add_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "TITLE_PROCEDURAL_ANIMATION_NAME"), (&lt;- JR.new "BaseAnimationInterfaceFactoryInterfaceComposite" #[l_TitleProceduralAnimationInterfaceFactoryInterfaceArray])])
    let mut l_TitleLayerInfo : JV := (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.call (&lt;- JR.getField this "pointFactory") "createXY_2" #[(JV.int 0), (JV.int 0)]), (&lt;- JR.mul l_TitleTextAnimationSize ((&lt;- JR.sub (JV.int 12) (JV.int 1)))), l_TitleTextAnimationSize])
    let _ := (&lt;- JR.callInherited this "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "addRectangle_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "TITLE_RECTANGLE_NAME"), l_TitleLayerInfo])
    pure JV.null


def m_addInstruction1TextObjectAnimations_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageCache : JV := (JR.arg jargs 0)
    let mut l_Instruction1TextAnimationSize : JV := (JR.asI ((&lt;- JR.div (&lt;- JR.mul (JV.int 20) (JV.int 3)) (JV.int 2))))
    let mut l_Instruction1AnimationInterfaceFactoryInterfaceArray : JV := (&lt;- JR.arrayOf "L" #[(&lt;- JR.new "CustomTextAnimationFactory" #[(JV.str "Desktop - Left, Right to move base, Ctrl or Space to Fire. "), l_Instruction1TextAnimationSize, (&lt;- JR.callStatic "AnimationBehaviorFactory" "getInstance_0" #[])])])
    let mut l_Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray : JV := (&lt;- JR.newArray "L" 1 #[(JV.int 0)])
    let _ := (&lt;- JR.callInherited this "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "add_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "INSTRUCTION1_ANIMATION_NAME"), (&lt;- JR.new "AnimationInterfaceFactoryInterfaceComposite" #[l_Instruction1AnimationInterfaceFactoryInterfaceArray])])
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>    let _ := (&lt;- JR.callInherited this "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "add_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "INSTRUCTION1_PROCEDURAL_ANIMATION_NAME"), (&lt;- JR.new "BaseAnimationInterfaceFactoryInterfaceComposite" #[l_Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray])])
    let mut l_Instruction1LayerInfo : JV := (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.call (&lt;- JR.getField this "pointFactory") "createXY_2" #[(JV.int 0), (JV.int 0)]), (&lt;- JR.mul l_Instruction1TextAnimationSize ((&lt;- JR.sub (JV.int 12) (JV.int 1)))), l_Instruction1TextAnimationSize])
    let _ := (&lt;- JR.callInherited this "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "addRectangle_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "INSTRUCTION1_RECTANGLE_NAME"), l_Instruction1LayerInfo])
    pure JV.null


def m_addInstruction2TextObjectAnimations_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageCache : JV := (JR.arg jargs 0)
    let mut l_Instruction2TextAnimationSize : JV := (JR.asI ((&lt;- JR.div (&lt;- JR.mul (JV.int 28) (JV.int 3)) (JV.int 2))))
    let mut l_Instruction2AnimationInterfaceFactoryInterfaceArray : JV := (&lt;- JR.arrayOf "L" #[(&lt;- JR.new "CustomTextAnimationFactory" #[(JV.str "Touch or press any key to start."), l_Instruction2TextAnimationSize, (&lt;- JR.callStatic "AnimationBehaviorFactory" "getInstance_0" #[])])])
    let mut l_Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray : JV := (&lt;- JR.newArray "L" 1 #[(JV.int 0)])
    let _ := (&lt;- JR.callInherited this "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "add_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "INSTRUCTION2_ANIMATION_NAME"), (&lt;- JR.new "AnimationInterfaceFactoryInterfaceComposite" #[l_Instruction2AnimationInterfaceFactoryInterfaceArray])])
    let _ := (&lt;- JR.callInherited this "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "add_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "INSTRUCTION2_PROCEDURAL_ANIMATION_NAME"), (&lt;- JR.new "BaseAnimationInterfaceFactoryInterfaceComposite" #[l_Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray])])
    let mut l_Instruction2LayerInfo : JV := (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.call (&lt;- JR.getField this "pointFactory") "createXY_2" #[(JV.int 0), (JV.int 0)]), (&lt;- JR.mul l_Instruction2TextAnimationSize ((&lt;- JR.sub (JV.int 12) (JV.int 1)))), l_Instruction2TextAnimationSize])
    let _ := (&lt;- JR.callInherited this "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "addRectangle_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "INSTRUCTION2_RECTANGLE_NAME"), l_Instruction2LayerInfo])
    pure JV.null


def m_addInstruction1bTextObjectAnimations_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageCache : JV := (JR.arg jargs 0)
    let mut l_Instruction1bTextAnimationSize : JV := (JR.asI ((&lt;- JR.div (&lt;- JR.mul (JV.int 20) (JV.int 3)) (JV.int 2))))
    let mut l_Instruction1bAnimationInterfaceFactoryInterfaceArray : JV := (&lt;- JR.arrayOf "L" #[(&lt;- JR.new "CustomTextAnimationFactory" #[(JV.str "Mobile - Use touch controls"), l_Instruction1bTextAnimationSize, (&lt;- JR.callStatic "AnimationBehaviorFactory" "getInstance_0" #[])])])
    let mut l_Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray : JV := (&lt;- JR.newArray "L" 1 #[(JV.int 0)])
    let _ := (&lt;- JR.callInherited this "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "add_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "INSTRUCTION1B_ANIMATION_NAME"), (&lt;- JR.new "AnimationInterfaceFactoryInterfaceComposite" #[l_Instruction1bAnimationInterfaceFactoryInterfaceArray])])
    let _ := (&lt;- JR.callInherited this "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "add_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME"), (&lt;- JR.new "BaseAnimationInterfaceFactoryInterfaceComposite" #[l_Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray])])
    let mut l_Instruction1bLayerInfo : JV := (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.call (&lt;- JR.getField this "pointFactory") "createXY_2" #[(JV.int 0), (JV.int 0)]), (&lt;- JR.mul l_Instruction1bTextAnimationSize ((&lt;- JR.sub (JV.int 12) (JV.int 1)))), l_Instruction1bTextAnimationSize])
    let _ := (&lt;- JR.callInherited this "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "addRectangle_2" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "INSTRUCTION1B_RECTANGLE_NAME"), l_Instruction1bLayerInfo])
    pure JV.null


def m_isLoadingLevel_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_level : JV := (JR.asI (JR.arg jargs 0))
    if JR.truth (&lt;- JR.eq l_level (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.callStatic "ResourceLoadingLevelFactory" "getInstance_0" #[]) "LOAD_GAME") "getLevel_0" #[])) then
        return (JV.bool true)
    else
        return (&lt;- JR.callSuper "BaseResourceAnimationInterfaceFactoryInterfaceFactory" this "isLoadingLevel_1" #[l_level])
    pure JV.null


def m_isFeature_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_features : JV := (&lt;- JR.callStatic "Features" "getInstance_0" #[])
    if JR.truth (&lt;- JR.cand (&lt;- JR.cand (&lt;- JR.call l_features "isFeature_1" #[(&lt;- JR.getField (&lt;- JR.callStatic "GraphicsFeatureFactory" "getInstance_0" #[]) "IMAGE_GRAPHICS")]) (do pure (&lt;- JR.call l_features "isFeature_1" #[(&lt;- JR.getField (&lt;- JR.callStatic "GraphicsFeatureFactory" "getInstance_0" #[]) "IMAGE_TO_ARRAY_GRAPHICS")]))) (do pure (JR.not (&lt;- JR.call l_features "isDefault_1" #[(&lt;- JR.getField (&lt;- JR.callStatic "OpenGLFeatureFactory" "getInstance_0" #[]) "OPENGL")])))) then
        return (JV.bool true)
    else
        return (JV.bool false)
    pure JV.null


def m_addRectangles_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "BaseResourceAnimationInterfaceFactoryInterfaceFactory" this #[(JV.str "Game Image Animations"), (&lt;- JR.call (&lt;- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashtable_0" #[]), (&lt;- JR.call (&lt;- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashtable_0" #[]), (&lt;- JR.call (&lt;- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashtable_0" #[])]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory",
    javaName := "org.allbinary.animation.image.GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory",
    super := "BaseResourceAnimationInterfaceFactoryInterfaceFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[("stringUtil", JV.null), ("pointFactory", JV.null), ("specialAnimationResources", JV.null), ("scale", (JV.float 0.0)), ("halfScale", (JV.float 0.0)), ("scaleTouchButtons", (JV.float 0.0)), ("animationScale", (JV.int 0)), ("NaN", (JV.int 0)), ("angleIncrement", (JV.short 0)), ("sequenceArray", JV.null)],
    statics := #[],
    methods := #[
        ("init_1", #["int"], false, m_init_1), 
        ("init_2", #["ImageCache", "int"], false, m_init_2), 
        ("addBackgroundSpriteAnimations_1", #["ImageCache"], false, m_addBackgroundSpriteAnimations_1), 
        ("addTitleTextObjectAnimations_1", #["ImageCache"], false, m_addTitleTextObjectAnimations_1), 
        ("addInstruction1TextObjectAnimations_1", #["ImageCache"], false, m_addInstruction1TextObjectAnimations_1), 
        ("addInstruction2TextObjectAnimations_1", #["ImageCache"], false, m_addInstruction2TextObjectAnimations_1), 
        ("addInstruction1bTextObjectAnimations_1", #["ImageCache"], false, m_addInstruction1bTextObjectAnimations_1), 
        ("isLoadingLevel_1", #["int"], false, m_isLoadingLevel_1), 
        ("isFeature_0", #[], false, m_isFeature_0), 
        ("addRectangles_0", #[], false, m_addRectangles_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory


namespace jclass_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_jAnon1

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setInitialScale_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_scaleProperties : JV := (JR.arg jargs 0)
    let mut l_scaleProperties1 : JV := (&lt;- JR.new "ScaleProperties" #[])
    JR.setField l_scaleProperties1 "shouldScale" (&lt;- JR.getField l_scaleProperties "shouldScale")
    JR.setField l_scaleProperties1 "scaleX" (&lt;- JR.div (&lt;- JR.mul (&lt;- JR.getField l_scaleProperties "scaleX") (JV.int 116)) (JV.int 100))
    JR.setField l_scaleProperties1 "scaleY" (&lt;- JR.div (&lt;- JR.mul (&lt;- JR.getField l_scaleProperties "scaleY") (JV.int 116)) (JV.int 100))
    JR.setField l_scaleProperties1 "scaleWidth" (&lt;- JR.div (&lt;- JR.mul (&lt;- JR.getField l_scaleProperties "scaleWidth") (JV.int 116)) (JV.int 100))
    JR.setField l_scaleProperties1 "scaleHeight" (&lt;- JR.div (&lt;- JR.mul (&lt;- JR.getField l_scaleProperties "scaleHeight") (JV.int 116)) (JV.int 100))
    let _ := (&lt;- JR.callSuper "LazyImageRotationAnimationFactory" this "setInitialScale_1" #[l_scaleProperties1])
    pure JV.null


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "LazyImageRotationAnimationFactory" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_jAnon1",
    javaName := "org.allbinary.animation.image.GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory$1",
    super := "LazyImageRotationAnimationFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("setInitialScale_1", #["ScaleProperties"], false, m_setInitialScale_1), 
        ("jinit_3", #["Object", "Object", "Object"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_jAnon1


</xsl:text>
</xsl:template>
</xsl:stylesheet>
