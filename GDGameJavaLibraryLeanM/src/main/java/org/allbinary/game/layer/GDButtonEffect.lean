-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDButtonEffect

def jfields (this : JV) : JM JV := do
    JR.setField this "mode" (JV.str "")
    JR.setField this "state" (JV.str "")
    JR.setField this "target" (JV.str "")
    JR.setField this "easing" (JV.str "")
    JR.setField this "color" (JR.asI (JV.int (JR.wrapI 0xffffff)))
    JR.setField this "source" (<- JR.newArray "I" 1 #[(JV.int 0)])
    JR.setField this "output" (<- JR.newArray "I" 1 #[(JV.int 0)])
    JR.setField this "outline" (<- JR.newArray "I" 1 #[(JV.int 0)])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDButtonEffect" "EMPTY" (<- JR.new "GDButtonEffect" #[])
    pure JV.null


def m_target_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "target")


def m_value_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asD (<- JR.getField this "value"))


def m_color_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "color"))


def m_ease_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_t : JV := (JR.asD (JR.arg jargs 0))
    if JR.truth (<- JR.call (JV.str "easeOutQuad") "equals_1" #[(<- JR.getField this "easing")]) then
        return (JR.asD (<- JR.mul l_t ((<- JR.sub (JV.double 2.0) l_t))))
    if JR.truth (<- JR.call (JV.str "easeInOutQuad") "equals_1" #[(<- JR.getField this "easing")]) then
        return (JR.asD (<- JR.cond (<- JR.lt l_t (JV.double 0.5)) (do pure (<- JR.mul (<- JR.mul (JV.double 2.0) l_t) l_t)) (do pure (<- JR.sub (JV.double 1.0) (<- JR.mul (<- JR.mul (JV.double 2.0) ((<- JR.sub (JV.double 1.0) l_t))) ((<- JR.sub (JV.double 1.0) l_t)))))))
    if JR.truth (<- JR.call (JV.str "easeOutBounce") "equals_1" #[(<- JR.getField this "easing")]) then
        if JR.truth (<- JR.lt l_t (<- JR.div (JV.double 1.0) (JV.double 2.75))) then
            return (JR.asD (<- JR.mul (<- JR.mul (JV.double 7.5625) l_t) l_t))
        let mut l_shift : JV := (JR.asD (<- JR.cond (<- JR.lt l_t (<- JR.div (JV.double 2.0) (JV.double 2.75))) (do pure (JV.double 1.5)) (do pure (<- JR.cond (<- JR.lt l_t (<- JR.div (JV.double 2.5) (JV.double 2.75))) (do pure (JV.double 2.25)) (do pure (JV.double 2.625))))))
        let mut l_bump : JV := (JR.asD (<- JR.sub l_t (<- JR.div l_shift (JV.double 2.75))))
        return (JR.asD (<- JR.add (<- JR.mul (<- JR.mul (JV.double 7.5625) l_bump) l_bump) ((<- JR.cond (<- JR.eq l_shift (JV.double 1.5)) (do pure (JV.double 0.75)) (do pure (<- JR.cond (<- JR.eq l_shift (JV.double 2.25)) (do pure (JV.double 0.9375)) (do pure (JV.double 0.984375))))))))
    return (JR.asD l_t)


def m_update_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_next : JV := (JR.arg jargs 1)
    let mut l_requested : JV := (JR.arg jargs 2)
    let mut l_now : JV := (JR.asJ (JR.arg jargs 3))
    let mut l_easing : JV := (JR.arg jargs 4)
    let mut l_millis : JV := (JR.asJ (JR.arg jargs 5))
    let mut l_changed : JV := (JR.not (<- JR.call l_next "equals_1" #[(<- JR.getField this "state")]))
    if JR.truth l_changed then
        JR.setField this "duration" (JR.asJ (<- JR.cond (<- JR.call (<- JR.getField this "state") "isEmpty_0" #[]) (do pure (JV.int 0)) (do pure l_millis)))
        JR.setField this "state" l_next
        JR.setField this "start" (JR.asJ l_now)
        JR.setField this "easing" l_easing
        JR.setField this "target" l_requested
        if JR.truth (<- JR.call (<- JR.getField this "mode") "endsWith_1" #[(JV.str "ButtonAnimationName")]) then
            if JR.truth (<- JR.cand (JR.not (<- JR.call l_requested "isEmpty_0" #[])) (do pure (<- JR.call (<- JR.getField l_layer "gdObject") "setAnimation_1" #[(<- JR.call (<- JR.getField l_layer "gdObject") "getAnimation_1" #[l_requested])]))) then
                let _ := (<- JR.call l_layer "resetAnimation_0" #[])
                pure ()
            return JV.null
        if JR.truth (<- JR.call (<- JR.getField this "mode") "endsWith_1" #[(JV.str "ButtonColorTintTween")]) then
            JR.setField this "fromColor" (JR.asI (<- JR.getField this "color"))
            JR.setField this "toColor" (JR.asI (<- JR.callStatic "GDRichText" "rgb_1" #[l_requested]))
            pure ()
        else
            if JR.truth (JR.not (<- JR.call (<- JR.getField this "mode") "endsWith_1" #[(JV.str "ButtonObjectEffects")])) then
                JR.setField this "from" (JR.asD (<- JR.getField this "value"))
                JR.setField this "to" (JR.asD (<- JR.callStatic "Double" "parseDouble_1" #[l_requested]))
                pure ()
        pure ()
    else
        if JR.truth (<- JR.eq (<- JR.getField this "duration") (JV.long 0)) then
            return JV.null
    let mut l_elapsed : JV := (JR.asJ (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.sub l_now (<- JR.getField this "start"))]))
    if JR.truth (<- JR.ge l_elapsed (<- JR.getField this "duration")) then
        JR.setField this "duration" (JR.asJ (JV.long 0))
        pure ()
    let mut l_progress : JV := (JR.asD (<- JR.cond (<- JR.eq (<- JR.getField this "duration") (JV.long 0)) (do pure (JV.int 1)) (do pure (<- JR.call this "ease_1" #[(<- JR.div (JR.toD l_elapsed) (JR.toD (<- JR.getField this "duration")))]))))
    JR.setField this "value" (JR.asD (<- JR.add (<- JR.getField this "from") (<- JR.mul ((<- JR.sub (<- JR.getField this "to") (<- JR.getField this "from"))) l_progress)))
    if JR.truth (<- JR.call (<- JR.getField this "mode") "endsWith_1" #[(JV.str "ButtonAngleTween")]) then
        let _ := (<- JR.call (<- JR.getField l_layer "gdObject") "setAngle_2" #[(JR.toS (<- JR.callStatic "Math" "round_1" #[(<- JR.getField this "value")])), l_layer])
        return JV.null
    if JR.truth (<- JR.call (<- JR.getField this "mode") "endsWith_1" #[(JV.str "ButtonScaleTween")]) then
        JR.setField (<- JR.getField l_layer "gdObject") "scaleX" (JR.toF (<- JR.getField this "value"))
        JR.setField (<- JR.getField l_layer "gdObject") "scaleY" (JR.toF (<- JR.getField this "value"))
        pure ()
    if JR.truth (<- JR.call (<- JR.getField this "mode") "endsWith_1" #[(JV.str "ButtonColorTintTween")]) then
        JR.setField this "color" (JR.asI (JV.int 0))
        if true then
            let mut l_shift : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.le l_shift (JV.int 16))) then break
                let mut l_a : JV := (JR.asI (<- JR.band ((<- JR.ushr (<- JR.getField this "fromColor") l_shift)) (JV.int 255)))
                let mut l_b : JV := (JR.asI (<- JR.band ((<- JR.ushr (<- JR.getField this "toColor") l_shift)) (JV.int 255)))
                JR.setField this "color" (JR.castLike (<- JR.getField this "color") (<- JR.bor (<- JR.getField this "color") (<- JR.shl (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.add (JR.toD l_a) (<- JR.mul (JR.toD ((<- JR.sub l_b l_a))) l_progress))])) l_shift)))
                l_shift := (JR.castLike l_shift (<- JR.add l_shift (JV.int 8)))
                pure ()
            pure ()
        pure ()
    let _ := (<- JR.call this "rasterize_1" #[l_layer])
    pure JV.null


def m_rasterize_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.eq (<- JR.alen (<- JR.getField this "source")) (JV.int 0)) then
        return JV.null
    let mut l_scale : JV := (<- JR.call (<- JR.getField this "mode") "endsWith_1" #[(JV.str "ButtonScaleTween")])
    JR.setField this "drawWidth" (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 1), (<- JR.cond l_scale (do pure (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (JR.toD (<- JR.getField this "width")) (<- JR.getField this "value"))]))) (do pure (<- JR.getField (<- JR.getField l_layer "gdObject") "width")))]))
    JR.setField this "drawHeight" (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 1), (<- JR.cond l_scale (do pure (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (JR.toD (<- JR.getField this "height")) (<- JR.getField this "value"))]))) (do pure (<- JR.getField (<- JR.getField l_layer "gdObject") "height")))]))
    let mut l_count : JV := (JR.asI (<- JR.mul (<- JR.getField this "drawWidth") (<- JR.getField this "drawHeight")))
    if JR.truth (<- JR.lt (<- JR.alen (<- JR.getField this "output")) l_count) then
        JR.setField this "output" (<- JR.newArray "I" 1 #[l_count])
        pure ()
    let mut l_grey : JV := (<- JR.call (JV.str "BlackAndWhite") "equals_1" #[(<- JR.getField this "target")])
    let mut l_brightness : JV := (JR.asD (<- JR.cond (<- JR.call (<- JR.getField this "mode") "endsWith_1" #[(JV.str "ButtonObjectEffectTween")]) (do pure (<- JR.getField this "value")) (do pure (JV.int 1))))
    let mut l_red : JV := (JR.asD (<- JR.div (<- JR.mul (JR.toD ((<- JR.band (<- JR.shr (<- JR.getField this "color") (JV.int 16)) (JV.int 255)))) l_brightness) (JV.double 255.0)))
    let mut l_green : JV := (JR.asD (<- JR.div (<- JR.mul (JR.toD ((<- JR.band (<- JR.shr (<- JR.getField this "color") (JV.int 8)) (JV.int 255)))) l_brightness) (JV.double 255.0)))
    let mut l_blue : JV := (JR.asD (<- JR.div (<- JR.mul (JR.toD ((<- JR.band (<- JR.getField this "color") (JV.int 255)))) l_brightness) (JV.double 255.0)))
    if true then
        let mut l_y : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_y (<- JR.getField this "drawHeight"))) then break
            let mut l_row : JV := (JR.asI (<- JR.mul ((<- JR.div (<- JR.mul l_y (<- JR.getField this "height")) (<- JR.getField this "drawHeight"))) (<- JR.getField this "width")))
            if true then
                let mut l_x : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_x (<- JR.getField this "drawWidth"))) then break
                    let mut l_px : JV := (JR.asI (<- JR.aget (<- JR.getField this "source") (<- JR.add l_row (<- JR.div (<- JR.mul l_x (<- JR.getField this "width")) (<- JR.getField this "drawWidth")))))
                    let mut l_r : JV := (JR.asI (<- JR.callStatic "Math" "min_2" #[(JV.int 255), (JR.toI ((<- JR.mul (JR.toD ((<- JR.band (<- JR.shr l_px (JV.int 16)) (JV.int 255)))) l_red)))]))
                    let mut l_g : JV := (JR.asI (<- JR.callStatic "Math" "min_2" #[(JV.int 255), (JR.toI ((<- JR.mul (JR.toD ((<- JR.band (<- JR.shr l_px (JV.int 8)) (JV.int 255)))) l_green)))]))
                    let mut l_b : JV := (JR.asI (<- JR.callStatic "Math" "min_2" #[(JV.int 255), (JR.toI ((<- JR.mul (JR.toD ((<- JR.band l_px (JV.int 255)))) l_blue)))]))
                    let mut l_rgb : JV := (JR.asI (<- JR.cond l_grey (do pure (<- JR.mul ((<- JR.div ((<- JR.add (<- JR.add (<- JR.mul l_r (JV.int 299)) (<- JR.mul l_g (JV.int 587))) (<- JR.mul l_b (JV.int 114)))) (JV.int 1000))) (JV.int (JR.wrapI 0x010101)))) (do pure (<- JR.bor (<- JR.bor (<- JR.shl l_r (JV.int 16)) (<- JR.shl l_g (JV.int 8))) l_b))))
                    JR.aset (<- JR.getField this "output") (<- JR.add (<- JR.mul l_y (<- JR.getField this "drawWidth")) l_x) (JR.asI (<- JR.bor ((<- JR.band l_px (JV.int (JR.wrapI 0xff000000)))) l_rgb))
                    l_x := (JR.inc l_x)
                    pure ()
                pure ()
            l_y := (JR.inc l_y)
            pure ()
        pure ()
    JR.setField this "outlined" (<- JR.call (JV.str "Outline") "equals_1" #[(<- JR.getField this "target")])
    if JR.truth (<- JR.getField this "outlined") then
        if JR.truth (<- JR.ne (<- JR.alen (<- JR.getField this "outline")) l_count) then
            JR.setField this "outline" (<- JR.newArray "I" 1 #[l_count])
            pure ()
        if true then
            let mut l_i : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_i l_count)) then break
                JR.aset (<- JR.getField this "outline") l_i (JR.asI (<- JR.bor ((<- JR.band (<- JR.aget (<- JR.getField this "output") l_i) (JV.int (JR.wrapI 0xff000000)))) (<- JR.getField this "edge")))
                l_i := (JR.inc l_i)
                pure ()
            pure ()
        pure ()
    pure JV.null


def m_paint_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    if JR.truth (<- JR.eq (<- JR.alen (<- JR.getField this "output")) (JV.int 0)) then
        return (JV.bool false)
    if JR.truth (<- JR.getField this "outlined") then
        if true then
            let mut l_step : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_step (JV.int 16))) then break
                let mut l_dx : JV := (JR.asI (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (JR.toD (<- JR.getField this "thickness")) (<- JR.callStatic "Math" "cos_1" #[(<- JR.div (<- JR.mul (JR.toD l_step) (<- JR.getStatic "Math" "PI")) (JV.double 8.0))]))])))
                let mut l_dy : JV := (JR.asI (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (JR.toD (<- JR.getField this "thickness")) (<- JR.callStatic "Math" "sin_1" #[(<- JR.div (<- JR.mul (JR.toD l_step) (<- JR.getStatic "Math" "PI")) (JV.double 8.0))]))])))
                let _ := (<- JR.call l_graphics "drawRGB_8" #[(<- JR.getField this "outline"), (JV.int 0), (<- JR.getField this "drawWidth"), (<- JR.add l_x l_dx), (<- JR.add l_y l_dy), (<- JR.getField this "drawWidth"), (<- JR.getField this "drawHeight"), (JV.bool true)])
                l_step := (JR.inc l_step)
                pure ()
            pure ()
        pure ()
    let _ := (<- JR.call l_graphics "drawRGB_8" #[(<- JR.getField this "output"), (JV.int 0), (<- JR.getField this "drawWidth"), l_x, l_y, (<- JR.getField this "drawWidth"), (<- JR.getField this "drawHeight"), (JV.bool true)])
    return (JV.bool true)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this


def jinit_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_mode : JV := (JR.arg jargs 0)
    let mut l_asset : JV := (JR.arg jargs 1)
    let mut l_thickness : JV := (JR.asI (JR.arg jargs 2))
    let mut l_outline : JV := (JR.arg jargs 3)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "mode" l_mode
    JR.setField this "thickness" (JR.asI l_thickness)
    if JR.truth (JR.not (<- JR.call l_outline "isEmpty_0" #[])) then
        JR.setField this "edge" (JR.asI (<- JR.callStatic "GDRichText" "rgb_1" #[l_outline]))
        pure ()
    if JR.truth (<- JR.cor (<- JR.call l_mode "endsWith_1" #[(JV.str "ButtonAnimationName")]) (do pure (<- JR.call l_mode "endsWith_1" #[(JV.str "ButtonAngleTween")]))) then
        return this
    let mut l_image : JV := (<- JR.callStatic "GDWorldImage" "load_1" #[l_asset])
    JR.setField this "width" (JR.asI (<- JR.call l_image "getWidth_0" #[]))
    JR.setField this "height" (JR.asI (<- JR.call l_image "getHeight_0" #[]))
    JR.setField this "source" (<- JR.newArray "I" 1 #[(<- JR.mul (<- JR.getField this "width") (<- JR.getField this "height"))])
    let _ := (<- JR.call l_image "getRGB_7" #[(<- JR.getField this "source"), (JV.int 0), (<- JR.getField this "width"), (JV.int 0), (JV.int 0), (<- JR.getField this "width"), (<- JR.getField this "height")])
    pure this

initialize JR.registerClass {
    name := "GDButtonEffect",
    javaName := "org.allbinary.game.layer.GDButtonEffect",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("mode", JV.null), ("state", JV.null), ("target", JV.null), ("easing", JV.null), ("start", (JV.long 0)), ("duration", (JV.long 0)), ("from", (JV.double 0.0)), ("to", (JV.double 0.0)), ("value", (JV.double 0.0)), ("color", (JV.int 0)), ("fromColor", (JV.int 0)), ("toColor", (JV.int 0)), ("source", JV.null), ("output", JV.null), ("width", (JV.int 0)), ("height", (JV.int 0)), ("drawWidth", (JV.int 0)), ("drawHeight", (JV.int 0)), ("thickness", (JV.int 0)), ("edge", (JV.int 0)), ("outlined", (JV.bool false)), ("outline", JV.null)],
    statics := #[("EMPTY", JV.null)],
    methods := #[
        ("target_0", #[], false, m_target_0), 
        ("value_0", #[], false, m_value_0), 
        ("color_0", #[], false, m_color_0), 
        ("ease_1", #["double"], false, m_ease_1), 
        ("update_6", #["GDGameLayer", "String", "String", "long", "String", "long"], false, m_update_6), 
        ("rasterize_1", #["GDGameLayer"], false, m_rasterize_1), 
        ("paint_3", #["Graphics", "int", "int"], false, m_paint_3), 
        ("jinit_0", #[], false, jinit_0), 
        ("jinit_4", #["String", "String", "int", "String"], false, jinit_4)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDButtonEffect


