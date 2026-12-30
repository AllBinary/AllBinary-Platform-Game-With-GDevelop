-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDCurvePath

def jfields (this : JV) : JM JV := do
    JR.setField this "paths" (<- JR.new "HashMap" #[])
    JR.setField this "motions" (<- JR.new "WeakHashMap" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_create_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_svg : JV := (JR.arg jargs 1)
    let mut l_track : JV := (<- JR.new "GDCurvePath_Track" #[])
    let _ := (<- JR.call l_track "parse_1" #[l_svg])
    let _ := (<- JR.call (<- JR.getField this "paths") "put_2" #[l_name, l_track])
    pure JV.null


def m_endpoint_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_horizontal : JV := (JR.arg jargs 1)
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "paths") "containsKey_1" #[l_name])) then
        return (JR.asD (JV.double 0.0))
    let mut l_track : JV := (<- JR.call (<- JR.getField this "paths") "get_1" #[l_name])
    return (JR.asD (<- JR.cond l_horizontal (do pure (<- JR.getField l_track "x")) (do pure (<- JR.getField l_track "y"))))


def m_scale_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asD (JR.arg jargs 1))
    let mut l_y : JV := (JR.asD (JR.arg jargs 2))
    let mut l_result : JV := (<- JR.new "GDCurvePath_Track" #[])
    for jeach0 in (<- JR.elements (<- JR.getField (<- JR.call (<- JR.getField this "paths") "get_1" #[l_name]) "points")) do
        let mut l_point : JV := jeach0
        let _ := (<- JR.call l_result "add_2" #[(<- JR.mul l_x (<- JR.aget l_point (JV.int 0))), (<- JR.mul l_y (<- JR.aget l_point (JV.int 1)))])
        pure ()
    let _ := (<- JR.call (<- JR.getField this "paths") "put_2" #[l_name, l_result])
    pure JV.null


def m_assign_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_owner : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_repeat : JV := (JR.arg jargs 2)
    let _ := (<- JR.call (<- JR.getField this "motions") "put_2" #[l_owner, (<- JR.new "GDCurvePath_Motion" #[(<- JR.call (<- JR.getField this "paths") "get_1" #[l_name]), l_owner, l_repeat])])
    pure JV.null


def m_position_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_owner : JV := (JR.arg jargs 0)
    let mut l_offset : JV := (JR.asD (JR.arg jargs 1))
    if JR.truth (<- JR.call (<- JR.getField this "motions") "containsKey_1" #[l_owner]) then
        JR.setField (<- JR.call (<- JR.getField this "motions") "get_1" #[l_owner]) "offset" l_offset
        pure ()
    pure JV.null


def m_accelerate_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_owner : JV := (JR.arg jargs 0)
    let mut l_target : JV := (JR.asD (JR.arg jargs 1))
    let mut l_amount : JV := (JR.asD (JR.arg jargs 2))
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "motions") "containsKey_1" #[l_owner])) then
        return JV.null
    let mut l_motion : JV := (<- JR.call (<- JR.getField this "motions") "get_1" #[l_owner])
    JR.setField l_motion "target" l_target
    JR.setField l_motion "acceleration" (<- JR.callStatic "Math" "abs_1" #[l_amount])
    pure JV.null


def m_speed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_owner : JV := (JR.arg jargs 0)
    return (JR.asD (<- JR.cond (<- JR.call (<- JR.getField this "motions") "containsKey_1" #[l_owner]) (do pure (<- JR.getField (<- JR.call (<- JR.getField this "motions") "get_1" #[l_owner]) "speed")) (do pure (JV.int 0))))


def m_angle_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_owner : JV := (JR.arg jargs 0)
    return (JR.asD (<- JR.cond (<- JR.call (<- JR.getField this "motions") "containsKey_1" #[l_owner]) (do pure (<- JR.getField (<- JR.call (<- JR.getField this "motions") "get_1" #[l_owner]) "angle")) (do pure (JV.int 0))))


def m_step_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_delta : JV := (JR.asJ (JR.arg jargs 1))
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "motions") "containsKey_1" #[l_layer])) then
        return JV.null
    let mut l_motion : JV := (<- JR.call (<- JR.getField this "motions") "get_1" #[l_layer])
    let mut l_change : JV := (JR.asD (<- JR.div (<- JR.mul (<- JR.getField l_motion "acceleration") l_delta) (JV.double 1000.0)))
    JR.setField l_motion "speed" (JR.castLike (<- JR.getField l_motion "speed") (<- JR.add (<- JR.getField l_motion "speed") (<- JR.callStatic "Math" "max_2" #[(JR.neg l_change), (<- JR.callStatic "Math" "min_2" #[l_change, (<- JR.sub (<- JR.getField l_motion "target") (<- JR.getField l_motion "speed"))])])))
    let mut l_track : JV := (<- JR.getField l_motion "track")
    JR.setField l_motion "offset" (JR.castLike (<- JR.getField l_motion "offset") (<- JR.add (<- JR.getField l_motion "offset") (<- JR.div (<- JR.mul (<- JR.getField l_motion "speed") l_delta) (JV.double 1000.0))))
    if JR.truth (<- JR.getField l_motion "repeat") then
        JR.setField l_motion "offset" (JR.castLike (<- JR.getField l_motion "offset") (<- JR.sub (<- JR.getField l_motion "offset") (<- JR.mul (<- JR.callStatic "Math" "floor_1" #[(<- JR.div (<- JR.getField l_motion "offset") (<- JR.alen l_track))]) (JR.toD (<- JR.alen l_track)))))
        pure ()
    else
        JR.setField l_motion "offset" (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.callStatic "Math" "min_2" #[(<- JR.alen l_track), (<- JR.getField l_motion "offset")])])
        pure ()
    let mut l_high : JV := (JR.asI (<- JR.sub (<- JR.call (<- JR.getField l_track "points") "size_0" #[]) (JV.int 1)))
    let mut l_low : JV := (JR.asI (JV.int 0))
    repeat
        if !(JR.truth (<- JR.gt (<- JR.sub l_high l_low) (JV.int 1))) then break
        let mut l_middle : JV := (JR.asI (<- JR.div ((<- JR.add l_high l_low)) (JV.int 2)))
        if JR.truth (<- JR.lt (<- JR.aget (<- JR.call (<- JR.getField l_track "points") "get_1" #[l_middle]) (JV.int 2)) (<- JR.getField l_motion "offset")) then
            l_low := (JR.asI l_middle)
            pure ()
        else
            l_high := (JR.asI l_middle)
            pure ()
        pure ()
    let mut l_a : JV := (<- JR.call (<- JR.getField l_track "points") "get_1" #[l_low])
    let mut l_b : JV := (<- JR.call (<- JR.getField l_track "points") "get_1" #[l_high])
    let mut l_t : JV := (JR.asD (<- JR.div ((<- JR.sub (<- JR.getField l_motion "offset") (<- JR.aget l_a (JV.int 2)))) (<- JR.callStatic "Math" "max_2" #[(JV.double 0.000001), (<- JR.sub (<- JR.aget l_b (JV.int 2)) (<- JR.aget l_a (JV.int 2)))])))
    JR.setField l_motion "angle" (<- JR.add (<- JR.callStatic "Math" "toDegrees_1" #[(<- JR.callStatic "Math" "atan2_2" #[(<- JR.sub (<- JR.aget l_b (JV.int 1)) (<- JR.aget l_a (JV.int 1))), (<- JR.sub (<- JR.aget l_b (JV.int 0)) (<- JR.aget l_a (JV.int 0)))])]) (JR.toD ((<- JR.cond (<- JR.lt (<- JR.getField l_motion "speed") (JV.int 0)) (do pure (JV.int 180)) (do pure (JV.int 0))))))
    if JR.truth (<- JR.lt (<- JR.getField l_motion "angle") (JV.int 0)) then
        JR.setField l_motion "angle" (JR.castLike (<- JR.getField l_motion "angle") (<- JR.add (<- JR.getField l_motion "angle") (JV.int 360)))
        pure ()
    let _ := (<- JR.call (<- JR.getField l_layer "gdObject") "setX_1" #[(JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.add (<- JR.add (<- JR.getField l_motion "x") (<- JR.aget l_a (JV.int 0))) (<- JR.mul ((<- JR.sub (<- JR.aget l_b (JV.int 0)) (<- JR.aget l_a (JV.int 0)))) l_t))]))])
    let _ := (<- JR.call (<- JR.getField l_layer "gdObject") "setY_1" #[(JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.add (<- JR.add (<- JR.getField l_motion "y") (<- JR.aget l_a (JV.int 1))) (<- JR.mul ((<- JR.sub (<- JR.aget l_b (JV.int 1)) (<- JR.aget l_a (JV.int 1)))) l_t))]))])
    let _ := (<- JR.call l_layer "updatePosition_0" #[])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDCurvePath",
    javaName := "org.allbinary.game.canvas.GDCurvePath",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("paths", JV.null), ("motions", JV.null)],
    statics := #[],
    methods := #[
        ("create_2", #["String", "String"], false, m_create_2), 
        ("endpoint_2", #["String", "boolean"], false, m_endpoint_2), 
        ("scale_3", #["String", "double", "double"], false, m_scale_3), 
        ("assign_3", #["GDGameLayer", "String", "boolean"], false, m_assign_3), 
        ("position_2", #["GDGameLayer", "double"], false, m_position_2), 
        ("accelerate_3", #["GDGameLayer", "double", "double"], false, m_accelerate_3), 
        ("speed_1", #["GDGameLayer"], false, m_speed_1), 
        ("angle_1", #["GDGameLayer"], false, m_angle_1), 
        ("step_2", #["GDGameLayer", "long"], false, m_step_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDCurvePath


namespace jclass_GDCurvePath_Track

def jfields (this : JV) : JM JV := do
    JR.setField this "points" (<- JR.new "ArrayList" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_add_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asD (JR.arg jargs 0))
    let mut l_y : JV := (JR.asD (JR.arg jargs 1))
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "points") "isEmpty_0" #[])) then
        JR.setField this "length" (JR.asI (JR.toI (<- JR.add (<- JR.getField this "length") (<- JR.callStatic "Math" "hypot_2" #[(<- JR.sub l_x (<- JR.getField this "x")), (<- JR.sub l_y (<- JR.getField this "y"))]))))
        pure ()
    JR.setField this "x" (JR.asD l_x)
    JR.setField this "y" (JR.asD l_y)
    let _ := (<- JR.call (<- JR.getField this "points") "add_1" #[(<- JR.arrayOf "D" #[l_x, l_y, (JR.toD (<- JR.getField this "length"))])])
    pure JV.null


def m_cubic_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_a : JV := (JR.asD (JR.arg jargs 0))
    let mut l_b : JV := (JR.asD (JR.arg jargs 1))
    let mut l_c : JV := (JR.asD (JR.arg jargs 2))
    let mut l_d : JV := (JR.asD (JR.arg jargs 3))
    let mut l_e : JV := (JR.asD (JR.arg jargs 4))
    let mut l_f : JV := (JR.asD (JR.arg jargs 5))
    let mut l_startX : JV := (JR.asD (<- JR.getField this "x"))
    let mut l_startY : JV := (JR.asD (<- JR.getField this "y"))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 1))
        repeat
            if !(JR.truth (<- JR.le l_i (JV.int 48))) then break
            let mut l_t : JV := (JR.asD (<- JR.div (JR.toD l_i) (JV.double 48.0)))
            let mut l_u : JV := (JR.asD (<- JR.sub (JV.double 1.0) l_t))
            let _ := (<- JR.call this "add_2" #[(<- JR.add (<- JR.add (<- JR.add (<- JR.mul (<- JR.mul (<- JR.mul l_u l_u) l_u) l_startX) (<- JR.mul (<- JR.mul (<- JR.mul (<- JR.mul (JV.double 3.0) l_u) l_u) l_t) l_a)) (<- JR.mul (<- JR.mul (<- JR.mul (<- JR.mul (JV.double 3.0) l_u) l_t) l_t) l_c)) (<- JR.mul (<- JR.mul (<- JR.mul l_t l_t) l_t) l_e)), (<- JR.add (<- JR.add (<- JR.add (<- JR.mul (<- JR.mul (<- JR.mul l_u l_u) l_u) l_startY) (<- JR.mul (<- JR.mul (<- JR.mul (<- JR.mul (JV.double 3.0) l_u) l_u) l_t) l_b)) (<- JR.mul (<- JR.mul (<- JR.mul (<- JR.mul (JV.double 3.0) l_u) l_t) l_t) l_d)) (<- JR.mul (<- JR.mul (<- JR.mul l_t l_t) l_t) l_f))])
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    JR.setField this "cx" (JR.asD l_c)
    JR.setField this "cy" (JR.asD l_d)
    pure JV.null


def m_parse_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_svg : JV := (JR.arg jargs 0)
    let mut l_index : JV := (JR.asI (JV.int 0))
    let mut l_mode : JV := (JR.asC (JV.char 77))
    let mut l_values : JV := (<- JR.newArray "D" 1 #[(JV.int 6)])
    let mut l_count : JV := (JR.asI (JV.int 0))
    repeat
        if !(JR.truth (<- JR.lt l_index (<- JR.call l_svg "length_0" #[]))) then break
        let mut l_first : JV := (JR.asC (<- JR.call l_svg "charAt_1" #[l_index]))
        if JR.truth (<- JR.cor (<- JR.callStatic "Character" "isWhitespace_1" #[l_first]) (do pure (<- JR.eq l_first (JV.char 44)))) then
            l_index := (JR.inc l_index)
            continue
        if JR.truth (<- JR.callStatic "Character" "isLetter_1" #[l_first]) then
            l_mode := (JR.asC l_first)
            l_index := (JR.inc l_index)
            if JR.truth (<- JR.cor (<- JR.eq l_mode (JV.char 122)) (do pure (<- JR.eq l_mode (JV.char 90)))) then
                let _ := (<- JR.call this "add_2" #[(<- JR.aget (<- JR.call (<- JR.getField this "points") "get_1" #[(JV.int 0)]) (JV.int 0)), (<- JR.aget (<- JR.call (<- JR.getField this "points") "get_1" #[(JV.int 0)]) (JV.int 1))])
                pure ()
            continue
        let mut l_start : JV := (JR.asI l_index)
        if JR.truth (<- JR.cor (<- JR.eq l_first (JV.char 45)) (do pure (<- JR.eq l_first (JV.char 43)))) then
            l_index := (JR.inc l_index)
            pure ()
        repeat
            if !(JR.truth (<- JR.cand (<- JR.lt l_index (<- JR.call l_svg "length_0" #[])) (do pure (<- JR.callStatic "Character" "isDigit_1" #[(<- JR.call l_svg "charAt_1" #[l_index])])))) then break
            l_index := (JR.inc l_index)
            pure ()
        if JR.truth (<- JR.cand (<- JR.lt l_index (<- JR.call l_svg "length_0" #[])) (do pure (<- JR.eq (<- JR.call l_svg "charAt_1" #[l_index]) (JV.char 46)))) then
            l_index := (JR.inc l_index)
            repeat
                if !(JR.truth (<- JR.cand (<- JR.lt l_index (<- JR.call l_svg "length_0" #[])) (do pure (<- JR.callStatic "Character" "isDigit_1" #[(<- JR.call l_svg "charAt_1" #[l_index])])))) then break
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        let mut l_base : JV := (JR.asD (<- JR.cond (<- JR.callStatic "Character" "isLowerCase_1" #[l_mode]) (do pure ((<- JR.cond (<- JR.eq (<- JR.rem l_count (JV.int 2)) (JV.int 0)) (do pure (<- JR.getField this "x")) (do pure (<- JR.getField this "y"))))) (do pure (JV.int 0))))
        let jtemp1 : JV := l_count
        l_count := (JR.inc jtemp1)
        JR.aset l_values jtemp1 (JR.asD (<- JR.add l_base (<- JR.callStatic "Double" "parseDouble_1" #[(<- JR.call l_svg "substring_2" #[l_start, l_index])])))
        let jsw0 : JV := (<- JR.callStatic "Character" "toUpperCase_1" #[l_mode])
        let mut jfall0 := false
        repeat
            if jfall0 || JR.caseOf jsw0 #[(JV.char 77)] then
                jfall0 := true
                pure ()
            if jfall0 || JR.caseOf jsw0 #[(JV.char 76)] then
                jfall0 := true
                if JR.truth (<- JR.eq l_count (JV.int 2)) then
                    let _ := (<- JR.call this "add_2" #[(<- JR.aget l_values (JV.int 0)), (<- JR.aget l_values (JV.int 1))])
                    l_count := (JR.asI (JV.int 0))
                    pure ()
                break
            if jfall0 || JR.caseOf jsw0 #[(JV.char 67)] then
                jfall0 := true
                if JR.truth (<- JR.eq l_count (JV.int 6)) then
                    let _ := (<- JR.call this "cubic_6" #[(<- JR.aget l_values (JV.int 0)), (<- JR.aget l_values (JV.int 1)), (<- JR.aget l_values (JV.int 2)), (<- JR.aget l_values (JV.int 3)), (<- JR.aget l_values (JV.int 4)), (<- JR.aget l_values (JV.int 5))])
                    l_count := (JR.asI (JV.int 0))
                    pure ()
                break
            if jfall0 || JR.caseOf jsw0 #[(JV.char 83)] then
                jfall0 := true
                if JR.truth (<- JR.eq l_count (JV.int 4)) then
                    let _ := (<- JR.call this "cubic_6" #[(<- JR.sub (<- JR.mul (JV.double 2.0) (<- JR.getField this "x")) (<- JR.getField this "cx")), (<- JR.sub (<- JR.mul (JV.double 2.0) (<- JR.getField this "y")) (<- JR.getField this "cy")), (<- JR.aget l_values (JV.int 0)), (<- JR.aget l_values (JV.int 1)), (<- JR.aget l_values (JV.int 2)), (<- JR.aget l_values (JV.int 3))])
                    l_count := (JR.asI (JV.int 0))
                    pure ()
                break
            if jfall0 || !(JR.caseOf jsw0 #[(JV.char 77), (JV.char 76), (JV.char 67), (JV.char 83)]) then
                jfall0 := true
                throw (<- JR.new "IllegalArgumentException" #[(<- JR.concat (JV.str "Unsupported SVG command ") l_mode)])
            break
        pure ()
    if JR.truth (<- JR.cor (<- JR.ne l_count (JV.int 0)) (do pure (<- JR.eq (<- JR.getField this "length") (JV.int 0)))) then
        throw (<- JR.new "IllegalArgumentException" #[(JV.str "Incomplete SVG path")])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDCurvePath_Track",
    javaName := "org.allbinary.game.canvas.GDCurvePath$Track",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("points", JV.null), ("length", (JV.double 0.0)), ("x", (JV.double 0.0)), ("y", (JV.double 0.0)), ("cx", (JV.double 0.0)), ("cy", (JV.double 0.0))],
    statics := #[],
    methods := #[
        ("add_2", #["double", "double"], false, m_add_2), 
        ("cubic_6", #["double", "double", "double", "double", "double", "double"], false, m_cubic_6), 
        ("parse_1", #["String"], false, m_parse_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDCurvePath_Track


namespace jclass_GDCurvePath_Motion

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_track : JV := (JR.arg jargs 0)
    let mut l_layer : JV := (JR.arg jargs 1)
    let mut l_repeat : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "track" l_track
    JR.setField this "x" (JR.asD (<- JR.sub (<- JR.call l_layer "getXP_0" #[]) (<- JR.aget (<- JR.call (<- JR.getField l_track "points") "get_1" #[(JV.int 0)]) (JV.int 0))))
    JR.setField this "y" (JR.asD (<- JR.sub (<- JR.call l_layer "getYP_0" #[]) (<- JR.aget (<- JR.call (<- JR.getField l_track "points") "get_1" #[(JV.int 0)]) (JV.int 1))))
    JR.setField this "repeat" l_repeat
    pure this

initialize JR.registerClass {
    name := "GDCurvePath_Motion",
    javaName := "org.allbinary.game.canvas.GDCurvePath$Motion",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("track", JV.null), ("x", (JV.double 0.0)), ("y", (JV.double 0.0)), ("repeat", (JV.bool false)), ("speed", (JV.double 0.0)), ("target", (JV.double 0.0)), ("acceleration", (JV.double 0.0)), ("offset", (JV.double 0.0)), ("angle", (JV.double 0.0))],
    statics := #[],
    methods := #[
        ("jinit_3", #["Track", "GDGameLayer", "boolean"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDCurvePath_Motion


