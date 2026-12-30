-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDPlatformMotion

def jfields (this : JV) : JM JV := do
    JR.setField this "bodies" (<- JR.new "WeakHashMap" #[])
    JR.setField this "bounds" (<- JR.new "IdentityHashMap" #[])
    JR.setField this "surfaces" (<- JR.new "ArrayList" #[])
    JR.setField this "ladders" (<- JR.new "ArrayList" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDPlatformMotion" "WHOLE_OBJECT" (<- JR.newArray "I" 1 #[(JV.int 0)])
    pure JV.null


def m_body_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "bodies") "containsKey_1" #[l_layer])) then
        let _ := (<- JR.call (<- JR.getField this "bodies") "put_2" #[l_layer, (<- JR.new "GDPlatformMotion_Body" #[])])
        pure ()
    return (<- JR.call (<- JR.getField this "bodies") "get_1" #[l_layer])


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "surfaces") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "ladders") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "bodies") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "bounds") "clear_0" #[])
    pure JV.null


def m_beginFrame_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "surfaces") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "ladders") "clear_0" #[])
    pure JV.null


def m_addLadders_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_platforms : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "ladders") "add_1" #[l_platforms])
    pure JV.null


def m_addLadders_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_platforms : JV := (JR.arg jargs 0)
    let mut l_rectangles : JV := (JR.arg jargs 1)
    let _ := (<- JR.call this "addLadders_1" #[l_platforms])
    let _ := (<- JR.call (<- JR.getField this "bounds") "put_2" #[l_platforms, l_rectangles])
    pure JV.null


def m_addJumpThroughTiles_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_platforms : JV := (JR.arg jargs 0)
    let mut l_rectangles : JV := (JR.arg jargs 1)
    let _ := (<- JR.call this "addSurfaces_2" #[l_platforms, l_rectangles])
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i (<- JR.call l_platforms "size_0" #[]))) then break
            let _ := (<- JR.call this "jumpThrough_2" #[(<- JR.call l_platforms "get_1" #[l_i]), (JV.bool true)])
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    pure JV.null


def m_onLadder_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    return (<- JR.getField (<- JR.call this "body_1" #[l_layer]) "climbing")


def m_nearLadder_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_mid : JV := (JR.asI (<- JR.add (<- JR.call l_layer "getXP_0" #[]) (<- JR.div (<- JR.getField (<- JR.getField l_layer "gdObject") "width") (JV.int 2))))
    for jeach0 in (<- JR.elements (<- JR.getField this "ladders")) do
        let mut l_list : JV := jeach0
        if true then
            let mut l_i : JV := (JR.asI (JV.int 0))
            let mut jfor1 := true
            repeat
                if !jfor1 then
                    l_i := (JR.inc l_i)
                    pure ()
                jfor1 := false
                if !(JR.truth (<- JR.lt l_i (<- JR.call l_list "size_0" #[]))) then break
                let mut l_ladder : JV := (<- JR.call l_list "get_1" #[l_i])
                if JR.truth (<- JR.call l_ladder "isDestroyed_0" #[]) then
                    continue
                if JR.truth (<- JR.call (<- JR.getField this "bounds") "containsKey_1" #[l_list]) then
                    let mut l_rectangles : JV := (<- JR.call (<- JR.getField this "bounds") "get_1" #[l_list])
                    if true then
                        let mut l_r : JV := (JR.asI (JV.int 0))
                        repeat
                            if !(JR.truth (<- JR.lt l_r (<- JR.alen l_rectangles))) then break
                            let mut l_left : JV := (JR.asI (<- JR.add (<- JR.call l_ladder "getXP_0" #[]) (<- JR.aget l_rectangles l_r)))
                            let mut l_top : JV := (JR.asI (<- JR.add (<- JR.call l_ladder "getYP_0" #[]) (<- JR.aget l_rectangles (<- JR.add l_r (JV.int 1)))))
                            if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.ge l_mid l_left) (do pure (<- JR.lt l_mid (<- JR.add l_left (<- JR.aget l_rectangles (<- JR.add l_r (JV.int 2))))))) (do pure (<- JR.gt (<- JR.call l_layer "getY2_0" #[]) l_top))) (do pure (<- JR.lt (<- JR.call l_layer "getYP_0" #[]) (<- JR.add l_top (<- JR.aget l_rectangles (<- JR.add l_r (JV.int 3))))))) then
                                return (JV.bool true)
                            l_r := (JR.castLike l_r (<- JR.add l_r (JV.int 4)))
                            pure ()
                        pure ()
                    continue
                if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.ge l_mid (<- JR.call l_ladder "getXP_0" #[])) (do pure (<- JR.lt l_mid (<- JR.call l_ladder "getX2_0" #[])))) (do pure (<- JR.gt (<- JR.call l_layer "getY2_0" #[]) (<- JR.call l_ladder "getYP_0" #[])))) (do pure (<- JR.lt (<- JR.call l_layer "getYP_0" #[]) (<- JR.call l_ladder "getY2_0" #[])))) then
                    return (JV.bool true)
                pure ()
            pure ()
        pure ()
    return (JV.bool false)


def m_addSurfaces_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_platforms : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "surfaces") "add_1" #[l_platforms])
    pure JV.null


def m_contains_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_target : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    for jeach1 in (<- JR.elements (<- JR.call (<- JR.getField this "bounds") "keySet_0" #[])) do
        let mut l_list : JV := jeach1
        if JR.truth (JR.not (<- JR.call l_list "contains_1" #[l_target])) then
            continue
        let mut l_rectangles : JV := (<- JR.call (<- JR.getField this "bounds") "get_1" #[l_list])
        if true then
            let mut l_r : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_r (<- JR.alen l_rectangles))) then break
                let mut l_left : JV := (JR.asI (<- JR.add (<- JR.call l_target "getXP_0" #[]) (<- JR.aget l_rectangles l_r)))
                let mut l_top : JV := (JR.asI (<- JR.add (<- JR.call l_target "getYP_0" #[]) (<- JR.aget l_rectangles (<- JR.add l_r (JV.int 1)))))
                if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.ge l_x l_left) (do pure (<- JR.lt l_x (<- JR.add l_left (<- JR.aget l_rectangles (<- JR.add l_r (JV.int 2))))))) (do pure (<- JR.ge l_y l_top))) (do pure (<- JR.lt l_y (<- JR.add l_top (<- JR.aget l_rectangles (<- JR.add l_r (JV.int 3))))))) then
                    return (JV.bool true)
                l_r := (JR.castLike l_r (<- JR.add l_r (JV.int 4)))
                pure ()
            pure ()
        return (JV.bool false)
    return (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.ge l_x (<- JR.call l_target "getXP_0" #[])) (do pure (<- JR.lt l_x (<- JR.call l_target "getX2_0" #[])))) (do pure (<- JR.ge l_y (<- JR.call l_target "getYP_0" #[])))) (do pure (<- JR.lt l_y (<- JR.call l_target "getY2_0" #[]))))


def m_addSurfaces_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_platforms : JV := (JR.arg jargs 0)
    let mut l_rectangles : JV := (JR.arg jargs 1)
    let _ := (<- JR.call this "addSurfaces_1" #[l_platforms])
    let _ := (<- JR.call (<- JR.getField this "bounds") "put_2" #[l_platforms, l_rectangles])
    pure JV.null


def m_falling_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    return (<- JR.gt (<- JR.getField (<- JR.call this "body_1" #[l_layer]) "vy") (JV.int 0))


def m_grounded_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    return (<- JR.getField (<- JR.call this "body_1" #[l_layer]) "grounded")


def m_markFootOrigin_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    JR.setField (<- JR.call this "body_1" #[l_layer]) "footOrigin" (JV.bool true)
    pure JV.null


def m_canJump_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_body : JV := (<- JR.call this "body_1" #[l_layer])
    return (<- JR.cand (JR.not (<- JR.getField l_body "paused")) (do pure ((<- JR.cor (<- JR.getField l_body "canJump") (do pure (<- JR.gt (<- JR.getField l_body "remainingMillis") (JV.int 0)))))))


def m_allowJump_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    JR.setField (<- JR.call this "body_1" #[l_layer]) "canJump" (JV.bool true)
    pure JV.null


def m_jumpSpeed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    return (JR.asD (<- JR.getField (<- JR.call this "body_1" #[l_layer]) "jumpSpeed"))


def m_configureEvaluator_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_characters : JV := (JR.arg jargs 0)
    let mut l_gravity : JV := (JR.asD (JR.arg jargs 1))
    let mut l_maxFall : JV := (JR.asD (JR.arg jargs 2))
    let mut l_maxSpeed : JV := (JR.asD (JR.arg jargs 3))
    let mut l_sustain : JV := (JR.asD (JR.arg jargs 4))
    let mut l_height : JV := (JR.asD (JR.arg jargs 5))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        let mut jfor4 := true
        repeat
            if !jfor4 then
                l_index := (JR.inc l_index)
                pure ()
            jfor4 := false
            if !(JR.truth (<- JR.lt l_index (<- JR.call l_characters "size_0" #[]))) then break
            let mut l_layer : JV := (<- JR.call l_characters "get_1" #[l_index])
            let mut l_body : JV := (<- JR.call this "body_1" #[l_layer])
            if JR.truth (<- JR.getField l_body "evaluator") then
                continue
            JR.setField l_body "evaluator" (JV.bool true)
            JR.setField l_body "gravity" l_gravity
            JR.setField l_body "maxFall" l_maxFall
            JR.setField l_body "maxSpeed" l_maxSpeed
            let _ := (<- JR.call this "setJumpSustain_2" #[l_layer, l_sustain])
            let _ := (<- JR.call this "jumpHeight_2" #[l_layer, l_height])
            pure ()
        pure ()
    pure JV.null


def m_gravity_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    return (JR.asD (<- JR.getField (<- JR.call this "body_1" #[l_layer]) "gravity"))


def m_maxFall_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    return (JR.asD (<- JR.getField (<- JR.call this "body_1" #[l_layer]) "maxFall"))


def m_sustain_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    return (JR.asD (<- JR.getField (<- JR.call this "body_1" #[l_layer]) "sustainDuration"))


def m_gravity_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_value : JV := (JR.asD (JR.arg jargs 1))
    let mut l_body : JV := (<- JR.call this "body_1" #[l_layer])
    JR.setField l_body "gravity" (<- JR.callStatic "Math" "max_2" #[(JV.int 0), l_value])
    JR.setField l_body "customGravity" (JV.bool true)
    pure JV.null


def m_maxFall_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_value : JV := (JR.asD (JR.arg jargs 1))
    let mut l_body : JV := (<- JR.call this "body_1" #[l_layer])
    JR.setField l_body "maxFall" (<- JR.callStatic "Math" "max_2" #[(JV.int 0), l_value])
    JR.setField l_body "customMaxFall" (JV.bool true)
    pure JV.null


def m_sustain_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_value : JV := (JR.asD (JR.arg jargs 1))
    let mut l_body : JV := (<- JR.call this "body_1" #[l_layer])
    JR.setField l_body "sustainDuration" (<- JR.callStatic "Math" "max_2" #[(JV.int 0), l_value])
    JR.setField l_body "customSustain" (JV.bool true)
    pure JV.null


def m_jumpHeight_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_height : JV := (JR.asD (JR.arg jargs 1))
    let mut l_body : JV := (<- JR.call this "body_1" #[l_layer])
    let _ := (<- JR.call this "jumpSpeed_2" #[l_layer, (<- JR.callStatic "GDPlatformerTrajectory" "speedForHeight_4" #[l_height, (<- JR.getField l_body "sustainDuration"), (<- JR.getField l_body "gravity"), (<- JR.getField l_body "maxFall")])])
    pure JV.null


def m_drawJump_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_painter : JV := (JR.arg jargs 1)
    let mut l_body : JV := (<- JR.call this "body_1" #[l_layer])
    let mut l_frequency : JV := (JR.asI (JV.int 30))
    let mut l_samples : JV := (JR.asI (<- JR.mul (JV.int 3) l_frequency))
    let mut l_x : JV := (<- JR.newArray "I" 1 #[l_samples])
    let mut l_held : JV := (<- JR.newArray "I" 1 #[l_samples])
    let mut l_released : JV := (<- JR.newArray "I" 1 #[l_samples])
    let mut l_speed : JV := (JR.asD (<- JR.call this "maximumSpeed_1" #[l_layer]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_samples)) then break
            let mut l_time : JV := (JR.asD (<- JR.div (JR.toD l_index) (JR.toD l_frequency)))
            JR.aset l_x l_index (JR.asI (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul l_speed l_time)])))
            JR.aset l_held l_index (JR.asI (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.callStatic "GDPlatformerTrajectory" "jumpY_5" #[l_time, (<- JR.getField l_body "sustainDuration"), (<- JR.getField l_body "jumpSpeed"), (<- JR.getField l_body "gravity"), (<- JR.getField l_body "maxFall")])])))
            JR.aset l_released l_index (JR.asI (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.callStatic "GDPlatformerTrajectory" "jumpY_5" #[l_time, (JV.int 0), (<- JR.getField l_body "jumpSpeed"), (<- JR.getField l_body "gravity"), (<- JR.getField l_body "maxFall")])])))
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (<- JR.call l_painter "drawBand_3" #[l_x, l_held, l_released])
    pure JV.null


def m_evaluateJump_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_property : JV := (JR.arg jargs 1)
    let mut l_value : JV := (JR.asD (JR.arg jargs 2))
    let mut l_sustain : JV := (JR.asD (JR.arg jargs 3))
    let mut l_body : JV := (<- JR.call this "body_1" #[l_layer])
    let mut l_speed : JV := (JR.asD (<- JR.getField l_body "jumpSpeed"))
    if JR.truth (<- JR.call l_property "equals_1" #[(JV.str "JumpY")]) then
        return (JR.asD (<- JR.callStatic "GDPlatformerTrajectory" "jumpY_5" #[l_value, l_sustain, l_speed, (<- JR.getField l_body "gravity"), (<- JR.getField l_body "maxFall")]))
    if JR.truth (<- JR.cor (<- JR.call l_property "equals_1" #[(JV.str "JumpPeakTime")]) (do pure (<- JR.call l_property "equals_1" #[(JV.str "JumpPeakY")]))) then
        let mut l_peak : JV := (JR.asD (<- JR.callStatic "GDPlatformerTrajectory" "peakTime_4" #[l_sustain, l_speed, (<- JR.getField l_body "gravity"), (<- JR.getField l_body "maxFall")]))
        return (JR.asD (<- JR.cond (<- JR.call l_property "equals_1" #[(JV.str "JumpPeakTime")]) (do pure l_peak) (do pure (<- JR.callStatic "GDPlatformerTrajectory" "jumpY_5" #[l_peak, l_sustain, l_speed, (<- JR.getField l_body "gravity"), (<- JR.getField l_body "maxFall")]))))
    return (JR.asD (<- JR.callStatic "GDPlatformerTrajectory" "crossingTime_6" #[l_value, (<- JR.call l_property "equals_1" #[(JV.str "JumpDownTime")]), l_sustain, l_speed, (<- JR.getField l_body "gravity"), (<- JR.getField l_body "maxFall")]))


def m_jumpSpeed_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_value : JV := (JR.asD (JR.arg jargs 1))
    let mut l_body : JV := (<- JR.call this "body_1" #[l_layer])
    JR.setField l_body "jumpSpeed" (<- JR.callStatic "Math" "max_2" #[(JV.int 0), l_value])
    JR.setField l_body "customJumpSpeed" (JV.bool true)
    pure JV.null


def m_coyoteTime_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_seconds : JV := (JR.asD (JR.arg jargs 1))
    let mut l_body : JV := (<- JR.call this "body_1" #[l_layer])
    if JR.truth (<- JR.getField l_body "initialStep") then
        JR.setField l_body "canJump" (JV.bool false)
        pure ()
    JR.setField l_body "graceMillis" (<- JR.callStatic "Math" "max_2" #[(JV.long 0), (<- JR.callStatic "Math" "round_1" #[(<- JR.mul l_seconds (JV.double 1000.0))])])
    pure JV.null


def m_canCoyoteJump_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    return (<- JR.gt (<- JR.getField (<- JR.call this "body_1" #[l_layer]) "remainingMillis") (JV.int 0))


def m_jumping_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    return (<- JR.cand (JR.not (<- JR.call this "onLadder_1" #[l_layer])) (do pure (<- JR.lt (<- JR.getField (<- JR.call this "body_1" #[l_layer]) "vy") (JV.int 0))))


def m_hasBodies_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.not (<- JR.call (<- JR.getField this "bodies") "isEmpty_0" #[]))


def m_usesLayerBounds_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    return (<- JR.cand (<- JR.call (<- JR.getField this "bodies") "containsKey_1" #[l_layer]) (do pure (<- JR.gt (<- JR.getField (<- JR.call this "body_1" #[l_layer]) "maxSpeed") (JV.int 0))))


def m_horizontalSpeed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    return (JR.asD (<- JR.getField (<- JR.call this "body_1" #[l_layer]) "vx"))


def m_moving_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_body : JV := (<- JR.call this "body_1" #[l_layer])
    return (<- JR.cor (<- JR.cor (<- JR.ne (<- JR.getField l_body "vx") (JV.int 0)) (do pure (<- JR.ne (<- JR.getField l_body "vy") (JV.int 0)))) (do pure (<- JR.ne (<- JR.getField l_body "move") (JV.int 0))))


def m_movingEvenALittle_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_body : JV := (<- JR.call this "body_1" #[l_layer])
    return (<- JR.cor (<- JR.ne (<- JR.getField l_body "vx") (JV.int 0)) (do pure (<- JR.ne (<- JR.getField l_body "vy") (JV.int 0))))


def m_setMaximumSpeed_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_value : JV := (JR.asD (JR.arg jargs 1))
    JR.setField (<- JR.call this "body_1" #[l_layer]) "speedLimit" (<- JR.callStatic "Math" "max_2" #[(JV.int 0), l_value])
    pure JV.null


def m_maximumSpeed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_body : JV := (<- JR.call this "body_1" #[l_layer])
    return (JR.asD (<- JR.cond (<- JR.ge (<- JR.getField l_body "speedLimit") (JV.int 0)) (do pure (<- JR.getField l_body "speedLimit")) (do pure (<- JR.getField l_body "maxSpeed"))))


def m_ignoreControls_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_ignore : JV := (JR.arg jargs 1)
    JR.setField (<- JR.call this "body_1" #[l_layer]) "ignoreControls" l_ignore
    pure JV.null


def m_jumpThrough_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_jumpThrough : JV := (JR.arg jargs 1)
    JR.setField (<- JR.call this "body_1" #[l_layer]) "jumpThrough" l_jumpThrough
    pure JV.null


def m_active_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_active : JV := (JR.arg jargs 1)
    JR.setField (<- JR.call this "body_1" #[l_layer]) "paused" (JR.not l_active)
    pure JV.null


def m_configureDive_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_speed : JV := (JR.asD (JR.arg jargs 1))
    let mut l_gravity : JV := (JR.asD (JR.arg jargs 2))
    let mut l_limit : JV := (JR.asD (JR.arg jargs 3))
    let mut l_body : JV := (<- JR.call this "body_1" #[l_layer])
    JR.setField l_body "diveSpeed" l_speed
    JR.setField l_body "diveGravity" l_gravity
    JR.setField l_body "diveLimit" l_limit
    pure JV.null


def m_configureDash_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_initial : JV := (JR.asD (JR.arg jargs 1))
    let mut l_acceleration : JV := (JR.asD (JR.arg jargs 2))
    let mut l_maximum : JV := (JR.asD (JR.arg jargs 3))
    let mut l_gravity : JV := (JR.asD (JR.arg jargs 4))
    let mut l_minimumTime : JV := (JR.asD (JR.arg jargs 5))
    let mut l_maximumTime : JV := (JR.asD (JR.arg jargs 6))
    let mut l_body : JV := (<- JR.call this "body_1" #[l_layer])
    JR.setField l_body "dashInitial" l_initial
    JR.setField l_body "dashAcceleration" l_acceleration
    JR.setField l_body "dashMax" l_maximum
    JR.setField l_body "dashGravity" l_gravity
    JR.setField l_body "minDuration" l_minimumTime
    JR.setField l_body "maxDuration" l_maximumTime
    pure JV.null


def m_dash_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    JR.setField (<- JR.call this "body_1" #[l_layer]) "dashHeld" (JV.bool true)
    pure JV.null


def m_dive_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_body : JV := (<- JR.call this "body_1" #[l_layer])
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (JR.not (<- JR.getField l_body "paused")) (do pure (JR.not (<- JR.getField l_body "grounded")))) (do pure (JR.not (<- JR.getField l_body "diving")))) (do pure (<- JR.ne (<- JR.getField l_body "vy") (JV.int 0)))) then
        JR.setField l_body "requestDive" (JV.bool true)
        pure ()
    pure JV.null


def m_setJumpSustain_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_seconds : JV := (JR.asD (JR.arg jargs 1))
    let mut l_body : JV := (<- JR.call this "body_1" #[l_layer])
    if JR.truth (JR.not (<- JR.getField l_body "customSustain")) then
        JR.setField l_body "sustainDuration" (<- JR.callStatic "Math" "max_2" #[(JV.int 0), l_seconds])
        pure ()
    pure JV.null


def m_mapControls_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_up : JV := (JR.arg jargs 1)
    let mut l_left : JV := (JR.arg jargs 2)
    let mut l_down : JV := (JR.arg jargs 3)
    let mut l_right : JV := (JR.arg jargs 4)
    let mut l_jump : JV := (JR.arg jargs 5)
    JR.setField (<- JR.call this "body_1" #[l_layer]) "controls" (<- JR.arrayOf "L" #[l_up, l_left, l_down, l_right, l_jump])
    pure JV.null


def m_remappedControls_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_state : JV := (JR.arg jargs 1)
    let mut l_defaults : JV := (JR.arg jargs 2)
    let mut l_body : JV := (<- JR.call this "body_1" #[l_layer])
    if JR.truth (<- JR.eq (<- JR.alen (<- JR.getField l_body "controls")) (JV.int 0)) then
        if JR.truth l_defaults then
            let _ := (<- JR.call this "defaultControls_2" #[l_layer, l_state])
            pure ()
        return JV.null
    if JR.truth (<- JR.cor (<- JR.getField l_body "ignoreControls") (do pure (<- JR.getField l_body "paused"))) then
        return JV.null
    if JR.truth (<- JR.call l_state "held_1" #[(<- JR.aget (<- JR.getField l_body "controls") (JV.int 0))]) then
        let _ := (<- JR.call this "control_2" #[l_layer, (JV.str "Up")])
        pure ()
    if JR.truth (<- JR.call l_state "held_1" #[(<- JR.aget (<- JR.getField l_body "controls") (JV.int 1))]) then
        let _ := (<- JR.call this "control_2" #[l_layer, (JV.str "Left")])
        pure ()
    if JR.truth (<- JR.call l_state "held_1" #[(<- JR.aget (<- JR.getField l_body "controls") (JV.int 2))]) then
        let _ := (<- JR.call this "control_2" #[l_layer, (JV.str "Down")])
        pure ()
    if JR.truth (<- JR.call l_state "held_1" #[(<- JR.aget (<- JR.getField l_body "controls") (JV.int 3))]) then
        let _ := (<- JR.call this "control_2" #[l_layer, (JV.str "Right")])
        pure ()
    JR.setField l_body "jumpHeld" (<- JR.call l_state "held_1" #[(<- JR.aget (<- JR.getField l_body "controls") (JV.int 4))])
    if JR.truth (<- JR.call l_state "justPressed_1" #[(<- JR.aget (<- JR.getField l_body "controls") (JV.int 4))]) then
        let _ := (<- JR.call this "control_2" #[l_layer, (JV.str "Jump")])
        pure ()
    pure JV.null


def m_defaultControls_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_state : JV := (JR.arg jargs 1)
    let mut l_body : JV := (<- JR.call this "body_1" #[l_layer])
    if JR.truth (<- JR.cor (<- JR.getField l_body "ignoreControls") (do pure (<- JR.getField l_body "paused"))) then
        return JV.null
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "ladders") "isEmpty_0" #[])) then
        if JR.truth (<- JR.call l_state "held_1" #[(JV.str "Up")]) then
            let _ := (<- JR.call this "control_2" #[l_layer, (JV.str "Up")])
            pure ()
        if JR.truth (<- JR.call l_state "held_1" #[(JV.str "Down")]) then
            let _ := (<- JR.call this "control_2" #[l_layer, (JV.str "Down")])
            pure ()
        pure ()
    if JR.truth (<- JR.call l_state "held_1" #[(JV.str "Left")]) then
        let _ := (<- JR.call this "control_2" #[l_layer, (JV.str "Left")])
        pure ()
    if JR.truth (<- JR.call l_state "held_1" #[(JV.str "Right")]) then
        let _ := (<- JR.call this "control_2" #[l_layer, (JV.str "Right")])
        pure ()
    JR.setField l_body "jumpHeld" (<- JR.cor (<- JR.cor (<- JR.call l_state "held_1" #[(JV.str "Space")]) (do pure (<- JR.call l_state "held_1" #[(JV.str "Up")]))) (do pure (<- JR.call l_state "held_1" #[(JV.str "LShift")])))
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.call l_state "justPressed_1" #[(JV.str "Space")]) (do pure (<- JR.call l_state "justPressed_1" #[(JV.str "Up")]))) (do pure (<- JR.call l_state "justPressed_1" #[(JV.str "LShift")]))) then
        let _ := (<- JR.call this "control_2" #[l_layer, (JV.str "Jump")])
        pure ()
    pure JV.null


def m_touchControls_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_state : JV := (JR.arg jargs 1)
    let mut l_mapper : JV := (JR.arg jargs 2)
    let mut l_sticks : JV := (JR.arg jargs 3)
    let mut l_buttons : JV := (JR.arg jargs 4)
    let mut l_body : JV := (<- JR.call this "body_1" #[l_layer])
    if JR.truth (<- JR.cor (<- JR.getField l_body "paused") (do pure (JR.not (<- JR.call l_state "enabled_2" #[l_layer, l_mapper])))) then
        JR.setField l_body "touchJumpHeld" (JV.bool false)
        return JV.null
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        let mut jfor6 := true
        repeat
            if !jfor6 then
                l_i := (JR.inc l_i)
                pure ()
            jfor6 := false
            if !(JR.truth (<- JR.lt l_i (<- JR.call l_sticks "size_0" #[]))) then break
            let mut l_stick : JV := (<- JR.call l_sticks "get_1" #[l_i])
            if JR.truth (<- JR.le (<- JR.call l_state "joystick_2" #[l_stick, (JV.bool false)]) (JV.double 0.2)) then
                continue
            let mut l_direction : JV := (JR.asD (<- JR.call l_state "joystick_2" #[l_stick, (JV.bool true)]))
            let mut l_angle : JV := (JR.asD (<- JR.callStatic "Math" "abs_1" #[l_direction]))
            if JR.truth (<- JR.lt l_angle (JV.double 67.5)) then
                let _ := (<- JR.call this "control_2" #[l_layer, (JV.str "Right")])
                pure ()
            if JR.truth (<- JR.gt l_angle (JV.double 112.5)) then
                let _ := (<- JR.call this "control_2" #[l_layer, (JV.str "Left")])
                pure ()
            if JR.truth (<- JR.cand (<- JR.cand (JR.not (<- JR.call (<- JR.getField this "ladders") "isEmpty_0" #[])) (do pure (<- JR.gt l_angle (JV.double 22.5)))) (do pure (<- JR.lt l_angle (JV.double 157.5)))) then
                let _ := (<- JR.call this "control_2" #[l_layer, (<- JR.cond (<- JR.lt l_direction (JV.double 0.0)) (do pure (JV.str "Up")) (do pure (JV.str "Down")))])
                pure ()
            break
        pure ()
    let mut l_pressed : JV := (<- JR.call l_state "pressingAny_1" #[l_buttons])
    if JR.truth (<- JR.cand l_pressed (do pure (JR.not (<- JR.getField l_body "touchJumpHeld")))) then
        let _ := (<- JR.call this "control_2" #[l_layer, (JV.str "Jump")])
        pure ()
    JR.setField l_body "touchJumpHeld" l_pressed
    JR.setField l_body "jumpHeld" (JR.castLike (<- JR.getField l_body "jumpHeld") (<- JR.bor (<- JR.getField l_body "jumpHeld") l_pressed))
    pure JV.null


def m_control_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_command : JV := (JR.arg jargs 1)
    let mut l_body : JV := (<- JR.call this "body_1" #[l_layer])
    if JR.truth (<- JR.call (JV.str "Jump") "equalsIgnoreCase_1" #[l_command]) then
        JR.setField l_body "jump" (JV.bool true)
        JR.setField l_body "jumpHeld" (JV.bool true)
        pure ()
    if JR.truth (<- JR.call (JV.str "Ladder") "equalsIgnoreCase_1" #[l_command]) then
        JR.setField l_body "grabLadder" (JV.bool true)
        pure ()
    if JR.truth (<- JR.call (JV.str "Up") "equalsIgnoreCase_1" #[l_command]) then
        JR.setField l_body "climb" (JV.int (-1))
        pure ()
    if JR.truth (<- JR.call (JV.str "Down") "equalsIgnoreCase_1" #[l_command]) then
        JR.setField l_body "climb" (JV.int 1)
        pure ()
    if JR.truth (<- JR.call (JV.str "Right") "equalsIgnoreCase_1" #[l_command]) then
        JR.setField l_body "move" (JR.inc (<- JR.getField l_body "move"))
        pure ()
    if JR.truth (<- JR.call (JV.str "Left") "equalsIgnoreCase_1" #[l_command]) then
        JR.setField l_body "move" (JR.dec (<- JR.getField l_body "move"))
        pure ()
    pure JV.null


def m_step_8 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_elapsed : JV := (JR.asJ (JR.arg jargs 1))
    let mut l_gravity : JV := (JR.asD (JR.arg jargs 2))
    let mut l_maxFall : JV := (JR.asD (JR.arg jargs 3))
    let mut l_jump : JV := (JR.asD (JR.arg jargs 4))
    let mut l_maxSpeed : JV := (JR.asD (JR.arg jargs 5))
    let mut l_acceleration : JV := (JR.asD (JR.arg jargs 6))
    let mut l_deceleration : JV := (JR.asD (JR.arg jargs 7))
    if JR.truth (<- JR.cor (<- JR.le l_elapsed (JV.long 0)) (do pure (<- JR.call l_layer "isDestroyed_0" #[]))) then
        return JV.null
    let mut l_body : JV := (<- JR.call this "body_1" #[l_layer])
    if JR.truth (JR.not (<- JR.getField l_body "customJumpSpeed")) then
        JR.setField l_body "jumpSpeed" l_jump
        pure ()
    if JR.truth (JR.not (<- JR.getField l_body "customGravity")) then
        JR.setField l_body "gravity" l_gravity
        pure ()
    if JR.truth (JR.not (<- JR.getField l_body "customMaxFall")) then
        JR.setField l_body "maxFall" l_maxFall
        pure ()
    if JR.truth (<- JR.getField l_body "paused") then
        return JV.null
    JR.setField l_body "maxSpeed" l_maxSpeed
    let mut l_limit : JV := (JR.asD (<- JR.call this "maximumSpeed_1" #[l_layer]))
    let mut l_seconds : JV := (JR.asD (<- JR.div (<- JR.callStatic "Math" "min_2" #[l_elapsed, (JV.long 100)]) (JV.double 1000.0)))
    if JR.truth (<- JR.gt (<- JR.getField l_body "remainingMillis") (JV.int 0)) then
        JR.setField l_body "remainingMillis" (<- JR.callStatic "Math" "max_2" #[(JV.long 0), (<- JR.sub (<- JR.getField l_body "remainingMillis") l_elapsed)])
        pure ()
    let mut l_ladder : JV := (<- JR.cand ((<- JR.cand (JR.not (<- JR.call (<- JR.getField this "ladders") "isEmpty_0" #[])) (do pure ((<- JR.cor (<- JR.cor (<- JR.getField l_body "climbing") (do pure (<- JR.getField l_body "grabLadder"))) (do pure (<- JR.ne (<- JR.getField l_body "climb") (JV.int 0)))))))) (do pure (<- JR.call this "nearLadder_1" #[l_layer])))
    JR.setField l_body "climbing" (<- JR.cand l_ladder (do pure ((<- JR.cor (JR.not (<- JR.getField l_body "jump")) (do pure (<- JR.ne (<- JR.getField l_body "climb") (JV.int 0)))))))
    JR.setField l_body "grabLadder" (JV.bool false)
    if JR.truth (<- JR.getField l_body "climbing") then
        JR.setField l_body "jump" (JV.bool false)
        JR.setField l_body "canJump" (JV.bool true)
        JR.setField l_body "sustainLeft" (JV.int 0)
        pure ()
    let mut l_takingOff : JV := (<- JR.cand ((<- JR.cor (<- JR.getField l_body "canJump") (do pure (<- JR.gt (<- JR.getField l_body "remainingMillis") (JV.int 0))))) (do pure (<- JR.getField l_body "jump")))
    if JR.truth l_takingOff then
        JR.setField l_body "remainingMillis" (JV.int 0)
        JR.setField l_body "vy" (JR.neg (<- JR.getField l_body "jumpSpeed"))
        if JR.truth (<- JR.getField l_body "evaluator") then
            JR.setField l_body "flightTime" (JV.int 0)
            JR.setField l_body "flightSpeed" (<- JR.getField l_body "jumpSpeed")
            JR.setField l_body "flightSustain" (<- JR.getField l_body "sustainDuration")
            pure ()
        JR.setField l_body "sustainLeft" (<- JR.getField l_body "sustainDuration")
        JR.setField l_body "canJump" (JV.bool false)
        pure ()
    JR.setField l_body "jump" (JV.bool false)
    if JR.truth (<- JR.cand (JR.not (<- JR.getField l_body "dashing")) (do pure (<- JR.ne (<- JR.getField l_body "move") (JV.int 0)))) then
        JR.setField l_body "facing" (<- JR.cond (<- JR.lt (<- JR.getField l_body "move") (JV.int 0)) (do pure (JV.int (-1))) (do pure (JV.int 1)))
        pure ()
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.getField l_body "dashHeld") (do pure (<- JR.getField l_body "dashReady"))) (do pure (<- JR.gt (<- JR.getField l_body "maxDuration") (JV.int 0)))) then
        JR.setField l_body "dashReady" (JV.bool false)
        JR.setField l_body "dashing" (JV.bool true)
        JR.setField l_body "dashTime" (JV.int 0)
        JR.setField l_body "vx" (<- JR.mul (<- JR.getField l_body "facing") (<- JR.getField l_body "dashInitial"))
        JR.setField l_body "vy" (JV.int 0)
        JR.setField l_body "remainderY" (JV.int 0)
        pure ()
    if JR.truth (<- JR.cand (<- JR.getField l_body "dashing") (do pure ((<- JR.cor (<- JR.cor (<- JR.getField l_body "requestDive") (do pure (<- JR.ge (<- JR.getField l_body "dashTime") (<- JR.getField l_body "maxDuration")))) (do pure ((<- JR.cand (JR.not (<- JR.getField l_body "dashHeld")) (do pure (<- JR.ge (<- JR.getField l_body "dashTime") (<- JR.getField l_body "minDuration")))))))))) then
        JR.setField l_body "dashing" (JV.bool false)
        pure ()
    if JR.truth (<- JR.cand (<- JR.cand (JR.not (<- JR.getField l_body "dashHeld")) (do pure (<- JR.getField l_body "grounded"))) (do pure (JR.not (<- JR.getField l_body "dashing")))) then
        JR.setField l_body "dashReady" (JV.bool true)
        pure ()
    JR.setField l_body "dashHeld" (JV.bool false)
    if JR.truth (<- JR.getField l_body "dashing") then
        JR.setField l_body "dashTime" (JR.castLike (<- JR.getField l_body "dashTime") (<- JR.add (<- JR.getField l_body "dashTime") l_seconds))
        JR.setField l_body "vx" (<- JR.mul (<- JR.getField l_body "facing") (<- JR.callStatic "Math" "min_2" #[(<- JR.getField l_body "dashMax"), (<- JR.add (<- JR.callStatic "Math" "abs_1" #[(<- JR.getField l_body "vx")]) (<- JR.mul (<- JR.getField l_body "dashAcceleration") l_seconds))]))
        pure ()
    else
        if JR.truth (<- JR.ne (<- JR.getField l_body "move") (JV.int 0)) then
            JR.setField l_body "vx" (<- JR.callStatic "Math" "max_2" #[(JR.neg l_limit), (<- JR.callStatic "Math" "min_2" #[l_limit, (<- JR.add (<- JR.getField l_body "vx") (<- JR.mul (<- JR.mul (<- JR.callStatic "Math" "signum_1" #[(<- JR.getField l_body "move")]) l_acceleration) l_seconds))])])
            pure ()
        else
            JR.setField l_body "vx" (<- JR.mul (<- JR.callStatic "Math" "signum_1" #[(<- JR.getField l_body "vx")]) (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.sub (<- JR.callStatic "Math" "abs_1" #[(<- JR.getField l_body "vx")]) (<- JR.mul l_deceleration l_seconds))]))
            pure ()
    JR.setField l_body "move" (JV.int 0)
    if JR.truth (<- JR.cand (<- JR.getField l_body "requestDive") (do pure (<- JR.gt (<- JR.getField l_body "diveLimit") (JV.int 0)))) then
        JR.setField l_body "diving" (JV.bool true)
        JR.setField l_body "remainingMillis" (JV.int 0)
        JR.setField l_body "canJump" (JV.bool false)
        JR.setField l_body "vy" (<- JR.getField l_body "diveSpeed")
        JR.setField l_body "remainderY" (JV.int 0)
        pure ()
    JR.setField l_body "requestDive" (JV.bool false)
    if JR.truth (<- JR.cand (JR.not (<- JR.getField l_body "jumpHeld")) (do pure (<- JR.getField l_body "evaluator"))) then
        JR.setField l_body "flightSustain" (<- JR.callStatic "Math" "min_2" #[(<- JR.getField l_body "flightTime"), (<- JR.getField l_body "flightSustain")])
        pure ()
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (JR.not (<- JR.getField l_body "jumpHeld")) (do pure (<- JR.ge (<- JR.getField l_body "vy") (JV.int 0)))) (do pure (<- JR.getField l_body "dashing"))) (do pure (<- JR.getField l_body "diving"))) then
        JR.setField l_body "sustainLeft" (JV.int 0)
        pure ()
    JR.setField l_body "jumpHeld" (JV.bool false)
    let mut l_sustained : JV := (JR.asD (<- JR.callStatic "Math" "min_2" #[l_seconds, (<- JR.getField l_body "sustainLeft")]))
    JR.setField l_body "sustainLeft" (JR.castLike (<- JR.getField l_body "sustainLeft") (<- JR.sub (<- JR.getField l_body "sustainLeft") l_sustained))
    JR.setField l_body "remainderX" (JR.castLike (<- JR.getField l_body "remainderX") (<- JR.add (<- JR.getField l_body "remainderX") (<- JR.mul (<- JR.getField l_body "vx") l_seconds)))
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.getField l_body "evaluator") (do pure (<- JR.gt (<- JR.getField l_body "flightSpeed") (JV.int 0)))) (do pure (JR.not (<- JR.getField l_body "diving")))) (do pure (JR.not (<- JR.getField l_body "dashing")))) (do pure (JR.not (<- JR.getField l_body "climbing")))) then
        let mut l_before : JV := (JR.asD (<- JR.callStatic "GDPlatformerTrajectory" "jumpY_5" #[(<- JR.getField l_body "flightTime"), (<- JR.getField l_body "flightSustain"), (<- JR.getField l_body "flightSpeed"), (<- JR.getField l_body "gravity"), (<- JR.getField l_body "maxFall")]))
        JR.setField l_body "flightTime" (JR.castLike (<- JR.getField l_body "flightTime") (<- JR.add (<- JR.getField l_body "flightTime") l_seconds))
        let mut l_after : JV := (JR.asD (<- JR.callStatic "GDPlatformerTrajectory" "jumpY_5" #[(<- JR.getField l_body "flightTime"), (<- JR.getField l_body "flightSustain"), (<- JR.getField l_body "flightSpeed"), (<- JR.getField l_body "gravity"), (<- JR.getField l_body "maxFall")]))
        JR.setField l_body "vy" (<- JR.div ((<- JR.sub l_after l_before)) l_seconds)
        JR.setField l_body "remainderY" (JR.castLike (<- JR.getField l_body "remainderY") (<- JR.add (<- JR.getField l_body "remainderY") (<- JR.sub l_after l_before)))
        pure ()
    else
        JR.setField l_body "flightSpeed" (JV.int 0)
        JR.setField l_body "vy" (<- JR.cond (<- JR.getField l_body "diving") (do pure (<- JR.callStatic "Math" "min_2" #[(<- JR.getField l_body "diveLimit"), (<- JR.add (<- JR.getField l_body "vy") (<- JR.mul (<- JR.getField l_body "diveGravity") l_seconds))])) (do pure (<- JR.callStatic "Math" "min_2" #[(<- JR.getField l_body "maxFall"), (<- JR.add (<- JR.getField l_body "vy") (<- JR.mul ((<- JR.cond (<- JR.getField l_body "dashing") (do pure (<- JR.getField l_body "dashGravity")) (do pure (<- JR.getField l_body "gravity")))) ((<- JR.sub l_seconds l_sustained))))])))
        if JR.truth (<- JR.getField l_body "climbing") then
            JR.setField l_body "vy" (<- JR.mul (<- JR.getField l_body "climb") l_limit)
            pure ()
        JR.setField l_body "remainderY" (JR.castLike (<- JR.getField l_body "remainderY") (<- JR.add (<- JR.getField l_body "remainderY") (<- JR.mul (<- JR.getField l_body "vy") l_seconds)))
        pure ()
    JR.setField l_body "climb" (JV.int 0)
    let mut l_dx : JV := (JR.asI (JR.toI (<- JR.getField l_body "remainderX")))
    let mut l_dy : JV := (JR.asI (JR.toI (<- JR.getField l_body "remainderY")))
    JR.setField l_body "remainderX" (JR.castLike (<- JR.getField l_body "remainderX") (<- JR.sub (<- JR.getField l_body "remainderX") l_dx))
    JR.setField l_body "remainderY" (JR.castLike (<- JR.getField l_body "remainderY") (<- JR.sub (<- JR.getField l_body "remainderY") l_dy))
    let mut l_x : JV := (JR.asI (<- JR.add (<- JR.call l_layer "getXP_0" #[]) l_dx))
    let mut l_y : JV := (JR.asI (<- JR.add (<- JR.call l_layer "getYP_0" #[]) l_dy))
    let mut l_height : JV := (JR.asI (<- JR.sub (<- JR.call l_layer "getY2_0" #[]) (<- JR.call l_layer "getYP_0" #[])))
    let mut l_wasGrounded : JV := (<- JR.getField l_body "grounded")
    JR.setField l_body "grounded" (JV.bool false)
    for jeach2 in (<- JR.elements (<- JR.getField this "surfaces")) do
        let mut l_platforms : JV := jeach2
        let mut l_fixed : JV := (<- (do let jmap := (<- JR.getField this "bounds"); let ja : Array JV := #[l_platforms, (<- JR.getStatic "GDPlatformMotion" "WHOLE_OBJECT")]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv))
        if true then
            let mut l_i : JV := (JR.asI (JV.int 0))
            let mut jfor7 := true
            repeat
                if !jfor7 then
                    l_i := (JR.inc l_i)
                    pure ()
                jfor7 := false
                if !(JR.truth (<- JR.lt l_i (<- JR.call l_platforms "size_0" #[]))) then break
                let mut l_platform : JV := (<- JR.call l_platforms "get_1" #[l_i])
                if JR.truth (<- JR.cor (<- JR.eq l_platform l_layer) (do pure (<- JR.call l_platform "isDestroyed_0" #[]))) then
                    continue
                let mut l_field : JV := (<- JR.ne (<- JR.getField l_platform "field") (<- JR.getStatic "GDMarchingField" "EMPTY"))
                let mut l_grid : JV := (<- JR.ne (<- JR.getField l_platform "grid") (<- JR.getStatic "GDMutableGrid" "EMPTY"))
                let mut l_rectangles : JV := (<- JR.cond l_field (do pure (<- JR.call (<- JR.getField l_platform "field") "hitboxes_0" #[])) (do pure (<- JR.cond l_grid (do pure (<- JR.getField (<- JR.getField l_platform "grid") "bounds")) (do pure l_fixed))))
                let mut l_whole : JV := (<- JR.eq (<- JR.alen l_rectangles) (JV.int 0))
                if JR.truth (<- JR.cand ((<- JR.cor l_field (do pure l_grid))) (do pure l_whole)) then
                    continue
                if true then
                    let mut l_r : JV := (JR.asI (JV.int 0))
                    let mut jfor8 := true
                    repeat
                        if !jfor8 then
                            l_r := (JR.castLike l_r (<- JR.add l_r (JV.int 4)))
                            pure ()
                        jfor8 := false
                        if !(JR.truth (<- JR.lt l_r (<- JR.callStatic "Math" "max_2" #[(JV.int 4), (<- JR.alen l_rectangles)]))) then break
                        let mut l_left : JV := (JR.asI (<- JR.add ((<- JR.cond l_field (do pure (JV.int 0)) (do pure (<- JR.call l_platform "getXP_0" #[])))) ((<- JR.cond l_whole (do pure (JV.int 0)) (do pure (<- JR.aget l_rectangles l_r))))))
                        let mut l_right : JV := (JR.asI (<- JR.cond l_whole (do pure (<- JR.call l_platform "getX2_0" #[])) (do pure (<- JR.add l_left (<- JR.aget l_rectangles (<- JR.add l_r (JV.int 2)))))))
                        if JR.truth (<- JR.cor (<- JR.ge l_x l_right) (do pure (<- JR.le (<- JR.add (<- JR.call l_layer "getX2_0" #[]) l_dx) l_left))) then
                            continue
                        let mut l_top : JV := (JR.asI (<- JR.add ((<- JR.cond l_field (do pure (JV.int 0)) (do pure (<- JR.call l_platform "getYP_0" #[])))) ((<- JR.cond l_whole (do pure (JV.int 0)) (do pure (<- JR.aget l_rectangles (<- JR.add l_r (JV.int 1))))))))
                        let mut l_bottom : JV := (JR.asI (<- JR.cond l_whole (do pure (<- JR.call l_platform "getY2_0" #[])) (do pure (<- JR.add l_top (<- JR.aget l_rectangles (<- JR.add l_r (JV.int 3)))))))
                        let mut l_footAtTop : JV := (<- JR.cand (<- JR.cand (<- JR.getField l_body "initialStep") (do pure (<- JR.getField l_body "footOrigin"))) (do pure (<- JR.eq (<- JR.call l_layer "getYP_0" #[]) l_top)))
                        let mut l_startsOnFloor : JV := (<- JR.cand (<- JR.cand (<- JR.cand ((<- JR.cor (<- JR.getField l_body "initialStep") (do pure l_grid))) (do pure (JR.not (<- JR.getField (<- JR.call this "body_1" #[l_platform]) "jumpThrough")))) (do pure ((<- JR.cor l_footAtTop (do pure (<- JR.le (<- JR.add (<- JR.call l_layer "getYP_0" #[]) (<- JR.div l_height (JV.int 2))) l_top)))))) (do pure (<- JR.gt (<- JR.call l_layer "getY2_0" #[]) l_top)))
                        if JR.truth (<- JR.cand (<- JR.cand (<- JR.ge (<- JR.getField l_body "vy") (JV.int 0)) (do pure ((<- JR.cor (<- JR.le (<- JR.call l_layer "getY2_0" #[]) l_top) (do pure l_startsOnFloor))))) (do pure (<- JR.ge (<- JR.add l_y l_height) l_top))) then
                            l_y := (JR.asI (<- JR.sub l_top l_height))
                            JR.setField l_body "flightSpeed" (JV.int 0)
                            JR.setField l_body "grounded" (JV.bool true)
                            JR.setField l_body "diving" (JV.bool false)
                            JR.setField l_body "canJump" (JV.bool true)
                            JR.setField l_body "vy" (JV.int 0)
                            JR.setField l_body "remainderY" (JV.int 0)
                            pure ()
                        else
                            if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (JR.not (<- JR.getField (<- JR.call this "body_1" #[l_platform]) "jumpThrough")) (do pure (<- JR.lt (<- JR.getField l_body "vy") (JV.int 0)))) (do pure (<- JR.ge (<- JR.call l_layer "getYP_0" #[]) l_bottom))) (do pure (<- JR.le l_y l_bottom))) then
                                l_y := (JR.asI l_bottom)
                                JR.setField l_body "flightSpeed" (JV.int 0)
                                JR.setField l_body "vy" (JV.int 0)
                                JR.setField l_body "remainderY" (JV.int 0)
                                pure ()
                        pure ()
                    pure ()
                pure ()
            pure ()
        pure ()
    if JR.truth (<- JR.getField l_body "grounded") then
        JR.setField l_body "remainingMillis" (JV.int 0)
        pure ()
    else
        if JR.truth (<- JR.cand (<- JR.cand l_wasGrounded (do pure (JR.not l_takingOff))) (do pure (<- JR.ge (<- JR.getField l_body "graceMillis") (JV.int 0)))) then
            JR.setField l_body "canJump" (JV.bool false)
            JR.setField l_body "remainingMillis" (<- JR.getField l_body "graceMillis")
            pure ()
    JR.setField l_body "initialStep" (JV.bool false)
    let _ := (<- JR.call l_layer "setPosition_3" #[l_x, l_y, (<- JR.call l_layer "getZP_0" #[])])
    let _ := (<- JR.call l_layer "updateGDObject_1" #[l_elapsed])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDPlatformMotion",
    javaName := "org.allbinary.game.canvas.GDPlatformMotion",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("bodies", JV.null), ("bounds", JV.null), ("surfaces", JV.null), ("ladders", JV.null)],
    statics := #[("WHOLE_OBJECT", JV.null)],
    methods := #[
        ("body_1", #["GDGameLayer"], false, m_body_1), 
        ("reset_0", #[], false, m_reset_0), 
        ("beginFrame_0", #[], false, m_beginFrame_0), 
        ("addLadders_1", #["BasicArrayList"], false, m_addLadders_1), 
        ("addLadders_2", #["BasicArrayList", "intArr"], false, m_addLadders_2), 
        ("addJumpThroughTiles_2", #["BasicArrayList", "intArr"], false, m_addJumpThroughTiles_2), 
        ("onLadder_1", #["GDGameLayer"], false, m_onLadder_1), 
        ("nearLadder_1", #["GDGameLayer"], false, m_nearLadder_1), 
        ("addSurfaces_1", #["BasicArrayList"], false, m_addSurfaces_1), 
        ("contains_3", #["GDGameLayer", "int", "int"], false, m_contains_3), 
        ("addSurfaces_2", #["BasicArrayList", "intArr"], false, m_addSurfaces_2), 
        ("falling_1", #["GDGameLayer"], false, m_falling_1), 
        ("grounded_1", #["GDGameLayer"], false, m_grounded_1), 
        ("markFootOrigin_1", #["GDGameLayer"], false, m_markFootOrigin_1), 
        ("canJump_1", #["GDGameLayer"], false, m_canJump_1), 
        ("allowJump_1", #["GDGameLayer"], false, m_allowJump_1), 
        ("jumpSpeed_1", #["GDGameLayer"], false, m_jumpSpeed_1), 
        ("configureEvaluator_6", #["BasicArrayList", "double", "double", "double", "double", "double"], false, m_configureEvaluator_6), 
        ("gravity_1", #["GDGameLayer"], false, m_gravity_1), 
        ("maxFall_1", #["GDGameLayer"], false, m_maxFall_1), 
        ("sustain_1", #["GDGameLayer"], false, m_sustain_1), 
        ("gravity_2", #["GDGameLayer", "double"], false, m_gravity_2), 
        ("maxFall_2", #["GDGameLayer", "double"], false, m_maxFall_2), 
        ("sustain_2", #["GDGameLayer", "double"], false, m_sustain_2), 
        ("jumpHeight_2", #["GDGameLayer", "double"], false, m_jumpHeight_2), 
        ("drawJump_2", #["GDGameLayer", "GDPrimitiveDrawing"], false, m_drawJump_2), 
        ("evaluateJump_4", #["GDGameLayer", "String", "double", "double"], false, m_evaluateJump_4), 
        ("jumpSpeed_2", #["GDGameLayer", "double"], false, m_jumpSpeed_2), 
        ("coyoteTime_2", #["GDGameLayer", "double"], false, m_coyoteTime_2), 
        ("canCoyoteJump_1", #["GDGameLayer"], false, m_canCoyoteJump_1), 
        ("jumping_1", #["GDGameLayer"], false, m_jumping_1), 
        ("hasBodies_0", #[], false, m_hasBodies_0), 
        ("usesLayerBounds_1", #["GDGameLayer"], false, m_usesLayerBounds_1), 
        ("horizontalSpeed_1", #["GDGameLayer"], false, m_horizontalSpeed_1), 
        ("moving_1", #["GDGameLayer"], false, m_moving_1), 
        ("movingEvenALittle_1", #["GDGameLayer"], false, m_movingEvenALittle_1), 
        ("setMaximumSpeed_2", #["GDGameLayer", "double"], false, m_setMaximumSpeed_2), 
        ("maximumSpeed_1", #["GDGameLayer"], false, m_maximumSpeed_1), 
        ("ignoreControls_2", #["GDGameLayer", "boolean"], false, m_ignoreControls_2), 
        ("jumpThrough_2", #["GDGameLayer", "boolean"], false, m_jumpThrough_2), 
        ("active_2", #["GDGameLayer", "boolean"], false, m_active_2), 
        ("configureDive_4", #["GDGameLayer", "double", "double", "double"], false, m_configureDive_4), 
        ("configureDash_7", #["GDGameLayer", "double", "double", "double", "double", "double", "double"], false, m_configureDash_7), 
        ("dash_1", #["GDGameLayer"], false, m_dash_1), 
        ("dive_1", #["GDGameLayer"], false, m_dive_1), 
        ("setJumpSustain_2", #["GDGameLayer", "double"], false, m_setJumpSustain_2), 
        ("mapControls_6", #["GDGameLayer", "String", "String", "String", "String", "String"], false, m_mapControls_6), 
        ("remappedControls_3", #["GDGameLayer", "GDInstructionState", "boolean"], false, m_remappedControls_3), 
        ("defaultControls_2", #["GDGameLayer", "GDInstructionState"], false, m_defaultControls_2), 
        ("touchControls_5", #["GDGameLayer", "GDInstructionState", "String", "BasicArrayList", "BasicArrayList"], false, m_touchControls_5), 
        ("control_2", #["GDGameLayer", "String"], false, m_control_2), 
        ("step_8", #["GDGameLayer", "long", "double", "double", "double", "double", "double", "double"], false, m_step_8), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDPlatformMotion


namespace jclass_GDPlatformMotion_Body

def jfields (this : JV) : JM JV := do
    JR.setField this "controls" (<- JR.newArray "L" 1 #[(JV.int 0)])
    JR.setField this "graceMillis" (JR.asJ (JR.toJ (JV.int (-1))))
    JR.setField this "initialStep" (JV.bool true)
    JR.setField this "canJump" (JV.bool true)
    JR.setField this "gravity" (JR.asD (JV.double 1000.0))
    JR.setField this "maxFall" (JR.asD (JV.double 700.0))
    JR.setField this "dashReady" (JV.bool true)
    JR.setField this "facing" (JR.asI (JV.int 1))
    JR.setField this "speedLimit" (JR.asD (JR.toD (JV.int (-1))))
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDPlatformMotion_Body",
    javaName := "org.allbinary.game.canvas.GDPlatformMotion$Body",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("controls", JV.null), ("vx", (JV.double 0.0)), ("vy", (JV.double 0.0)), ("remainderX", (JV.double 0.0)), ("remainderY", (JV.double 0.0)), ("grounded", (JV.bool false)), ("footOrigin", (JV.bool false)), ("graceMillis", (JV.long 0)), ("remainingMillis", (JV.long 0)), ("initialStep", (JV.bool false)), ("paused", (JV.bool false)), ("canJump", (JV.bool false)), ("jump", (JV.bool false)), ("jumpHeld", (JV.bool false)), ("touchJumpHeld", (JV.bool false)), ("jumpSpeed", (JV.double 0.0)), ("customJumpSpeed", (JV.bool false)), ("evaluator", (JV.bool false)), ("customSustain", (JV.bool false)), ("gravity", (JV.double 0.0)), ("maxFall", (JV.double 0.0)), ("customGravity", (JV.bool false)), ("customMaxFall", (JV.bool false)), ("flightTime", (JV.double 0.0)), ("flightSpeed", (JV.double 0.0)), ("flightSustain", (JV.double 0.0)), ("sustainLeft", (JV.double 0.0)), ("sustainDuration", (JV.double 0.0)), ("diving", (JV.bool false)), ("requestDive", (JV.bool false)), ("dashHeld", (JV.bool false)), ("dashing", (JV.bool false)), ("dashReady", (JV.bool false)), ("facing", (JV.int 0)), ("dashTime", (JV.double 0.0)), ("dashInitial", (JV.double 0.0)), ("dashAcceleration", (JV.double 0.0)), ("dashMax", (JV.double 0.0)), ("dashGravity", (JV.double 0.0)), ("minDuration", (JV.double 0.0)), ("maxDuration", (JV.double 0.0)), ("diveSpeed", (JV.double 0.0)), ("diveGravity", (JV.double 0.0)), ("diveLimit", (JV.double 0.0)), ("move", (JV.int 0)), ("speedLimit", (JV.double 0.0)), ("maxSpeed", (JV.double 0.0)), ("ignoreControls", (JV.bool false)), ("jumpThrough", (JV.bool false)), ("climbing", (JV.bool false)), ("grabLadder", (JV.bool false)), ("climb", (JV.int 0))],
    statics := #[],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDPlatformMotion_Body


