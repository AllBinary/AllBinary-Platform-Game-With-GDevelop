-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDLevelSelector

def jfields (this : JV) : JM JV := do
    JR.setField this "stars" (<- JR.newArray "L" 1 #[(JV.int 0)])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDLevelSelector" "NONE" (<- JR.new "GDLevelSelector" #[])
    pure JV.null


def m_setStars_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_values : JV := (JR.arg jargs 0)
    JR.setField this "stars" l_values
    pure JV.null


def m_goToLevel_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_level : JV := (JR.asI (JR.arg jargs 0))
    if JR.truth (<- JR.gt (<- JR.getField this "slots") (JV.int 0)) then
        JR.setField this "page" (JR.asI (<- JR.div (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.sub (<- JR.callStatic "Math" "min_2" #[l_level, (<- JR.getField this "total")]) (JV.int 1))]) (<- JR.getField this "slots")))
        pure ()
    pure JV.null


def m_click_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        let mut jfor0 := true
        repeat
            if !jfor0 then
                l_i := (JR.inc l_i)
                pure ()
            jfor0 := false
            if !(JR.truth (<- JR.lt l_i (<- JR.add (<- JR.getField this "slots") (JV.int 2)))) then break
            let mut l_dx : JV := (JR.asI (<- JR.sub l_x (<- JR.aget (<- JR.getField this "positions") (<- JR.mul l_i (JV.int 2)))))
            let mut l_dy : JV := (JR.asI (<- JR.sub l_y (<- JR.aget (<- JR.getField this "positions") (<- JR.add (<- JR.mul l_i (JV.int 2)) (JV.int 1)))))
            let mut l_size : JV := (JR.asI (<- JR.cond (<- JR.lt l_i (<- JR.getField this "slots")) (do pure (JV.int 96)) (do pure (JV.int 64))))
            if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.lt l_dx (JV.int 0)) (do pure (<- JR.lt l_dy (JV.int 0)))) (do pure (<- JR.ge l_dx l_size))) (do pure (<- JR.ge l_dy l_size))) then
                continue
            if JR.truth (<- JR.eq l_i (<- JR.getField this "slots")) then
                JR.setField this "page" (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.sub (<- JR.getField this "page") (JV.int 1))]))
                pure ()
            else
                if JR.truth (<- JR.gt l_i (<- JR.getField this "slots")) then
                    if JR.truth (<- JR.lt (<- JR.mul ((<- JR.add (<- JR.getField this "page") (JV.int 1))) (<- JR.getField this "slots")) (<- JR.getField this "total")) then
                        JR.setField this "page" (JR.inc (<- JR.getField this "page"))
                        pure ()
                    pure ()
                else
                    let mut l_level : JV := (JR.asI (<- JR.add (<- JR.add (<- JR.mul (<- JR.getField this "page") (<- JR.getField this "slots")) l_i) (JV.int 1)))
                    if JR.truth (<- JR.cand (<- JR.le l_level (<- JR.getField this "unlocked")) (do pure (<- JR.le l_level (<- JR.getField this "total")))) then
                        JR.setField this "chosen" (JR.asI l_level)
                        pure ()
                    pure ()
            return JV.null
        pure ()
    pure JV.null


def m_region_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_index : JV := (JR.asI (JR.arg jargs 1))
    let mut l_width : JV := (JR.asI (JR.arg jargs 2))
    let mut l_height : JV := (JR.asI (JR.arg jargs 3))
    let mut l_x : JV := (JR.asI (JR.arg jargs 4))
    let mut l_y : JV := (JR.asI (JR.arg jargs 5))
    let _ := (<- JR.call l_graphics "drawRegion_9" #[(<- JR.aget (<- JR.getField this "atlas") (JV.int 0)), (<- JR.mul (<- JR.rem l_index (JV.int 10)) (JV.int 96)), (<- JR.mul (<- JR.div l_index (JV.int 10)) (JV.int 96)), l_width, l_height, (JV.int 0), l_x, l_y, (<- JR.bor (<- JR.getStatic "Graphics" "TOP") (<- JR.getStatic "Graphics" "LEFT"))])
    pure JV.null


def m_paint_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i (<- JR.getField this "slots"))) then break
            let mut l_level : JV := (JR.asI (<- JR.add (<- JR.add (<- JR.mul (<- JR.getField this "page") (<- JR.getField this "slots")) l_i) (JV.int 1)))
            if JR.truth (<- JR.gt l_level (<- JR.getField this "total")) then
                break
            let mut l_left : JV := (JR.asI (<- JR.add l_x (<- JR.aget (<- JR.getField this "positions") (<- JR.mul (JV.int 2) l_i))))
            let mut l_top : JV := (JR.asI (<- JR.add l_y (<- JR.aget (<- JR.getField this "positions") (<- JR.add (<- JR.mul (JV.int 2) l_i) (JV.int 1)))))
            let _ := (<- JR.call this "region_6" #[l_graphics, (<- JR.cond (<- JR.le l_level (<- JR.getField this "unlocked")) (do pure l_level) (do pure (JV.int 0))), (JV.int 96), (JV.int 96), l_left, l_top])
            if JR.truth (<- JR.getField this "showStars") then
                let mut l_score : JV := (JR.asI (<- JR.cond (<- JR.cand (<- JR.le l_level (<- JR.alen (<- JR.getField this "stars"))) (do pure (<- JR.instanceOf (<- JR.aget (<- JR.getField this "stars") (<- JR.sub l_level (JV.int 1))) "Number"))) (do pure (<- JR.call ((<- JR.aget (<- JR.getField this "stars") (<- JR.sub l_level (JV.int 1)))) "intValue_0" #[])) (do pure (JV.int 0))))
                let _ := (<- JR.call this "region_6" #[l_graphics, (<- JR.add (<- JR.add (<- JR.getField this "total") (JV.int 1)) (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.callStatic "Math" "min_2" #[(JV.int 3), l_score])])), (JV.int 91), (JV.int 35), (<- JR.add l_left (JV.int 2)), (<- JR.add l_top (JV.int 98))])
                pure ()
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    if JR.truth (<- JR.gt (<- JR.getField this "total") (<- JR.getField this "slots")) then
        let _ := (<- JR.call this "region_6" #[l_graphics, (<- JR.add (<- JR.add (<- JR.getField this "total") (JV.int 7)) (<- JR.getField this "page")), (JV.int 96), (JV.int 40), (<- JR.add l_x (<- JR.aget (<- JR.getField this "positions") (<- JR.sub (<- JR.alen (<- JR.getField this "positions")) (JV.int 2)))), (<- JR.add l_y (<- JR.aget (<- JR.getField this "positions") (<- JR.sub (<- JR.alen (<- JR.getField this "positions")) (JV.int 1))))])
        if true then
            let mut l_i : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_i (JV.int 2))) then break
                let mut l_offset : JV := (JR.asI (<- JR.mul (JV.int 2) ((<- JR.add (<- JR.getField this "slots") l_i))))
                let _ := (<- JR.call this "region_6" #[l_graphics, (<- JR.add (<- JR.add (<- JR.getField this "total") (JV.int 5)) l_i), (JV.int 64), (JV.int 64), (<- JR.add l_x (<- JR.aget (<- JR.getField this "positions") l_offset)), (<- JR.add l_y (<- JR.aget (<- JR.getField this "positions") (<- JR.add l_offset (JV.int 1))))])
                l_i := (JR.inc l_i)
                pure ()
            pure ()
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "positions" (<- JR.newArray "I" 1 #[(JV.int 0)])
    JR.setField this "total" (JR.asI (JV.int 0))
    JR.setField this "slots" (JR.asI (JV.int 0))
    JR.setField this "atlas" (<- JR.newArray "L" 1 #[(JV.int 0)])
    JR.setField this "showStars" (JV.bool false)
    pure this


def jinit_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_resource : JV := (JR.arg jargs 0)
    let mut l_count : JV := (JR.asI (JR.arg jargs 1))
    let mut l_available : JV := (JR.asI (JR.arg jargs 2))
    let mut l_showStars : JV := (JR.arg jargs 3)
    let mut l_positions : JV := (JR.arg jargs 4)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "positions" l_positions
    JR.setField this "total" (JR.asI l_count)
    JR.setField this "unlocked" (JR.asI l_available)
    JR.setField this "slots" (JR.asI (<- JR.sub (<- JR.div (<- JR.alen l_positions) (JV.int 2)) (JV.int 3)))
    JR.setField this "showStars" l_showStars
    JR.setField this "atlas" (<- JR.arrayOf "L" #[(<- JR.callStatic "GDWorldImage" "load_1" #[l_resource])])
    pure this

initialize JR.registerClass {
    name := "GDLevelSelector",
    javaName := "org.allbinary.game.layer.GDLevelSelector",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("positions", JV.null), ("total", (JV.int 0)), ("slots", (JV.int 0)), ("atlas", JV.null), ("showStars", (JV.bool false)), ("stars", JV.null), ("unlocked", (JV.int 0)), ("chosen", (JV.int 0)), ("page", (JV.int 0))],
    statics := #[("NONE", JV.null)],
    methods := #[
        ("setStars_1", #["AnyArr"], false, m_setStars_1), 
        ("goToLevel_1", #["int"], false, m_goToLevel_1), 
        ("click_2", #["int", "int"], false, m_click_2), 
        ("region_6", #["Graphics", "int", "int", "int", "int", "int"], false, m_region_6), 
        ("paint_3", #["Graphics", "int", "int"], false, m_paint_3), 
        ("jinit_0", #[], false, jinit_0), 
        ("jinit_5", #["String", "int", "int", "boolean", "intArr"], false, jinit_5)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDLevelSelector


