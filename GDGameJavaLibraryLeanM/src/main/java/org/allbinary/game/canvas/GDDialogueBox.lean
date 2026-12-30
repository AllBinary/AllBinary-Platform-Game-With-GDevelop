-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDDialogueBox

def jfields (this : JV) : JM JV := do
    JR.setField this "lines" (<- JR.new "ArrayList" #[])
    JR.setField this "ids" (<- JR.new "ArrayList" #[])
    JR.setField this "labels" (<- JR.new "ArrayList" #[])
    JR.setField this "starts" (<- JR.new "ArrayList" #[])
    JR.setField this "ends" (<- JR.new "ArrayList" #[])
    JR.setField this "bounds" (<- JR.newArray "I" 1 #[(JV.int 0)])
    JR.setField this "priorScale" (JR.asD (JV.double 1.0))
    JR.setField this "picked" (JV.str "")
    JR.setField this "inputFrame" (JR.asJ (JR.toJ (JV.int (-1))))
    JR.setField this "openedFrame" (JR.asJ (JR.toJ (JV.int (-1))))
    JR.setField this "pickedFrame" (JR.asJ (JR.toJ (JV.int (-1))))
    JR.setField this "advancedFrame" (JR.asJ (JR.toJ (JV.int (-1))))
    JR.setField this "typedFrame" (JR.asJ (JR.toJ (JV.int (-1))))
    JR.setField this "finishedFrame" (JR.asJ (JR.toJ (JV.int (-1))))
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDDialogueBox" "EMPTY" (<- JR.new "GDDialogueBox" #[(JV.int 0), (JV.bool false), (JV.bool false), (JV.bool false), (JV.bool false), (JV.bool false), (JV.bool false), (JV.bool false), (JV.str ""), (JV.int 0), (<- JR.newArray "I" 1 #[(JV.int 0)])])
    pure JV.null


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call this "clear_0" #[])
    JR.setField this "open" (JV.bool false)
    JR.setField this "pause" (<- JR.getField this "initialPause")
    JR.setField this "portrait" (<- JR.getField this "initialPortrait")
    JR.setField this "speed" (JR.asD (<- JR.getField this "initialSpeed"))
    JR.setField this "inputFrame" (JR.asJ (JR.toJ (JV.int (-1))))
    JR.setField this "openedFrame" (JR.asJ (JR.toJ (JV.int (-1))))
    JR.setField this "pickedFrame" (JR.asJ (JR.toJ (JV.int (-1))))
    JR.setField this "finishedFrame" (JR.asJ (JR.toJ (JV.int (-1))))
    JR.setField this "advancedFrame" (JR.asJ (JR.toJ (JV.int (-1))))
    JR.setField this "typedFrame" (JR.asJ (JR.toJ (JV.int (-1))))
    JR.setField this "picked" (JV.str "")
    pure JV.null


def m_clear_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "lines") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "ids") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "labels") "clear_0" #[])
    JR.setField this "current" (JR.asI (JV.int 0))
    JR.setField this "focused" (JR.asI (JV.int 0))
    JR.setField this "revealed" (JR.asD (JV.double 0.0))
    JR.setField this "layoutDirty" (JV.bool true)
    JR.setField this "bounds" (<- JR.newArray "I" 1 #[(JV.int 0)])
    pure JV.null


def m_setPause_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_state : JV := (JR.arg jargs 0)
    let mut l_pause : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.cand (<- JR.getField this "open") (do pure (<- JR.ne (<- JR.getField this "pause") l_pause))) then
        if JR.truth l_pause then
            JR.setField this "priorScale" (JR.asD (<- JR.getField l_state "timeScale"))
            JR.setField l_state "timeScale" (JR.asD (JV.double 0.0))
            pure ()
        else
            JR.setField l_state "timeScale" (JR.asD (<- JR.getField this "priorScale"))
            pure ()
        pure ()
    JR.setField this "pause" l_pause
    pure JV.null


def m_setPortrait_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_portrait : JV := (JR.arg jargs 0)
    JR.setField this "portrait" l_portrait
    JR.setField this "layoutDirty" (JV.bool true)
    pure JV.null


def m_setSpeed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_speed : JV := (JR.asD (JR.arg jargs 0))
    JR.setField this "speed" (JR.asD l_speed)
    if JR.truth (<- JR.le l_speed (JV.double 0.0)) then
        let _ := (<- JR.call this "skip_0" #[])
        pure ()
    pure JV.null


def m_open_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_state : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.cand (JR.not (<- JR.getField this "open")) (do pure (<- JR.getField this "pause"))) then
        JR.setField this "priorScale" (JR.asD (<- JR.getField l_state "timeScale"))
        JR.setField l_state "timeScale" (JR.asD (JV.double 0.0))
        pure ()
    JR.setField this "open" (JV.bool true)
    JR.setField this "openedFrame" (JR.asJ (<- JR.call l_state "frameIndex_0" #[]))
    JR.setField this "inputFrame" (JR.asJ (<- JR.getField this "openedFrame"))
    JR.setField this "pendingClose" (JV.bool false)
    JR.setField this "current" (JR.asI (JV.int 0))
    let _ := (<- JR.call this "loadLine_0" #[])
    pure JV.null


def m_close_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_state : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.cand (<- JR.getField this "open") (do pure (<- JR.getField this "pause"))) then
        JR.setField l_state "timeScale" (JR.asD (<- JR.getField this "priorScale"))
        pure ()
    JR.setField this "open" (JV.bool false)
    JR.setField this "pendingClose" (JV.bool false)
    pure JV.null


def m_addLine_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_state : JV := (JR.arg jargs 0)
    let mut l_speaker : JV := (JR.arg jargs 1)
    let mut l_body : JV := (JR.arg jargs 2)
    let mut l_portrait : JV := (JR.arg jargs 3)
    let mut l_replace : JV := (JR.arg jargs 4)
    if JR.truth l_replace then
        let _ := (<- JR.call this "clear_0" #[])
        pure ()
    let _ := (<- JR.call (<- JR.getField this "lines") "add_1" #[(<- JR.new "GDDialogueBox_Line" #[l_speaker, l_body, l_portrait])])
    JR.setField this "pendingClose" (JV.bool false)
    if JR.truth (<- JR.cand (JR.not (<- JR.getField this "open")) (do pure ((<- JR.cor (<- JR.getField this "openOnAdd") (do pure l_replace))))) then
        let _ := (<- JR.call this "open_1" #[l_state])
        pure ()
    else
        if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "lines") "size_0" #[]) (JV.int 1)) then
            let _ := (<- JR.call this "loadLine_0" #[])
            pure ()
    pure JV.null


def m_addChoice_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.arg jargs 0)
    let mut l_label : JV := (JR.arg jargs 1)
    let _ := (<- JR.call (<- JR.getField this "ids") "add_1" #[l_id])
    let _ := (<- JR.call (<- JR.getField this "labels") "add_1" #[l_label])
    JR.setField this "layoutDirty" (JV.bool true)
    pure JV.null


def m_loadLine_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "focused" (JR.asI (JV.int 0))
    JR.setField this "revealed" (JR.asD (JV.double 0.0))
    JR.setField this "layoutDirty" (JV.bool true)
    if JR.truth (<- JR.le (<- JR.getField this "speed") (JV.double 0.0)) then
        let _ := (<- JR.call this "skip_0" #[])
        pure ()
    pure JV.null


def m_skip_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.lt (<- JR.getField this "current") (<- JR.call (<- JR.getField this "lines") "size_0" #[])) then
        JR.setField this "revealed" (JR.asD (JR.toD (<- JR.call (<- JR.getField (<- JR.call (<- JR.getField this "lines") "get_1" #[(<- JR.getField this "current")]) "body") "length_0" #[])))
        pure ()
    pure JV.null


def m_typing_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.cand (<- JR.cand (<- JR.getField this "open") (do pure (<- JR.lt (<- JR.getField this "current") (<- JR.call (<- JR.getField this "lines") "size_0" #[])))) (do pure (<- JR.lt (<- JR.getField this "revealed") (JR.toD (<- JR.call (<- JR.getField (<- JR.call (<- JR.getField this "lines") "get_1" #[(<- JR.getField this "current")]) "body") "length_0" #[])))))


def m_waiting_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.getField this "open") (do pure (JR.not (<- JR.call this "typing_0" #[])))) (do pure (<- JR.eq (<- JR.add (<- JR.getField this "current") (JV.int 1)) (<- JR.call (<- JR.getField this "lines") "size_0" #[])))) (do pure (JR.not (<- JR.call (<- JR.getField this "ids") "isEmpty_0" #[]))))


def m_isOpen_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "open")


def m_finished_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_frame : JV := (JR.asJ (JR.arg jargs 0))
    return (<- JR.eq (<- JR.getField this "finishedFrame") l_frame)


def m_advanced_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_frame : JV := (JR.asJ (JR.arg jargs 0))
    return (<- JR.eq (<- JR.getField this "advancedFrame") l_frame)


def m_typed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_frame : JV := (JR.asJ (JR.arg jargs 0))
    return (<- JR.eq (<- JR.getField this "typedFrame") l_frame)


def m_chose_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_frame : JV := (JR.asJ (JR.arg jargs 0))
    return (<- JR.eq (<- JR.getField this "pickedFrame") l_frame)


def m_picked_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_frame : JV := (JR.asJ (JR.arg jargs 0))
    return (<- JR.cond (<- JR.call this "chose_1" #[l_frame]) (do pure (<- JR.getField this "picked")) (do pure (JV.str "")))


def m_focusedChoice_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.cond (<- JR.call this "waiting_0" #[]) (do pure (<- JR.call (<- JR.getField this "ids") "get_1" #[(<- JR.getField this "focused")])) (do pure (JV.str "")))


def m_speaker_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.cond (<- JR.call (<- JR.getField this "lines") "isEmpty_0" #[]) (do pure (JV.str "")) (do pure (<- JR.getField (<- JR.call (<- JR.getField this "lines") "get_1" #[(<- JR.getField this "current")]) "speaker")))


def m_portrait_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.cond (<- JR.call (<- JR.getField this "lines") "isEmpty_0" #[]) (do pure (JV.str "")) (do pure (<- JR.getField (<- JR.call (<- JR.getField this "lines") "get_1" #[(<- JR.getField this "current")]) "portrait")))


def m_lineIndex_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "current"))


def m_lineCount_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call (<- JR.getField this "lines") "size_0" #[]))


def m_advance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_state : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.cor (JR.not (<- JR.getField this "open")) (do pure (<- JR.call (<- JR.getField this "lines") "isEmpty_0" #[]))) then
        return JV.null
    if JR.truth (<- JR.call this "typing_0" #[]) then
        let _ := (<- JR.call this "skip_0" #[])
        pure ()
    else
        if JR.truth (<- JR.call this "waiting_0" #[]) then
            JR.setField this "picked" (<- JR.call (<- JR.getField this "ids") "get_1" #[(<- JR.getField this "focused")])
            JR.setField this "pickedFrame" (JR.asJ (<- JR.call l_state "frameIndex_0" #[]))
            let _ := (<- JR.call this "clear_0" #[])
            JR.setField this "pendingClose" (<- JR.getField this "closeAtEnd")
            pure ()
        else
            if JR.truth (<- JR.lt (<- JR.add (<- JR.getField this "current") (JV.int 1)) (<- JR.call (<- JR.getField this "lines") "size_0" #[])) then
                JR.setField this "current" (JR.inc (<- JR.getField this "current"))
                JR.setField this "advancedFrame" (JR.asJ (<- JR.call l_state "frameIndex_0" #[]))
                let _ := (<- JR.call this "loadLine_0" #[])
                pure ()
            else
                JR.setField this "finishedFrame" (JR.asJ (<- JR.call l_state "frameIndex_0" #[]))
                let _ := (<- JR.call this "clear_0" #[])
                if JR.truth (<- JR.getField this "closeAtEnd") then
                    let _ := (<- JR.call this "close_1" #[l_state])
                    pure ()
                pure ()
    pure JV.null


def m_input_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_state : JV := (JR.arg jargs 0)
    let mut l_layer : JV := (JR.arg jargs 1)
    let mut l_frame : JV := (JR.asJ (<- JR.call l_state "frameIndex_0" #[]))
    if JR.truth (<- JR.cor (JR.not (<- JR.getField this "open")) (do pure (<- JR.eq (<- JR.getField this "inputFrame") l_frame))) then
        return JV.null
    JR.setField this "inputFrame" (JR.asJ l_frame)
    if JR.truth (<- JR.getField this "pendingClose") then
        let _ := (<- JR.call this "close_1" #[l_state])
        return JV.null
    if JR.truth (<- JR.call this "typing_0" #[]) then
        let mut l_before : JV := (JR.asI (JR.toI (<- JR.getField this "revealed")))
        JR.setField this "revealed" (JR.asD (<- JR.callStatic "Math" "min_2" #[(<- JR.call (<- JR.getField (<- JR.call (<- JR.getField this "lines") "get_1" #[(<- JR.getField this "current")]) "body") "length_0" #[]), (<- JR.add (<- JR.getField this "revealed") (<- JR.mul (<- JR.getField this "speed") (<- JR.getField l_state "dialogueDelta")))]))
        if JR.truth (<- JR.gt (JR.toI (<- JR.getField this "revealed")) l_before) then
            JR.setField this "typedFrame" (JR.asJ l_frame)
            pure ()
        pure ()
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (JR.not (<- JR.getField this "controls")) (do pure (JR.not (<- JR.call l_layer "isVisible_0" #[])))) (do pure (JR.not (<- JR.call l_state "layerVisible_1" #[(<- JR.getField (<- JR.getField l_layer "gdObject") "gdLayerName")])))) (do pure (<- JR.lt (<- JR.sub l_frame (<- JR.getField this "openedFrame")) (JV.long 2)))) then
        return JV.null
    if JR.truth (<- JR.cand (<- JR.getField this "escape") (do pure (<- JR.call l_state "justPressed_1" #[(JV.str "Escape")]))) then
        let _ := (<- JR.call this "close_1" #[l_state])
        return JV.null
    if JR.truth (<- JR.call this "waiting_0" #[]) then
        if JR.truth (<- JR.ne (<- JR.alen (<- JR.getField this "bounds")) (<- JR.add (JV.int 2) (<- JR.mul (JV.int 4) (<- JR.call (<- JR.getField this "ids") "size_0" #[])))) then
            let _ := (<- JR.call this "choiceBounds_2" #[(<- JR.call l_layer "getYP_0" #[]), (<- JR.newArray "I" 1 #[(JV.int 0)])])
            pure ()
        let mut l_hit : JV := (JR.asI (<- JR.call l_state "titleHit_2" #[l_layer, (<- JR.getField this "bounds")]))
        if JR.truth (<- JR.ge l_hit (JV.int 0)) then
            JR.setField this "focused" (JR.asI l_hit)
            let _ := (<- JR.call this "advance_1" #[l_state])
            return JV.null
        if JR.truth (<- JR.cor (<- JR.call l_state "justPressed_1" #[(JV.str "Up")]) (do pure (<- JR.call l_state "justPressed_1" #[(JV.str "w")]))) then
            JR.setField this "focused" (JR.asI (<- JR.rem ((<- JR.sub (<- JR.add (<- JR.getField this "focused") (<- JR.call (<- JR.getField this "ids") "size_0" #[])) (JV.int 1))) (<- JR.call (<- JR.getField this "ids") "size_0" #[])))
            pure ()
        else
            if JR.truth (<- JR.cor (<- JR.call l_state "justPressed_1" #[(JV.str "Down")]) (do pure (<- JR.call l_state "justPressed_1" #[(JV.str "s")]))) then
                JR.setField this "focused" (JR.asI (<- JR.rem ((<- JR.add (<- JR.getField this "focused") (JV.int 1))) (<- JR.call (<- JR.getField this "ids") "size_0" #[])))
                pure ()
        pure ()
    else
        if JR.truth (<- JR.cond (<- JR.getField this "anywhere") (do pure (<- JR.call l_state "hasDialogueClick_0" #[])) (do pure (<- JR.call l_state "clicked_1" #[l_layer]))) then
            let _ := (<- JR.call this "advance_1" #[l_state])
            return JV.null
    if JR.truth (<- JR.cor (<- JR.call l_state "justPressed_1" #[(JV.str "Space")]) (do pure (<- JR.call l_state "justPressed_1" #[(JV.str "Return")]))) then
        let _ := (<- JR.call this "advance_1" #[l_state])
        pure ()
    pure JV.null


def m_choiceBounds_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_originY : JV := (JR.asI (JR.arg jargs 0))
    let mut l_measured : JV := (JR.arg jargs 1)
    let mut l_width : JV := (JR.asI (<- JR.aget (<- JR.getField this "style") (<- JR.getStatic "GDDialogueBox" "WIDTH")))
    let mut l_height : JV := (JR.asI (<- JR.aget (<- JR.getField this "style") (<- JR.getStatic "GDDialogueBox" "HEIGHT")))
    let mut l_margin : JV := (JR.asI (<- JR.aget (<- JR.getField this "style") (<- JR.getStatic "GDDialogueBox" "SIDE_MARGIN")))
    let mut l_h : JV := (JR.asI (<- JR.aget (<- JR.getField this "style") (<- JR.getStatic "GDDialogueBox" "BUTTON_HEIGHT")))
    let mut l_stack : JV := (JR.asI (<- JR.sub (<- JR.mul (<- JR.call (<- JR.getField this "ids") "size_0" #[]) ((<- JR.add l_h (<- JR.getField this "spacing")))) (<- JR.getField this "spacing")))
    let mut l_gap : JV := (JR.asI (<- JR.aget (<- JR.getField this "style") (<- JR.getStatic "GDDialogueBox" "GAP")))
    let mut l_top : JV := (JR.asI (<- JR.cond (<- JR.ge l_originY (<- JR.add (<- JR.add l_stack l_gap) (JV.int 8))) (do pure (<- JR.sub (JR.neg l_stack) l_gap)) (do pure (<- JR.add l_height l_gap))))
    let mut l_shape : JV := (<- JR.newArray "I" 1 #[(<- JR.add (JV.int 2) (<- JR.mul (JV.int 4) (<- JR.call (<- JR.getField this "ids") "size_0" #[])))])
    JR.aset l_shape (JV.int 0) (JR.asI l_width)
    JR.aset l_shape (JV.int 1) (JR.asI l_height)
    let mut l_widest : JV := (JR.asI (JV.int 0))
    for jeach0 in (<- JR.elements l_measured) do
        let mut l_label : JV := jeach0
        l_widest := (JR.asI (<- JR.callStatic "Math" "max_2" #[l_widest, l_label]))
        pure ()
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i (<- JR.call (<- JR.getField this "ids") "size_0" #[]))) then break
            let mut l_w : JV := (JR.asI (<- JR.aget (<- JR.getField this "style") (<- JR.getStatic "GDDialogueBox" "BUTTON_WIDTH")))
            if JR.truth (<- JR.cand (<- JR.lt l_i (<- JR.alen l_measured)) (do pure (<- JR.call (<- JR.getField this "widthMode") "startsWith_1" #[(JV.str "Fit to")]))) then
                let mut l_text : JV := (JR.asI (<- JR.cond (<- JR.call (<- JR.getField this "widthMode") "equals_1" #[(JV.str "Fit to each label")]) (do pure (<- JR.aget l_measured l_i)) (do pure l_widest)))
                l_w := (JR.asI (<- JR.callStatic "Math" "min_2" #[(<- JR.sub l_width (<- JR.mul (JV.int 2) l_margin)), (<- JR.callStatic "Math" "max_2" #[(<- JR.aget (<- JR.getField this "style") (<- JR.getStatic "GDDialogueBox" "MINIMUM_WIDTH")), (<- JR.add l_text l_h)])]))
                pure ()
            let mut l_start : JV := (JR.asI (<- JR.add (JV.int 2) (<- JR.mul l_i (JV.int 4))))
            JR.aset l_shape l_start (JR.asI (<- JR.sub (<- JR.sub l_width l_margin) l_w))
            JR.aset l_shape (<- JR.add l_start (JV.int 1)) (JR.asI (<- JR.add l_top (<- JR.mul l_i ((<- JR.add l_h (<- JR.getField this "spacing"))))))
            JR.aset l_shape (<- JR.add l_start (JV.int 2)) (JR.asI l_w)
            JR.aset l_shape (<- JR.add l_start (JV.int 3)) (JR.asI l_h)
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    JR.setField this "bounds" l_shape
    pure JV.null


def m_layoutBodyText_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_text : JV := (JR.arg jargs 0)
    let mut l_font : JV := (JR.arg jargs 1)
    let mut l_width : JV := (JR.asI (JR.arg jargs 2))
    let _ := (<- JR.call (<- JR.getField this "starts") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "ends") "clear_0" #[])
    let mut l_first : JV := (JR.asI (JV.int 0))
    repeat
        if !(JR.truth (<- JR.lt l_first (<- JR.call l_text "length_0" #[]))) then break
        let mut l_end : JV := (JR.asI l_first)
        let mut l_space : JV := (JR.asI (JV.int (-1)))
        repeat
            if !(JR.truth (<- JR.cand (<- JR.lt l_end (<- JR.call l_text "length_0" #[])) (do pure (<- JR.ne (<- JR.call l_text "charAt_1" #[l_end]) (JV.char 10))))) then break
            if JR.truth (<- JR.cand (<- JR.gt l_end l_first) (do pure (<- JR.gt (<- JR.call l_font "stringWidth_1" #[(<- JR.call l_text "substring_2" #[l_first, (<- JR.add l_end (JV.int 1))])]) l_width))) then
                break
            if JR.truth (<- JR.eq (<- JR.call l_text "charAt_1" #[l_end]) (JV.char 32)) then
                l_space := (JR.asI l_end)
                pure ()
            l_end := (JR.inc l_end)
            pure ()
        if JR.truth (<- JR.cand (<- JR.cand (<- JR.lt l_end (<- JR.call l_text "length_0" #[])) (do pure (<- JR.ne (<- JR.call l_text "charAt_1" #[l_end]) (JV.char 10)))) (do pure (<- JR.gt l_space l_first))) then
            l_end := (JR.asI l_space)
            pure ()
        let _ := (<- JR.call (<- JR.getField this "starts") "add_1" #[l_first])
        let _ := (<- JR.call (<- JR.getField this "ends") "add_1" #[l_end])
        l_first := (JR.asI l_end)
        repeat
            if !(JR.truth (<- JR.cand (<- JR.lt l_first (<- JR.call l_text "length_0" #[])) (do pure (<- JR.eq (<- JR.call l_text "charAt_1" #[l_first]) (JV.char 32))))) then break
            l_first := (JR.inc l_first)
            pure ()
        if JR.truth (<- JR.cand (<- JR.lt l_first (<- JR.call l_text "length_0" #[])) (do pure (<- JR.eq (<- JR.call l_text "charAt_1" #[l_first]) (JV.char 10)))) then
            l_first := (JR.inc l_first)
            pure ()
        pure ()
    pure JV.null


def m_paint_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_width : JV := (JR.asI (JR.arg jargs 3))
    let mut l_height : JV := (JR.asI (JR.arg jargs 4))
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (JR.not (<- JR.getField this "open")) (do pure (<- JR.call (<- JR.getField this "lines") "isEmpty_0" #[]))) (do pure (<- JR.le l_width (JV.int 0)))) (do pure (<- JR.le l_height (JV.int 0)))) then
        return JV.null
    let mut l_line : JV := (<- JR.call (<- JR.getField this "lines") "get_1" #[(<- JR.getField this "current")])
    let mut l_previous : JV := (<- JR.call l_graphics "getFont_0" #[])
    let mut l_color : JV := (JR.asI (<- JR.call l_graphics "getColor_0" #[]))
    let mut l_sx : JV := (JR.asD (<- JR.div (JR.toD l_width) (JR.toD (<- JR.aget (<- JR.getField this "style") (<- JR.getStatic "GDDialogueBox" "WIDTH")))))
    let mut l_sy : JV := (JR.asD (<- JR.div (JR.toD l_height) (JR.toD (<- JR.aget (<- JR.getField this "style") (<- JR.getStatic "GDDialogueBox" "HEIGHT")))))
    let mut l_hasPortrait : JV := (<- JR.cand (<- JR.cand (<- JR.getField this "portrait") (do pure (JR.not (<- JR.call (<- JR.getField l_line "portrait") "isEmpty_0" #[])))) (do pure (<- JR.lt (<- JR.aget (<- JR.getField this "style") (<- JR.getStatic "GDDialogueBox" "FULL_LEFT")) (<- JR.aget (<- JR.getField this "style") (<- JR.getStatic "GDDialogueBox" "BODY_LEFT")))))
    let mut l_left : JV := (JR.asI (<- JR.cond l_hasPortrait (do pure (<- JR.aget (<- JR.getField this "style") (<- JR.getStatic "GDDialogueBox" "BODY_LEFT"))) (do pure (<- JR.aget (<- JR.getField this "style") (<- JR.getStatic "GDDialogueBox" "FULL_LEFT")))))
    let mut l_textWidth : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 1), (JR.toI ((<- JR.mul (JR.toD ((<- JR.sub (<- JR.add (<- JR.aget (<- JR.getField this "style") (<- JR.getStatic "GDDialogueBox" "BODY_WIDTH")) (<- JR.aget (<- JR.getField this "style") (<- JR.getStatic "GDDialogueBox" "BODY_LEFT"))) l_left))) l_sx)))]))
    let mut l_top : JV := (JR.asI (<- JR.add l_y (JR.toI ((<- JR.mul (JR.toD (<- JR.aget (<- JR.getField this "style") (<- JR.getStatic "GDDialogueBox" "BODY_TOP"))) l_sy)))))
    let mut l_accent : JV := (JR.asI (<- JR.cond (<- JR.gt (<- JR.aget (<- JR.getField this "style") (<- JR.getStatic "GDDialogueBox" "WIDTH")) (JV.int 800)) (do pure (JV.int (JR.wrapI 0x296451))) (do pure (JV.int (JR.wrapI 0x246181)))))
    try
        let mut l_normal : JV := (<- JR.callStatic "J_javax_microedition_lcdui_Font" "getFont_3" #[(<- JR.getStatic "J_javax_microedition_lcdui_Font" "FACE_SYSTEM"), (<- JR.getStatic "J_javax_microedition_lcdui_Font" "STYLE_PLAIN"), (<- JR.callStatic "Math" "max_2" #[(JV.int 10), (<- JR.div l_height (JV.int 11))])])
        let mut l_bold : JV := (<- JR.callStatic "J_javax_microedition_lcdui_Font" "getFont_3" #[(<- JR.getStatic "J_javax_microedition_lcdui_Font" "FACE_SYSTEM"), (<- JR.getStatic "J_javax_microedition_lcdui_Font" "STYLE_BOLD"), (<- JR.callStatic "Math" "max_2" #[(JV.int 10), (<- JR.div l_height (JV.int 11))])])
        if JR.truth (<- JR.getField this "layoutDirty") then
            let _ := (<- JR.call this "layoutBodyText_3" #[(<- JR.getField l_line "body"), l_normal, l_textWidth])
            let mut l_widths : JV := (<- JR.newArray "I" 1 #[(<- JR.call (<- JR.getField this "labels") "size_0" #[])])
            if true then
                let mut l_i : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_i (<- JR.alen l_widths))) then break
                    JR.aset l_widths l_i (JR.asI (JR.toI (<- JR.callStatic "Math" "ceil_1" #[(<- JR.div (JR.toD (<- JR.call l_bold "stringWidth_1" #[(<- JR.call (<- JR.getField this "labels") "get_1" #[l_i])])) l_sx)])))
                    l_i := (JR.inc l_i)
                    pure ()
                pure ()
            let _ := (<- JR.call this "choiceBounds_2" #[(JR.toI ((<- JR.div (JR.toD l_y) l_sy))), l_widths])
            JR.setField this "layoutDirty" (JV.bool false)
            pure ()
        let _ := (<- JR.callStatic "GDSettingsDialog" "box_6" #[l_graphics, l_x, (<- JR.add l_y (<- JR.div l_height (JV.int 8))), l_width, (<- JR.div (<- JR.mul l_height (JV.int 7)) (JV.int 8)), l_accent])
        let _ := (<- JR.callStatic "GDSettingsDialog" "box_6" #[l_graphics, (<- JR.add l_x (JV.int 4)), (<- JR.add (<- JR.add l_y (<- JR.div l_height (JV.int 8))) (JV.int 4)), (<- JR.sub l_width (JV.int 8)), (<- JR.sub (<- JR.div (<- JR.mul l_height (JV.int 7)) (JV.int 8)) (JV.int 8)), (JV.int (JR.wrapI 0x162338))])
        let _ := (<- JR.call l_graphics "setFont_1" #[l_bold])
        if JR.truth (JR.not (<- JR.call (<- JR.getField l_line "speaker") "isEmpty_0" #[])) then
            let mut l_plate : JV := (JR.asI (<- JR.callStatic "Math" "min_2" #[(<- JR.div (<- JR.mul l_width (JV.int 4)) (JV.int 5)), (<- JR.callStatic "Math" "max_2" #[(<- JR.div l_width (JV.int 4)), (<- JR.add (<- JR.call l_bold "stringWidth_1" #[(<- JR.getField l_line "speaker")]) (JV.int 40))])]))
            let _ := (<- JR.callStatic "GDSettingsDialog" "box_6" #[l_graphics, (<- JR.add l_x (<- JR.div l_width (JV.int 16))), l_y, l_plate, (<- JR.div l_height (JV.int 4)), l_accent])
            let _ := (<- JR.callStatic "GDSettingsDialog" "center_4" #[l_graphics, (<- JR.getField l_line "speaker"), (<- JR.add (<- JR.add l_x (<- JR.div l_width (JV.int 16))) (<- JR.div l_plate (JV.int 2))), (<- JR.add l_y (<- JR.div l_height (JV.int 8)))])
            pure ()
        if JR.truth l_hasPortrait then
            let mut l_inset : JV := (JR.asI (<- JR.add l_x (JR.toI ((<- JR.mul (JR.toD (<- JR.aget (<- JR.getField this "style") (<- JR.getStatic "GDDialogueBox" "FULL_LEFT"))) l_sx)))))
            let mut l_size : JV := (JR.asI (<- JR.sub (JR.toI ((<- JR.mul (JR.toD ((<- JR.sub l_left (<- JR.aget (<- JR.getField this "style") (<- JR.getStatic "GDDialogueBox" "FULL_LEFT"))))) l_sx))) (JV.int 14)))
            let _ := (<- JR.callStatic "GDSettingsDialog" "box_6" #[l_graphics, l_inset, l_top, l_size, l_size, l_accent])
            let _ := (<- JR.callStatic "GDSettingsDialog" "center_4" #[l_graphics, (<- JR.getField l_line "portrait"), (<- JR.add l_inset (<- JR.div l_size (JV.int 2))), (<- JR.add l_top (<- JR.div l_size (JV.int 2)))])
            pure ()
        let _ := (<- JR.call l_graphics "setFont_1" #[l_normal])
        if true then
            let mut l_i : JV := (JR.asI (JV.int 0))
            let mut jfor2 := true
            repeat
                if !jfor2 then
                    l_i := (JR.inc l_i)
                    pure ()
                jfor2 := false
                if !(JR.truth (<- JR.lt l_i (<- JR.call (<- JR.getField this "starts") "size_0" #[]))) then break
                let mut l_start : JV := (JR.asI (JR.toI (<- JR.call (<- JR.getField this "starts") "get_1" #[l_i])))
                let mut l_end : JV := (JR.asI (<- JR.callStatic "Math" "min_2" #[(<- JR.call (<- JR.getField this "ends") "get_1" #[l_i]), (JR.toI (<- JR.getField this "revealed"))]))
                if JR.truth (<- JR.le l_end l_start) then
                    continue
                let _ := (<- JR.callStatic "GDSettingsDialog" "text_5" #[l_graphics, (<- JR.call (<- JR.getField l_line "body") "substring_2" #[l_start, l_end]), (<- JR.add l_x (JR.toI ((<- JR.mul (JR.toD l_left) l_sx)))), (<- JR.add (<- JR.add l_top (<- JR.mul l_i (<- JR.call l_normal "getHeight_0" #[]))) (<- JR.div (<- JR.call l_normal "getHeight_0" #[]) (JV.int 2))), (JV.int (JR.wrapI 0xffffff))])
                pure ()
            pure ()
        if JR.truth (<- JR.call this "waiting_0" #[]) then
            let _ := (<- JR.call l_graphics "setFont_1" #[l_bold])
            if true then
                let mut l_i : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_i (<- JR.call (<- JR.getField this "ids") "size_0" #[]))) then break
                    let mut l_start : JV := (JR.asI (<- JR.add (JV.int 2) (<- JR.mul (JV.int 4) l_i)))
                    let mut l_bx : JV := (JR.asI (<- JR.add l_x (JR.toI ((<- JR.mul (JR.toD (<- JR.aget (<- JR.getField this "bounds") l_start)) l_sx)))))
                    let mut l_by : JV := (JR.asI (<- JR.add l_y (JR.toI ((<- JR.mul (JR.toD (<- JR.aget (<- JR.getField this "bounds") (<- JR.add l_start (JV.int 1)))) l_sy)))))
                    let mut l_w : JV := (JR.asI (JR.toI ((<- JR.mul (JR.toD (<- JR.aget (<- JR.getField this "bounds") (<- JR.add l_start (JV.int 2)))) l_sx))))
                    let mut l_h : JV := (JR.asI (JR.toI ((<- JR.mul (JR.toD (<- JR.aget (<- JR.getField this "bounds") (<- JR.add l_start (JV.int 3)))) l_sy))))
                    let _ := (<- JR.callStatic "GDSettingsDialog" "box_6" #[l_graphics, l_bx, l_by, l_w, l_h, (<- JR.cond (<- JR.eq l_i (<- JR.getField this "focused")) (do pure (JV.int (JR.wrapI 0x8c5b26))) (do pure l_accent))])
                    let _ := (<- JR.callStatic "GDSettingsDialog" "center_4" #[l_graphics, (<- JR.call (<- JR.getField this "labels") "get_1" #[l_i]), (<- JR.add l_bx (<- JR.div l_w (JV.int 2))), (<- JR.add l_by (<- JR.div l_h (JV.int 2)))])
                    l_i := (JR.inc l_i)
                    pure ()
                pure ()
            pure ()
        else
            if JR.truth (JR.not (<- JR.call this "typing_0" #[])) then
                let _ := (<- JR.callStatic "GDSettingsDialog" "text_5" #[l_graphics, (JV.str ">"), (<- JR.sub (<- JR.add l_x l_width) (JV.int 46)), (<- JR.sub (<- JR.add l_y l_height) (JV.int 34)), (JV.int (JR.wrapI 0xffdc84))])
                pure ()
        pure ()
    finally
        let _ := (<- JR.call l_graphics "setFont_1" #[l_previous])
        let _ := (<- JR.call l_graphics "setColor_1" #[l_color])
        pure ()
    pure JV.null


def jinit_11 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_speed : JV := (JR.asD (JR.arg jargs 0))
    let mut l_openOnAdd : JV := (JR.arg jargs 1)
    let mut l_anywhere : JV := (JR.arg jargs 2)
    let mut l_pause : JV := (JR.arg jargs 3)
    let mut l_escape : JV := (JR.arg jargs 4)
    let mut l_portrait : JV := (JR.arg jargs 5)
    let mut l_closeAtEnd : JV := (JR.arg jargs 6)
    let mut l_controls : JV := (JR.arg jargs 7)
    let mut l_widthMode : JV := (JR.arg jargs 8)
    let mut l_spacing : JV := (JR.asI (JR.arg jargs 9))
    let mut l_style : JV := (JR.arg jargs 10)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "initialSpeed" (JR.asD l_speed)
    JR.setField this "openOnAdd" l_openOnAdd
    JR.setField this "anywhere" l_anywhere
    JR.setField this "initialPause" l_pause
    JR.setField this "escape" l_escape
    JR.setField this "initialPortrait" l_portrait
    JR.setField this "closeAtEnd" l_closeAtEnd
    JR.setField this "controls" l_controls
    JR.setField this "widthMode" l_widthMode
    JR.setField this "spacing" (JR.asI l_spacing)
    JR.setField this "style" l_style
    let _ := (<- JR.call this "reset_0" #[])
    pure this

initialize JR.registerClass {
    name := "GDDialogueBox",
    javaName := "org.allbinary.game.canvas.GDDialogueBox",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("lines", JV.null), ("ids", JV.null), ("labels", JV.null), ("starts", JV.null), ("ends", JV.null), ("initialSpeed", (JV.double 0.0)), ("openOnAdd", (JV.bool false)), ("anywhere", (JV.bool false)), ("initialPause", (JV.bool false)), ("escape", (JV.bool false)), ("initialPortrait", (JV.bool false)), ("closeAtEnd", (JV.bool false)), ("controls", (JV.bool false)), ("widthMode", JV.null), ("spacing", (JV.int 0)), ("style", JV.null), ("bounds", JV.null), ("current", (JV.int 0)), ("focused", (JV.int 0)), ("speed", (JV.double 0.0)), ("revealed", (JV.double 0.0)), ("priorScale", (JV.double 0.0)), ("open", (JV.bool false)), ("pause", (JV.bool false)), ("portrait", (JV.bool false)), ("pendingClose", (JV.bool false)), ("layoutDirty", (JV.bool false)), ("picked", JV.null), ("inputFrame", (JV.long 0)), ("openedFrame", (JV.long 0)), ("pickedFrame", (JV.long 0)), ("advancedFrame", (JV.long 0)), ("typedFrame", (JV.long 0)), ("finishedFrame", (JV.long 0))],
    statics := #[("EMPTY", JV.null), ("WIDTH", (JR.asI (JV.int 0))), ("HEIGHT", (JR.asI (JV.int 1))), ("BODY_LEFT", (JR.asI (JV.int 2))), ("BODY_TOP", (JR.asI (JV.int 3))), ("BODY_WIDTH", (JR.asI (JV.int 4))), ("FULL_LEFT", (JR.asI (JV.int 5))), ("BUTTON_WIDTH", (JR.asI (JV.int 6))), ("BUTTON_HEIGHT", (JR.asI (JV.int 7))), ("SIDE_MARGIN", (JR.asI (JV.int 8))), ("MINIMUM_WIDTH", (JR.asI (JV.int 9))), ("GAP", (JR.asI (JV.int 10)))],
    methods := #[
        ("reset_0", #[], false, m_reset_0), 
        ("clear_0", #[], false, m_clear_0), 
        ("setPause_2", #["GDInstructionState", "boolean"], false, m_setPause_2), 
        ("setPortrait_1", #["boolean"], false, m_setPortrait_1), 
        ("setSpeed_1", #["double"], false, m_setSpeed_1), 
        ("open_1", #["GDInstructionState"], false, m_open_1), 
        ("close_1", #["GDInstructionState"], false, m_close_1), 
        ("addLine_5", #["GDInstructionState", "String", "String", "String", "boolean"], false, m_addLine_5), 
        ("addChoice_2", #["String", "String"], false, m_addChoice_2), 
        ("loadLine_0", #[], false, m_loadLine_0), 
        ("skip_0", #[], false, m_skip_0), 
        ("typing_0", #[], false, m_typing_0), 
        ("waiting_0", #[], false, m_waiting_0), 
        ("isOpen_0", #[], false, m_isOpen_0), 
        ("finished_1", #["long"], false, m_finished_1), 
        ("advanced_1", #["long"], false, m_advanced_1), 
        ("typed_1", #["long"], false, m_typed_1), 
        ("chose_1", #["long"], false, m_chose_1), 
        ("picked_1", #["long"], false, m_picked_1), 
        ("focusedChoice_0", #[], false, m_focusedChoice_0), 
        ("speaker_0", #[], false, m_speaker_0), 
        ("portrait_0", #[], false, m_portrait_0), 
        ("lineIndex_0", #[], false, m_lineIndex_0), 
        ("lineCount_0", #[], false, m_lineCount_0), 
        ("advance_1", #["GDInstructionState"], false, m_advance_1), 
        ("input_2", #["GDInstructionState", "GDGameLayer"], false, m_input_2), 
        ("choiceBounds_2", #["int", "intArr"], false, m_choiceBounds_2), 
        ("layoutBodyText_3", #["String", "J_javax_microedition_lcdui_Font", "int"], false, m_layoutBodyText_3), 
        ("paint_5", #["Graphics", "int", "int", "int", "int"], false, m_paint_5), 
        ("jinit_11", #["double", "boolean", "boolean", "boolean", "boolean", "boolean", "boolean", "boolean", "String", "int", "intArr"], false, jinit_11)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDDialogueBox


namespace jclass_GDDialogueBox_Line

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_speaker : JV := (JR.arg jargs 0)
    let mut l_body : JV := (JR.arg jargs 1)
    let mut l_portrait : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "speaker" l_speaker
    JR.setField this "body" l_body
    JR.setField this "portrait" l_portrait
    pure this

initialize JR.registerClass {
    name := "GDDialogueBox_Line",
    javaName := "org.allbinary.game.canvas.GDDialogueBox$Line",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("speaker", JV.null), ("body", JV.null), ("portrait", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_3", #["String", "String", "String"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDDialogueBox_Line


