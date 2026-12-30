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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCustomCollidableBehavior</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.special
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDCustomCollidableBehavior

def jfields (this : JV) : JM JV := do
    JR.setField this "stringUtil" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_isCollision_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ownerLayer : JV := (JR.arg jargs 0)
    let mut l_collisionLayer : JV := (JR.arg jargs 1)
    let mut l_collisionMaskCustomGameLayer : JV := (l_collisionLayer)
    return (&lt;- JR.callSuper "CollidableBaseBehavior" this "isCollision_2" #[l_ownerLayer, l_collisionLayer])


def m_isCollision2_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ownerLayer : JV := (JR.arg jargs 0)
    let mut l_collisionLayer : JV := (JR.arg jargs 1)
    if JR.truth (&lt;- JR.gt (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField ((&lt;- JR.call l_collisionLayer "getCollidableInferface_0" #[])) "conditionWIthGroupActions") "groupWithActionsList") "size_0" #[]) (JV.int 0)) then
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.call l_ownerLayer "getGroupInterface_0" #[]) (JV.int 0)) (&lt;- JR.aget (&lt;- JR.call l_collisionLayer "getGroupInterface_0" #[]) (JV.int 0))) then
            return (&lt;- JR.callSuper "CollidableBaseBehavior" this "isCollision_2" #[l_ownerLayer, l_collisionLayer])
        pure ()
    else
        pure ()
    return (JV.bool false)


def m_collide_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ownerLayer : JV := (JR.arg jargs 0)
    let mut l_collisionLayer : JV := (JR.arg jargs 1)
    if JR.truth (&lt;- JR.call (l_collisionLayer) "isDestroyed_0" #[]) then
        return JV.null
    if JR.truth (&lt;- JR.call (l_ownerLayer) "isDestroyed_0" #[]) then
        return JV.null
    if JR.truth (&lt;- JR.gt (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "conditionWIthGroupActions") "groupWithActionsList") "size_0" #[]) (JV.int 0)) then
        let mut l_groupInterfaceArray : JV := (&lt;- JR.call l_collisionLayer "getGroupInterface_0" #[])
        let mut l_size : JV := (JR.asI (&lt;- JR.alen l_groupInterfaceArray))
        let mut l_indexOfGroup : JV := (JR.asI (JV.int 0))
        let mut l_node : JV := JV.null
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
                l_indexOfGroup := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "conditionWIthGroupActions") "groupWithActionsList") "indexOf_1" #[(&lt;- JR.aget l_groupInterfaceArray l_index)]))
                if JR.truth (&lt;- JR.ge l_indexOfGroup (JV.int 0)) then
                    l_node := ((&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "conditionWIthGroupActions") "actionForGroupsList") "get_1" #[l_indexOfGroup]))
                    if JR.truth (JV.bool true) then
                        throw (&lt;- JR.new "RuntimeException" #[])
                    let mut l_tempGameLayerUtil : JV := (&lt;- JR.callStatic "TempGameLayerUtil" "getInstance_0" #[])
                    let _ := (&lt;- JR.call l_tempGameLayerUtil "clear_0" #[])
                    JR.aset (&lt;- JR.getField l_tempGameLayerUtil "gameLayerArray") (JV.int 0) l_ownerLayer
                    JR.aset (&lt;- JR.getField l_tempGameLayerUtil "gameLayerArray") (JV.int 1) l_collisionLayer
                    let _ := (&lt;- JR.call l_tempGameLayerUtil "clear2_0" #[])
                    pure ()
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        pure ()
    else
        pure ()
    pure JV.null


def m_isCollisionInterface_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ownerLayer : JV := (JR.arg jargs 0)
    let mut l_collidableInterfaceCompositeInterface : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callStatic "ForcedLogUtil" "log_2" #[(JV.str "No Longer Used"), this])
    return (JV.bool false)


def m_collideInterface_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ownerLayer : JV := (JR.arg jargs 0)
    let mut l_collidableInterfaceCompositeInterface : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callStatic "ForcedLogUtil" "log_2" #[(JV.str "No Longer Used"), this])
    pure JV.null


def m_toString_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ownerLayer : JV := (JR.arg jargs 0)
    let mut l_collisionLayer : JV := (JR.arg jargs 1)
    let mut l_stringBuilder : JV := (JR.arg jargs 2)
    let mut l_size : JV := (JR.asI (&lt;- JR.alen (&lt;- JR.call l_ownerLayer "getGroupInterface_0" #[])))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            let _ := (&lt;- JR.call l_stringBuilder "append_1" #[(&lt;- JR.call (&lt;- JR.getField this "stringUtil") "toString_1" #[(&lt;- JR.aget (&lt;- JR.call l_ownerLayer "getGroupInterface_0" #[]) l_index)])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (&lt;- JR.call l_stringBuilder "append_1" #[(JV.str " != ")])
    l_size := (JR.asI (&lt;- JR.alen (&lt;- JR.call l_collisionLayer "getGroupInterface_0" #[])))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            let _ := (&lt;- JR.call l_stringBuilder "append_1" #[(&lt;- JR.call (&lt;- JR.getField this "stringUtil") "toString_1" #[(&lt;- JR.aget (&lt;- JR.call l_collisionLayer "getGroupInterface_0" #[]) l_index)])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (&lt;- JR.call l_stringBuilder "toString_0" #[])


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_collidableBehavior : JV := (JR.arg jargs 0)
    let mut l_collidable : JV := (JR.arg jargs 1)
    let _ &lt;- JR.superInit "CollidableBaseBehavior" this #[l_collidable]
    let _ &lt;- jfields this
    JR.setField this "conditionWIthGroupActions" l_collidableBehavior
    pure this

initialize JR.registerClass {
    name := "GDCustomCollidableBehavior",
    javaName := "org.allbinary.game.layer.special.GDCustomCollidableBehavior",
    super := "CollidableBaseBehavior",
    interfaces := #[],
    isInterface := false,
    fields := #[("stringUtil", JV.null), ("conditionWIthGroupActions", JV.null)],
    statics := #[],
    methods := #[
        ("isCollision_2", #["CollidableCompositeLayer", "CollidableCompositeLayer"], false, m_isCollision_2), 
        ("isCollision2_2", #["CollidableCompositeLayer", "CollidableCompositeLayer"], false, m_isCollision2_2), 
        ("collide_2", #["CollidableCompositeLayer", "CollidableCompositeLayer"], false, m_collide_2), 
        ("isCollisionInterface_2", #["CollidableCompositeLayer", "CollidableInterfaceCompositeInterface"], false, m_isCollisionInterface_2), 
        ("collideInterface_2", #["CollidableCompositeLayer", "CollidableInterfaceCompositeInterface"], false, m_collideInterface_2), 
        ("toString_3", #["CollidableCompositeLayer", "CollidableCompositeLayer", "StringMaker"], false, m_toString_3), 
        ("jinit_2", #["GDConditionWithGroupActions", "boolean"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDCustomCollidableBehavior


</xsl:text>
</xsl:template>
</xsl:stylesheet>
