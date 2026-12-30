-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDParticleEmitter

def jfields (this : JV) : JM JV := do
    JR.setField this "random" (<- JR.new "Random" #[])
    JR.setField this "texture" (<- JR.arrayOf "I" #[(JV.int (-1))])
    JR.setField this "textureWidth" (JR.asI (JV.int 1))
    JR.setField this "textureHeight" (JR.asI (JV.int 1))
    JR.setField this "pixels" (<- JR.newArray "I" 1 #[(JV.int 0)])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_configureRendering_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_disk : JV := (JR.arg jargs 0)
    let mut l_minSpin : JV := (JR.asD (JR.arg jargs 1))
    let mut l_maxSpin : JV := (JR.asD (JR.arg jargs 2))
    JR.setField this "disk" l_disk
    JR.setField this "minSpin" (JR.asD (<- JR.callStatic "Math" "toRadians_1" #[l_minSpin]))
    JR.setField this "spinRange" (JR.asD (<- JR.callStatic "Math" "toRadians_1" #[(<- JR.sub l_maxSpin l_minSpin)]))
    pure JV.null


def m_size_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "count"))


def m_emit_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.eq (<- JR.aget (<- JR.getField this "particles") (<- JR.getField this "count")) JV.null) then
        JR.aset (<- JR.getField this "particles") (<- JR.getField this "count") (<- JR.new "GDParticleEmitter_Particle" #[])
        pure ()
    let jtemp1 : JV := (<- JR.getField this "count")
    JR.setField this "count" (JR.inc jtemp1)
    let mut l_particle : JV := (<- JR.aget (<- JR.getField this "particles") jtemp1)
    let mut l_direction : JV := (JR.asD (<- JR.callStatic "Math" "toRadians_1" #[(<- JR.add (<- JR.getField this "angle") (<- JR.mul (<- JR.getField this "arc") (<- JR.call (<- JR.getField this "random") "nextDouble_0" #[])))]))
    let mut l_speed : JV := (JR.asD (<- JR.add (<- JR.getField this "force") (<- JR.mul (<- JR.getField this "forceRange") (<- JR.call (<- JR.getField this "random") "nextDouble_0" #[]))))
    let mut l_distance : JV := (JR.asD (<- JR.mul (<- JR.getField this "radius") (<- JR.callStatic "Math" "sqrt_1" #[(<- JR.call (<- JR.getField this "random") "nextDouble_0" #[])])))
    let mut l_bearing : JV := (JR.asD (<- JR.mul (<- JR.mul (<- JR.call (<- JR.getField this "random") "nextDouble_0" #[]) (JV.double 2.0)) (<- JR.getStatic "Math" "PI")))
    JR.setField l_particle "x" (<- JR.mul l_distance (<- JR.callStatic "Math" "cos_1" #[l_bearing]))
    JR.setField l_particle "y" (<- JR.mul l_distance (<- JR.callStatic "Math" "sin_1" #[l_bearing]))
    JR.setField l_particle "vx" (<- JR.mul l_speed (<- JR.callStatic "Math" "cos_1" #[l_direction]))
    JR.setField l_particle "vy" (<- JR.mul l_speed (<- JR.callStatic "Math" "sin_1" #[l_direction]))
    JR.setField l_particle "age" (JV.int 0)
    JR.setField l_particle "spin" (<- JR.add (<- JR.getField this "minSpin") (<- JR.mul (<- JR.getField this "spinRange") (<- JR.call (<- JR.getField this "random") "nextDouble_0" #[])))
    JR.setField l_particle "bearing" l_direction
    JR.setField l_particle "life" (<- JR.callStatic "Math" "max_2" #[(JV.double 0.001), (<- JR.add (<- JR.getField this "lifetime") (<- JR.mul (<- JR.getField this "lifeRange") (<- JR.call (<- JR.getField this "random") "nextDouble_0" #[])))])
    if JR.truth (<- JR.gt (<- JR.getField this "remaining") (JV.int 0)) then
        JR.setField this "remaining" (JR.dec (<- JR.getField this "remaining"))
        pure ()
    pure JV.null


def m_step_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_elapsed : JV := (JR.asJ (JR.arg jargs 0))
    let mut l_seconds : JV := (JR.asD (<- JR.mul (JR.toD l_elapsed) (JV.double 0.001)))
    if true then
        let mut l_i : JV := (JR.asI (<- JR.sub (<- JR.getField this "count") (JV.int 1)))
        let mut jfor0 := true
        repeat
            if !jfor0 then
                l_i := (JR.dec l_i)
                pure ()
            jfor0 := false
            if !(JR.truth (<- JR.ge l_i (JV.int 0))) then break
            let mut l_particle : JV := (<- JR.aget (<- JR.getField this "particles") l_i)
            JR.setField l_particle "age" (JR.castLike (<- JR.getField l_particle "age") (<- JR.add (<- JR.getField l_particle "age") l_seconds))
            if JR.truth (<- JR.ge (<- JR.getField l_particle "age") (<- JR.getField l_particle "life")) then
                let jtemp2 : JV := (JR.dec (<- JR.getField this "count"))
                JR.setField this "count" jtemp2
                JR.aset (<- JR.getField this "particles") l_i (<- JR.aget (<- JR.getField this "particles") jtemp2)
                JR.aset (<- JR.getField this "particles") (<- JR.getField this "count") l_particle
                continue
            JR.setField l_particle "x" (JR.castLike (<- JR.getField l_particle "x") (<- JR.add (<- JR.getField l_particle "x") (<- JR.mul ((<- JR.add (<- JR.getField l_particle "vx") (<- JR.mul (<- JR.mul (<- JR.getField this "gravityX") l_seconds) (JV.double 0.5)))) l_seconds)))
            JR.setField l_particle "y" (JR.castLike (<- JR.getField l_particle "y") (<- JR.add (<- JR.getField l_particle "y") (<- JR.mul ((<- JR.add (<- JR.getField l_particle "vy") (<- JR.mul (<- JR.mul (<- JR.getField this "gravityY") l_seconds) (JV.double 0.5)))) l_seconds)))
            JR.setField l_particle "vx" (JR.castLike (<- JR.getField l_particle "vx") (<- JR.add (<- JR.getField l_particle "vx") (<- JR.mul (<- JR.getField this "gravityX") l_seconds)))
            JR.setField l_particle "vy" (JR.castLike (<- JR.getField l_particle "vy") (<- JR.add (<- JR.getField l_particle "vy") (<- JR.mul (<- JR.getField this "gravityY") l_seconds)))
            pure ()
        pure ()
    JR.setField this "credit" (JR.castLike (<- JR.getField this "credit") (<- JR.add (<- JR.getField this "credit") (<- JR.cond (<- JR.lt (<- JR.getField this "flow") (JV.double 0.0)) (do pure (<- JR.alen (<- JR.getField this "particles"))) (do pure (<- JR.mul (<- JR.getField this "flow") l_seconds)))))
    let mut l_requested : JV := (JR.asI (JR.toI (<- JR.getField this "credit")))
    JR.setField this "credit" (JR.castLike (<- JR.getField this "credit") (<- JR.sub (<- JR.getField this "credit") (JR.toD l_requested)))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.cand (<- JR.cand (<- JR.lt l_i l_requested) (do pure (<- JR.ne (<- JR.getField this "remaining") (JV.int 0)))) (do pure (<- JR.lt (<- JR.getField this "count") (<- JR.alen (<- JR.getField this "particles")))))) then break
            let _ := (<- JR.call this "emit_0" #[])
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    return (<- JR.cand (<- JR.cand (<- JR.getField this "autoDestroy") (do pure (<- JR.eq (<- JR.getField this "remaining") (JV.int 0)))) (do pure (<- JR.eq (<- JR.getField this "count") (JV.int 0))))


def m_channel_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    let mut l_t : JV := (JR.asD (JR.arg jargs 1))
    return (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.callStatic "Math" "min_2" #[(JV.int 255), (JR.toI ((<- JR.add (JR.toD (<- JR.aget (<- JR.getField this "start") l_index)) (<- JR.mul (JR.toD ((<- JR.sub (<- JR.aget (<- JR.getField this "end") l_index) (<- JR.aget (<- JR.getField this "start") l_index)))) l_t))))])]))


def m_blend_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    let mut l_alpha : JV := (JR.asI (JR.arg jargs 1))
    let mut l_red : JV := (JR.asI (JR.arg jargs 2))
    let mut l_green : JV := (JR.asI (JR.arg jargs 3))
    let mut l_blue : JV := (JR.asI (JR.arg jargs 4))
    if JR.truth (<- JR.eq l_alpha (JV.int 0)) then
        return JV.null
    let mut l_previous : JV := (JR.asI (<- JR.aget (<- JR.getField this "pixels") l_index))
    let mut l_weight : JV := (JR.asI (<- JR.cond (<- JR.getField this "additive") (do pure (JV.int 255)) (do pure (<- JR.sub (JV.int 255) l_alpha))))
    let mut l_a : JV := (JR.asI (<- JR.callStatic "Math" "min_2" #[(JV.int 255), (<- JR.add l_alpha (<- JR.div (<- JR.mul ((<- JR.ushr l_previous (JV.int 24))) l_weight) (JV.int 255)))]))
    let mut l_r : JV := (JR.asI (<- JR.callStatic "Math" "min_2" #[(JV.int 255), (<- JR.div ((<- JR.add (<- JR.mul l_red l_alpha) (<- JR.mul ((<- JR.band ((<- JR.ushr l_previous (JV.int 16))) (JV.int 255))) l_weight))) (JV.int 255))]))
    let mut l_g : JV := (JR.asI (<- JR.callStatic "Math" "min_2" #[(JV.int 255), (<- JR.div ((<- JR.add (<- JR.mul l_green l_alpha) (<- JR.mul ((<- JR.band ((<- JR.ushr l_previous (JV.int 8))) (JV.int 255))) l_weight))) (JV.int 255))]))
    let mut l_b : JV := (JR.asI (<- JR.callStatic "Math" "min_2" #[(JV.int 255), (<- JR.div ((<- JR.add (<- JR.mul l_blue l_alpha) (<- JR.mul ((<- JR.band l_previous (JV.int 255))) l_weight))) (JV.int 255))]))
    JR.aset (<- JR.getField this "pixels") l_index (JR.asI (<- JR.bor (<- JR.bor (<- JR.bor ((<- JR.shl l_a (JV.int 24))) ((<- JR.shl l_r (JV.int 16)))) ((<- JR.shl l_g (JV.int 8)))) l_b))
    pure JV.null


def m_paint_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    if JR.truth (<- JR.eq (<- JR.getField this "count") (JV.int 0)) then
        return JV.null
    let mut l_left : JV := (JR.asI (<- JR.getStatic "Integer" "MAX_VALUE"))
    let mut l_top : JV := (JR.asI (<- JR.getStatic "Integer" "MAX_VALUE"))
    let mut l_right : JV := (JR.asI (<- JR.getStatic "Integer" "MIN_VALUE"))
    let mut l_bottom : JV := (JR.asI (<- JR.getStatic "Integer" "MIN_VALUE"))
    let mut l_pad : JV := (JR.asI (<- JR.add (JV.int 2) (JR.toI (<- JR.callStatic "Math" "ceil_1" #[(<- JR.mul ((<- JR.add (<- JR.getField this "width") (<- JR.getField this "height"))) (<- JR.callStatic "Math" "max_2" #[(<- JR.getField this "initialSize"), (<- JR.add (<- JR.getField this "initialSize") (<- JR.getField this "sizeChange"))]))]))))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i (<- JR.getField this "count"))) then break
            let mut l_p : JV := (<- JR.aget (<- JR.getField this "particles") l_i)
            l_left := (JR.asI (<- JR.callStatic "Math" "min_2" #[l_left, (<- JR.sub (JR.toI (<- JR.getField l_p "x")) l_pad)]))
            l_right := (JR.asI (<- JR.callStatic "Math" "max_2" #[l_right, (<- JR.add (JR.toI (<- JR.getField l_p "x")) l_pad)]))
            l_top := (JR.asI (<- JR.callStatic "Math" "min_2" #[l_top, (<- JR.sub (JR.toI (<- JR.getField l_p "y")) l_pad)]))
            l_bottom := (JR.asI (<- JR.callStatic "Math" "max_2" #[l_bottom, (<- JR.add (JR.toI (<- JR.getField l_p "y")) l_pad)]))
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    l_left := (JR.asI (<- JR.callStatic "Math" "max_2" #[l_left, (<- JR.sub (<- JR.call l_graphics "getClipX_0" #[]) l_x)]))
    l_top := (JR.asI (<- JR.callStatic "Math" "max_2" #[l_top, (<- JR.sub (<- JR.call l_graphics "getClipY_0" #[]) l_y)]))
    l_right := (JR.asI (<- JR.callStatic "Math" "min_2" #[l_right, (<- JR.sub (<- JR.add (<- JR.call l_graphics "getClipX_0" #[]) (<- JR.call l_graphics "getClipWidth_0" #[])) l_x)]))
    l_bottom := (JR.asI (<- JR.callStatic "Math" "min_2" #[l_bottom, (<- JR.sub (<- JR.add (<- JR.call l_graphics "getClipY_0" #[]) (<- JR.call l_graphics "getClipHeight_0" #[])) l_y)]))
    let mut l_stride : JV := (JR.asI (<- JR.sub l_right l_left))
    let mut l_rows : JV := (JR.asI (<- JR.sub l_bottom l_top))
    if JR.truth (<- JR.cor (<- JR.le l_stride (JV.int 0)) (do pure (<- JR.le l_rows (JV.int 0)))) then
        return JV.null
    let mut l_length : JV := (JR.asI (<- JR.mul l_stride l_rows))
    if JR.truth (<- JR.lt (<- JR.alen (<- JR.getField this "pixels")) l_length) then
        JR.setField this "pixels" (<- JR.newArray "I" 1 #[(<- JR.add l_length (<- JR.div l_length (JV.int 4)))])
        pure ()
    let _ := (<- JR.callStatic "Arrays" "fill_4" #[(<- JR.getField this "pixels"), (JV.int 0), l_length, (JV.int 0)])
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i (<- JR.getField this "count"))) then break
            let mut l_p : JV := (<- JR.aget (<- JR.getField this "particles") l_i)
            let mut l_t : JV := (JR.asD (<- JR.div (<- JR.getField l_p "age") (<- JR.getField l_p "life")))
            let mut l_alpha : JV := (JR.asI (<- JR.call this "channel_2" #[(JV.int 3), l_t]))
            let mut l_red : JV := (JR.asI (<- JR.call this "channel_2" #[(JV.int 0), l_t]))
            let mut l_green : JV := (JR.asI (<- JR.call this "channel_2" #[(JV.int 1), l_t]))
            let mut l_blue : JV := (JR.asI (<- JR.call this "channel_2" #[(JV.int 2), l_t]))
            let mut l_scale : JV := (JR.asD (<- JR.add (<- JR.getField this "initialSize") (<- JR.mul l_t (<- JR.getField this "sizeChange"))))
            let mut l_w : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 1), (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (<- JR.getField this "width") l_scale)]))]))
            let mut l_h : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 1), (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (<- JR.getField this "height") l_scale)]))]))
            let mut l_cx : JV := (JR.asI (<- JR.sub (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.getField l_p "x")])) l_left))
            let mut l_cy : JV := (JR.asI (<- JR.sub (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.getField l_p "y")])) l_top))
            if JR.truth (<- JR.getField this "disk") then
                if true then
                    let mut l_dy : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(JR.neg l_w), (JR.neg l_cy)]))
                    repeat
                        if !(JR.truth (<- JR.le l_dy (<- JR.callStatic "Math" "min_2" #[l_w, (<- JR.sub (<- JR.sub l_rows (JV.int 1)) l_cy)]))) then break
                        let mut l_extent : JV := (JR.asI (JR.toI (<- JR.callStatic "Math" "sqrt_1" #[(<- JR.sub (<- JR.mul (JR.toD l_w) (JR.toD l_w)) (<- JR.mul l_dy l_dy))])))
                        if true then
                            let mut l_dx : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(JR.neg l_extent), (JR.neg l_cx)]))
                            repeat
                                if !(JR.truth (<- JR.le l_dx (<- JR.callStatic "Math" "min_2" #[l_extent, (<- JR.sub (<- JR.sub l_stride (JV.int 1)) l_cx)]))) then break
                                let _ := (<- JR.call this "blend_5" #[(<- JR.add (<- JR.add (<- JR.mul ((<- JR.add (JR.toD l_cy) l_dy)) (JR.toD l_stride)) (JR.toD l_cx)) l_dx), l_alpha, l_red, l_green, l_blue])
                                l_dx := (JR.inc l_dx)
                                pure ()
                            pure ()
                        l_dy := (JR.inc l_dy)
                        pure ()
                    pure ()
                pure ()
            else
                if JR.truth (<- JR.getField this "line") then
                    let mut l_direction : JV := (JR.asD (<- JR.cond (<- JR.cand (<- JR.eq (<- JR.getField l_p "spin") (JV.int 0)) (do pure ((<- JR.cor (<- JR.ne (<- JR.getField l_p "vx") (JV.int 0)) (do pure (<- JR.ne (<- JR.getField l_p "vy") (JV.int 0))))))) (do pure (<- JR.callStatic "Math" "atan2_2" #[(<- JR.getField l_p "vy"), (<- JR.getField l_p "vx")])) (do pure (<- JR.add (<- JR.getField l_p "bearing") (<- JR.mul (<- JR.getField l_p "age") (<- JR.getField l_p "spin"))))))
                    let mut l_cos : JV := (JR.asD (<- JR.callStatic "Math" "cos_1" #[l_direction]))
                    let mut l_sin : JV := (JR.asD (<- JR.callStatic "Math" "sin_1" #[l_direction]))
                    if true then
                        let mut l_j : JV := (JR.asI (<- JR.div (JR.neg l_w) (JV.int 2)))
                        repeat
                            if !(JR.truth (<- JR.lt l_j (<- JR.sub l_w (<- JR.div l_w (JV.int 2))))) then break
                            if true then
                                let mut l_k : JV := (JR.asI (<- JR.div (JR.neg l_h) (JV.int 2)))
                                repeat
                                    if !(JR.truth (<- JR.lt l_k (<- JR.sub l_h (<- JR.div l_h (JV.int 2))))) then break
                                    let mut l_px : JV := (JR.asI (<- JR.add l_cx (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.sub (<- JR.mul l_cos (JR.toD l_j)) (<- JR.mul l_sin (JR.toD l_k)))]))))
                                    let mut l_py : JV := (JR.asI (<- JR.add l_cy (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.add (<- JR.mul l_sin (JR.toD l_j)) (<- JR.mul l_cos (JR.toD l_k)))]))))
                                    if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.ge l_px (JV.int 0)) (do pure (<- JR.ge l_py (JV.int 0)))) (do pure (<- JR.lt l_px l_stride))) (do pure (<- JR.lt l_py l_rows))) then
                                        let _ := (<- JR.call this "blend_5" #[(<- JR.add (<- JR.mul l_py l_stride) l_px), l_alpha, l_red, l_green, l_blue])
                                        pure ()
                                    l_k := (JR.inc l_k)
                                    pure ()
                                pure ()
                            l_j := (JR.inc l_j)
                            pure ()
                        pure ()
                    pure ()
                else
                    if JR.truth (<- JR.ne (<- JR.getField l_p "spin") (JV.int 0)) then
                        let mut l_cos : JV := (JR.asD (<- JR.callStatic "Math" "cos_1" #[(<- JR.mul (<- JR.getField l_p "age") (<- JR.getField l_p "spin"))]))
                        let mut l_sin : JV := (JR.asD (<- JR.callStatic "Math" "sin_1" #[(<- JR.mul (<- JR.getField l_p "age") (<- JR.getField l_p "spin"))]))
                        let mut l_radius : JV := (JR.asI (JR.toI (<- JR.callStatic "Math" "ceil_1" #[(<- JR.div (<- JR.callStatic "Math" "hypot_2" #[l_w, l_h]) (JV.double 2.0))])))
                        if true then
                            let mut l_py : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.sub l_cy l_radius)]))
                            repeat
                                if !(JR.truth (<- JR.lt l_py (<- JR.callStatic "Math" "min_2" #[l_rows, (<- JR.add l_cy l_radius)]))) then break
                                if true then
                                    let mut l_px : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.sub l_cx l_radius)]))
                                    let mut jfor7 := true
                                    repeat
                                        if !jfor7 then
                                            l_px := (JR.inc l_px)
                                            pure ()
                                        jfor7 := false
                                        if !(JR.truth (<- JR.lt l_px (<- JR.callStatic "Math" "min_2" #[l_stride, (<- JR.add l_cx l_radius)]))) then break
                                        let mut l_dx : JV := (JR.asD (<- JR.add (JR.toD (<- JR.sub l_px l_cx)) (JV.double 0.5)))
                                        let mut l_dy : JV := (JR.asD (<- JR.add (JR.toD (<- JR.sub l_py l_cy)) (JV.double 0.5)))
                                        let mut l_sx : JV := (JR.asI (JR.toI (<- JR.callStatic "Math" "floor_1" #[(<- JR.mul ((<- JR.add (JV.double 0.5) (<- JR.div ((<- JR.add (<- JR.mul l_dx l_cos) (<- JR.mul l_dy l_sin))) (JR.toD l_w)))) (JR.toD (<- JR.getField this "textureWidth")))])))
                                        let mut l_sy : JV := (JR.asI (JR.toI (<- JR.callStatic "Math" "floor_1" #[(<- JR.mul ((<- JR.add (JV.double 0.5) (<- JR.div ((<- JR.sub (<- JR.mul l_dy l_cos) (<- JR.mul l_dx l_sin))) (JR.toD l_h)))) (JR.toD (<- JR.getField this "textureHeight")))])))
                                        if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.lt l_sx (JV.int 0)) (do pure (<- JR.lt l_sy (JV.int 0)))) (do pure (<- JR.ge l_sx (<- JR.getField this "textureWidth")))) (do pure (<- JR.ge l_sy (<- JR.getField this "textureHeight")))) then
                                            continue
                                        let mut l_sample : JV := (JR.asI (<- JR.aget (<- JR.getField this "texture") (<- JR.add (<- JR.mul l_sy (<- JR.getField this "textureWidth")) l_sx)))
                                        let _ := (<- JR.call this "blend_5" #[(<- JR.add (<- JR.mul l_py l_stride) l_px), (<- JR.div (<- JR.mul l_alpha ((<- JR.ushr l_sample (JV.int 24)))) (JV.int 255)), (<- JR.div (<- JR.mul l_red ((<- JR.band ((<- JR.ushr l_sample (JV.int 16))) (JV.int 255)))) (JV.int 255)), (<- JR.div (<- JR.mul l_green ((<- JR.band ((<- JR.ushr l_sample (JV.int 8))) (JV.int 255)))) (JV.int 255)), (<- JR.div (<- JR.mul l_blue ((<- JR.band l_sample (JV.int 255)))) (JV.int 255))])
                                        pure ()
                                    pure ()
                                l_py := (JR.inc l_py)
                                pure ()
                            pure ()
                        pure ()
                    else
                        let mut l_ox : JV := (JR.asI (<- JR.sub l_cx (<- JR.div l_w (JV.int 2))))
                        let mut l_oy : JV := (JR.asI (<- JR.sub l_cy (<- JR.div l_h (JV.int 2))))
                        if true then
                            let mut l_py : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 0), l_oy]))
                            repeat
                                if !(JR.truth (<- JR.lt l_py (<- JR.callStatic "Math" "min_2" #[l_rows, (<- JR.add l_oy l_h)]))) then break
                                let mut l_sy : JV := (JR.asI (<- JR.div (<- JR.mul ((<- JR.sub l_py l_oy)) (<- JR.getField this "textureHeight")) l_h))
                                if true then
                                    let mut l_px : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 0), l_ox]))
                                    repeat
                                        if !(JR.truth (<- JR.lt l_px (<- JR.callStatic "Math" "min_2" #[l_stride, (<- JR.add l_ox l_w)]))) then break
                                        let mut l_sample : JV := (JR.asI (<- JR.aget (<- JR.getField this "texture") (<- JR.add (<- JR.mul l_sy (<- JR.getField this "textureWidth")) (<- JR.div (<- JR.mul ((<- JR.sub l_px l_ox)) (<- JR.getField this "textureWidth")) l_w))))
                                        let _ := (<- JR.call this "blend_5" #[(<- JR.add (<- JR.mul l_py l_stride) l_px), (<- JR.div (<- JR.mul l_alpha ((<- JR.ushr l_sample (JV.int 24)))) (JV.int 255)), (<- JR.div (<- JR.mul l_red ((<- JR.band ((<- JR.ushr l_sample (JV.int 16))) (JV.int 255)))) (JV.int 255)), (<- JR.div (<- JR.mul l_green ((<- JR.band ((<- JR.ushr l_sample (JV.int 8))) (JV.int 255)))) (JV.int 255)), (<- JR.div (<- JR.mul l_blue ((<- JR.band l_sample (JV.int 255)))) (JV.int 255))])
                                        l_px := (JR.inc l_px)
                                        pure ()
                                    pure ()
                                l_py := (JR.inc l_py)
                                pure ()
                            pure ()
                        pure ()
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i l_length)) then break
            let mut l_pixel : JV := (JR.asI (<- JR.aget (<- JR.getField this "pixels") l_i))
            let mut l_alpha : JV := (JR.asI (<- JR.ushr l_pixel (JV.int 24)))
            if JR.truth (<- JR.cand (<- JR.gt l_alpha (JV.int 0)) (do pure (<- JR.lt l_alpha (JV.int 255)))) then
                JR.aset (<- JR.getField this "pixels") l_i (JR.asI (<- JR.bor (<- JR.bor (<- JR.bor ((<- JR.shl l_alpha (JV.int 24))) ((<- JR.shl ((<- JR.div (<- JR.mul ((<- JR.band ((<- JR.ushr l_pixel (JV.int 16))) (JV.int 255))) (JV.int 255)) l_alpha)) (JV.int 16)))) ((<- JR.shl ((<- JR.div (<- JR.mul ((<- JR.band ((<- JR.ushr l_pixel (JV.int 8))) (JV.int 255))) (JV.int 255)) l_alpha)) (JV.int 8)))) ((<- JR.div (<- JR.mul ((<- JR.band l_pixel (JV.int 255))) (JV.int 255)) l_alpha))))
                pure ()
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    let _ := (<- JR.call l_graphics "drawRGB_8" #[(<- JR.getField this "pixels"), (JV.int 0), l_stride, (<- JR.add l_x l_left), (<- JR.add l_y l_top), l_stride, l_rows, (JV.bool true)])
    pure JV.null


def jinit_22 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_capacity : JV := (JR.asI (JR.arg jargs 0))
    let mut l_tank : JV := (JR.asI (JR.arg jargs 1))
    let mut l_flow : JV := (JR.asD (JR.arg jargs 2))
    let mut l_autoDestroy : JV := (JR.arg jargs 3)
    let mut l_radius : JV := (JR.asD (JR.arg jargs 4))
    let mut l_fromAngle : JV := (JR.asD (JR.arg jargs 5))
    let mut l_toAngle : JV := (JR.asD (JR.arg jargs 6))
    let mut l_minForce : JV := (JR.asD (JR.arg jargs 7))
    let mut l_maxForce : JV := (JR.asD (JR.arg jargs 8))
    let mut l_minLife : JV := (JR.asD (JR.arg jargs 9))
    let mut l_maxLife : JV := (JR.asD (JR.arg jargs 10))
    let mut l_gravityX : JV := (JR.asD (JR.arg jargs 11))
    let mut l_gravityY : JV := (JR.asD (JR.arg jargs 12))
    let mut l_start : JV := (JR.arg jargs 13)
    let mut l_end : JV := (JR.arg jargs 14)
    let mut l_additive : JV := (JR.arg jargs 15)
    let mut l_line : JV := (JR.arg jargs 16)
    let mut l_width : JV := (JR.asD (JR.arg jargs 17))
    let mut l_height : JV := (JR.asD (JR.arg jargs 18))
    let mut l_initialSize : JV := (JR.asD (JR.arg jargs 19))
    let mut l_finalSize : JV := (JR.asD (JR.arg jargs 20))
    let mut l_resource : JV := (JR.arg jargs 21)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "particles" (<- JR.newArray "L" 1 #[(<- JR.callStatic "Math" "max_2" #[(JV.int 1), l_capacity])])
    JR.setField this "flow" (JR.asD l_flow)
    JR.setField this "autoDestroy" l_autoDestroy
    JR.setField this "radius" (JR.asD l_radius)
    JR.setField this "angle" (JR.asD l_fromAngle)
    JR.setField this "arc" (JR.asD (<- JR.sub l_toAngle l_fromAngle))
    JR.setField this "force" (JR.asD l_minForce)
    JR.setField this "forceRange" (JR.asD (<- JR.sub l_maxForce l_minForce))
    JR.setField this "lifetime" (JR.asD l_minLife)
    JR.setField this "lifeRange" (JR.asD (<- JR.sub l_maxLife l_minLife))
    JR.setField this "gravityX" (JR.asD l_gravityX)
    JR.setField this "gravityY" (JR.asD l_gravityY)
    JR.setField this "start" l_start
    JR.setField this "end" l_end
    JR.setField this "additive" l_additive
    JR.setField this "line" l_line
    JR.setField this "width" (JR.asD l_width)
    JR.setField this "height" (JR.asD l_height)
    JR.setField this "initialSize" (JR.asD (<- JR.mul l_initialSize (JV.double 0.01)))
    JR.setField this "sizeChange" (JR.asD (<- JR.mul ((<- JR.sub l_finalSize l_initialSize)) (JV.double 0.01)))
    if JR.truth (<- JR.cand (JR.not l_line) (do pure (JR.not (<- JR.call l_resource "isEmpty_0" #[])))) then
        let mut l_image : JV := (<- JR.callStatic "GDWorldImage" "load_1" #[l_resource])
        JR.setField this "textureWidth" (JR.asI (<- JR.call l_image "getWidth_0" #[]))
        JR.setField this "textureHeight" (JR.asI (<- JR.call l_image "getHeight_0" #[]))
        JR.setField this "texture" (<- JR.newArray "I" 1 #[(<- JR.mul (<- JR.getField this "textureWidth") (<- JR.getField this "textureHeight"))])
        let _ := (<- JR.call l_image "getRGB_7" #[(<- JR.getField this "texture"), (JV.int 0), (<- JR.getField this "textureWidth"), (JV.int 0), (JV.int 0), (<- JR.getField this "textureWidth"), (<- JR.getField this "textureHeight")])
        pure ()
    JR.setField this "remaining" (JR.asI l_tank)
    pure this

initialize JR.registerClass {
    name := "GDParticleEmitter",
    javaName := "org.allbinary.game.layer.GDParticleEmitter",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("particles", JV.null), ("random", JV.null), ("count", (JV.int 0)), ("remaining", (JV.int 0)), ("credit", (JV.double 0.0)), ("flow", (JV.double 0.0)), ("autoDestroy", (JV.bool false)), ("radius", (JV.double 0.0)), ("angle", (JV.double 0.0)), ("arc", (JV.double 0.0)), ("force", (JV.double 0.0)), ("forceRange", (JV.double 0.0)), ("lifetime", (JV.double 0.0)), ("lifeRange", (JV.double 0.0)), ("gravityX", (JV.double 0.0)), ("gravityY", (JV.double 0.0)), ("start", JV.null), ("end", JV.null), ("additive", (JV.bool false)), ("line", (JV.bool false)), ("width", (JV.double 0.0)), ("height", (JV.double 0.0)), ("initialSize", (JV.double 0.0)), ("sizeChange", (JV.double 0.0)), ("texture", JV.null), ("textureWidth", (JV.int 0)), ("textureHeight", (JV.int 0)), ("pixels", JV.null), ("disk", (JV.bool false)), ("minSpin", (JV.double 0.0)), ("spinRange", (JV.double 0.0))],
    statics := #[],
    methods := #[
        ("configureRendering_3", #["boolean", "double", "double"], false, m_configureRendering_3), 
        ("size_0", #[], false, m_size_0), 
        ("emit_0", #[], false, m_emit_0), 
        ("step_1", #["long"], false, m_step_1), 
        ("channel_2", #["int", "double"], false, m_channel_2), 
        ("blend_5", #["int", "int", "int", "int", "int"], false, m_blend_5), 
        ("paint_3", #["Graphics", "int", "int"], false, m_paint_3), 
        ("jinit_22", #["int", "int", "double", "boolean", "double", "double", "double", "double", "double", "double", "double", "double", "double", "intArr", "intArr", "boolean", "boolean", "double", "double", "double", "double", "String"], false, jinit_22)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDParticleEmitter


namespace jclass_GDParticleEmitter_Particle

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDParticleEmitter_Particle",
    javaName := "org.allbinary.game.layer.GDParticleEmitter$Particle",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("x", (JV.double 0.0)), ("y", (JV.double 0.0)), ("vx", (JV.double 0.0)), ("vy", (JV.double 0.0)), ("age", (JV.double 0.0)), ("life", (JV.double 0.0)), ("spin", (JV.double 0.0)), ("bearing", (JV.double 0.0))],
    statics := #[],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDParticleEmitter_Particle


