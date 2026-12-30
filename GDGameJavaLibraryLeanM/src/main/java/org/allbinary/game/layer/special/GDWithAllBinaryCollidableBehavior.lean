-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.special
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDWithAllBinaryCollidableBehavior

def jfields (this : JV) : JM JV := do
    JR.setField this "IS_COLLISION" (JV.str "isCollision")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_isCollision_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ownerLayer : JV := (JR.arg jargs 0)
    let mut l_collisionLayer : JV := (JR.arg jargs 1)
    let mut l_gdWithAllBinaryCollidableBehavior : JV := ((<- JR.call l_collisionLayer "getCollidableInferface_0" #[]))
    if JR.truth (<- JR.gt (<- JR.call (<- JR.getField (<- JR.getField l_gdWithAllBinaryCollidableBehavior "conditionWIthGroupActions") "groupWithActionsList") "size_0" #[]) (JV.int 0)) then
        if JR.truth (<- JR.ne (<- JR.aget (<- JR.call l_ownerLayer "getGroupInterface_0" #[]) (JV.int 0)) (<- JR.aget (<- JR.call l_collisionLayer "getGroupInterface_0" #[]) (JV.int 0))) then
            if JR.truth (<- JR.ne l_ownerLayer l_collisionLayer) then
                return (<- JR.callSuper "CollidableBaseBehavior" this "isCollision_2" #[l_ownerLayer, l_collisionLayer])
            pure ()
        pure ()
    else
        pure ()
    return (JV.bool false)


def m_collide_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ownerLayer : JV := (JR.arg jargs 0)
    let mut l_collisionLayer : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.call (l_collisionLayer) "isDestroyed_0" #[]) then
        return JV.null
    if JR.truth (<- JR.call (l_ownerLayer) "isDestroyed_0" #[]) then
        return JV.null
    if JR.truth (<- JR.gt (<- JR.call (<- JR.getField (<- JR.getField this "conditionWIthGroupActions") "groupWithActionsList") "size_0" #[]) (JV.int 0)) then
        let mut l_groupInterfaceArray : JV := (<- JR.call l_collisionLayer "getGroupInterface_0" #[])
        let mut l_size : JV := (JR.asI (<- JR.alen l_groupInterfaceArray))
        let mut l_indexOfGroup : JV := (JR.asI (JV.int 0))
        let mut l_node : JV := JV.null
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                l_indexOfGroup := (JR.asI (<- JR.call (<- JR.getField (<- JR.getField this "conditionWIthGroupActions") "groupWithActionsList") "indexOf_1" #[(<- JR.aget l_groupInterfaceArray l_index)]))
                if JR.truth (<- JR.ge l_indexOfGroup (JV.int 0)) then
                    l_node := ((<- JR.call (<- JR.getField (<- JR.getField this "conditionWIthGroupActions") "actionForGroupsList") "get_1" #[l_indexOfGroup]))
                    let mut l_tempGameLayerUtil : JV := (<- JR.callStatic "TempGameLayerUtil" "getInstance_0" #[])
                    let _ := (<- JR.call l_tempGameLayerUtil "clear_0" #[])
                    JR.aset (<- JR.getField l_tempGameLayerUtil "gameLayerArray") (JV.int 0) l_ownerLayer
                    JR.aset (<- JR.getField l_tempGameLayerUtil "gameLayerArray") (JV.int 1) l_collisionLayer
                    let _ := (<- JR.call l_tempGameLayerUtil "clear2_0" #[])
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
    let _ := (<- JR.callStatic "ForcedLogUtil" "log_2" #[(JV.str "No Longer Used"), this])
    return (JV.bool false)


def m_collideInterface_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ownerLayer : JV := (JR.arg jargs 0)
    let mut l_collidableInterfaceCompositeInterface : JV := (JR.arg jargs 1)
    let _ := (<- JR.callStatic "ForcedLogUtil" "log_2" #[(JV.str "No Longer Used"), this])
    pure JV.null


def m_toString_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ownerLayer : JV := (JR.arg jargs 0)
    let mut l_collisionLayer : JV := (JR.arg jargs 1)
    let mut l_stringBuilder : JV := (JR.arg jargs 2)
    let mut l_stringUtil : JV := (<- JR.callStatic "StringUtil" "getInstance_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.alen (<- JR.call l_ownerLayer "getGroupInterface_0" #[])))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let _ := (<- JR.call l_stringBuilder "append_1" #[(<- JR.call l_stringUtil "toString_1" #[(<- JR.aget (<- JR.call l_ownerLayer "getGroupInterface_0" #[]) l_index)])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (<- JR.call l_stringBuilder "append_1" #[(JV.str " != ")])
    l_size := (JR.asI (<- JR.alen (<- JR.call l_collisionLayer "getGroupInterface_0" #[])))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let _ := (<- JR.call l_stringBuilder "append_1" #[(<- JR.call l_stringUtil "toString_1" #[(<- JR.aget (<- JR.call l_collisionLayer "getGroupInterface_0" #[]) l_index)])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (<- JR.call l_stringBuilder "toString_0" #[])


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_collidableBehavior : JV := (JR.arg jargs 0)
    let mut l_collidable : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "CollidableBaseBehavior" this #[l_collidable]
    let _ <- jfields this
    JR.setField this "conditionWIthGroupActions" l_collidableBehavior
    pure this

initialize JR.registerClass {
    name := "GDWithAllBinaryCollidableBehavior",
    javaName := "org.allbinary.game.layer.special.GDWithAllBinaryCollidableBehavior",
    super := "CollidableBaseBehavior",
    interfaces := #[],
    isInterface := false,
    fields := #[("conditionWIthGroupActions", JV.null), ("IS_COLLISION", JV.null)],
    statics := #[],
    methods := #[
        ("isCollision_2", #["CollidableCompositeLayer", "CollidableCompositeLayer"], false, m_isCollision_2), 
        ("collide_2", #["CollidableCompositeLayer", "CollidableCompositeLayer"], false, m_collide_2), 
        ("isCollisionInterface_2", #["CollidableCompositeLayer", "CollidableInterfaceCompositeInterface"], false, m_isCollisionInterface_2), 
        ("collideInterface_2", #["CollidableCompositeLayer", "CollidableInterfaceCompositeInterface"], false, m_collideInterface_2), 
        ("toString_3", #["CollidableCompositeLayer", "CollidableCompositeLayer", "StringMaker"], false, m_toString_3), 
        ("jinit_2", #["GDConditionWithGroupActions", "boolean"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDWithAllBinaryCollidableBehavior


