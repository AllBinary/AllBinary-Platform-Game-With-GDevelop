-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDScrollView

def jfields (this : JV) : JM JV := do
    JR.setField this "pixels" (<- JR.newArray "I" 1 #[(JV.int 0)])
    JR.setField this "view" (<- JR.newArray "I" 1 #[(JV.int 0)])
    JR.setField this "pointer" (JR.asI (JV.int (-1)))
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDScrollView" "EMPTY" (<- JR.new "GDScrollView" #[])
    pure JV.null


def m_position_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "offset"))


def m_range_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "limit"))


def m_thumbY_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_position : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI (<- JR.cond (<- JR.eq (<- JR.getField this "limit") (JV.int 0)) (do pure (JV.int 0)) (do pure (<- JR.callStatic "Math" "round_1" #[(<- JR.div (<- JR.mul (JR.toF l_position) (JR.toF ((<- JR.sub (<- JR.getField this "height") (<- JR.getField this "thumb"))))) (JR.toF (<- JR.getField this "limit")))]))))


def m_drag_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.asI (JR.arg jargs 0))
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_currentY : JV := (JR.asI (JR.arg jargs 3))
    let mut l_released : JV := (JR.arg jargs 4)
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.getField this "limit") (JV.int 0)) (do pure (<- JR.lt l_x (JV.int 0)))) (do pure (<- JR.lt l_y (JV.int 0)))) (do pure (<- JR.ge l_x (<- JR.getField this "width")))) (do pure (<- JR.ge l_y (<- JR.getField this "height")))) then
        return JV.null
    if JR.truth (<- JR.eq (<- JR.getField this "pointer") (JV.int (-1))) then
        JR.setField this "pointer" (JR.asI l_id)
        JR.setField this "initial" (JR.asI (<- JR.getField this "offset"))
        JR.setField this "start" (JR.asI l_y)
        JR.setField this "thumbDrag" (<- JR.cand (<- JR.gt (<- JR.getField this "track") (JV.int 0)) (do pure (<- JR.ge l_x (<- JR.sub (<- JR.getField this "width") (<- JR.getField this "track")))))
        let mut l_top : JV := (JR.asI (<- JR.call this "thumbY_1" #[(<- JR.getField this "offset")]))
        JR.setField this "page" (<- JR.cand (<- JR.getField this "thumbDrag") (do pure ((<- JR.cor (<- JR.lt l_y l_top) (do pure (<- JR.ge l_y (<- JR.add l_top (<- JR.getField this "thumb"))))))))
        pure ()
    if JR.truth (<- JR.ne (<- JR.getField this "pointer") l_id) then
        return JV.null
    if JR.truth (<- JR.getField this "page") then
        if JR.truth l_released then
            JR.setField this "offset" (JR.asI (<- JR.cond (<- JR.lt l_currentY (<- JR.call this "thumbY_1" #[(<- JR.getField this "initial")])) (do pure (JV.int 0)) (do pure (<- JR.getField this "limit"))))
            pure ()
        pure ()
    else
        let mut l_delta : JV := (JR.asI (<- JR.sub l_currentY (<- JR.getField this "start")))
        let mut l_change : JV := (JR.asI (<- JR.cond (<- JR.getField this "thumbDrag") (do pure (<- JR.callStatic "Math" "round_1" #[(<- JR.div (<- JR.mul (JR.toF l_delta) (JR.toF (<- JR.getField this "limit"))) (<- JR.callStatic "Math" "max_2" #[(JV.int 1), (<- JR.sub (<- JR.getField this "height") (<- JR.getField this "thumb"))]))])) (do pure (JR.neg l_delta))))
        JR.setField this "offset" (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.callStatic "Math" "min_2" #[(<- JR.getField this "limit"), (<- JR.add (<- JR.getField this "initial") l_change)])]))
        pure ()
    if JR.truth l_released then
        JR.setField this "pointer" (JR.asI (JV.int (-1)))
        pure ()
    pure JV.null


def m_end_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "pointer" (JR.asI (JV.int (-1)))
    pure JV.null


def m_paint_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_position : JV := (JR.asI (<- JR.getField this "offset"))
    let mut l_top : JV := (JR.asI (<- JR.call this "thumbY_1" #[l_position]))
    let mut l_textWidth : JV := (JR.asI (<- JR.sub (<- JR.getField this "width") (<- JR.getField this "track")))
    if true then
        let mut l_row : JV := (JR.asI (JV.int 0))
        let mut jfor0 := true
        repeat
            if !jfor0 then
                l_row := (JR.inc l_row)
                pure ()
            jfor0 := false
            if !(JR.truth (<- JR.lt l_row (<- JR.getField this "height"))) then break
            let mut l_dest : JV := (JR.asI (<- JR.mul l_row (<- JR.getField this "width")))
            let _ := (<- JR.callStatic "System" "arraycopy_5" #[(<- JR.getField this "pixels"), (<- JR.mul ((<- JR.add l_position l_row)) (<- JR.getField this "stride")), (<- JR.getField this "view"), l_dest, l_textWidth])
            if JR.truth (<- JR.eq (<- JR.getField this "track") (JV.int 0)) then
                continue
            let _ := (<- JR.callStatic "System" "arraycopy_5" #[(<- JR.getField this "pixels"), (<- JR.add (<- JR.mul l_row (<- JR.getField this "stride")) l_textWidth), (<- JR.getField this "view"), (<- JR.add l_dest l_textWidth), (<- JR.getField this "track")])
            if JR.truth (<- JR.cand (<- JR.ge l_row l_top) (do pure (<- JR.lt l_row (<- JR.add l_top (<- JR.getField this "thumb"))))) then
                let mut l_start : JV := (JR.asI (<- JR.add (<- JR.mul ((<- JR.sub l_row l_top)) (<- JR.getField this "stride")) (<- JR.getField this "width")))
                if true then
                    let mut l_col : JV := (JR.asI (JV.int 0))
                    repeat
                        if !(JR.truth (<- JR.lt l_col (<- JR.getField this "track"))) then break
                        let mut l_color : JV := (JR.asI (<- JR.aget (<- JR.getField this "pixels") (<- JR.add l_start l_col)))
                        if JR.truth (<- JR.gt ((<- JR.ushr l_color (JV.int 24))) (JV.int 127)) then
                            JR.aset (<- JR.getField this "view") (<- JR.add (<- JR.add l_dest l_textWidth) l_col) (JR.asI l_color)
                            pure ()
                        l_col := (JR.inc l_col)
                        pure ()
                    pure ()
                pure ()
            pure ()
        pure ()
    let _ := (<- JR.call l_graphics "drawRGB_8" #[(<- JR.getField this "view"), (JV.int 0), (<- JR.getField this "width"), l_x, l_y, (<- JR.getField this "width"), (<- JR.getField this "height"), (JV.bool true)])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this


def jinit_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_asset : JV := (JR.arg jargs 0)
    let mut l_width : JV := (JR.asI (JR.arg jargs 1))
    let mut l_height : JV := (JR.asI (JR.arg jargs 2))
    let mut l_track : JV := (JR.asI (JR.arg jargs 3))
    let mut l_thumb : JV := (JR.asI (JR.arg jargs 4))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let mut l_atlas : JV := (<- JR.callStatic "GDWorldImage" "load_1" #[l_asset])
    JR.setField this "width" (JR.asI l_width)
    JR.setField this "height" (JR.asI l_height)
    JR.setField this "track" (JR.asI l_track)
    JR.setField this "thumb" (JR.asI l_thumb)
    JR.setField this "stride" (JR.asI (<- JR.call l_atlas "getWidth_0" #[]))
    JR.setField this "limit" (JR.asI (<- JR.sub (<- JR.call l_atlas "getHeight_0" #[]) l_height))
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.lt (<- JR.getField this "limit") (JV.int 0)) (do pure (<- JR.lt (<- JR.getField this "stride") (<- JR.add l_width l_track)))) (do pure (<- JR.gt l_thumb l_height))) then
        throw (<- JR.new "IllegalArgumentException" #[l_asset])
    JR.setField this "pixels" (<- JR.newArray "I" 1 #[(<- JR.mul (<- JR.getField this "stride") (<- JR.call l_atlas "getHeight_0" #[]))])
    JR.setField this "view" (<- JR.newArray "I" 1 #[(<- JR.mul l_width l_height)])
    let _ := (<- JR.call l_atlas "getRGB_7" #[(<- JR.getField this "pixels"), (JV.int 0), (<- JR.getField this "stride"), (JV.int 0), (JV.int 0), (<- JR.getField this "stride"), (<- JR.call l_atlas "getHeight_0" #[])])
    pure this

initialize JR.registerClass {
    name := "GDScrollView",
    javaName := "org.allbinary.game.layer.GDScrollView",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("width", (JV.int 0)), ("height", (JV.int 0)), ("track", (JV.int 0)), ("thumb", (JV.int 0)), ("stride", (JV.int 0)), ("limit", (JV.int 0)), ("pixels", JV.null), ("view", JV.null), ("pointer", (JV.int 0)), ("start", (JV.int 0)), ("initial", (JV.int 0)), ("thumbDrag", (JV.bool false)), ("page", (JV.bool false)), ("offset", (JV.int 0))],
    statics := #[("EMPTY", JV.null)],
    methods := #[
        ("position_0", #[], false, m_position_0), 
        ("range_0", #[], false, m_range_0), 
        ("thumbY_1", #["int"], false, m_thumbY_1), 
        ("drag_5", #["int", "int", "int", "int", "boolean"], false, m_drag_5), 
        ("end_0", #[], false, m_end_0), 
        ("paint_3", #["Graphics", "int", "int"], false, m_paint_3), 
        ("jinit_0", #[], false, jinit_0), 
        ("jinit_5", #["String", "int", "int", "int", "int"], false, jinit_5)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDScrollView


