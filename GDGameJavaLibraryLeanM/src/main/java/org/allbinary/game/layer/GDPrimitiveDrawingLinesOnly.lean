-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDPrimitiveDrawingLinesOnly

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "pointFactory" (<- JR.callStatic "PointFactory" "getInstance_0" #[])
    JR.setField this "NULL_ALLBINARY_LAYER" (<- JR.getStatic "AllBinaryLayer" "NULL_ALLBINARY_LAYER")
    JR.setField this "colorAnimation" (<- JR.new "Animation" #[])
    JR.setField this "linePathAnimation" (<- JR.new "LinePathAnimation" #[])
    JR.setField this "pointList" (<- JR.new "BasicArrayListD" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_nextFrame_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_clear_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "pointList") "clear_0" #[])
    pure JV.null


def m_addFillColor_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_basicColor : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "colorAnimation") "setBasicColorP_1" #[l_basicColor])
    pure JV.null


def m_addLineV2_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    let mut l_x2 : JV := (JR.asI (JR.arg jargs 2))
    let mut l_y2 : JV := (JR.asI (JR.arg jargs 3))
    let mut l_thickness : JV := (JR.asI (JR.arg jargs 4))
    let _ := (<- JR.call (<- JR.getField this "pointList") "add_1" #[(<- JR.call (<- JR.getField this "pointFactory") "createXY_2" #[l_x, l_y])])
    let _ := (<- JR.call (<- JR.getField this "pointList") "add_1" #[(<- JR.call (<- JR.getField this "pointFactory") "createXY_2" #[l_x2, l_y2])])
    pure JV.null


def m_paintXY_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let _ := (<- JR.call (<- JR.getField this "colorAnimation") "paintXY_3" #[l_graphics, l_x, l_y])
    let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getField this "pointList") "size_0" #[]))
    let mut l_point : JV := JV.null
    let mut l_nextPoint : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (JV.int 1))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_point := (<- JR.call (<- JR.getField this "pointList") "get_1" #[(<- JR.sub l_index (JV.int 1))])
            l_nextPoint := (<- JR.call (<- JR.getField this "pointList") "get_1" #[l_index])
            let _ := (<- JR.call (<- JR.getField this "linePathAnimation") "paint_4" #[l_graphics, l_point, l_nextPoint, (<- JR.getField this "NULL_ALLBINARY_LAYER")])
            l_index := (JR.castLike l_index (<- JR.add l_index (JV.int 2)))
            pure ()
        pure ()
    pure JV.null


def m_paintThreedXYZ_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_z : JV := (JR.asI (JR.arg jargs 3))
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Animation" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDPrimitiveDrawingLinesOnly",
    javaName := "org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly",
    super := "Animation",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("pointFactory", JV.null), ("NULL_ALLBINARY_LAYER", JV.null), ("colorAnimation", JV.null), ("linePathAnimation", JV.null), ("pointList", JV.null)],
    statics := #[],
    methods := #[
        ("nextFrame_0", #[], false, m_nextFrame_0), 
        ("clear_0", #[], false, m_clear_0), 
        ("addFillColor_1", #["BasicColor"], false, m_addFillColor_1), 
        ("addLineV2_5", #["int", "int", "int", "int", "int"], false, m_addLineV2_5), 
        ("paintXY_3", #["Graphics", "int", "int"], false, m_paintXY_3), 
        ("paintThreedXYZ_4", #["Graphics", "int", "int", "int"], false, m_paintThreedXYZ_4), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDPrimitiveDrawingLinesOnly


