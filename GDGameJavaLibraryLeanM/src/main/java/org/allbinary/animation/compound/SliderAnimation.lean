-- Generated Code Do Not Modify
-- package org.allbinary.animation.compound
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_SliderAnimation

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_dxhack_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.callStatic "J2MEUtil" "isHTML_0" #[]) then
        return (JR.asI (<- JR.div (<- JR.mul (<- JR.getField this "height") (JV.int 2)) (JV.int 3)))
    else
        return (JR.asI (<- JR.getField this "height"))
    pure JV.null


def m_setFrame_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_frameIndex : JV := (JR.asI (JR.arg jargs 0))
    if true then
        let mut l_index : JV := (JR.asI (<- JR.alen (<- JR.getField this "animationInterfaceArray")))
        repeat
            let jtemp1 : JV := (JR.dec l_index)
            l_index := jtemp1
            
            if !(JR.truth (<- JR.ge jtemp1 (JV.int 0))) then break
            let _ := (<- JR.call (<- JR.aget (<- JR.getField this "animationInterfaceArray") l_index) "setFrame_1" #[l_frameIndex])
            pure ()
        pure ()
    pure JV.null


def m_getFrame_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call (<- JR.aget (<- JR.getField this "animationInterfaceArray") (JV.int 0)) "getFrame_0" #[]))


def m_getSize_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call (<- JR.aget (<- JR.getField this "animationInterfaceArray") (JV.int 0)) "getSize_0" #[]))


def m_previousFrame_0 (this : JV) (jargs : Array JV) : JM JV := do
    if true then
        let mut l_index : JV := (JR.asI (<- JR.alen (<- JR.getField this "animationInterfaceArray")))
        repeat
            let jtemp2 : JV := (JR.dec l_index)
            l_index := jtemp2
            
            if !(JR.truth (<- JR.ge jtemp2 (JV.int 0))) then break
            let _ := (<- JR.call (<- JR.aget (<- JR.getField this "animationInterfaceArray") l_index) "previousFrame_0" #[])
            pure ()
        pure ()
    pure JV.null


def m_setSequence_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_sequence : JV := (JR.arg jargs 0)
    pure JV.null


def m_getSequence_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callStatic "PrimitiveIntUtil" "getArrayInstance_0" #[])


def m_nextFrame_0 (this : JV) (jargs : Array JV) : JM JV := do
    if true then
        let mut l_index : JV := (JR.asI (<- JR.alen (<- JR.getField this "animationInterfaceArray")))
        repeat
            let jtemp3 : JV := (JR.dec l_index)
            l_index := jtemp3
            
            if !(JR.truth (<- JR.ge jtemp3 (JV.int 0))) then break
            let _ := (<- JR.call (<- JR.aget (<- JR.getField this "animationInterfaceArray") l_index) "nextFrame_0" #[])
            pure ()
        pure ()
    pure JV.null


def m_paintXY_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_size : JV := (JR.asI (<- JR.alen (<- JR.getField this "animationInterfaceArray")))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let _ := (<- JR.call (<- JR.aget (<- JR.getField this "animationInterfaceArray") l_index) "paintXY_3" #[l_graphics, l_x, l_y])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def m_paintThreedXYZ_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_z : JV := (JR.asI (JR.arg jargs 3))
    let mut l_size : JV := (JR.asI (<- JR.alen (<- JR.getField this "animationInterfaceArray")))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let _ := (<- JR.call (<- JR.aget (<- JR.getField this "animationInterfaceArray") l_index) "paintThreedXYZ_4" #[l_graphics, l_x, l_y, l_z])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def m_getAnimationInterfaceArray_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "animationInterfaceArray")


def m_setAnimationInterfaceArray_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_animationInterfaceArray : JV := (JR.arg jargs 0)
    JR.setField this "animationInterfaceArray" l_animationInterfaceArray
    pure JV.null


def m_setValue_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asI (JR.arg jargs 0))
    if JR.truth (<- JR.cand (<- JR.ge l_value (JV.int 0)) (do pure (<- JR.lt l_value (JV.int 101)))) then
        JR.setField this "value" (JR.asI l_value)
        let mut l_newDx : JV := (JR.asI (<- JR.add (<- JR.getField this "dx") ((<- JR.div (<- JR.mul l_value (<- JR.getField this "width")) (JV.int 100)))))
        let _ := (<- JR.call (<- JR.aget (<- JR.getField this "animationInterfaceArray") (JV.int 3)) "setDx_1" #[l_newDx])
        let mut l_customTextAnimation : JV := ((<- JR.aget (<- JR.getField this "animationInterfaceArray") (JV.int 4)))
        let _ := (<- JR.call l_customTextAnimation "setText_1" #[(<- JR.callStatic "Integer" "toString_1" #[(<- JR.getField this "value")])])
        let _ := (<- JR.call l_customTextAnimation "setDx_1" #[(<- JR.sub (<- JR.add l_newDx ((<- JR.div (<- JR.call this "getThumbWidth_0" #[]) (JV.int 2)))) ((<- JR.div (<- JR.call l_customTextAnimation "getWidth_0" #[]) (JV.int 2))))])
        pure ()
    pure JV.null


def m_setValue2_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_thumbX : JV := (JR.asI (JR.arg jargs 0))
    let mut l_usedThumbX : JV := (JR.asI l_thumbX)
    let mut l_maxX : JV := (JR.asI (<- JR.getField this "width"))
    if JR.truth (<- JR.cand (<- JR.ge l_thumbX (<- JR.getField this "dx")) (do pure (<- JR.lt l_thumbX (<- JR.add (<- JR.getField this "dx") (<- JR.getField this "width"))))) then
        pure ()
    else
        if JR.truth (<- JR.lt l_thumbX (JV.int 0)) then
            l_usedThumbX := (JR.asI (JV.int 0))
            pure ()
        else
            if JR.truth (<- JR.gt l_thumbX l_maxX) then
                l_usedThumbX := (JR.asI l_maxX)
                pure ()
    let mut l_value : JV := (JR.asI ((<- JR.div (<- JR.mul (JV.int 100) l_usedThumbX) (<- JR.getField this "width"))))
    if JR.truth (<- JR.gt l_value (JV.int 100)) then
        l_value := (JR.asI (JV.int 100))
        pure ()
    let _ := (<- JR.call this "setValue_1" #[l_value])
    pure JV.null


def m_getThumbDx_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call (<- JR.aget (<- JR.getField this "animationInterfaceArray") (JV.int 3)) "getDx_0" #[]))


def m_getThumbWidth_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call (<- JR.aget (<- JR.getField this "animationInterfaceArray") (JV.int 3)) "getWidth_0" #[]))


def m_getValue_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "value"))


def m_setFocus_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hasFocus : JV := (JR.arg jargs 0)
    JR.setField this "hasFocus" l_hasFocus
    pure JV.null


def jinit_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_animationInterfaceArray : JV := (JR.arg jargs 0)
    let mut l_width : JV := (JR.asI (JR.arg jargs 1))
    let mut l_height : JV := (JR.asI (JR.arg jargs 2))
    let mut l_animationBehavior : JV := (JR.arg jargs 3)
    let _ <- JR.superInit "IndexedAnimation" this #[l_animationBehavior]
    let _ <- jfields this
    JR.setField this "animationInterfaceArray" l_animationInterfaceArray
    JR.setField this "dx" (JR.asI (<- JR.call (<- JR.aget (<- JR.getField this "animationInterfaceArray") (JV.int 3)) "getDx_0" #[]))
    JR.setField this "width" (JR.asI l_width)
    JR.setField this "height" (JR.asI l_height)
    let mut l_animation : JV := (<- JR.aget (<- JR.getField this "animationInterfaceArray") (JV.int 4))
    if JR.truth (<- JR.getStatic "SWTUtil" "isSWT") then
        let mut l_h : JV := (JR.asI (<- JR.call this "dxhack_0" #[]))
        let _ := (<- JR.call l_animation "setDy_1" #[(<- JR.mul (<- JR.div (JR.neg l_h) (JV.int 3)) (JV.int 2))])
        pure ()
    else
        let mut l_h : JV := (JR.asI (<- JR.call this "dxhack_0" #[]))
        let _ := (<- JR.call l_animation "setDy_1" #[(<- JR.add (JR.neg l_h) ((<- JR.div l_h (JV.int 10))))])
        pure ()
    pure this

initialize JR.registerClass {
    name := "SliderAnimation",
    javaName := "org.allbinary.animation.compound.SliderAnimation",
    super := "IndexedAnimation",
    interfaces := #[],
    isInterface := false,
    fields := #[("animationInterfaceArray", JV.null), ("width", (JV.int 0)), ("height", (JV.int 0)), ("dx", (JV.int 0)), ("value", (JV.int 0)), ("hasFocus", (JV.bool false))],
    statics := #[],
    methods := #[
        ("dxhack_0", #[], false, m_dxhack_0), 
        ("setFrame_1", #["int"], false, m_setFrame_1), 
        ("getFrame_0", #[], false, m_getFrame_0), 
        ("getSize_0", #[], false, m_getSize_0), 
        ("previousFrame_0", #[], false, m_previousFrame_0), 
        ("setSequence_1", #["intArr"], false, m_setSequence_1), 
        ("getSequence_0", #[], false, m_getSequence_0), 
        ("nextFrame_0", #[], false, m_nextFrame_0), 
        ("paintXY_3", #["Graphics", "int", "int"], false, m_paintXY_3), 
        ("paintThreedXYZ_4", #["Graphics", "int", "int", "int"], false, m_paintThreedXYZ_4), 
        ("getAnimationInterfaceArray_0", #[], false, m_getAnimationInterfaceArray_0), 
        ("setAnimationInterfaceArray_1", #["IndexedAnimationArr"], false, m_setAnimationInterfaceArray_1), 
        ("setValue_1", #["int"], false, m_setValue_1), 
        ("setValue2_1", #["int"], false, m_setValue2_1), 
        ("getThumbDx_0", #[], false, m_getThumbDx_0), 
        ("getThumbWidth_0", #[], false, m_getThumbWidth_0), 
        ("getValue_0", #[], false, m_getValue_0), 
        ("setFocus_1", #["boolean"], false, m_setFocus_1), 
        ("jinit_4", #["IndexedAnimationArr", "int", "int", "AnimationBehavior"], false, jinit_4)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_SliderAnimation


