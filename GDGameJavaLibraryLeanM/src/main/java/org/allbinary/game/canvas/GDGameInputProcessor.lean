-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDGameInputProcessor

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "gameInputStrings" (<- JR.callStatic "GameInputStrings" "getInstance_0" #[])
    JR.setField this "heldLetters" (<- JR.newArray "Z" 1 #[(JV.int 26)])
    JR.setField this "currentLetters" (<- JR.getStatic "GDGameInputProcessor" "NO_LETTERS")
    JR.setField this "digitEvents" (<- JR.call this "createDigitEvents_0" #[])
    JR.setField this "physicalSpace" (<- JR.callStatic "GameKeyEvent" "createEvent_3" #[this, (JV.int 0), (<- JR.getField (<- JR.getStatic "GDGameInputProcessor" "SPACE") "code")])
    JR.setField this "physicalControl" (<- JR.callStatic "GameKeyEvent" "createEvent_3" #[this, (JV.int 0), (<- JR.getField (<- JR.getStatic "GDGameInputProcessor" "CONTROL") "code")])
    JR.setField this "gameKeyEventList" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "removalGameKeyEventList" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "keyEventList" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "removalKeyEventList" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "playerGameInput" (<- JR.new "PlayerInput" #[(<- JR.getField this "keyEventList"), (<- JR.getField this "removalKeyEventList"), (<- JR.getField this "gameKeyEventList"), (<- JR.getField this "removalGameKeyEventList"), (JV.int 0)])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDGameInputProcessor" "LETTER_SCENES" (<- JR.new "WeakHashMap" #[])
    JR.setStatic "GDGameInputProcessor" "NO_LETTERS" (<- JR.new "ConcurrentLinkedQueue" #[])
    JR.setStatic "GDGameInputProcessor" "activeLetters" (<- JR.getStatic "GDGameInputProcessor" "NO_LETTERS")
    JR.setStatic "GDGameInputProcessor" "SPACE" (<- JR.new "GDGameInputProcessor_PhysicalKey" #[(JV.int 32)])
    JR.setStatic "GDGameInputProcessor" "CONTROL" (<- JR.new "GDGameInputProcessor_PhysicalKey" #[(JV.int 17)])
    JR.setStatic "GDGameInputProcessor" "RETURN" (<- JR.new "GDGameInputProcessor_PhysicalKey" #[(<- JR.getStatic "J_javax_microedition_lcdui_Canvas" "KEY_NUM0")])
    JR.setStatic "GDGameInputProcessor" "DIGITS" (<- JR.callStatic "GDGameInputProcessor" "createDigitKeys_0" #[])
    pure JV.null


def m_enqueueBoundLetter_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_letter : JV := (JR.asI (JR.arg jargs 0))
    let mut l_down : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.lt l_letter (JV.char 65)) (do pure (<- JR.gt l_letter (JV.char 90)))) (do pure (<- JR.eq ((<- JR.band (<- JR.getStatic "GDGameInputProcessor" "boundLetters") ((<- JR.shl (JV.int 1) ((<- JR.sub l_letter (JV.char 65))))))) (JV.int 0)))) then
        return (JV.bool false)
    return (<- JR.callStatic "GDGameInputProcessor" "enqueueLetter_2" #[l_letter, l_down])


def m_registerLetterInput_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_scene : JV := (JR.arg jargs 0)
    let jmonitor <- JR.enterMonitor (<- JR.getStatic "GDGameInputProcessor" "LETTER_SCENES")
    try
        if JR.truth (JR.not (<- JR.call (<- JR.getStatic "GDGameInputProcessor" "LETTER_SCENES") "containsKey_1" #[l_scene])) then
            let _ := (<- JR.call (<- JR.getStatic "GDGameInputProcessor" "LETTER_SCENES") "put_2" #[l_scene, (<- JR.new "ConcurrentLinkedQueue" #[])])
            pure ()
        pure ()
    finally
        JR.leaveMonitor jmonitor
    pure JV.null


def m_enqueueLetter_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_letter : JV := (JR.asI (JR.arg jargs 0))
    let mut l_down : JV := (JR.arg jargs 1)
    let mut l_events : JV := (<- JR.getStatic "GDGameInputProcessor" "activeLetters")
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq l_events (<- JR.getStatic "GDGameInputProcessor" "NO_LETTERS")) (do pure (<- JR.lt l_letter (JV.char 65)))) (do pure (<- JR.gt l_letter (JV.char 90)))) then
        return (JV.bool false)
    let _ := (<- JR.call l_events "offer_1" #[(<- JR.cond l_down (do pure l_letter) (do pure (JR.neg l_letter)))])
    return (JV.bool true)


def m_processLetters_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_globals : JV := (JR.arg jargs 0)
    let mut l_manager : JV := (JR.arg jargs 1)
    let mut l_events : JV := JV.null
    let mut l_polled : JV := (JR.asI (<- JR.call (<- JR.getField l_globals "instructions") "polledLetterMask_0" #[]))
    let jmonitor <- JR.enterMonitor (<- JR.getStatic "GDGameInputProcessor" "LETTER_SCENES")
    try
        if JR.truth (<- JR.cand (<- JR.ne l_polled (JV.int 0)) (do pure (JR.not (<- JR.call (<- JR.getStatic "GDGameInputProcessor" "LETTER_SCENES") "containsKey_1" #[l_globals])))) then
            let _ := (<- JR.callStatic "GDGameInputProcessor" "registerLetterInput_1" #[l_globals])
            pure ()
        if JR.truth (JR.not (<- JR.call (<- JR.getStatic "GDGameInputProcessor" "LETTER_SCENES") "containsKey_1" #[l_globals])) then
            if true then
                let mut l_key : JV := (JR.asI (JR.toI (JV.char 97)))
                repeat
                    if !(JR.truth (<- JR.cand (<- JR.le l_key (JV.char 122)) (do pure (<- JR.lt l_key (<- JR.alen (<- JR.getField l_globals "inputProcessorArray")))))) then break
                    if JR.truth (<- JR.instanceOf (<- JR.aget (<- JR.getField l_globals "inputProcessorArray") l_key) "GDRGameInputProcessor") then
                        let _ := (<- JR.callStatic "GDGameInputProcessor" "registerLetterInput_1" #[l_globals])
                        break
                    l_key := (JR.inc l_key)
                    pure ()
                pure ()
            pure ()
        l_events := (<- (do let jmap := (<- JR.getStatic "GDGameInputProcessor" "LETTER_SCENES"); let ja : Array JV := #[l_globals, (<- JR.getStatic "GDGameInputProcessor" "NO_LETTERS")]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv))
        pure ()
    finally
        JR.leaveMonitor jmonitor
    if JR.truth (<- JR.ne (<- JR.getField this "currentLetters") l_events) then
        if true then
            let mut l_i : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_i (<- JR.alen (<- JR.getField this "heldLetters")))) then break
                JR.aset (<- JR.getField this "heldLetters") l_i (JV.bool false)
                l_i := (JR.inc l_i)
                pure ()
            pure ()
        JR.setField this "currentLetters" l_events
        pure ()
    JR.setStatic "GDGameInputProcessor" "activeLetters" l_events
    if JR.truth (<- JR.eq l_events (<- JR.getStatic "GDGameInputProcessor" "NO_LETTERS")) then
        JR.setStatic "GDGameInputProcessor" "boundLetters" (JR.asI (JV.int 0))
        return JV.null
    let mut l_edge : JV := (<- JR.call l_events "poll_0" #[])
    if JR.truth (<- JR.ne l_edge JV.null) then
        let mut l_letter : JV := (JR.asI (<- JR.callStatic "Math" "abs_1" #[l_edge]))
        let _ := (<- JR.call (<- JR.getField l_globals "instructions") "key_2" #[l_letter, (<- JR.gt l_edge (JV.int 0))])
        JR.aset (<- JR.getField this "heldLetters") (<- JR.sub l_letter (JV.char 65)) (<- JR.gt l_edge (JV.int 0))
        pure ()
    let mut l_bindings : JV := (JR.asI l_polled)
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        let mut jfor2 := true
        repeat
            if !jfor2 then
                l_i := (JR.inc l_i)
                pure ()
            jfor2 := false
            if !(JR.truth (<- JR.lt l_i (<- JR.alen (<- JR.getField this "heldLetters")))) then break
            let mut l_code : JV := (JR.asI (<- JR.add (JV.char 97) l_i))
            if JR.truth (<- JR.cor (<- JR.ge l_code (<- JR.alen (<- JR.getField l_globals "inputProcessorArray"))) (do pure (JR.not ((<- JR.instanceOf (<- JR.aget (<- JR.getField l_globals "inputProcessorArray") l_code) "GDRGameInputProcessor"))))) then
                continue
            l_bindings := (JR.castLike l_bindings (<- JR.bor l_bindings (<- JR.shl (JV.int 1) l_i)))
            let mut l_released : JV := (<- JR.cand (<- JR.ne l_edge JV.null) (do pure (<- JR.eq l_edge (JR.neg ((<- JR.add (JV.char 65) l_i))))))
            if JR.truth (<- JR.cand (JR.not (<- JR.aget (<- JR.getField this "heldLetters") l_i)) (do pure (JR.not l_released))) then
                continue
            let mut l_key : JV := (<- JR.callStatic "GameKeyEvent" "createEvent_3" #[this, (JV.int 0), l_code])
            if JR.truth l_released then
                let _ := (<- JR.call (<- JR.aget (<- JR.getField l_globals "inputProcessorArray") l_code) "processReleasedEvent_2" #[l_manager, l_key])
                pure ()
            else
                let _ := (<- JR.call (<- JR.aget (<- JR.getField l_globals "inputProcessorArray") l_code) "processEvent_2" #[l_manager, l_key])
                pure ()
            pure ()
        pure ()
    JR.setStatic "GDGameInputProcessor" "boundLetters" (JR.asI l_bindings)
    pure JV.null


def m_createDigitKeys_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keys : JV := (<- JR.newArray "L" 1 #[(JV.int 10)])
    JR.aset l_keys (JV.int 0) (<- JR.getStatic "GDGameInputProcessor" "RETURN")
    if true then
        let mut l_digit : JV := (JR.asI (JV.int 1))
        repeat
            if !(JR.truth (<- JR.lt l_digit (<- JR.alen l_keys))) then break
            JR.aset l_keys l_digit (<- JR.new "GDGameInputProcessor_PhysicalKey" #[(<- JR.add (<- JR.getStatic "J_javax_microedition_lcdui_Canvas" "KEY_NUM0") l_digit)])
            l_digit := (JR.inc l_digit)
            pure ()
        pure ()
    return l_keys


def m_createDigitEvents_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_events : JV := (<- JR.newArray "L" 1 #[(<- JR.alen (<- JR.getStatic "GDGameInputProcessor" "DIGITS"))])
    if true then
        let mut l_digit : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_digit (<- JR.alen l_events))) then break
            JR.aset l_events l_digit (<- JR.callStatic "GameKeyEvent" "createEvent_3" #[this, (JV.int 0), (<- JR.getField (<- JR.aget (<- JR.getStatic "GDGameInputProcessor" "DIGITS") l_digit) "code")])
            l_digit := (JR.inc l_digit)
            pure ()
        pure ()
    return l_events


def m_enqueueDigit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_digit : JV := (JR.asI (JR.arg jargs 0))
    let mut l_down : JV := (JR.arg jargs 1)
    return (<- JR.call (<- JR.aget (<- JR.getStatic "GDGameInputProcessor" "DIGITS") l_digit) "enqueue_1" #[l_down])


def m_enqueueControl_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_down : JV := (JR.arg jargs 0)
    return (<- JR.call (<- JR.getStatic "GDGameInputProcessor" "CONTROL") "enqueue_1" #[l_down])


def m_enqueueSpace_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_down : JV := (JR.arg jargs 0)
    return (<- JR.call (<- JR.getStatic "GDGameInputProcessor" "SPACE") "enqueue_1" #[l_down])


def m_enqueueReturn_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_down : JV := (JR.arg jargs 0)
    return (<- JR.call (<- JR.getStatic "GDGameInputProcessor" "RETURN") "enqueue_1" #[l_down])


def m_process_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allbinaryLayerManager : JV := (JR.arg jargs 0)
    let mut l_specialAnimation : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.eq l_specialAnimation (<- JR.callStatic "SpecialAnimation" "getInstance_0" #[])) then
        return JV.null
    let mut l_globals : JV := (<- JR.call (l_specialAnimation) "getGlobals_0" #[])
    let _ := (<- JR.call this "processLetters_2" #[l_globals, l_allbinaryLayerManager])
    let _ := (<- JR.call (<- JR.getStatic "GDGameInputProcessor" "SPACE") "process_3" #[l_globals, l_allbinaryLayerManager, (<- JR.getField this "physicalSpace")])
    let _ := (<- JR.call (<- JR.getStatic "GDGameInputProcessor" "CONTROL") "process_3" #[l_globals, l_allbinaryLayerManager, (<- JR.getField this "physicalControl")])
    if true then
        let mut l_digit : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_digit (<- JR.alen (<- JR.getStatic "GDGameInputProcessor" "DIGITS")))) then break
            let _ := (<- JR.call (<- JR.aget (<- JR.getStatic "GDGameInputProcessor" "DIGITS") l_digit) "process_3" #[l_globals, l_allbinaryLayerManager, (<- JR.aget (<- JR.getField this "digitEvents") l_digit)])
            l_digit := (JR.inc l_digit)
            pure ()
        pure ()
    let mut l_gameKeyEvent : JV := JV.null
    let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getField this "gameKeyEventList") "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_gameKeyEvent := (<- JR.call (<- JR.getField this "gameKeyEventList") "get_1" #[l_index])
            let _ := (<- JR.call (<- JR.getField l_globals "instructions") "key_2" #[(<- JR.call l_gameKeyEvent "getKey_0" #[]), (JV.bool true)])
            let _ := (<- JR.call (<- JR.aget (<- JR.getField l_globals "inputProcessorArray") (<- JR.call l_gameKeyEvent "getKey_0" #[])) "processEvent_2" #[l_allbinaryLayerManager, l_gameKeyEvent])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let mut l_size2 : JV := (JR.asI (<- JR.call (<- JR.getField this "removalGameKeyEventList") "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size2)) then break
            l_gameKeyEvent := (<- JR.call (<- JR.getField this "removalGameKeyEventList") "get_1" #[l_index])
            let _ := (<- JR.call (<- JR.getField l_globals "instructions") "key_2" #[(<- JR.call l_gameKeyEvent "getKey_0" #[]), (JV.bool false)])
            let _ := (<- JR.call (<- JR.aget (<- JR.getField l_globals "inputProcessorArray") (<- JR.call l_gameKeyEvent "getKey_0" #[])) "processReleasedEvent_2" #[l_allbinaryLayerManager, l_gameKeyEvent])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let mut l_keyAsInteger : JV := JV.null
    let mut l_size3 : JV := (JR.asI (<- JR.call (<- JR.getField this "keyEventList") "size_0" #[]))
    if JR.truth (<- JR.gt l_size3 (JV.int 0)) then
        l_keyAsInteger := (<- JR.call (<- JR.getField this "keyEventList") "get_1" #[(JV.int 0)])
        let _ := (<- JR.call (<- JR.aget (<- JR.getField l_globals "anyKeyProcessorArray") (JV.int 0)) "process_2" #[l_allbinaryLayerManager, l_keyAsInteger])
        pure ()
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size3)) then break
            l_keyAsInteger := (<- JR.call (<- JR.getField this "keyEventList") "get_1" #[l_index])
            let _ := (<- JR.call (<- JR.aget (<- JR.getField l_globals "unmappedInputProcessorArray") (<- JR.call l_keyAsInteger "intValue_0" #[])) "process_2" #[l_allbinaryLayerManager, l_keyAsInteger])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let mut l_size4 : JV := (JR.asI (<- JR.call (<- JR.getField this "removalKeyEventList") "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size4)) then break
            l_keyAsInteger := (<- JR.call (<- JR.getField this "removalKeyEventList") "get_1" #[l_index])
            let _ := (<- JR.call (<- JR.aget (<- JR.getField l_globals "unmappedInputProcessorArray") (<- JR.call l_keyAsInteger "intValue_0" #[])) "processReleased_2" #[l_allbinaryLayerManager, l_keyAsInteger])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (<- JR.call this "processInput_1" #[l_allbinaryLayerManager])
    pure JV.null


def m_processInput_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allbinaryLayerManager : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.call (<- JR.getField this "playerGameInput") "update_0" #[])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (<- JR.getField (<- JR.getField this "gameInputStrings") "PROCESS_INPUT")])
            pure ()
        else
            throw jex0
    pure JV.null


def m_getPlayerGameInput_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "playerGameInput")


def m_getGameKeyEventList_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "gameKeyEventList")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDGameInputProcessor",
    javaName := "org.allbinary.game.canvas.GDGameInputProcessor",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("gameInputStrings", JV.null), ("heldLetters", JV.null), ("currentLetters", JV.null), ("digitEvents", JV.null), ("physicalSpace", JV.null), ("physicalControl", JV.null), ("gameKeyEventList", JV.null), ("removalGameKeyEventList", JV.null), ("keyEventList", JV.null), ("removalKeyEventList", JV.null), ("playerGameInput", JV.null)],
    statics := #[("LETTER_SCENES", JV.null), ("NO_LETTERS", JV.null), ("activeLetters", JV.null), ("boundLetters", (JV.int 0)), ("SPACE", JV.null), ("CONTROL", JV.null), ("RETURN", JV.null), ("DIGITS", JV.null)],
    methods := #[
        ("enqueueBoundLetter_2", #["int", "boolean"], true, m_enqueueBoundLetter_2), 
        ("registerLetterInput_1", #["GDSceneGlobals"], true, m_registerLetterInput_1), 
        ("enqueueLetter_2", #["int", "boolean"], true, m_enqueueLetter_2), 
        ("processLetters_2", #["GDSceneGlobals", "AllBinaryLayerManager"], false, m_processLetters_2), 
        ("createDigitKeys_0", #[], true, m_createDigitKeys_0), 
        ("createDigitEvents_0", #[], false, m_createDigitEvents_0), 
        ("enqueueDigit_2", #["int", "boolean"], true, m_enqueueDigit_2), 
        ("enqueueControl_1", #["boolean"], true, m_enqueueControl_1), 
        ("enqueueSpace_1", #["boolean"], true, m_enqueueSpace_1), 
        ("enqueueReturn_1", #["boolean"], true, m_enqueueReturn_1), 
        ("process_2", #["AllBinaryLayerManager", "Animation"], false, m_process_2), 
        ("processInput_1", #["AllBinaryLayerManager"], false, m_processInput_1), 
        ("getPlayerGameInput_0", #[], false, m_getPlayerGameInput_0), 
        ("getGameKeyEventList_0", #[], false, m_getGameKeyEventList_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDGameInputProcessor


namespace jclass_GDGameInputProcessor_PhysicalKey

def jfields (this : JV) : JM JV := do
    JR.setField this "edges" (<- JR.new "ConcurrentLinkedQueue" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_enqueue_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_down : JV := (JR.arg jargs 0)
    if JR.truth (JR.not (<- JR.getField this "bound")) then
        return (JV.bool false)
    let _ := (<- JR.call (<- JR.getField this "edges") "offer_1" #[l_down])
    return (JV.bool true)


def m_process_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_globals : JV := (JR.arg jargs 0)
    let mut l_manager : JV := (JR.arg jargs 1)
    let mut l_key : JV := (JR.arg jargs 2)
    let mut l_hasHandler : JV := (<- JR.instanceOf (<- JR.aget (<- JR.getField l_globals "inputProcessorArray") (<- JR.getField this "code")) "GDRGameInputProcessor")
    if JR.truth (<- JR.cand (JR.not l_hasHandler) (do pure (JR.not (<- JR.call (<- JR.getField l_globals "instructions") "pollsPhysicalKey_1" #[(<- JR.getField this "code")])))) then
        if JR.truth (<- JR.getField this "bound") then
            JR.setField this "bound" (JV.bool false)
            let _ := (<- JR.call (<- JR.getField this "edges") "clear_0" #[])
            pure ()
        JR.setField this "held" (JV.bool false)
        return JV.null
    JR.setField this "bound" (JV.bool true)
    let mut l_edge : JV := (<- JR.call (<- JR.getField this "edges") "poll_0" #[])
    if JR.truth (<- JR.ne l_edge JV.null) then
        JR.setField this "held" l_edge
        let _ := (<- JR.call (<- JR.getField l_globals "instructions") "key_2" #[(<- JR.getField this "code"), (<- JR.getField this "held")])
        if JR.truth (<- JR.cand (JR.not (<- JR.getField this "held")) (do pure l_hasHandler)) then
            let _ := (<- JR.call (<- JR.aget (<- JR.getField l_globals "inputProcessorArray") (<- JR.getField this "code")) "processReleasedEvent_2" #[l_manager, l_key])
            pure ()
        pure ()
    if JR.truth (<- JR.cand (<- JR.getField this "held") (do pure l_hasHandler)) then
        let _ := (<- JR.call (<- JR.aget (<- JR.getField l_globals "inputProcessorArray") (<- JR.getField this "code")) "processEvent_2" #[l_manager, l_key])
        pure ()
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_code : JV := (JR.asI (JR.arg jargs 0))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "code" (JR.asI l_code)
    pure this

initialize JR.registerClass {
    name := "GDGameInputProcessor_PhysicalKey",
    javaName := "org.allbinary.game.canvas.GDGameInputProcessor$PhysicalKey",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("code", (JV.int 0)), ("edges", JV.null), ("bound", (JV.bool false)), ("held", (JV.bool false))],
    statics := #[],
    methods := #[
        ("enqueue_1", #["boolean"], false, m_enqueue_1), 
        ("process_3", #["GDSceneGlobals", "AllBinaryLayerManager", "GameKeyEvent"], false, m_process_3), 
        ("jinit_1", #["int"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDGameInputProcessor_PhysicalKey


