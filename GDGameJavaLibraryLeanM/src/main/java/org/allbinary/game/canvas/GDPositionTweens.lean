-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDPositionTweens

def jfields (this : JV) : JM JV := do
    JR.setField this "lockObject" (<- JR.new "Object" #[])
    JR.setField this "active" (<- JR.new "ArrayList" #[])
    JR.setField this "sceneTransitions" (<- JR.new "ArrayList" #[])
    JR.setField this "cameraTransitions" (<- JR.new "ArrayList" #[])
    JR.setField this "completed" (<- JR.new "WeakHashMap" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_eased_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_t : JV := (JR.asD (JR.arg jargs 0))
    let mut l_easing : JV := (JR.arg jargs 1)
    let mut l_progress : JV := (JR.asD (JV.double 0.0))
    if JR.truth (<- JR.cor (<- JR.call (JV.str "swingFrom") "equals_1" #[l_easing]) (do pure (<- JR.call (JV.str "easeInBack") "equals_1" #[l_easing]))) then
        l_progress := (JR.asD (<- JR.mul (<- JR.mul l_t l_t) ((<- JR.sub (<- JR.mul (JV.double 2.70158) l_t) (JV.double 1.70158)))))
        pure ()
    else
        if JR.truth (<- JR.cor (<- JR.call (JV.str "swingTo") "equals_1" #[l_easing]) (do pure (<- JR.call (JV.str "easeOutBack") "equals_1" #[l_easing]))) then
            let mut l_u : JV := (JR.asD (<- JR.sub l_t (JV.double 1.0)))
            l_progress := (JR.asD (<- JR.add (<- JR.mul (<- JR.mul l_u l_u) ((<- JR.add (<- JR.mul (JV.double 2.70158) l_u) (JV.double 1.70158)))) (JV.double 1.0)))
            pure ()
        else
            if JR.truth (<- JR.call (JV.str "bouncePast") "equals_1" #[l_easing]) then
                let mut l_center : JV := (JR.asD (<- JR.cond (<- JR.lt l_t (<- JR.div (JV.double 1.0) (JV.double 2.75))) (do pure (JV.int 0)) (do pure (<- JR.cond (<- JR.lt l_t (<- JR.div (JV.double 2.0) (JV.double 2.75))) (do pure (JV.double 1.5)) (do pure (<- JR.cond (<- JR.lt l_t (<- JR.div (JV.double 2.5) (JV.double 2.75))) (do pure (JV.double 2.25)) (do pure (JV.double 2.625))))))))
                let mut l_distance : JV := (JR.asD (<- JR.sub (<- JR.mul (JV.double 2.75) l_t) l_center))
                l_progress := (JR.asD (<- JR.cond (<- JR.eq l_center (JV.double 0.0)) (do pure (<- JR.mul l_distance l_distance)) (do pure (<- JR.sub ((<- JR.cond (<- JR.eq l_center (JV.double 1.5)) (do pure (JV.double 1.25)) (do pure (<- JR.cond (<- JR.eq l_center (JV.double 2.25)) (do pure (JV.double 1.0625)) (do pure (JV.double 1.015625)))))) (<- JR.mul l_distance l_distance)))))
                pure ()
            else
                if JR.truth (<- JR.call (JV.str "easeOutQuad") "equals_1" #[l_easing]) then
                    l_progress := (JR.asD (<- JR.mul l_t ((<- JR.sub (JV.double 2.0) l_t))))
                    pure ()
                else
                    if JR.truth (<- JR.call (JV.str "easeInOutQuad") "equals_1" #[l_easing]) then
                        l_progress := (JR.asD (<- JR.cond (<- JR.lt l_t (JV.double 0.5)) (do pure (<- JR.mul (<- JR.mul (JV.double 2.0) l_t) l_t)) (do pure (<- JR.sub (JV.double 1.0) (<- JR.mul (<- JR.mul (JV.double 2.0) ((<- JR.sub (JV.double 1.0) l_t))) ((<- JR.sub (JV.double 1.0) l_t)))))))
                        pure ()
                    else
                        if JR.truth (<- JR.call (JV.str "easeInOutCubic") "equals_1" #[l_easing]) then
                            l_progress := (JR.asD (<- JR.cond (<- JR.lt l_t (JV.double 0.5)) (do pure (<- JR.mul (<- JR.mul (<- JR.mul (JV.double 4.0) l_t) l_t) l_t)) (do pure (<- JR.sub (JV.double 1.0) (<- JR.mul (<- JR.mul (<- JR.mul (JV.double 4.0) ((<- JR.sub (JV.double 1.0) l_t))) ((<- JR.sub (JV.double 1.0) l_t))) ((<- JR.sub (JV.double 1.0) l_t)))))))
                            pure ()
                        else
                            if JR.truth (<- JR.call (JV.str "easeInOutSine") "equals_1" #[l_easing]) then
                                l_progress := (JR.asD (<- JR.div ((<- JR.sub (JV.double 1.0) (<- JR.callStatic "Math" "cos_1" #[(<- JR.mul l_t (<- JR.getStatic "Math" "PI"))]))) (JV.double 2.0)))
                                pure ()
                            else
                                if JR.truth (<- JR.call (JV.str "easeOutSine") "equals_1" #[l_easing]) then
                                    l_progress := (JR.asD (<- JR.callStatic "Math" "sin_1" #[(<- JR.div (<- JR.mul l_t (<- JR.getStatic "Math" "PI")) (JV.double 2.0))]))
                                    pure ()
                                else
                                    if JR.truth (<- JR.call (JV.str "easeOutExpo") "equals_1" #[l_easing]) then
                                        l_progress := (JR.asD (<- JR.cond (<- JR.ge l_t (JV.double 1.0)) (do pure (JV.int 1)) (do pure (<- JR.sub (JV.double 1.0) (<- JR.callStatic "Math" "pow_2" #[(JV.int 2), (<- JR.mul (JR.toD (JV.int (-10))) l_t)])))))
                                        pure ()
                                    else
                                        if JR.truth (<- JR.call (JV.str "easeOutCubic") "equals_1" #[l_easing]) then
                                            let mut l_inverse : JV := (JR.asD (<- JR.sub (JV.double 1.0) l_t))
                                            l_progress := (JR.asD (<- JR.sub (JV.double 1.0) (<- JR.mul (<- JR.mul l_inverse l_inverse) l_inverse)))
                                            pure ()
                                        else
                                            if JR.truth (<- JR.call (JV.str "easeInCirc") "equals_1" #[l_easing]) then
                                                l_progress := (JR.asD (<- JR.sub (JV.double 1.0) (<- JR.callStatic "Math" "sqrt_1" #[(<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.sub (JV.double 1.0) (<- JR.mul l_t l_t))])])))
                                                pure ()
                                            else
                                                if JR.truth (<- JR.call (JV.str "easeInCubic") "equals_1" #[l_easing]) then
                                                    l_progress := (JR.asD (<- JR.mul (<- JR.mul l_t l_t) l_t))
                                                    pure ()
                                                else
                                                    l_progress := (JR.asD l_t)
                                                    pure ()
    return (JR.asD l_progress)


def m_startCamera_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_state : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_layer : JV := (JR.arg jargs 2)
    let mut l_x : JV := (JR.asD (JR.arg jargs 3))
    let mut l_y : JV := (JR.asD (JR.arg jargs 4))
    let mut l_easing : JV := (JR.arg jargs 5)
    let mut l_duration : JV := (JR.asJ (JR.arg jargs 6))
    let jmonitor <- JR.enterMonitor (<- JR.getField this "lockObject")
    try
        if true then
            let mut l_i : JV := (JR.asI (<- JR.sub (<- JR.call (<- JR.getField this "cameraTransitions") "size_0" #[]) (JV.int 1)))
            repeat
                if !(JR.truth (<- JR.ge l_i (JV.int 0))) then break
                let mut l_prior : JV := (<- JR.call (<- JR.getField this "cameraTransitions") "get_1" #[l_i])
                if JR.truth (<- JR.cor (<- JR.call (<- JR.getField l_prior "name") "equals_1" #[l_name]) (do pure (<- JR.call (<- JR.getField l_prior "layer") "equals_1" #[l_layer]))) then
                    let _ := (<- JR.call (<- JR.getField this "cameraTransitions") "remove_1" #[l_i])
                    pure ()
                l_i := (JR.dec l_i)
                pure ()
            pure ()
        let mut l_camera : JV := (<- JR.new "GDPositionTweens_CameraTransition" #[l_state, l_name, l_layer, l_x, l_y, l_easing, l_duration])
        if JR.truth (JR.not (<- JR.call l_camera "update_1" #[(<- JR.getField l_camera "start")])) then
            let _ := (<- JR.call (<- JR.getField this "cameraTransitions") "add_1" #[l_camera])
            pure ()
        pure ()
    finally
        JR.leaveMonitor jmonitor
    pure JV.null


def m_startSceneVariable_8 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_scene : JV := (JR.arg jargs 0)
    let mut l_variables : JV := (JR.arg jargs 1)
    let mut l_name : JV := (JR.arg jargs 2)
    let mut l_path : JV := (JR.arg jargs 3)
    let mut l_target : JV := (JR.asD (JR.arg jargs 4))
    let mut l_easing : JV := (JR.arg jargs 5)
    let mut l_start : JV := (JR.asJ (JR.arg jargs 6))
    let mut l_duration : JV := (JR.asJ (JR.arg jargs 7))
    let jmonitor <- JR.enterMonitor (<- JR.getField this "lockObject")
    try
        if true then
            let mut l_index : JV := (JR.asI (<- JR.sub (<- JR.call (<- JR.getField this "sceneTransitions") "size_0" #[]) (JV.int 1)))
            repeat
                if !(JR.truth (<- JR.ge l_index (JV.int 0))) then break
                if JR.truth (<- JR.call (<- JR.getField (<- JR.call (<- JR.getField this "sceneTransitions") "get_1" #[l_index]) "name") "equals_1" #[l_name]) then
                    let _ := (<- JR.call (<- JR.getField this "sceneTransitions") "remove_1" #[l_index])
                    pure ()
                l_index := (JR.dec l_index)
                pure ()
            pure ()
        let mut l_transition : JV := (<- JR.new "GDPositionTweens_SceneTransition" #[l_scene, l_variables, l_name, l_path, l_target, l_easing, l_start, l_duration])
        if JR.truth (JR.not (<- JR.call l_transition "update_1" #[l_start])) then
            let _ := (<- JR.call (<- JR.getField this "sceneTransitions") "add_1" #[l_transition])
            pure ()
        pure ()
    finally
        JR.leaveMonitor jmonitor
    pure JV.null


def m_startVariable_9 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_path : JV := (JR.arg jargs 2)
    let mut l_variables : JV := (JR.arg jargs 3)
    let mut l_target : JV := (JR.asD (JR.arg jargs 4))
    let mut l_easing : JV := (JR.arg jargs 5)
    let mut l_start : JV := (JR.asJ (JR.arg jargs 6))
    let mut l_duration : JV := (JR.asJ (JR.arg jargs 7))
    let mut l_destroy : JV := (JR.arg jargs 8)
    let _ := (<- JR.call this "schedule_1" #[(<- JR.new "GDPositionTweens_VariableTransition" #[l_layer, l_name, l_path, l_variables, l_target, l_easing, l_start, l_duration, l_destroy])])
    pure JV.null


def m_stop_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_finish : JV := (JR.arg jargs 2)
    let jmonitor <- JR.enterMonitor (<- JR.getField this "lockObject")
    try
        if true then
            let mut l_index : JV := (JR.asI (<- JR.sub (<- JR.call (<- JR.getField this "active") "size_0" #[]) (JV.int 1)))
            repeat
                if !(JR.truth (<- JR.ge l_index (JV.int 0))) then break
                let mut l_item : JV := (<- JR.call (<- JR.getField this "active") "get_1" #[l_index])
                if JR.truth (<- JR.cand (<- JR.eq (<- JR.getField l_item "layer") l_layer) (do pure (<- JR.call (<- JR.getField l_item "name") "equals_1" #[l_name]))) then
                    let _ := (<- JR.call (<- JR.getField this "active") "remove_1" #[l_index])
                    if JR.truth (<- JR.cand l_finish (do pure (<- JR.call l_item "update_1" #[(<- JR.add (<- JR.getField l_item "start") (<- JR.getField l_item "duration"))]))) then
                        let _ := (<- JR.call this "complete_1" #[l_item])
                        pure ()
                    pure ()
                l_index := (JR.dec l_index)
                pure ()
            pure ()
        pure ()
    finally
        JR.leaveMonitor jmonitor
    pure JV.null


def m_clear_0 (this : JV) (jargs : Array JV) : JM JV := do
    let jmonitor <- JR.enterMonitor (<- JR.getField this "lockObject")
    try
        let _ := (<- JR.call (<- JR.getField this "active") "clear_0" #[])
        let _ := (<- JR.call (<- JR.getField this "sceneTransitions") "clear_0" #[])
        let _ := (<- JR.call (<- JR.getField this "cameraTransitions") "clear_0" #[])
        let _ := (<- JR.call (<- JR.getField this "completed") "clear_0" #[])
        pure ()
    finally
        JR.leaveMonitor jmonitor
    pure JV.null


def m_finished_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let jmonitor <- JR.enterMonitor (<- JR.getField this "lockObject")
    try
        return (<- JR.cand (<- JR.call (<- JR.getField this "completed") "containsKey_1" #[(<- JR.getField l_layer "gdObject")]) (do pure (<- JR.call (<- JR.call (<- JR.getField this "completed") "get_1" #[(<- JR.getField l_layer "gdObject")]) "contains_1" #[l_name])))
    finally
        JR.leaveMonitor jmonitor
    pure JV.null


def m_complete_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transition : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.cor (<- JR.ne (<- JR.getField (<- JR.getField l_transition "layer") "gdObject") (<- JR.getField l_transition "owner")) (do pure (<- JR.call (<- JR.getField l_transition "layer") "isDestroyed_0" #[]))) then
        let _ := (<- JR.call (<- JR.getField this "completed") "remove_1" #[(<- JR.getField l_transition "owner")])
        return JV.null
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "completed") "containsKey_1" #[(<- JR.getField (<- JR.getField l_transition "layer") "gdObject")])) then
        let _ := (<- JR.call (<- JR.getField this "completed") "put_2" #[(<- JR.getField (<- JR.getField l_transition "layer") "gdObject"), (<- JR.new "HashSet" #[])])
        pure ()
    let _ := (<- JR.call (<- JR.call (<- JR.getField this "completed") "get_1" #[(<- JR.getField (<- JR.getField l_transition "layer") "gdObject")]) "add_1" #[(<- JR.getField l_transition "name")])
    pure JV.null


def m_progress_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_now : JV := (JR.asJ (JR.arg jargs 2))
    let jmonitor <- JR.enterMonitor (<- JR.getField this "lockObject")
    try
        for jeach0 in (<- JR.elements (<- JR.getField this "active")) do
            let mut l_item : JV := jeach0
            if JR.truth (<- JR.cand (<- JR.cand (<- JR.eq (<- JR.getField l_item "layer") l_layer) (do pure (<- JR.eq (<- JR.getField l_item "owner") (<- JR.getField l_layer "gdObject")))) (do pure (<- JR.call (<- JR.getField l_item "name") "equals_1" #[l_name]))) then
                return (JR.asD (<- JR.call l_item "progress_1" #[l_now]))
            pure ()
        return (JR.asD (<- JR.cond (<- JR.call this "finished_2" #[l_layer, l_name]) (do pure (JV.double 1.0)) (do pure (JV.double 0.0))))
    finally
        JR.leaveMonitor jmonitor
    pure JV.null


def m_playing_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let jmonitor <- JR.enterMonitor (<- JR.getField this "lockObject")
    try
        for jeach1 in (<- JR.elements (<- JR.getField this "active")) do
            let mut l_item : JV := jeach1
            if JR.truth (<- JR.cand (<- JR.cand (<- JR.eq (<- JR.getField l_item "layer") l_layer) (do pure (<- JR.eq (<- JR.getField l_item "owner") (<- JR.getField l_layer "gdObject")))) (do pure (<- JR.call (<- JR.getField l_item "name") "equals_1" #[l_name]))) then
                return (JV.bool true)
            pure ()
        return (JV.bool false)
    finally
        JR.leaveMonitor jmonitor
    pure JV.null


def m_start_8 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_horizontal : JV := (JR.arg jargs 2)
    let mut l_target : JV := (JR.asD (JR.arg jargs 3))
    let mut l_easing : JV := (JR.arg jargs 4)
    let mut l_now : JV := (JR.asJ (JR.arg jargs 5))
    let mut l_duration : JV := (JR.asJ (JR.arg jargs 6))
    let mut l_destroy : JV := (JR.arg jargs 7)
    let _ := (<- JR.call this "schedule_1" #[(<- JR.new "GDPositionTweens_Transition" #[l_layer, l_name, l_horizontal, l_target, l_easing, l_now, l_duration, l_destroy])])
    pure JV.null


def m_startSize_8 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_width : JV := (JR.arg jargs 2)
    let mut l_target : JV := (JR.asD (JR.arg jargs 3))
    let mut l_easing : JV := (JR.arg jargs 4)
    let mut l_now : JV := (JR.asJ (JR.arg jargs 5))
    let mut l_duration : JV := (JR.asJ (JR.arg jargs 6))
    let mut l_destroy : JV := (JR.arg jargs 7)
    let mut l_item : JV := (<- JR.new "GDPositionTweens_Transition" #[l_layer, l_name, l_width, l_target, l_easing, l_now, l_duration, l_destroy])
    JR.setField l_item "resizing" (JV.bool true)
    JR.setField l_item "initialSize" (<- JR.cond l_width (do pure (<- JR.getField (<- JR.getField l_layer "gdObject") "width")) (do pure (<- JR.getField (<- JR.getField l_layer "gdObject") "height")))
    JR.setField l_item "distance" (<- JR.sub l_target (<- JR.getField l_item "initialSize"))
    let _ := (<- JR.call this "schedule_1" #[l_item])
    pure JV.null


def m_startOpacity_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_target : JV := (JR.asD (JR.arg jargs 2))
    let mut l_easing : JV := (JR.arg jargs 3)
    let mut l_now : JV := (JR.asJ (JR.arg jargs 4))
    let mut l_duration : JV := (JR.asJ (JR.arg jargs 5))
    let mut l_destroy : JV := (JR.arg jargs 6)
    let mut l_transition : JV := (<- JR.new "GDPositionTweens_Transition" #[l_layer, l_name, (JV.bool true), (<- JR.call l_layer "getXP_0" #[]), l_easing, l_now, l_duration, l_destroy])
    JR.setField l_transition "alpha" (JV.bool true)
    JR.setField l_transition "initialOpacity" (<- JR.getField (<- JR.getField l_layer "gdObject") "opacity")
    JR.setField l_transition "distance" (<- JR.sub (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.callStatic "Math" "min_2" #[(JV.int 255), l_target])]) (<- JR.getField l_transition "initialOpacity"))
    let _ := (<- JR.call this "schedule_1" #[l_transition])
    pure JV.null


def m_startScale_8 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_x : JV := (JR.asD (JR.arg jargs 2))
    let mut l_y : JV := (JR.asD (JR.arg jargs 3))
    let mut l_easing : JV := (JR.arg jargs 4)
    let mut l_now : JV := (JR.asJ (JR.arg jargs 5))
    let mut l_duration : JV := (JR.asJ (JR.arg jargs 6))
    let mut l_destroy : JV := (JR.arg jargs 7)
    let mut l_transition : JV := (<- JR.new "GDPositionTweens_Transition" #[l_layer, l_name, (JV.bool true), (<- JR.call l_layer "getXP_0" #[]), l_easing, l_now, l_duration, l_destroy])
    JR.setField l_transition "scaling" (JV.bool true)
    JR.setField l_transition "initialScaleX" (<- JR.getField (<- JR.getField l_layer "gdObject") "scaleX")
    JR.setField l_transition "initialScaleY" (<- JR.getField (<- JR.getField l_layer "gdObject") "scaleY")
    JR.setField l_transition "distance" (<- JR.sub l_x (<- JR.getField l_transition "initialScaleX"))
    JR.setField l_transition "otherDistance" (<- JR.sub l_y (<- JR.getField l_transition "initialScaleY"))
    let _ := (<- JR.call l_layer "setScalable_0" #[])
    let _ := (<- JR.call this "schedule_1" #[l_transition])
    pure JV.null


def m_startAngle_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_target : JV := (JR.asD (JR.arg jargs 2))
    let mut l_easing : JV := (JR.arg jargs 3)
    let mut l_now : JV := (JR.asJ (JR.arg jargs 4))
    let mut l_duration : JV := (JR.asJ (JR.arg jargs 5))
    let mut l_destroy : JV := (JR.arg jargs 6)
    let mut l_transition : JV := (<- JR.new "GDPositionTweens_Transition" #[l_layer, l_name, (JV.bool true), (<- JR.call l_layer "getXP_0" #[]), l_easing, l_now, l_duration, l_destroy])
    JR.setField l_transition "angular" (JV.bool true)
    JR.setField l_transition "initialAngle" (<- JR.call (<- JR.getField l_layer "gdObject") "Angle_0" #[])
    JR.setField l_transition "distance" (<- JR.sub l_target (<- JR.getField l_transition "initialAngle"))
    let _ := (<- JR.call this "schedule_1" #[l_transition])
    pure JV.null


def m_startPosition_8 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_x : JV := (JR.asD (JR.arg jargs 2))
    let mut l_y : JV := (JR.asD (JR.arg jargs 3))
    let mut l_easing : JV := (JR.arg jargs 4)
    let mut l_now : JV := (JR.asJ (JR.arg jargs 5))
    let mut l_duration : JV := (JR.asJ (JR.arg jargs 6))
    let mut l_destroy : JV := (JR.arg jargs 7)
    let mut l_transition : JV := (<- JR.new "GDPositionTweens_Transition" #[l_layer, l_name, (JV.bool true), l_x, l_easing, l_now, l_duration, l_destroy])
    JR.setField l_transition "otherDistance" (<- JR.sub l_y (<- JR.call l_layer "getYP_0" #[]))
    let _ := (<- JR.call this "schedule_1" #[l_transition])
    pure JV.null


def m_schedule_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_next : JV := (JR.arg jargs 0)
    let jmonitor <- JR.enterMonitor (<- JR.getField this "lockObject")
    try
        if true then
            let mut l_index : JV := (JR.asI (<- JR.sub (<- JR.call (<- JR.getField this "active") "size_0" #[]) (JV.int 1)))
            repeat
                if !(JR.truth (<- JR.ge l_index (JV.int 0))) then break
                let mut l_item : JV := (<- JR.call (<- JR.getField this "active") "get_1" #[l_index])
                if JR.truth (<- JR.cand (<- JR.eq (<- JR.getField l_item "layer") (<- JR.getField l_next "layer")) (do pure (<- JR.call (<- JR.getField l_item "name") "equals_1" #[(<- JR.getField l_next "name")]))) then
                    let _ := (<- JR.call (<- JR.getField this "active") "remove_1" #[l_index])
                    pure ()
                l_index := (JR.dec l_index)
                pure ()
            pure ()
        if JR.truth (<- JR.call (<- JR.getField this "completed") "containsKey_1" #[(<- JR.getField (<- JR.getField l_next "layer") "gdObject")]) then
            let _ := (<- JR.call (<- JR.call (<- JR.getField this "completed") "get_1" #[(<- JR.getField (<- JR.getField l_next "layer") "gdObject")]) "remove_1" #[(<- JR.getField l_next "name")])
            pure ()
        if JR.truth (<- JR.call l_next "update_1" #[(<- JR.getField l_next "start")]) then
            let _ := (<- JR.call this "complete_1" #[l_next])
            pure ()
        else
            let _ := (<- JR.call (<- JR.getField this "active") "add_1" #[l_next])
            pure ()
        pure ()
    finally
        JR.leaveMonitor jmonitor
    pure JV.null


def m_update_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_now : JV := (JR.asJ (JR.arg jargs 0))
    let jmonitor <- JR.enterMonitor (<- JR.getField this "lockObject")
    try
        if true then
            let mut l_index : JV := (JR.asI (<- JR.sub (<- JR.call (<- JR.getField this "cameraTransitions") "size_0" #[]) (JV.int 1)))
            repeat
                if !(JR.truth (<- JR.ge l_index (JV.int 0))) then break
                if JR.truth (<- JR.call (<- JR.call (<- JR.getField this "cameraTransitions") "get_1" #[l_index]) "update_1" #[l_now]) then
                    let _ := (<- JR.call (<- JR.getField this "cameraTransitions") "remove_1" #[l_index])
                    pure ()
                l_index := (JR.dec l_index)
                pure ()
            pure ()
        if true then
            let mut l_index : JV := (JR.asI (<- JR.sub (<- JR.call (<- JR.getField this "sceneTransitions") "size_0" #[]) (JV.int 1)))
            repeat
                if !(JR.truth (<- JR.ge l_index (JV.int 0))) then break
                if JR.truth (<- JR.call (<- JR.call (<- JR.getField this "sceneTransitions") "get_1" #[l_index]) "update_1" #[l_now]) then
                    let _ := (<- JR.call (<- JR.getField this "sceneTransitions") "remove_1" #[l_index])
                    pure ()
                l_index := (JR.dec l_index)
                pure ()
            pure ()
        if true then
            let mut l_index : JV := (JR.asI (<- JR.sub (<- JR.call (<- JR.getField this "active") "size_0" #[]) (JV.int 1)))
            repeat
                if !(JR.truth (<- JR.ge l_index (JV.int 0))) then break
                let mut l_transition : JV := (<- JR.call (<- JR.getField this "active") "get_1" #[l_index])
                if JR.truth (<- JR.call l_transition "update_1" #[l_now]) then
                    let _ := (<- JR.call (<- JR.getField this "active") "remove_1" #[l_index])
                    let _ := (<- JR.call this "complete_1" #[l_transition])
                    pure ()
                l_index := (JR.dec l_index)
                pure ()
            pure ()
        pure ()
    finally
        JR.leaveMonitor jmonitor
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDPositionTweens",
    javaName := "org.allbinary.game.canvas.GDPositionTweens",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("lockObject", JV.null), ("active", JV.null), ("sceneTransitions", JV.null), ("cameraTransitions", JV.null), ("completed", JV.null)],
    statics := #[],
    methods := #[
        ("eased_2", #["double", "String"], true, m_eased_2), 
        ("startCamera_7", #["GDInstructionState", "String", "String", "double", "double", "String", "long"], false, m_startCamera_7), 
        ("startSceneVariable_8", #["GDSceneGlobals", "GDInstructionVariables", "String", "String", "double", "String", "long", "long"], false, m_startSceneVariable_8), 
        ("startVariable_9", #["GDGameLayer", "String", "String", "GDInstructionVariables", "double", "String", "long", "long", "boolean"], false, m_startVariable_9), 
        ("stop_3", #["GDGameLayer", "String", "boolean"], false, m_stop_3), 
        ("clear_0", #[], false, m_clear_0), 
        ("finished_2", #["GDGameLayer", "String"], false, m_finished_2), 
        ("complete_1", #["Transition"], false, m_complete_1), 
        ("progress_3", #["GDGameLayer", "String", "long"], false, m_progress_3), 
        ("playing_2", #["GDGameLayer", "String"], false, m_playing_2), 
        ("start_8", #["GDGameLayer", "String", "boolean", "double", "String", "long", "long", "boolean"], false, m_start_8), 
        ("startSize_8", #["GDGameLayer", "String", "boolean", "double", "String", "long", "long", "boolean"], false, m_startSize_8), 
        ("startOpacity_7", #["GDGameLayer", "String", "double", "String", "long", "long", "boolean"], false, m_startOpacity_7), 
        ("startScale_8", #["GDGameLayer", "String", "double", "double", "String", "long", "long", "boolean"], false, m_startScale_8), 
        ("startAngle_7", #["GDGameLayer", "String", "double", "String", "long", "long", "boolean"], false, m_startAngle_7), 
        ("startPosition_8", #["GDGameLayer", "String", "double", "double", "String", "long", "long", "boolean"], false, m_startPosition_8), 
        ("schedule_1", #["Transition"], false, m_schedule_1), 
        ("update_1", #["long"], false, m_update_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDPositionTweens


namespace jclass_GDPositionTweens_CameraTransition

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_update_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_now : JV := (JR.asJ (JR.arg jargs 0))
    let mut l_t : JV := (JR.asD (<- JR.cond (<- JR.le (<- JR.getField this "duration") (JV.long 0)) (do pure (JV.int 1)) (do pure (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.callStatic "Math" "min_2" #[(JV.int 1), (<- JR.div (JR.toD ((<- JR.sub l_now (<- JR.getField this "start")))) (JR.toD (<- JR.getField this "duration")))])]))))
    let mut l_progress : JV := (JR.asD (<- JR.cond (<- JR.ge l_t (JV.double 1.0)) (do pure (JV.int 1)) (do pure (<- JR.callStatic "GDPositionTweens" "eased_2" #[l_t, (<- JR.getField this "easing")]))))
    let _ := (<- JR.call (<- JR.getField this "state") "centerWorldView_3" #[(<- JR.getField this "layer"), (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.add (JR.toD (<- JR.getField this "fromX")) (<- JR.mul ((<- JR.sub (<- JR.getField this "toX") (JR.toD (<- JR.getField this "fromX")))) l_progress))])), (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.add (JR.toD (<- JR.getField this "fromY")) (<- JR.mul ((<- JR.sub (<- JR.getField this "toY") (JR.toD (<- JR.getField this "fromY")))) l_progress))]))])
    return (<- JR.ge l_t (JV.double 1.0))


def jinit_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_state : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_layer : JV := (JR.arg jargs 2)
    let mut l_x : JV := (JR.asD (JR.arg jargs 3))
    let mut l_y : JV := (JR.asD (JR.arg jargs 4))
    let mut l_easing : JV := (JR.arg jargs 5)
    let mut l_duration : JV := (JR.asJ (JR.arg jargs 6))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "state" l_state
    JR.setField this "name" l_name
    JR.setField this "layer" l_layer
    JR.setField this "easing" l_easing
    JR.setField this "fromX" (JR.asI (<- JR.call l_state "cameraLeft_1" #[l_layer]))
    JR.setField this "fromY" (JR.asI (<- JR.call l_state "cameraTop_1" #[l_layer]))
    JR.setField this "toX" (JR.asD l_x)
    JR.setField this "toY" (JR.asD l_y)
    JR.setField this "start" (JR.asJ (<- JR.call l_state "sceneTime_0" #[]))
    JR.setField this "duration" (JR.asJ l_duration)
    pure this

initialize JR.registerClass {
    name := "GDPositionTweens_CameraTransition",
    javaName := "org.allbinary.game.canvas.GDPositionTweens$CameraTransition",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("state", JV.null), ("name", JV.null), ("layer", JV.null), ("easing", JV.null), ("fromX", (JV.int 0)), ("fromY", (JV.int 0)), ("toX", (JV.double 0.0)), ("toY", (JV.double 0.0)), ("start", (JV.long 0)), ("duration", (JV.long 0))],
    statics := #[],
    methods := #[
        ("update_1", #["long"], false, m_update_1), 
        ("jinit_7", #["GDInstructionState", "String", "String", "double", "double", "String", "long"], false, jinit_7)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDPositionTweens_CameraTransition


namespace jclass_GDPositionTweens_SceneTransition

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_update_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_now : JV := (JR.asJ (JR.arg jargs 0))
    let mut l_t : JV := (JR.asD (<- JR.cond (<- JR.le (<- JR.getField this "duration") (JV.long 0)) (do pure (JV.int 1)) (do pure (<- JR.callStatic "Math" "min_2" #[(JV.int 1), (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.div (JR.toD ((<- JR.sub l_now (<- JR.getField this "start")))) (JR.toD (<- JR.getField this "duration")))])]))))
    let mut l_value : JV := (JR.asD (<- JR.cond (<- JR.ge l_t (JV.double 1.0)) (do pure (<- JR.getField this "target")) (do pure (<- JR.add (<- JR.getField this "initial") (<- JR.mul ((<- JR.sub (<- JR.getField this "target") (<- JR.getField this "initial"))) (<- JR.callStatic "GDPositionTweens" "eased_2" #[l_t, (<- JR.getField this "easing")]))))))
    let _ := (<- JR.call (<- JR.getField this "variables") "set_3" #[(<- JR.getField this "scene"), (<- JR.getField this "path"), l_value])
    return (<- JR.ge l_t (JV.double 1.0))


def jinit_8 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_scene : JV := (JR.arg jargs 0)
    let mut l_variables : JV := (JR.arg jargs 1)
    let mut l_name : JV := (JR.arg jargs 2)
    let mut l_path : JV := (JR.arg jargs 3)
    let mut l_target : JV := (JR.asD (JR.arg jargs 4))
    let mut l_easing : JV := (JR.arg jargs 5)
    let mut l_start : JV := (JR.asJ (JR.arg jargs 6))
    let mut l_duration : JV := (JR.asJ (JR.arg jargs 7))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "scene" l_scene
    JR.setField this "variables" l_variables
    JR.setField this "name" l_name
    JR.setField this "path" l_path
    JR.setField this "target" (JR.asD l_target)
    JR.setField this "easing" l_easing
    JR.setField this "start" (JR.asJ l_start)
    JR.setField this "duration" (JR.asJ l_duration)
    let mut l_value : JV := (<- JR.call l_variables "get_2" #[l_scene, l_path])
    JR.setField this "initial" (JR.asD (<- JR.cond (<- JR.instanceOf l_value "Number") (do pure (<- JR.call (l_value) "doubleValue_0" #[])) (do pure (JV.int 0))))
    pure this

initialize JR.registerClass {
    name := "GDPositionTweens_SceneTransition",
    javaName := "org.allbinary.game.canvas.GDPositionTweens$SceneTransition",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("scene", JV.null), ("variables", JV.null), ("name", JV.null), ("path", JV.null), ("easing", JV.null), ("initial", (JV.double 0.0)), ("target", (JV.double 0.0)), ("start", (JV.long 0)), ("duration", (JV.long 0))],
    statics := #[],
    methods := #[
        ("update_1", #["long"], false, m_update_1), 
        ("jinit_8", #["GDSceneGlobals", "GDInstructionVariables", "String", "String", "double", "String", "long", "long"], false, jinit_8)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDPositionTweens_SceneTransition


namespace jclass_GDPositionTweens_Transition

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_progress_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_now : JV := (JR.asJ (JR.arg jargs 0))
    return (JR.asD (<- JR.cond (<- JR.le (<- JR.getField this "duration") (JV.long 0)) (do pure (JV.double 1.0)) (do pure (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.callStatic "Math" "min_2" #[(JV.int 1), (<- JR.div (JR.toD ((<- JR.sub l_now (<- JR.getField this "start")))) (JR.toD (<- JR.getField this "duration")))])]))))


def m_update_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_now : JV := (JR.asJ (JR.arg jargs 0))
    if JR.truth (<- JR.cor (<- JR.ne (<- JR.getField (<- JR.getField this "layer") "gdObject") (<- JR.getField this "owner")) (do pure (<- JR.call (<- JR.getField this "layer") "isDestroyed_0" #[]))) then
        return (JV.bool true)
    let mut l_t : JV := (JR.asD (<- JR.call this "progress_1" #[l_now]))
    let _ := (<- JR.call this "apply_1" #[(<- JR.callStatic "GDPositionTweens" "eased_2" #[l_t, (<- JR.getField this "easing")])])
    if JR.truth (<- JR.cand (<- JR.ge l_t (JV.double 1.0)) (do pure (<- JR.getField this "destroy"))) then
        let _ := (<- JR.call (<- JR.getField this "layer") "setDestroyed_1" #[(JV.bool true)])
        pure ()
    return (<- JR.ge l_t (JV.double 1.0))


def m_apply_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_progress : JV := (JR.asD (JR.arg jargs 0))
    let mut l_amount : JV := (JR.asI (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (<- JR.getField this "distance") l_progress)])))
    let mut l_delta : JV := (JR.asI (<- JR.sub l_amount (<- JR.getField this "advanced")))
    JR.setField this "advanced" (JR.asI l_amount)
    let mut l_otherAmount : JV := (JR.asI (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (<- JR.getField this "otherDistance") l_progress)])))
    let mut l_otherDelta : JV := (JR.asI (<- JR.sub l_otherAmount (<- JR.getField this "otherAdvanced")))
    JR.setField this "otherAdvanced" (JR.asI l_otherAmount)
    if JR.truth (<- JR.getField this "scaling") then
        JR.setField (<- JR.getField this "owner") "scaleX" (JR.toF ((<- JR.add (JR.toD (<- JR.getField this "initialScaleX")) (<- JR.mul (<- JR.getField this "distance") l_progress))))
        JR.setField (<- JR.getField this "owner") "scaleY" (JR.toF ((<- JR.add (JR.toD (<- JR.getField this "initialScaleY")) (<- JR.mul (<- JR.getField this "otherDistance") l_progress))))
        let _ := (<- JR.call (<- JR.getField this "layer") "updateGDObject_1" #[(JV.int 0)])
        pure ()
    else
        if JR.truth (<- JR.getField this "resizing") then
            let mut l_dimension : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.add (<- JR.getField this "initialSize") l_amount)]))
            let _ := (<- JR.call (<- JR.getField (<- JR.getField this "layer") "gdObject") "updateSize_2" #[(<- JR.cond (<- JR.getField this "horizontal") (do pure l_dimension) (do pure (<- JR.getField (<- JR.getField (<- JR.getField this "layer") "gdObject") "width"))), (<- JR.cond (<- JR.getField this "horizontal") (do pure (<- JR.getField (<- JR.getField (<- JR.getField this "layer") "gdObject") "height")) (do pure l_dimension))])
            let _ := (<- JR.call (<- JR.getField this "layer") "updateSize_0" #[])
            pure ()
        else
            if JR.truth (<- JR.getField this "alpha") then
                JR.setField (<- JR.getField (<- JR.getField this "layer") "gdObject") "opacity" (JR.toF ((<- JR.add (JR.toD (<- JR.getField this "initialOpacity")) (<- JR.mul (<- JR.getField this "distance") l_progress))))
                let _ := (<- JR.call (<- JR.getField this "layer") "updateGDObject_1" #[(JV.int 0)])
                pure ()
            else
                if JR.truth (<- JR.getField this "angular") then
                    if JR.truth (<- JR.ne l_delta (JV.int 0)) then
                        let _ := (<- JR.call (<- JR.getField (<- JR.getField this "layer") "gdObject") "setAngle_2" #[(JR.toS ((<- JR.add (<- JR.getField this "initialAngle") l_amount))), (<- JR.getField this "layer")])
                        pure ()
                    pure ()
                else
                    if JR.truth (<- JR.cor (<- JR.ne l_delta (JV.int 0)) (do pure (<- JR.ne l_otherDelta (JV.int 0)))) then
                        let _ := (<- JR.call (<- JR.getField this "layer") "setPosition_3" #[(<- JR.add (<- JR.call (<- JR.getField this "layer") "getXP_0" #[]) ((<- JR.cond (<- JR.getField this "horizontal") (do pure l_delta) (do pure l_otherDelta)))), (<- JR.add (<- JR.call (<- JR.getField this "layer") "getYP_0" #[]) ((<- JR.cond (<- JR.getField this "horizontal") (do pure l_otherDelta) (do pure l_delta)))), (<- JR.call (<- JR.getField this "layer") "getZP_0" #[])])
                        let _ := (<- JR.call (<- JR.getField this "layer") "updateGDObject_1" #[(JV.int 0)])
                        pure ()
    pure JV.null


def jinit_8 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_horizontal : JV := (JR.arg jargs 2)
    let mut l_target : JV := (JR.asD (JR.arg jargs 3))
    let mut l_easing : JV := (JR.arg jargs 4)
    let mut l_start : JV := (JR.asJ (JR.arg jargs 5))
    let mut l_duration : JV := (JR.asJ (JR.arg jargs 6))
    let mut l_destroy : JV := (JR.arg jargs 7)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "layer" l_layer
    JR.setField this "owner" (<- JR.getField l_layer "gdObject")
    JR.setField this "name" l_name
    JR.setField this "horizontal" l_horizontal
    JR.setField this "distance" (JR.asD (<- JR.sub l_target ((<- JR.cond l_horizontal (do pure (<- JR.call l_layer "getXP_0" #[])) (do pure (<- JR.call l_layer "getYP_0" #[]))))))
    JR.setField this "easing" l_easing
    JR.setField this "start" (JR.asJ l_start)
    JR.setField this "duration" (JR.asJ l_duration)
    JR.setField this "destroy" l_destroy
    pure this

initialize JR.registerClass {
    name := "GDPositionTweens_Transition",
    javaName := "org.allbinary.game.canvas.GDPositionTweens$Transition",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("layer", JV.null), ("owner", JV.null), ("name", JV.null), ("horizontal", (JV.bool false)), ("distance", (JV.double 0.0)), ("angular", (JV.bool false)), ("resizing", (JV.bool false)), ("scaling", (JV.bool false)), ("initialScaleX", (JV.float 0.0)), ("initialScaleY", (JV.float 0.0)), ("initialSize", (JV.int 0)), ("alpha", (JV.bool false)), ("initialOpacity", (JV.float 0.0)), ("initialAngle", (JV.int 0)), ("easing", JV.null), ("start", (JV.long 0)), ("duration", (JV.long 0)), ("destroy", (JV.bool false)), ("advanced", (JV.int 0)), ("otherDistance", (JV.double 0.0)), ("otherAdvanced", (JV.int 0))],
    statics := #[],
    methods := #[
        ("progress_1", #["long"], false, m_progress_1), 
        ("update_1", #["long"], false, m_update_1), 
        ("apply_1", #["double"], false, m_apply_1), 
        ("jinit_8", #["GDGameLayer", "String", "boolean", "double", "String", "long", "long", "boolean"], false, jinit_8)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDPositionTweens_Transition


namespace jclass_GDPositionTweens_VariableTransition

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_apply_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_progress : JV := (JR.asD (JR.arg jargs 0))
    let _ := (<- JR.call (<- JR.getField this "variables") "set_3" #[(<- JR.getInherited this "GDPositionTweens_VariableTransition" "owner"), (<- JR.getField this "path"), (<- JR.cond (<- JR.eq l_progress (JV.double 1.0)) (do pure (<- JR.getField this "target")) (do pure (<- JR.add (<- JR.getField this "initial") (<- JR.mul ((<- JR.sub (<- JR.getField this "target") (<- JR.getField this "initial"))) l_progress))))])
    pure JV.null


def jinit_9 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_path : JV := (JR.arg jargs 2)
    let mut l_variables : JV := (JR.arg jargs 3)
    let mut l_target : JV := (JR.asD (JR.arg jargs 4))
    let mut l_easing : JV := (JR.arg jargs 5)
    let mut l_start : JV := (JR.asJ (JR.arg jargs 6))
    let mut l_duration : JV := (JR.asJ (JR.arg jargs 7))
    let mut l_destroy : JV := (JR.arg jargs 8)
    let _ <- JR.superInit "GDPositionTweens_Transition" this #[l_layer, l_name, (JV.bool true), (<- JR.call l_layer "getXP_0" #[]), l_easing, l_start, l_duration, l_destroy]
    let _ <- jfields this
    JR.setField this "variables" l_variables
    JR.setField this "path" l_path
    JR.setField this "target" (JR.asD l_target)
    let mut l_value : JV := (<- JR.call l_variables "get_2" #[(<- JR.getInherited this "GDPositionTweens_VariableTransition" "owner"), l_path])
    JR.setField this "initial" (JR.asD (<- JR.cond (<- JR.instanceOf l_value "Number") (do pure (<- JR.call (l_value) "doubleValue_0" #[])) (do pure (JV.double 0.0))))
    pure this

initialize JR.registerClass {
    name := "GDPositionTweens_VariableTransition",
    javaName := "org.allbinary.game.canvas.GDPositionTweens$VariableTransition",
    super := "GDPositionTweens_Transition",
    interfaces := #[],
    isInterface := false,
    fields := #[("variables", JV.null), ("path", JV.null), ("initial", (JV.double 0.0)), ("target", (JV.double 0.0))],
    statics := #[],
    methods := #[
        ("apply_1", #["double"], false, m_apply_1), 
        ("jinit_9", #["GDGameLayer", "String", "String", "GDInstructionVariables", "double", "String", "long", "long", "boolean"], false, jinit_9)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDPositionTweens_VariableTransition


