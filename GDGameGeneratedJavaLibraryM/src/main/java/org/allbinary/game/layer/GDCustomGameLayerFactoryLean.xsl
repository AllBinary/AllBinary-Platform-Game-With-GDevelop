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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCustomGameLayerFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDCustomGameLayerFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_create_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layoutIndex : JV := (JR.asI (JR.arg jargs 0))
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_gdObject : JV := (JR.arg jargs 2)
    let mut l_scaleX : JV := (JR.asF (JR.arg jargs 3))
    let mut l_scaleY : JV := (JR.asF (JR.arg jargs 4))
    let mut l_collidableBehavior : JV := (JR.arg jargs 5)
    if JR.truth (JR.not (&lt;- JR.call l_name "startsWith_1" #[(&lt;- JR.getField l_gdObject "name")])) then
        let mut l_stringUtil : JV := (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GDCustomGameLayerFactory" "logUtil") "put_4" #[(&lt;- JR.call (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call (&lt;- JR.new "StringMaker" #[]) "append_1" #[l_name]) "append_1" #[(JV.str " 0GDObject name: ")]) "append_1" #[(&lt;- JR.getField l_gdObject "name")]) "append_1" #[(JV.str " animationInterfaceFactoryInterfaceArray size: ")]) "appendint_1" #[(&lt;- JR.alen (&lt;- JR.getInherited this "GDCustomGameLayerFactory" "animationInterfaceFactoryInterfaceArray"))]) "append_1" #[(JV.str " animationInterfaceFactoryInterfaceArray[0]: ")]) "append_1" #[(&lt;- JR.call l_stringUtil "toString_1" #[(&lt;- JR.aget (&lt;- JR.getInherited this "GDCustomGameLayerFactory" "animationInterfaceFactoryInterfaceArray") (JV.int 0))])]) "toString_0" #[]), this, (JV.str "create"), (&lt;- JR.new "Exception" #[])])
        pure ()
    let mut l_gdObjectWidth : JV := (JR.asI (&lt;- JR.call l_gdObject "Width_1" #[JV.null]))
    let mut l_gdObjectHeight : JV := (JR.asI (&lt;- JR.call l_gdObject "Height_1" #[JV.null]))
    if JR.truth (&lt;- JR.cand (&lt;- JR.cand (&lt;- JR.ne l_gdObjectWidth (JV.int 0)) (do pure (&lt;- JR.ne l_gdObjectHeight (JV.int 0)))) (do pure ((&lt;- JR.cor (&lt;- JR.ne (&lt;- JR.getField this "width") l_gdObjectWidth) (do pure (&lt;- JR.ne (&lt;- JR.getField this "height") l_gdObjectHeight)))))) then
        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GDCustomGameLayerFactory" "layerInfo") "setWidth_1" #[l_gdObjectWidth])
        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GDCustomGameLayerFactory" "layerInfo") "setHeight_1" #[l_gdObjectHeight])
        pure ()
    else
        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GDCustomGameLayerFactory" "layerInfo") "setWidth_1" #[(&lt;- JR.getField this "width")])
        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GDCustomGameLayerFactory" "layerInfo") "setHeight_1" #[(&lt;- JR.getField this "height")])
        pure ()
    let mut l_rectangle : JV := (&lt;- JR.call this "init_3" #[l_gdObject, l_scaleX, l_scaleY])
    let mut l_gameLayer : JV := (&lt;- JR.new "GDCustomGameLayer" #[l_layoutIndex, (&lt;- JR.call (&lt;- JR.getField this "primitiveDrawingAnimationFactory") "getInstance_1" #[(JV.int 0)]), (&lt;- JR.getInherited this "GDCustomGameLayerFactory" "gameLayerList"), (&lt;- JR.getInherited this "GDCustomGameLayerFactory" "gameLayerDestroyedList"), (&lt;- JR.getInherited this "GDCustomGameLayerFactory" "behaviorList"), (&lt;- JR.getStatic "RemoteInfo" "REMOTE_INFO"), (&lt;- JR.getInherited this "GDCustomGameLayerFactory" "groupInterface"), l_name, (&lt;- JR.getInherited this "GDCustomGameLayerFactory" "animationInterfaceFactoryInterfaceArray"), (&lt;- JR.getInherited this "GDCustomGameLayerFactory" "proceduralAnimationInterfaceFactoryInterfaceArray"), l_rectangle, (&lt;- JR.getInherited this "GDCustomGameLayerFactory" "rectangleArrayOfArrays"), l_gdObject, (&lt;- JR.call (&lt;- JR.getInherited this "GDCustomGameLayerFactory" "animationBehaviorFactory") "create_0" #[]), (&lt;- JR.getInherited this "GDCustomGameLayerFactory" "resetAnimationBehavior")])
    if JR.truth (&lt;- JR.call l_gameLayer "hasCollisionMask_0" #[]) then
        let _ := (&lt;- JR.call l_gameLayer "setCollidableInferface_1" #[(&lt;- JR.new "GDCustomMaskCollidableBehavior" #[l_collidableBehavior, (JV.bool true)])])
        pure ()
    else
        let _ := (&lt;- JR.call l_gameLayer "setCollidableInferface_1" #[(&lt;- JR.new "GDCustomCollidableBehavior" #[l_collidableBehavior, (JV.bool true)])])
        pure ()
    return l_gameLayer


def m_init_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_scaleX : JV := (JR.asF (JR.arg jargs 1))
    let mut l_scaleY : JV := (JR.asF (JR.arg jargs 2))
    let _ := (&lt;- JR.call l_gdObject "updateScale_2" #[l_scaleX, l_scaleY])
    let mut l_rectangle : JV := (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.getField (&lt;- JR.callStatic "PointFactory" "getInstance_0" #[]) "ZERO_ZERO"), (JR.toI ((&lt;- JR.mul (&lt;- JR.call (&lt;- JR.getInherited this "GDCustomGameLayerFactory" "layerInfo") "getWidth_0" #[]) l_scaleX))), (JR.toI ((&lt;- JR.mul (&lt;- JR.call (&lt;- JR.getInherited this "GDCustomGameLayerFactory" "layerInfo") "getHeight_0" #[]) l_scaleY)))])
    return l_rectangle


def jinit_10 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_primitiveDrawingAnimationFactory : JV := (JR.arg jargs 0)
    let mut l_gameLayerList : JV := (JR.arg jargs 1)
    let mut l_gameLayerDestroyedList : JV := (JR.arg jargs 2)
    let mut l_groupInterface : JV := (JR.arg jargs 3)
    let mut l_behaviorList : JV := (JR.arg jargs 4)
    let mut l_animationInterfaceFactoryInterfaceArray : JV := (JR.arg jargs 5)
    let mut l_proceduralAnimationInterfaceFactoryInterfaceArray : JV := (JR.arg jargs 6)
    let mut l_layerInfo : JV := (JR.arg jargs 7)
    let mut l_rectangleArrayOfArrays : JV := (JR.arg jargs 8)
    let mut l_animationBehaviorFactory : JV := (JR.arg jargs 9)
    let _ &lt;- JR.superInit "GDGameLayerFactory" this #[l_gameLayerList, l_gameLayerDestroyedList, l_groupInterface, l_behaviorList, l_animationInterfaceFactoryInterfaceArray, l_proceduralAnimationInterfaceFactoryInterfaceArray, l_layerInfo, l_rectangleArrayOfArrays, l_animationBehaviorFactory, (JV.bool true)]
    let _ &lt;- jfields this
    JR.setField this "primitiveDrawingAnimationFactory" l_primitiveDrawingAnimationFactory
    JR.setField this "width" (JR.asI (&lt;- JR.call l_layerInfo "getWidth_0" #[]))
    JR.setField this "height" (JR.asI (&lt;- JR.call l_layerInfo "getHeight_0" #[]))
    pure this

initialize JR.registerClass {
    name := "GDCustomGameLayerFactory",
    javaName := "org.allbinary.game.layer.GDCustomGameLayerFactory",
    super := "GDGameLayerFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[("primitiveDrawingAnimationFactory", JV.null), ("width", (JV.int 0)), ("height", (JV.int 0))],
    statics := #[],
    methods := #[
        ("create_6", #["int", "String", "GDObject", "float", "float", "GDConditionWithGroupActions"], false, m_create_6), 
        ("init_3", #["GDObject", "float", "float"], false, m_init_3), 
        ("jinit_10", #["AnimationInterfaceFactoryInterface", "BasicArrayList", "BasicArrayList", "GroupArr", "BasicArrayList", "AnimationInterfaceFactoryInterfaceArr", "BasicAnimationInterfaceFactoryInterfaceArr", "J_org_allbinary_graphics_Rectangle", "RectangleArrArr", "GDAnimationBehaviorBaseFactory"], false, jinit_10)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDCustomGameLayerFactory


</xsl:text>
</xsl:template>
</xsl:stylesheet>
