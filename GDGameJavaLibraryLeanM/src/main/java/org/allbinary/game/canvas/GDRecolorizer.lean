-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDRecolorizer

def jfields (this : JV) : JM JV := do
    JR.setField this "rendered" (<- JR.new "HashMap" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDRecolorizer" "EMPTY" (<- JR.new "GDRecolorizer" #[])
    pure JV.null


def m_apply_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pixels : JV := (JR.arg jargs 0)
    let mut l_rules : JV := (JR.arg jargs 1)
    let mut l_pixel : JV := (<- JR.new "GDRecolorizer_Hsl" #[(JV.int 0)])
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        let mut jfor0 := true
        repeat
            if !jfor0 then
                l_i := (JR.inc l_i)
                pure ()
            jfor0 := false
            if !(JR.truth (<- JR.lt l_i (<- JR.alen l_pixels))) then break
            let mut l_color : JV := (JR.asI (<- JR.aget l_pixels l_i))
            if JR.truth (<- JR.eq ((<- JR.ushr l_color (JV.int 24))) (JV.int 0)) then
                continue
            let _ := (<- JR.call l_pixel "set_1" #[l_color])
            if true then
                let mut l_j : JV := (JR.asI (<- JR.sub (<- JR.alen l_rules) (JV.int 1)))
                repeat
                    if !(JR.truth (<- JR.ge l_j (JV.int 0))) then break
                    if JR.truth (<- JR.call (<- JR.aget l_rules l_j) "matches_1" #[l_pixel]) then
                        JR.aset l_pixels l_i (JR.asI (<- JR.bor ((<- JR.band l_color (JV.int (JR.wrapI 0xff000000)))) (<- JR.call (<- JR.aget l_rules l_j) "rgb_1" #[l_pixel])))
                        break
                    l_j := (JR.dec l_j)
                    pure ()
                pure ()
            pure ()
        pure ()
    pure JV.null


def m_frame_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_animation : JV := (JR.asI (JR.arg jargs 0))
    let mut l_frame : JV := (JR.asI (JR.arg jargs 1))
    let mut l_frames : JV := (<- JR.aget (<- JR.getField this "sources") (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.callStatic "Math" "min_2" #[l_animation, (<- JR.sub (<- JR.alen (<- JR.getField this "sources")) (JV.int 1))])]))
    let mut l_source : JV := (<- JR.aget l_frames (<- JR.callStatic "Math" "floorMod_2" #[l_frame, (<- JR.alen l_frames)]))
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "rendered") "containsKey_1" #[l_source])) then
        let mut l_image : JV := (<- JR.call l_source "getSource_0" #[])
        let mut l_width : JV := (JR.asI (<- JR.call l_image "getWidth_0" #[]))
        let mut l_height : JV := (JR.asI (<- JR.call l_image "getHeight_0" #[]))
        let mut l_pixels : JV := (<- JR.newArray "I" 1 #[(<- JR.mul l_width l_height)])
        let _ := (<- JR.call l_image "getRGB_7" #[l_pixels, (JV.int 0), l_width, (JV.int 0), (JV.int 0), l_width, l_height])
        let _ := (<- JR.callStatic "GDRecolorizer" "apply_2" #[l_pixels, (<- JR.getField this "rules")])
        let mut l_mapped : JV := (<- JR.new "GDWorldImage" #[l_image])
        let _ := (<- JR.call l_mapped "setFrame_1" #[l_pixels])
        let _ := (<- JR.call (<- JR.getField this "rendered") "put_2" #[l_source, l_mapped])
        pure ()
    return (<- JR.call (<- JR.getField this "rendered") "get_1" #[l_source])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "rules" (<- JR.newArray "L" 1 #[(JV.int 0)])
    JR.setField this "sources" (<- JR.newArray "L" 2 #[(JV.int 0), (JV.int 0)])
    pure this


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_previous : JV := (JR.arg jargs 0)
    let mut l_sources : JV := (JR.arg jargs 1)
    let mut l_rule : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "sources" l_sources
    JR.setField this "rules" (<- JR.newArray "L" 1 #[(<- JR.add (<- JR.alen (<- JR.getField l_previous "rules")) (JV.int 1))])
    let _ := (<- JR.callStatic "System" "arraycopy_5" #[(<- JR.getField l_previous "rules"), (JV.int 0), (<- JR.getField this "rules"), (JV.int 0), (<- JR.alen (<- JR.getField l_previous "rules"))])
    JR.aset (<- JR.getField this "rules") (<- JR.alen (<- JR.getField l_previous "rules")) l_rule
    pure this

initialize JR.registerClass {
    name := "GDRecolorizer",
    javaName := "org.allbinary.game.canvas.GDRecolorizer",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("rules", JV.null), ("sources", JV.null), ("rendered", JV.null)],
    statics := #[("EMPTY", JV.null)],
    methods := #[
        ("apply_2", #["intArr", "RuleArr"], true, m_apply_2), 
        ("frame_2", #["int", "int"], false, m_frame_2), 
        ("jinit_0", #[], false, jinit_0), 
        ("jinit_3", #["GDRecolorizer", "GDWorldImageArrArr", "Rule"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDRecolorizer


namespace jclass_GDRecolorizer_Hsl

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_set_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_color : JV := (JR.asI (JR.arg jargs 0))
    let mut l_r : JV := (JR.asD (<- JR.div (JR.toD ((<- JR.band (<- JR.shr l_color (JV.int 16)) (JV.int 255)))) (JV.double 255.0)))
    let mut l_g : JV := (JR.asD (<- JR.div (JR.toD ((<- JR.band (<- JR.shr l_color (JV.int 8)) (JV.int 255)))) (JV.double 255.0)))
    let mut l_b : JV := (JR.asD (<- JR.div (JR.toD ((<- JR.band l_color (JV.int 255)))) (JV.double 255.0)))
    let mut l_high : JV := (JR.asD (<- JR.callStatic "Math" "max_2" #[l_r, (<- JR.callStatic "Math" "max_2" #[l_g, l_b])]))
    let mut l_low : JV := (JR.asD (<- JR.callStatic "Math" "min_2" #[l_r, (<- JR.callStatic "Math" "min_2" #[l_g, l_b])]))
    let mut l_range : JV := (JR.asD (<- JR.sub l_high l_low))
    JR.setField this "lightness" (JR.asD (<- JR.div ((<- JR.add l_high l_low)) (JV.double 2.0)))
    if JR.truth (<- JR.eq l_range (JV.double 0.0)) then
        JR.setField this "hue" (JR.asD (JV.double 0.0))
        JR.setField this "saturation" (JR.asD (JV.double 0.0))
        pure ()
    else
        JR.setField this "saturation" (JR.asD (<- JR.div l_range ((<- JR.cond (<- JR.gt (<- JR.getField this "lightness") (JV.double 0.5)) (do pure (<- JR.sub (<- JR.sub (JV.double 2.0) l_high) l_low)) (do pure (<- JR.add l_high l_low))))))
        if JR.truth (<- JR.eq l_high l_r) then
            JR.setField this "hue" (JR.asD (<- JR.add (<- JR.div ((<- JR.sub l_g l_b)) l_range) (JR.toD ((<- JR.cond (<- JR.lt l_g l_b) (do pure (JV.int 6)) (do pure (JV.int 0)))))))
            pure ()
        else
            if JR.truth (<- JR.eq l_high l_g) then
                JR.setField this "hue" (JR.asD (<- JR.add (<- JR.div ((<- JR.sub l_b l_r)) l_range) (JV.double 2.0)))
                pure ()
            else
                JR.setField this "hue" (JR.asD (<- JR.add (<- JR.div ((<- JR.sub l_r l_g)) l_range) (JV.double 4.0)))
                pure ()
        JR.setField this "hue" (JR.castLike (<- JR.getField this "hue") (<- JR.div (<- JR.getField this "hue") (JV.double 6.0)))
        pure ()
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_color : JV := (JR.asI (JR.arg jargs 0))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "set_1" #[l_color])
    pure this

initialize JR.registerClass {
    name := "GDRecolorizer_Hsl",
    javaName := "org.allbinary.game.canvas.GDRecolorizer$Hsl",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("hue", (JV.double 0.0)), ("saturation", (JV.double 0.0)), ("lightness", (JV.double 0.0))],
    statics := #[],
    methods := #[
        ("set_1", #["int"], false, m_set_1), 
        ("jinit_1", #["int"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDRecolorizer_Hsl


namespace jclass_GDRecolorizer_Rule

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_clamp_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asD (JR.arg jargs 0))
    return (JR.asD (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.callStatic "Math" "min_2" #[(JV.int 1), l_value])]))


def m_wrap_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asD (JR.arg jargs 0))
    return (JR.asD (<- JR.sub l_value (<- JR.callStatic "Math" "floor_1" #[l_value])))


def m_matches_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pixel : JV := (JR.arg jargs 0)
    let mut l_difference : JV := (JR.asD (<- JR.sub (<- JR.callStatic "GDRecolorizer_Rule" "wrap_1" #[(<- JR.add (<- JR.sub (<- JR.getField l_pixel "hue") (<- JR.getField (<- JR.getField this "from") "hue")) (JV.double 0.5))]) (JV.double 0.5)))
    return (<- JR.cand (<- JR.cand ((<- JR.cor (<- JR.ge (<- JR.getField this "hueScope") (JV.double 0.5)) (do pure (<- JR.le (<- JR.callStatic "Math" "abs_1" #[l_difference]) (<- JR.getField this "hueScope"))))) (do pure (<- JR.le (<- JR.callStatic "Math" "abs_1" #[(<- JR.sub (<- JR.getField l_pixel "saturation") (<- JR.getField (<- JR.getField this "from") "saturation"))]) (<- JR.getField this "saturationScope")))) (do pure (<- JR.le (<- JR.callStatic "Math" "abs_1" #[(<- JR.sub (<- JR.getField l_pixel "lightness") (<- JR.getField (<- JR.getField this "from") "lightness"))]) (<- JR.getField this "lightnessScope"))))


def m_rgb_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pixel : JV := (JR.arg jargs 0)
    let mut l_hue : JV := (JR.asD (<- JR.mul (JV.int 360) ((<- JR.cond (<- JR.eq (<- JR.getField l_pixel "saturation") (JV.int 0)) (do pure (<- JR.getField (<- JR.getField this "to") "hue")) (do pure (<- JR.callStatic "GDRecolorizer_Rule" "wrap_1" #[(<- JR.add (<- JR.sub (<- JR.getField l_pixel "hue") (<- JR.getField (<- JR.getField this "from") "hue")) (<- JR.getField (<- JR.getField this "to") "hue"))]))))))
    let mut l_saturation : JV := (JR.asD (<- JR.cond (<- JR.gt (<- JR.getField l_pixel "lightness") (JV.double 0.999)) (do pure (<- JR.getField (<- JR.getField this "to") "saturation")) (do pure (<- JR.callStatic "GDRecolorizer_Rule" "clamp_1" #[(<- JR.sub (<- JR.add (<- JR.getField l_pixel "saturation") (<- JR.getField (<- JR.getField this "to") "saturation")) (<- JR.getField (<- JR.getField this "from") "saturation"))]))))
    let mut l_lightness : JV := (JR.asD (<- JR.callStatic "GDRecolorizer_Rule" "clamp_1" #[(<- JR.sub (<- JR.add (<- JR.getField l_pixel "lightness") (<- JR.getField (<- JR.getField this "to") "lightness")) (<- JR.getField (<- JR.getField this "from") "lightness"))]))
    return (JR.asI (<- JR.bor (<- JR.bor (<- JR.shl (<- JR.callStatic "GDInstructionOperands" "channel_4" #[l_hue, l_saturation, l_lightness, (JV.int 0)]) (JV.int 16)) (<- JR.shl (<- JR.callStatic "GDInstructionOperands" "channel_4" #[l_hue, l_saturation, l_lightness, (JV.int 8)]) (JV.int 8))) (<- JR.callStatic "GDInstructionOperands" "channel_4" #[l_hue, l_saturation, l_lightness, (JV.int 4)])))


def jinit_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_from : JV := (JR.asI (JR.arg jargs 0))
    let mut l_to : JV := (JR.asI (JR.arg jargs 1))
    let mut l_hue : JV := (JR.asD (JR.arg jargs 2))
    let mut l_saturation : JV := (JR.asD (JR.arg jargs 3))
    let mut l_lightness : JV := (JR.asD (JR.arg jargs 4))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "from" (<- JR.new "GDRecolorizer_Hsl" #[l_from])
    JR.setField this "to" (<- JR.new "GDRecolorizer_Hsl" #[l_to])
    JR.setField this "hueScope" (JR.asD (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.div l_hue (JV.double 360.0))]))
    JR.setField this "saturationScope" (JR.asD (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.div l_saturation (JV.double 100.0))]))
    JR.setField this "lightnessScope" (JR.asD (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.div l_lightness (JV.double 100.0))]))
    pure this

initialize JR.registerClass {
    name := "GDRecolorizer_Rule",
    javaName := "org.allbinary.game.canvas.GDRecolorizer$Rule",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("from", JV.null), ("to", JV.null), ("hueScope", (JV.double 0.0)), ("saturationScope", (JV.double 0.0)), ("lightnessScope", (JV.double 0.0))],
    statics := #[],
    methods := #[
        ("clamp_1", #["double"], true, m_clamp_1), 
        ("wrap_1", #["double"], true, m_wrap_1), 
        ("matches_1", #["Hsl"], false, m_matches_1), 
        ("rgb_1", #["Hsl"], false, m_rgb_1), 
        ("jinit_5", #["int", "int", "double", "double", "double"], false, jinit_5)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDRecolorizer_Rule


