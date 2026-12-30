-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.special
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDConditionWithGroupActions

def jfields (this : JV) : JM JV := do
    JR.setField this "groupWithActionsList" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "actionForGroupsList" (<- JR.new "BasicArrayListD" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDConditionWithGroupActions" "NULL_GD_CONDITION_WITH_GROUP_ACTIONS" (<- JR.new "GDConditionWithGroupActions" #[])
    pure JV.null


def m_append_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuilder : JV := (JR.arg jargs 0)
    let _ := (<- JR.call l_stringBuilder "append_1" #[(JV.str "GDConditionWithGroupActions: ")])
    let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getField this "groupWithActionsList") "size_0" #[]))
    let _ := (<- JR.call l_stringBuilder "appendint_1" #[l_size])
    let _ := (<- JR.call l_stringBuilder "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "SPACE")])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let _ := (<- JR.call l_stringBuilder "append_1" #[(<- JR.call (<- JR.call (<- JR.getField this "groupWithActionsList") "get_1" #[l_index]) "toString_0" #[])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDConditionWithGroupActions",
    javaName := "org.allbinary.game.layer.special.GDConditionWithGroupActions",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("groupWithActionsList", JV.null), ("actionForGroupsList", JV.null)],
    statics := #[("NULL_GD_CONDITION_WITH_GROUP_ACTIONS", JV.null)],
    methods := #[
        ("append_1", #["StringMaker"], false, m_append_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDConditionWithGroupActions


