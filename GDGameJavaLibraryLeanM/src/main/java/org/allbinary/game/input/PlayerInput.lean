-- Generated Code Do Not Modify
-- package org.allbinary.game.input
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PlayerInput

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_onDownKey_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keyInteger : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.gt (<- JR.call l_keyInteger "intValue_0" #[]) (JV.int 0)) then
        let _ := (<- JR.call this "addKey_1" #[l_keyInteger])
        pure ()
    else
        pure ()
    pure JV.null


def m_onUpKeyEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keyInteger : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.gt (<- JR.call l_keyInteger "intValue_0" #[]) (JV.int 0)) then
        let _ := (<- JR.call this "addKeyForRemoval_1" #[l_keyInteger])
        pure ()
    else
        pure ()
    pure JV.null


def m_addKey_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keyInteger : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.cand (<- JR.getInherited this "PlayerInput" "isRemoveDuplicateKeyPresses") (do pure (<- JR.call (<- JR.getField this "keyEventList") "contains_1" #[l_keyInteger]))) then
        return JV.null
    if JR.truth (<- JR.ne l_keyInteger JV.null) then
        let _ := (<- JR.call (<- JR.getField this "keyEventList") "add_1" #[l_keyInteger])
        pure ()
    else
        let _ := (<- JR.call (<- JR.getInherited this "PlayerInput" "logUtil") "putF_3" #[(JV.str "Danger Passed Null KeyEvent"), this, (<- JR.getField (<- JR.getInherited this "PlayerInput" "commonStrings") "ADD")])
        pure ()
    pure JV.null


def m_addKeyForRemoval_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keyInteger : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "removalKeyEventList") "add_1" #[l_keyInteger])
    pure JV.null


def m_isKeyForRemoval_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keyInteger : JV := (JR.arg jargs 0)
    return (<- JR.call (<- JR.getField this "removalKeyEventList") "contains_1" #[l_keyInteger])


def m_clear_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callSuper "PlayerGameInput" this "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "keyEventList") "clear_0" #[])
    pure JV.null


def m_removeNonAIInputGameKeyEvents_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callSuper "PlayerGameInput" this "removeNonAIInputGameKeyEvents_0" #[])
    let mut l_list : JV := (<- JR.getField this "keyEventList")
    if true then
        let mut l_index : JV := (JR.asI (<- JR.call l_list "size_0" #[]))
        repeat
            let jtemp1 : JV := (JR.dec l_index)
            l_index := jtemp1
            
            if !(JR.truth (<- JR.ge jtemp1 (JV.int 0))) then break
            let _ := (<- JR.call l_list "removeAt_1" #[l_index])
            pure ()
        pure ()
    pure JV.null


def m_update_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callSuper "PlayerGameInput" this "update_0" #[])
    let mut l_removeList : JV := (<- JR.getField this "removalKeyEventList")
    let mut l_list : JV := (<- JR.getField this "keyEventList")
    let mut l_size : JV := (JR.asI (<- JR.call l_removeList "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_anyType : JV := (<- JR.aget (<- JR.getField l_removeList "objectArray") l_index)
            if true then
                let mut l_index2 : JV := (JR.asI (<- JR.call l_list "size_0" #[]))
                repeat
                    let jtemp2 : JV := (JR.dec l_index2)
                    l_index2 := jtemp2
                    
                    if !(JR.truth (<- JR.ge jtemp2 (JV.int 0))) then break
                    if JR.truth (<- JR.eq (<- JR.aget (<- JR.getField l_list "objectArray") l_index2) l_anyType) then
                        let _ := (<- JR.call l_list "removeAt_1" #[l_index2])
                        pure ()
                    pure ()
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (<- JR.call l_removeList "clear_0" #[])
    pure JV.null


def jinit_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keyEventList : JV := (JR.arg jargs 0)
    let mut l_removalKeyEventList : JV := (JR.arg jargs 1)
    let mut l_gameKeyEventList : JV := (JR.arg jargs 2)
    let mut l_removalGameKeyEventList : JV := (JR.arg jargs 3)
    let mut l_playerInputId : JV := (JR.asI (JR.arg jargs 4))
    let _ <- JR.superInit "PlayerGameInput" this #[l_gameKeyEventList, l_removalGameKeyEventList, l_playerInputId]
    let _ <- jfields this
    JR.setField this "keyEventList" l_keyEventList
    JR.setField this "removalKeyEventList" l_removalKeyEventList
    pure this

initialize JR.registerClass {
    name := "PlayerInput",
    javaName := "org.allbinary.game.input.PlayerInput",
    super := "PlayerGameInput",
    interfaces := #["DownKeyEventListenerInterface", "UpKeyEventListenerInterface"],
    isInterface := false,
    fields := #[("keyEventList", JV.null), ("removalKeyEventList", JV.null)],
    statics := #[],
    methods := #[
        ("onDownKey_1", #["Integer"], false, m_onDownKey_1), 
        ("onUpKeyEvent_1", #["Integer"], false, m_onUpKeyEvent_1), 
        ("addKey_1", #["Integer"], false, m_addKey_1), 
        ("addKeyForRemoval_1", #["Integer"], false, m_addKeyForRemoval_1), 
        ("isKeyForRemoval_1", #["Integer"], false, m_isKeyForRemoval_1), 
        ("clear_0", #[], false, m_clear_0), 
        ("removeNonAIInputGameKeyEvents_0", #[], false, m_removeNonAIInputGameKeyEvents_0), 
        ("update_0", #[], false, m_update_0), 
        ("jinit_5", #["BasicArrayList", "BasicArrayList", "BasicArrayList", "BasicArrayList", "int"], false, jinit_5)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PlayerInput


