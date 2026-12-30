-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDRectOnlyPrimitiveDrawing

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "rectangleFilledAnimation" (<- JR.new "ARectangleFilledAnimation" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_nextFrame_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_addFillColor_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_basicColor : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "rectangleFilledAnimation") "setBasicColorP_1" #[l_basicColor])
    pure JV.null


def m_addFillRectangle_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    let mut l_x2 : JV := (JR.asI (JR.arg jargs 2))
    let mut l_y2 : JV := (JR.asI (JR.arg jargs 3))
    JR.setField (<- JR.getField this "rectangleFilledAnimation") "x" l_x
    JR.setField (<- JR.getField this "rectangleFilledAnimation") "y" l_y
    let _ := (<- JR.call (<- JR.getField this "rectangleFilledAnimation") "setWidth_1" #[(<- JR.sub l_x2 l_x)])
    let _ := (<- JR.call (<- JR.getField this "rectangleFilledAnimation") "setHeight_1" #[(<- JR.sub l_y2 l_y)])
    pure JV.null


def m_paintXY_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let _ := (<- JR.call (<- JR.getField this "rectangleFilledAnimation") "paintXY_3" #[l_graphics, (<- JR.getField this "x"), (<- JR.getField this "y")])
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
    name := "GDRectOnlyPrimitiveDrawing",
    javaName := "org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing",
    super := "Animation",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("rectangleFilledAnimation", JV.null), ("x", (JV.int 0)), ("y", (JV.int 0))],
    statics := #[],
    methods := #[
        ("nextFrame_0", #[], false, m_nextFrame_0), 
        ("addFillColor_1", #["BasicColor"], false, m_addFillColor_1), 
        ("addFillRectangle_4", #["int", "int", "int", "int"], false, m_addFillRectangle_4), 
        ("paintXY_3", #["Graphics", "int", "int"], false, m_paintXY_3), 
        ("paintThreedXYZ_4", #["Graphics", "int", "int", "int"], false, m_paintThreedXYZ_4), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDRectOnlyPrimitiveDrawing


