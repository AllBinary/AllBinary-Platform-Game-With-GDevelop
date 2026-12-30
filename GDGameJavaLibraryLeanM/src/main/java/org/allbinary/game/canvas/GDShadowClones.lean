-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDShadowClones

def jfields (this : JV) : JM JV := do
    JR.setField this "clones" (<- JR.new "ArrayList" #[])
    JR.setField this "history" (<- JR.new "ArrayList" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_trim_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_count : JV := (JR.asI (JR.arg jargs 0))
    repeat
        if !(JR.truth (<- JR.gt (<- JR.call (<- JR.getField this "clones") "size_0" #[]) l_count)) then break
        let mut l_clone : JV := (<- JR.call (<- JR.getField this "clones") "remove_1" #[(<- JR.sub (<- JR.call (<- JR.getField this "clones") "size_0" #[]) (JV.int 1))])
        let _ := (<- JR.call (<- JR.getField (<- JR.getField this "owner") "linkedGDGameLayerList") "remove_1" #[l_clone])
        let _ := (<- JR.call (<- JR.getField l_clone "linkedGDGameLayerList") "remove_1" #[(<- JR.getField this "owner")])
        if JR.truth (JR.not (<- JR.call l_clone "isDestroyed_0" #[])) then
            let _ := (<- JR.call l_clone "setDestroyed_1" #[(JV.bool true)])
            pure ()
        pure ()
    pure JV.null


def m_expired_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "owner") "isDestroyed_0" #[])) then
        return (JV.bool false)
    let _ := (<- JR.call this "trim_1" #[(JV.int 0)])
    return (JV.bool true)


def m_scale_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asF (JR.arg jargs 0))
    let mut l_end : JV := (JR.asD (JR.arg jargs 1))
    let mut l_ratio : JV := (JR.asD (JR.arg jargs 2))
    let mut l_copyScale : JV := (JR.arg jargs 3)
    let mut l_copyFlip : JV := (JR.arg jargs 4)
    let mut l_magnitude : JV := (JR.asD (<- JR.cond (<- JR.ne l_end (JV.double 1.0)) (do pure (<- JR.add (<- JR.mul (<- JR.callStatic "Math" "abs_1" #[l_value]) ((<- JR.sub (JV.double 1.0) l_ratio))) (<- JR.mul l_end l_ratio))) (do pure (<- JR.cond l_copyScale (do pure (<- JR.callStatic "Math" "abs_1" #[l_value])) (do pure (JV.int 1))))))
    return (JR.asF (JR.toF ((<- JR.cond (<- JR.cand l_copyFlip (do pure (<- JR.lt l_value (JV.float 0.0)))) (do pure (JR.neg l_magnitude)) (do pure l_magnitude)))))


def m_animate_14 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_state : JV := (JR.arg jargs 0)
    let mut l_factory : JV := (JR.arg jargs 1)
    let mut l_count : JV := (JR.asI (JR.arg jargs 2))
    let mut l_gap : JV := (JR.asI (JR.arg jargs 3))
    let mut l_start : JV := (JR.asD (JR.arg jargs 4))
    let mut l_end : JV := (JR.asD (JR.arg jargs 5))
    let mut l_targetScale : JV := (JR.asD (JR.arg jargs 6))
    let mut l_scaleX : JV := (JR.arg jargs 7)
    let mut l_scaleY : JV := (JR.arg jargs 8)
    let mut l_angle : JV := (JR.arg jargs 9)
    let mut l_animation : JV := (JR.arg jargs 10)
    let mut l_frame : JV := (JR.arg jargs 11)
    let mut l_horizontal : JV := (JR.arg jargs 12)
    let mut l_vertical : JV := (JR.arg jargs 13)
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.lt l_count (JV.int 0)) (do pure (<- JR.lt l_gap (JV.int 0)))) (do pure (<- JR.ge (<- JR.mul (JR.toJ l_count) (<- JR.callStatic "Math" "max_2" #[l_gap, (JV.int 1)])) (<- JR.getStatic "Integer" "MAX_VALUE")))) then
        throw (<- JR.new "IllegalArgumentException" #[(JV.str "Invalid shadow history size")])
    let mut l_source : JV := (<- JR.getField (<- JR.getField this "owner") "gdObject")
    let mut l_size : JV := (JR.asI (<- JR.add (<- JR.mul l_count l_gap) (JV.int 1)))
    if JR.truth (<- JR.ne (<- JR.call (<- JR.getField this "history") "size_0" #[]) l_size) then
        let _ := (<- JR.call (<- JR.getField this "history") "clear_0" #[])
        JR.setField this "head" (JR.asI (JV.int 0))
        if true then
            let mut l_i : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_i l_size)) then break
                let mut l_initial : JV := (<- JR.new "GDShadowClones_Pose" #[])
                let _ := (<- JR.call l_initial "read_1" #[(<- JR.getField this "owner")])
                let _ := (<- JR.call (<- JR.getField this "history") "add_1" #[l_initial])
                l_i := (JR.inc l_i)
                pure ()
            pure ()
        pure ()
    let _ := (<- JR.call (<- JR.call (<- JR.getField this "history") "get_1" #[(<- JR.getField this "head")]) "read_1" #[(<- JR.getField this "owner")])
    let _ := (<- JR.call this "trim_1" #[l_count])
    let mut l_lastOpacity : JV := (JR.asD (<- JR.callStatic "Math" "max_2" #[l_end, (<- JR.div ((<- JR.sub l_start l_end)) (JR.toD ((<- JR.add l_count (JV.int 1)))))]))
    let mut l_lastScale : JV := (JR.asD (<- JR.callStatic "Math" "max_2" #[l_targetScale, (<- JR.div (JV.double 1.0) (JR.toD ((<- JR.add l_count (JV.int 1)))))]))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i l_count)) then break
            let mut l_pose : JV := (<- JR.call (<- JR.getField this "history") "get_1" #[(<- JR.rem ((<- JR.sub (<- JR.add (<- JR.getField this "head") l_size) (<- JR.mul ((<- JR.add l_i (JV.int 1))) l_gap))) l_size)])
            if JR.truth (<- JR.cor (<- JR.eq (<- JR.call (<- JR.getField this "clones") "size_0" #[]) l_i) (do pure (<- JR.call (<- JR.call (<- JR.getField this "clones") "get_1" #[l_i]) "isDestroyed_0" #[]))) then
                let mut l_next : JV := (<- JR.call l_factory "create_4" #[l_state, (<- JR.getField l_pose "x"), (<- JR.getField l_pose "y"), (<- JR.getField l_source "gdLayerName")])
                if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "clones") "size_0" #[]) l_i) then
                    let _ := (<- JR.call (<- JR.getField this "clones") "add_1" #[l_next])
                    pure ()
                else
                    let _ := (<- JR.call (<- JR.getField (<- JR.getField this "owner") "linkedGDGameLayerList") "remove_1" #[(<- JR.call (<- JR.getField this "clones") "set_2" #[l_i, l_next])])
                    pure ()
                let _ := (<- JR.call (<- JR.getField (<- JR.getField this "owner") "linkedGDGameLayerList") "add_1" #[l_next])
                let _ := (<- JR.call (<- JR.getField l_next "linkedGDGameLayerList") "add_1" #[(<- JR.getField this "owner")])
                JR.setField (<- JR.getField l_next "gdObject") "zOrder" (JR.asI (<- JR.sub (<- JR.getField l_source "zOrder") (JV.int 1)))
                let _ := (<- JR.call l_next "moveDXYZ_3" #[(JV.int 0), (JV.int 0), (<- JR.sub (<- JR.getField (<- JR.getField l_next "gdObject") "zOrder") (<- JR.call l_next "getZP_0" #[]))])
                let _ := (<- JR.call l_state "updateDepth_1" #[l_next])
                pure ()
            let mut l_clone : JV := (<- JR.call (<- JR.getField this "clones") "get_1" #[l_i])
            let mut l_anyType : JV := (<- JR.getField l_clone "gdObject")
            let mut l_ratio : JV := (JR.asD (<- JR.div ((<- JR.add (JR.toD l_i) (JV.double 1.0))) (JR.toD l_count)))
            let _ := (<- JR.call l_clone "setPosition_3" #[(<- JR.getField l_pose "x"), (<- JR.getField l_pose "y"), (<- JR.getField l_anyType "zOrder")])
            JR.setField l_anyType "opacity" (JR.asF (JR.toF ((<- JR.mul (JR.toD (<- JR.getField l_source "opacity")) ((<- JR.add (<- JR.mul l_start ((<- JR.sub (JV.double 1.0) l_ratio))) (<- JR.mul l_lastOpacity l_ratio)))))))
            JR.setField l_anyType "scaleX" (JR.asF (<- JR.callStatic "GDShadowClones" "scale_5" #[(<- JR.getField l_pose "scaleX"), l_lastScale, l_ratio, l_scaleX, l_horizontal]))
            JR.setField l_anyType "scaleY" (JR.asF (<- JR.callStatic "GDShadowClones" "scale_5" #[(<- JR.getField l_pose "scaleY"), l_lastScale, l_ratio, l_scaleY, l_vertical]))
            if JR.truth l_angle then
                let _ := (<- JR.call l_anyType "setAngle_2" #[(<- JR.getField l_pose "angle"), l_clone])
                pure ()
            if JR.truth (<- JR.cand l_animation (do pure (<- JR.call l_anyType "setAnimationByIndex_1" #[(<- JR.getField l_pose "animation")]))) then
                let _ := (<- JR.call l_clone "resetAnimation_0" #[])
                pure ()
            if JR.truth l_frame then
                let _ := (<- JR.call l_clone "pauseAnimation_0" #[])
                let _ := (<- JR.call l_clone "changeFrame_1" #[(<- JR.getField l_pose "frame")])
                pure ()
            let _ := (<- JR.call l_clone "updateGDObject_1" #[(JV.int 0)])
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    JR.setField this "head" (JR.asI (<- JR.rem ((<- JR.add (<- JR.getField this "head") (JV.int 1))) l_size))
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_owner : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "owner" l_owner
    pure this

initialize JR.registerClass {
    name := "GDShadowClones",
    javaName := "org.allbinary.game.canvas.GDShadowClones",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("owner", JV.null), ("clones", JV.null), ("history", JV.null), ("head", (JV.int 0))],
    statics := #[],
    methods := #[
        ("trim_1", #["int"], false, m_trim_1), 
        ("expired_0", #[], false, m_expired_0), 
        ("scale_5", #["float", "double", "double", "boolean", "boolean"], true, m_scale_5), 
        ("animate_14", #["GDInstructionState", "GDExtensionObjectList", "int", "int", "double", "double", "double", "boolean", "boolean", "boolean", "boolean", "boolean", "boolean", "boolean"], false, m_animate_14), 
        ("jinit_1", #["GDGameLayer"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDShadowClones


namespace jclass_GDShadowClones_Pose

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_read_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_owner : JV := (JR.arg jargs 0)
    let mut l_anyType : JV := (<- JR.getField l_owner "gdObject")
    JR.setField this "x" (JR.asI (<- JR.call l_anyType "X_0" #[]))
    JR.setField this "y" (JR.asI (<- JR.call l_anyType "Y_0" #[]))
    JR.setField this "angle" (JR.asS (<- JR.call l_anyType "Angle_0" #[]))
    JR.setField this "scaleX" (JR.asF (<- JR.getField l_anyType "scaleX"))
    JR.setField this "scaleY" (JR.asF (<- JR.getField l_anyType "scaleY"))
    JR.setField this "animation" (JR.asI (<- JR.getField l_anyType "animation"))
    JR.setField this "frame" (JR.asI (<- JR.call (<- JR.call l_owner "getIndexedAnimationInterface_0" #[]) "getFrame_0" #[]))
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDShadowClones_Pose",
    javaName := "org.allbinary.game.canvas.GDShadowClones$Pose",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("x", (JV.int 0)), ("y", (JV.int 0)), ("angle", (JV.short 0)), ("scaleX", (JV.float 0.0)), ("scaleY", (JV.float 0.0)), ("animation", (JV.int 0)), ("frame", (JV.int 0))],
    statics := #[],
    methods := #[
        ("read_1", #["GDGameLayer"], false, m_read_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDShadowClones_Pose


