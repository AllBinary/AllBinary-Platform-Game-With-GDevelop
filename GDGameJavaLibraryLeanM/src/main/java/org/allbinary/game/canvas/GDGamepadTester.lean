-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDGamepadTester

def jfields (this : JV) : JM JV := do
    JR.setField this "controls" (<- JR.new "ArrayList" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDGamepadTester" "NONE" (<- JR.newArray "L" 1 #[(JV.int 0)])
    pure JV.null


def m_connected_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.not (<- JR.call (<- JR.call (<- JR.getField this "state") "gamepadType_1" #[(<- JR.getField this "player")]) "isEmpty_0" #[]))


def m_direction_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.call (<- JR.getField this "state") "buttonHeld_2" #[(<- JR.getField this "player"), (JV.str "Right")]) then
        return (JV.str "Right")
    if JR.truth (<- JR.call (<- JR.getField this "state") "buttonHeld_2" #[(<- JR.getField this "player"), (JV.str "Left")]) then
        return (JV.str "Left")
    if JR.truth (<- JR.call (<- JR.getField this "state") "buttonHeld_2" #[(<- JR.getField this "player"), (JV.str "Down")]) then
        return (JV.str "Down")
    if JR.truth (<- JR.call (<- JR.getField this "state") "buttonHeld_2" #[(<- JR.getField this "player"), (JV.str "Up")]) then
        return (JV.str "Up")
    return (JV.str "Default")


def m_offset_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_right : JV := (JR.arg jargs 0)
    let mut l_vertical : JV := (JR.arg jargs 1)
    return (JR.asI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (JR.toF (<- JR.getStatic "GDGamepadTester" "TRAVEL")) (<- JR.call (<- JR.getField this "state") "axisValue_3" #[(<- JR.getField this "player"), (<- JR.cond l_right (do pure (JV.str "Right")) (do pure (JV.str "Left"))), (<- JR.cond l_vertical (do pure (JV.str "Vertical")) (do pure (JV.str "Horizontal")))]))]))


def m_draw_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_control : JV := (JR.arg jargs 1)
    let mut l_left : JV := (JR.asI (JR.arg jargs 2))
    let mut l_top : JV := (JR.asI (JR.arg jargs 3))
    let mut l_scale : JV := (JR.asD (JR.arg jargs 4))
    let mut l_alpha : JV := (JR.asI (JR.arg jargs 5))
    let mut l_direction : JV := (JR.arg jargs 6)
    if JR.truth (<- JR.cand (<- JR.call (JV.str "Dpad") "equals_1" #[(<- JR.getField l_control "name")]) (do pure (JR.not (<- JR.call l_direction "equals_1" #[(<- JR.getField l_control "frame")])))) then
        return JV.null
    let mut l_down : JV := (<- JR.call (<- JR.getField this "state") "buttonHeld_2" #[(<- JR.getField this "player"), (<- JR.getField l_control "button")])
    let mut l_x : JV := (JR.asI (<- JR.getField l_control "x"))
    let mut l_y : JV := (JR.asI (<- JR.getField l_control "y"))
    let mut l_w : JV := (JR.asI (<- JR.getStatic "GDGamepadTester" "CELL"))
    let mut l_h : JV := (JR.asI (<- JR.getStatic "GDGamepadTester" "CELL"))
    if JR.truth (<- JR.call (JV.str "Cursor") "equals_1" #[(<- JR.getField l_control "frame")]) then
        let mut l_right : JV := (<- JR.call (JV.str "RightStick") "equals_1" #[(<- JR.getField l_control "name")])
        l_w := (JR.asI (<- JR.getStatic "GDGamepadTester" "MARKER"))
        l_h := (JR.asI (<- JR.getStatic "GDGamepadTester" "MARKER"))
        l_x := (JR.castLike l_x (<- JR.add l_x (<- JR.add (<- JR.div ((<- JR.sub (<- JR.getStatic "GDGamepadTester" "CELL") l_w)) (JV.int 2)) (<- JR.call this "offset_2" #[l_right, (JV.bool false)]))))
        l_y := (JR.castLike l_y (<- JR.add l_y (<- JR.add (<- JR.div ((<- JR.sub (<- JR.getStatic "GDGamepadTester" "CELL") l_h)) (JV.int 2)) (<- JR.call this "offset_2" #[l_right, (JV.bool true)]))))
        pure ()
    else
        if JR.truth (<- JR.call (JV.str "Bar") "equals_1" #[(<- JR.getField l_control "frame")]) then
            if JR.truth (JR.not l_down) then
                return JV.null
            l_x := (JR.castLike l_x (<- JR.add l_x (JV.int 14)))
            l_y := (JR.castLike l_y (<- JR.add l_y (JV.int 90)))
            l_w := (JR.asI (JV.int 72))
            l_h := (JR.asI (JV.int 6))
            pure ()
    let mut l_screenX : JV := (JR.asI (<- JR.add l_left (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (JR.toD l_x) l_scale)]))))
    let mut l_screenY : JV := (JR.asI (<- JR.add l_top (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (JR.toD l_y) l_scale)]))))
    let mut l_screenW : JV := (JR.asI (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (JR.toD l_w) l_scale)])))
    let mut l_screenH : JV := (JR.asI (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (JR.toD l_h) l_scale)])))
    if JR.truth (<- JR.cand l_down (do pure (JR.not (<- JR.call (JV.str "Bar") "equals_1" #[(<- JR.getField l_control "frame")])))) then
        let _ := (<- JR.call l_graphics "setColor_1" #[(JV.int (JR.wrapI 0xfff7bd53))])
        let _ := (<- JR.call l_graphics "fillRect_4" #[l_screenX, l_screenY, l_screenW, l_screenH])
        pure ()
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.eq l_alpha (JV.int 255)) (do pure (<- JR.eq l_screenW (<- JR.call (<- JR.call (<- JR.getField l_control "image") "getSource_0" #[]) "getWidth_0" #[])))) (do pure (<- JR.eq l_screenH (<- JR.call (<- JR.call (<- JR.getField l_control "image") "getSource_0" #[]) "getHeight_0" #[])))) then
        let _ := (<- JR.call l_graphics "drawImage_4" #[(<- JR.call (<- JR.getField l_control "image") "getSource_0" #[]), l_screenX, l_screenY, (<- JR.bor (<- JR.getStatic "Graphics" "LEFT") (<- JR.getStatic "Graphics" "TOP"))])
        pure ()
    else
        let _ := (<- JR.call (<- JR.getField l_control "image") "draw_7" #[l_graphics, l_screenX, l_screenY, (JV.int 0), l_screenW, l_screenH, (<- JR.bor (<- JR.shl l_alpha (JV.int 24)) (<- JR.getStatic "GDGamepadTester" "WHITE"))])
        pure ()
    pure JV.null


def m_paint_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_layer : JV := (JR.arg jargs 1)
    let mut l_x : JV := (JR.asI (JR.arg jargs 2))
    let mut l_y : JV := (JR.asI (JR.arg jargs 3))
    let mut l_alpha : JV := (JR.asI (JR.toI (<- JR.getField (<- JR.getField l_layer "gdObject") "opacity")))
    if JR.truth (<- JR.le l_alpha (JV.int 0)) then
        return JV.null
    let mut l_availableWidth : JV := (JR.asI (<- JR.call l_graphics "getClipWidth_0" #[]))
    let mut l_availableHeight : JV := (JR.asI (<- JR.call l_graphics "getClipHeight_0" #[]))
    let mut l_scale : JV := (JR.asD (<- JR.cond (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.gt (<- JR.getField this "sceneWidth") (JV.int 0)) (do pure (<- JR.gt (<- JR.getField this "sceneHeight") (JV.int 0)))) (do pure (<- JR.gt l_availableWidth (JV.int 0)))) (do pure (<- JR.gt l_availableHeight (JV.int 0)))) (do pure (<- JR.callStatic "Math" "min_2" #[(JV.double 1.0), (<- JR.callStatic "Math" "min_2" #[(<- JR.div (JR.toD l_availableWidth) (JR.toD (<- JR.getField this "sceneWidth"))), (<- JR.div (JR.toD l_availableHeight) (JR.toD (<- JR.getField this "sceneHeight")))])])) (do pure (JV.int 1))))
    let mut l_left : JV := (JR.asI (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (JR.toD l_x) l_scale)])))
    let mut l_top : JV := (JR.asI (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (JR.toD l_y) l_scale)])))
    let mut l_oldColor : JV := (JR.asI (<- JR.call l_graphics "getColor_0" #[]))
    let mut l_oldFont : JV := (<- JR.call l_graphics "getFont_0" #[])
    try
        let mut l_online : JV := (<- JR.call this "connected_0" #[])
        let _ := (<- JR.call l_graphics "setColor_1" #[(<- JR.cond l_online (do pure (JV.int (JR.wrapI 0xff404040))) (do pure (JV.int (JR.wrapI 0xff292929))))])
        let _ := (<- JR.call l_graphics "fillRect_4" #[l_left, l_top, (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (JR.toD (<- JR.getField this "width")) l_scale)])), (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (JR.toD (<- JR.getField this "height")) l_scale)]))])
        let mut l_direction : JV := (<- JR.call this "direction_0" #[])
        for jeach1 in (<- JR.elements (<- JR.getField this "controls")) do
            let mut l_control : JV := jeach1
            let _ := (<- JR.call this "draw_7" #[l_graphics, l_control, l_left, l_top, l_scale, l_alpha, l_direction])
            pure ()
        let mut l_center : JV := (JR.asI (<- JR.add l_left (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (JV.double 65.0) l_scale)]))))
        let _ := (<- JR.call l_graphics "setColor_1" #[(<- JR.cond l_online (do pure (JV.int (JR.wrapI 0xffe4e4e4))) (do pure (JV.int (JR.wrapI 0xff989898))))])
        let _ := (<- JR.call l_graphics "setFont_1" #[(<- JR.callStatic "J_javax_microedition_lcdui_Font" "getFont_3" #[(<- JR.getStatic "J_javax_microedition_lcdui_Font" "FACE_SYSTEM"), (<- JR.getStatic "J_javax_microedition_lcdui_Font" "STYLE_BOLD"), (<- JR.callStatic "Math" "max_2" #[(JV.int 12), (JR.toI ((<- JR.mul (JV.double 46.0) l_scale)))])])])
        let _ := (<- JR.call l_graphics "drawString_4" #[(<- JR.concat (JV.str "P") (<- JR.getField this "player")), l_center, (<- JR.add l_top (JR.toI ((<- JR.mul (JV.double 53.0) l_scale)))), (<- JR.bor (<- JR.getStatic "Graphics" "HCENTER") (<- JR.getStatic "Graphics" "TOP"))])
        let _ := (<- JR.call l_graphics "setFont_1" #[(<- JR.callStatic "J_javax_microedition_lcdui_Font" "getFont_3" #[(<- JR.getStatic "J_javax_microedition_lcdui_Font" "FACE_SYSTEM"), (<- JR.getStatic "J_javax_microedition_lcdui_Font" "STYLE_PLAIN"), (<- JR.callStatic "Math" "max_2" #[(JV.int 9), (JR.toI ((<- JR.mul (JV.double 16.0) l_scale)))])])])
        let _ := (<- JR.call l_graphics "drawString_4" #[(<- JR.cond l_online (do pure (JV.str "Connected")) (do pure (JV.str "Disconnected"))), l_center, (<- JR.add l_top (JR.toI ((<- JR.mul (JV.double 123.0) l_scale)))), (<- JR.bor (<- JR.getStatic "Graphics" "HCENTER") (<- JR.getStatic "Graphics" "TOP"))])
        pure ()
    finally
        let _ := (<- JR.call l_graphics "setFont_1" #[l_oldFont])
        let _ := (<- JR.call l_graphics "setColor_1" #[l_oldColor])
        pure ()
    pure JV.null


def jinit_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_state : JV := (JR.arg jargs 0)
    let mut l_player : JV := (JR.asI (JR.arg jargs 1))
    let mut l_specs : JV := (JR.arg jargs 2)
    let mut l_width : JV := (JR.asI (JR.arg jargs 3))
    let mut l_height : JV := (JR.asI (JR.arg jargs 4))
    let mut l_sceneWidth : JV := (JR.asI (JR.arg jargs 5))
    let mut l_sceneHeight : JV := (JR.asI (JR.arg jargs 6))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "state" l_state
    JR.setField this "player" (JR.asI l_player)
    JR.setField this "width" (JR.asI l_width)
    JR.setField this "height" (JR.asI l_height)
    JR.setField this "sceneWidth" (JR.asI l_sceneWidth)
    JR.setField this "sceneHeight" (JR.asI l_sceneHeight)
    for jeach0 in (<- JR.elements l_specs) do
        let mut l_spec : JV := jeach0
        if JR.truth (<- JR.cand (<- JR.eq (<- JR.alen l_spec) (JV.int 5)) (do pure (JR.not (<- JR.call (<- JR.aget l_spec (JV.int 2)) "isEmpty_0" #[])))) then
            let _ := (<- JR.call (<- JR.getField this "controls") "add_1" #[(<- JR.new "GDGamepadTester_Control" #[l_state, l_spec])])
            pure ()
        pure ()
    pure this

initialize JR.registerClass {
    name := "GDGamepadTester",
    javaName := "org.allbinary.game.canvas.GDGamepadTester",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("state", JV.null), ("controls", JV.null), ("sceneWidth", (JV.int 0)), ("sceneHeight", (JV.int 0)), ("width", (JV.int 0)), ("height", (JV.int 0)), ("player", (JV.int 0))],
    statics := #[("NONE", JV.null), ("CELL", (JR.asI (JV.int 100))), ("MARKER", (JR.asI (JV.int 16))), ("TRAVEL", (JR.asI (JV.int 34))), ("WHITE", (JR.asI (JV.int (JR.wrapI 0xffffff))))],
    methods := #[
        ("connected_0", #[], false, m_connected_0), 
        ("direction_0", #[], false, m_direction_0), 
        ("offset_2", #["boolean", "boolean"], false, m_offset_2), 
        ("draw_7", #["Graphics", "Control", "int", "int", "double", "int", "String"], false, m_draw_7), 
        ("paint_4", #["Graphics", "GDGameLayer", "int", "int"], false, m_paint_4), 
        ("jinit_7", #["GDInstructionState", "int", "StringArrArr", "int", "int", "int", "int"], false, jinit_7)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDGamepadTester


namespace jclass_GDGamepadTester_Control

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_state : JV := (JR.arg jargs 0)
    let mut l_spec : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "name" (<- JR.aget l_spec (JV.int 0))
    JR.setField this "frame" (<- JR.aget l_spec (JV.int 1))
    JR.setField this "image" (<- JR.aget (<- JR.call l_state "worldImage_1" #[(<- JR.aget l_spec (JV.int 2))]) (JV.int 0))
    JR.setField this "x" (JR.asI (JR.toI (<- JR.callStatic "Double" "parseDouble_1" #[(<- JR.aget l_spec (JV.int 3))])))
    JR.setField this "y" (JR.asI (JR.toI (<- JR.callStatic "Double" "parseDouble_1" #[(<- JR.aget l_spec (JV.int 4))])))
    if JR.truth (<- JR.call (<- JR.getField this "name") "endsWith_1" #[(JV.str "_Button")]) then
        JR.setField this "button" (<- JR.call (<- JR.getField this "name") "substring_2" #[(JV.int 0), (<- JR.sub (<- JR.call (<- JR.getField this "name") "length_0" #[]) (JV.int 7))])
        pure ()
    else
        if JR.truth (<- JR.call (JV.str "LeftTrigger") "equals_1" #[(<- JR.getField this "name")]) then
            JR.setField this "button" (JV.str "LT")
            pure ()
        else
            if JR.truth (<- JR.call (JV.str "RightTrigger") "equals_1" #[(<- JR.getField this "name")]) then
                JR.setField this "button" (JV.str "RT")
                pure ()
            else
                JR.setField this "button" (<- JR.getField this "name")
                pure ()
    pure this

initialize JR.registerClass {
    name := "GDGamepadTester_Control",
    javaName := "org.allbinary.game.canvas.GDGamepadTester$Control",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("name", JV.null), ("frame", JV.null), ("button", JV.null), ("x", (JV.int 0)), ("y", (JV.int 0)), ("image", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_2", #["GDInstructionState", "StringArr"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDGamepadTester_Control


