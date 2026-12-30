-- Generated Code Do Not Modify
-- package org.allbinary.game.layout
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CallStackGDNodeStats

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "SIZE" (JR.asI (JV.int 16))
    JR.setField this "callStack" (<- JR.newArray "I" 2 #[(<- JR.getField this "SIZE"), (JV.int 6000)])
    JR.setField this "total" (JR.asI (JV.int 0))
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
                    if !(JR.truth (<- JR.lt l_index (<- JR.getField this "total"))) then break
                    JR.aset (<- JR.aget (<- JR.getField this "callStack") l_index2) l_index (JV.int 0)
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            l_index2 := (JR.inc l_index2)
            pure ()
        pure ()
    JR.setField this "total" (JR.asI (JV.int 0))
    pure JV.null


def m_push_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    let mut l_name : JV := (JR.asI (JR.arg jargs 1))
    let jtemp1 : JV := (<- JR.getField this "total")
    JR.setField this "total" (JR.inc jtemp1)
    JR.aset (<- JR.aget (<- JR.getField this "callStack") l_index) jtemp1 l_name
    pure JV.null


def m_log_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuilder : JV := (JR.arg jargs 0)
    let mut l_anyType : JV := (JR.arg jargs 1)
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    let mut l_commonSeps : JV := (<- JR.callStatic "CommonSeps" "getInstance_0" #[])
    let _ := (<- JR.call l_stringBuilder "delete_2" #[(JV.int 0), (<- JR.call l_stringBuilder "length_0" #[])])
    if true then
        let mut l_index2 : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index2 (<- JR.getField this "total"))) then break
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_index (<- JR.getField this "SIZE"))) then break
                    if JR.truth (<- JR.ne (<- JR.aget (<- JR.aget (<- JR.getField this "callStack") l_index) l_index2) (JV.int 0)) then
                        let _ := (<- JR.call l_stringBuilder "appendint_1" #[l_index2])
                        let _ := (<- JR.call l_stringBuilder "append_1" #[(<- JR.getField l_commonSeps "COLON")])
                        let _ := (<- JR.call l_stringBuilder "appendint_1" #[l_index])
                        let _ := (<- JR.call l_stringBuilder "append_1" #[(<- JR.getField l_commonSeps "COLON")])
                        let _ := (<- JR.call l_stringBuilder "appendint_1" #[(JR.toI (<- JR.aget (<- JR.aget (<- JR.getField this "callStack") l_index) l_index2))])
                        let _ := (<- JR.call l_stringBuilder "append_1" #[(<- JR.getField l_commonSeps "SEMICOLON")])
                        if JR.truth (<- JR.gt (<- JR.call l_stringBuilder "length_0" #[]) (JV.int 256)) then
                            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuilder "toString_0" #[]), l_anyType, (<- JR.getField l_commonStrings "PROCESS")])
                            let _ := (<- JR.call l_stringBuilder "delete_2" #[(JV.int 0), (<- JR.call l_stringBuilder "length_0" #[])])
                            pure ()
                        pure ()
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            l_index2 := (JR.inc l_index2)
            pure ()
        pure ()
    if JR.truth (<- JR.gt (<- JR.call l_stringBuilder "length_0" #[]) (JV.int 0)) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuilder "toString_0" #[]), l_anyType, (<- JR.getField l_commonStrings "PROCESS")])
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "CallStackGDNodeStats",
    javaName := "org.allbinary.game.layout.CallStackGDNodeStats",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("SIZE", (JV.int 0)), ("callStack", JV.null), ("total", (JV.int 0))],
    statics := #[],
    methods := #[
        ("reset_0", #[], false, m_reset_0), 
        ("push_2", #["int", "int"], false, m_push_2), 
        ("log_2", #["StringMaker", "Any"], false, m_log_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CallStackGDNodeStats


