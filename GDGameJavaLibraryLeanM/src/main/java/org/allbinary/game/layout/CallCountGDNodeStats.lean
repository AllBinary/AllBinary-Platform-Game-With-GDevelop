-- Generated Code Do Not Modify
-- package org.allbinary.game.layout
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CallCountGDNodeStats

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "TOTAL_CALLS" (JV.str "total calls: ")
    JR.setField this "SIZE" (JR.asI (JV.int 16))
    JR.setField this "totalCalls" (<- JR.newArray "J" 2 #[(<- JR.getField this "SIZE"), (JV.int 15000)])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    if true then
        let mut l_index2 : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index2 (<- JR.getField this "SIZE"))) then break
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_index (JV.int 15000))) then break
                    JR.aset (<- JR.aget (<- JR.getField this "totalCalls") l_index2) l_index (JV.int 0)
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            l_index2 := (JR.inc l_index2)
            pure ()
        pure ()
    pure JV.null


def m_push_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    let mut l_name : JV := (JR.asI (JR.arg jargs 1))
    JR.aset (<- JR.aget (<- JR.getField this "totalCalls") l_index) l_name (JR.inc (<- JR.aget (<- JR.aget (<- JR.getField this "totalCalls") l_index) l_name))
    pure JV.null


def m_log_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuilder : JV := (JR.arg jargs 0)
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    let mut l_commonSeps : JV := (<- JR.callStatic "CommonSeps" "getInstance_0" #[])
    let _ := (<- JR.call l_stringBuilder "delete_2" #[(JV.int 0), (<- JR.call l_stringBuilder "length_0" #[])])
    let _ := (<- JR.call l_stringBuilder "append_1" #[(<- JR.getField this "TOTAL_CALLS")])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.getField this "SIZE"))) then break
            if true then
                let mut l_index2 : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_index2 (JV.int 15000))) then break
                    if JR.truth (<- JR.gt (<- JR.aget (<- JR.aget (<- JR.getField this "totalCalls") l_index) l_index2) (JV.int 20)) then
                        let _ := (<- JR.call l_stringBuilder "appendint_1" #[l_index])
                        let _ := (<- JR.call l_stringBuilder "append_1" #[(<- JR.getField l_commonSeps "COLON")])
                        let _ := (<- JR.call l_stringBuilder "appendint_1" #[l_index2])
                        let _ := (<- JR.call l_stringBuilder "append_1" #[(<- JR.getField l_commonSeps "COLON")])
                        let _ := (<- JR.call l_stringBuilder "appendlong_1" #[(JR.toJ (<- JR.aget (<- JR.aget (<- JR.getField this "totalCalls") l_index) l_index2))])
                        pure ()
                    l_index2 := (JR.inc l_index2)
                    pure ()
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (<- JR.call l_stringBuilder "append_1" #[(<- JR.getField l_commonSeps "NEW_LINE")])
    if JR.truth (<- JR.gt (<- JR.call l_stringBuilder "length_0" #[]) (<- JR.add (<- JR.call (<- JR.getField this "TOTAL_CALLS") "length_0" #[]) (JV.int 1))) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuilder "toString_0" #[]), this, (<- JR.getField l_commonStrings "PROCESS")])
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "CallCountGDNodeStats",
    javaName := "org.allbinary.game.layout.CallCountGDNodeStats",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("TOTAL_CALLS", JV.null), ("SIZE", (JV.int 0)), ("totalCalls", JV.null)],
    statics := #[],
    methods := #[
        ("reset_0", #[], false, m_reset_0), 
        ("push_2", #["int", "int"], false, m_push_2), 
        ("log_1", #["StringMaker"], false, m_log_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CallCountGDNodeStats


