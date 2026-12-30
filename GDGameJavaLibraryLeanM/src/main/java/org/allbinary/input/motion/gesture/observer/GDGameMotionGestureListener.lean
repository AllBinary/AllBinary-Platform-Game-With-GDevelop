-- Generated Code Do Not Modify
-- package org.allbinary.input.motion.gesture.observer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDGameMotionGestureListener

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "rectangleCollisionUtil" (<- JR.callStatic "RectangleCollisionUtil" "getInstance_0" #[])
    JR.setField this "gameLayerDraggedList" (<- JR.new "BasicArrayListD" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_onEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_eventObject : JV := (JR.arg jargs 0)
    let _ := (<- JR.callStatic "ForcedLogUtil" "log_2" #[(<- JR.getField (<- JR.getField this "commonStrings") "NOT_IMPLEMENTED"), this])
    pure JV.null


def m_onUpMotionGestureEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ev : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "onMotionGestureEvent_1" #[l_ev])
    pure JV.null


def m_onDownMotionGestureEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ev : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "onMotionGestureEvent_1" #[l_ev])
    pure JV.null


def m_onLeftMotionGestureEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ev : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "onMotionGestureEvent_1" #[l_ev])
    pure JV.null


def m_onRightMotionGestureEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ev : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "onMotionGestureEvent_1" #[l_ev])
    pure JV.null


def m_onDiagonalDownRightMotionGestureEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ev : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "onMotionGestureEvent_1" #[l_ev])
    pure JV.null


def m_onDiagonalDownLeftMotionGestureEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ev : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "onMotionGestureEvent_1" #[l_ev])
    pure JV.null


def m_onDiagonalUpRightMotionGestureEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ev : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "onMotionGestureEvent_1" #[l_ev])
    pure JV.null


def m_onDiagonalUpLeftMotionGestureEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ev : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "onMotionGestureEvent_1" #[l_ev])
    pure JV.null


def m_onScrolledMotionGestureEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    pure JV.null


def m_onPressedMotionGestureEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ev : JV := (JR.arg jargs 0)
    let mut l_abToGBUtil : JV := (<- JR.callStatic "ABToGBUtil" "getInstance_0" #[])
    let mut l_allBinaryGameLayerManager : JV := (<- JR.getField l_abToGBUtil "allBinaryGameLayerManager")
    let mut l_point : JV := (<- JR.call l_ev "getCurrentPoint_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.call l_allBinaryGameLayerManager "getSize_0" #[]))
    let mut l_draggableGameLayer : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        let mut jfor0 := true
        repeat
            if !jfor0 then
                l_index := (JR.inc l_index)
                pure ()
            jfor0 := false
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            if JR.truth (JR.not ((<- JR.instanceOf (<- JR.call l_allBinaryGameLayerManager "getLayerAt_1" #[l_index]) "CollidableDestroyableDamageableLayer"))) then
                continue
            l_draggableGameLayer := (<- JR.call l_allBinaryGameLayerManager "getLayerAt_1" #[l_index])
            if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "gameLayerDraggedList") "size_0" #[]) (JV.int 0)) then
                if JR.truth (<- JR.getField l_draggableGameLayer "isDraggable") then
                    if JR.truth (<- JR.call (<- JR.getField this "rectangleCollisionUtil") "isInside_6" #[(<- JR.call l_draggableGameLayer "getXP_0" #[]), (<- JR.call l_draggableGameLayer "getYP_0" #[]), (<- JR.call l_draggableGameLayer "getX2_0" #[]), (<- JR.call l_draggableGameLayer "getY2_0" #[]), (<- JR.call l_point "getX_0" #[]), (<- JR.call l_point "getY_0" #[])]) then
                        JR.setField l_draggableGameLayer "isDropped" (JV.bool false)
                        JR.setField l_draggableGameLayer "isDragged" (JV.bool true)
                        let _ := (<- JR.call (<- JR.getField this "gameLayerDraggedList") "add_1" #[l_draggableGameLayer])
                        pure ()
                    pure ()
                pure ()
            pure ()
        pure ()
    pure JV.null


def m_released_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ev : JV := (JR.arg jargs 0)
    try
        let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getField this "gameLayerDraggedList") "size_0" #[]))
        let mut l_draggableGameLayer : JV := JV.null
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                l_draggableGameLayer := (<- JR.call (<- JR.getField this "gameLayerDraggedList") "get_1" #[l_index])
                JR.setField l_draggableGameLayer "isDragged" (JV.bool false)
                JR.setField l_draggableGameLayer "isDropped" (JV.bool true)
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        let _ := (<- JR.call (<- JR.getField this "gameLayerDraggedList") "clear_0" #[])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION_LABEL")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "toString_1" #[(<- JR.call l_ev "getMotionGesture_0" #[])])])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "release"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def m_onMotionGestureEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ev : JV := (JR.arg jargs 0)
    try
        let mut l_motionGestureInput : JV := (<- JR.call l_ev "getMotionGesture_0" #[])
        if JR.truth (<- JR.eq l_motionGestureInput (<- JR.getField (<- JR.callStatic "TouchMotionGestureFactory" "getInstance_0" #[]) "PRESSED")) then
            let _ := (<- JR.call this "onPressedMotionGestureEvent_1" #[l_ev])
            pure ()
        else
            if JR.truth (<- JR.eq l_motionGestureInput (<- JR.getField (<- JR.callStatic "TouchMotionGestureFactory" "getInstance_0" #[]) "RELEASED")) then
                let _ := (<- JR.call this "released_1" #[l_ev])
                pure ()
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION_LABEL")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "toString_1" #[(<- JR.call l_ev "getMotionGesture_0" #[])])])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "onMotionGestureEvent"), l_e])
            pure ()
        else
            throw jex1
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
    pure this

initialize JR.registerClass {
    name := "GDGameMotionGestureListener",
    javaName := "org.allbinary.input.motion.gesture.observer.GDGameMotionGestureListener",
    super := "Object",
    interfaces := #["MotionGestureEventListener"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("rectangleCollisionUtil", JV.null), ("gameLayerDraggedList", JV.null)],
    statics := #[],
    methods := #[
        ("onEvent_1", #["AllBinaryEventObject"], false, m_onEvent_1), 
        ("onUpMotionGestureEvent_1", #["MotionGestureEvent"], false, m_onUpMotionGestureEvent_1), 
        ("onDownMotionGestureEvent_1", #["MotionGestureEvent"], false, m_onDownMotionGestureEvent_1), 
        ("onLeftMotionGestureEvent_1", #["MotionGestureEvent"], false, m_onLeftMotionGestureEvent_1), 
        ("onRightMotionGestureEvent_1", #["MotionGestureEvent"], false, m_onRightMotionGestureEvent_1), 
        ("onDiagonalDownRightMotionGestureEvent_1", #["MotionGestureEvent"], false, m_onDiagonalDownRightMotionGestureEvent_1), 
        ("onDiagonalDownLeftMotionGestureEvent_1", #["MotionGestureEvent"], false, m_onDiagonalDownLeftMotionGestureEvent_1), 
        ("onDiagonalUpRightMotionGestureEvent_1", #["MotionGestureEvent"], false, m_onDiagonalUpRightMotionGestureEvent_1), 
        ("onDiagonalUpLeftMotionGestureEvent_1", #["MotionGestureEvent"], false, m_onDiagonalUpLeftMotionGestureEvent_1), 
        ("onScrolledMotionGestureEvent_1", #["MotionGestureEvent"], false, m_onScrolledMotionGestureEvent_1), 
        ("onPressedMotionGestureEvent_1", #["MotionGestureEvent"], false, m_onPressedMotionGestureEvent_1), 
        ("released_1", #["MotionGestureEvent"], false, m_released_1), 
        ("onMotionGestureEvent_1", #["MotionGestureEvent"], false, m_onMotionGestureEvent_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDGameMotionGestureListener


