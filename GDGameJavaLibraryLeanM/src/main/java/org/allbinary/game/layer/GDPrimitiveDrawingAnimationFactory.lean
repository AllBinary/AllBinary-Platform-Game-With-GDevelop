-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDPrimitiveDrawingAnimationFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_drawing_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_drawing : JV := (<- JR.new "GDPrimitiveDrawing" #[])
    JR.setField l_drawing "clearBetweenFrames" (<- JR.getField this "clearBetweenFrames")
    JR.setField l_drawing "absolute" (<- JR.getField this "absolute")
    JR.setField l_drawing "filled" (<- JR.getField this "filled")
    JR.setField l_drawing "outlineSize" (JR.asI (<- JR.getField this "outlineSize"))
    let _ := (<- JR.call l_drawing "color_2" #[(JV.bool false), (<- JR.getField this "outlineColor")])
    let _ := (<- JR.call l_drawing "color_2" #[(JV.bool true), (<- JR.getField this "fillColor")])
    return l_drawing


def m_getInstance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_instanceId : JV := (JR.asI (JR.arg jargs 0))
    return (<- JR.call this "drawing_0" #[])


def m_getInstanceAnimation_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_animationInterface : JV := (JR.arg jargs 0)
    return (<- JR.call this "drawing_0" #[])


def m_setInitialScale_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_scaleProperties : JV := (JR.arg jargs 0)
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.thisInit "GDPrimitiveDrawingAnimationFactory" this #[(JV.bool false), (JV.bool true), (JV.int 1), (JV.int 0), (JV.int (JR.wrapI 0xffffff))]
    pure this


def jinit_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_absolute : JV := (JR.arg jargs 0)
    let mut l_filled : JV := (JR.arg jargs 1)
    let mut l_outlineSize : JV := (JR.asI (JR.arg jargs 2))
    let mut l_outlineColor : JV := (JR.asI (JR.arg jargs 3))
    let mut l_fillColor : JV := (JR.asI (JR.arg jargs 4))
    let _ <- JR.thisInit "GDPrimitiveDrawingAnimationFactory" this #[l_absolute, l_filled, l_outlineSize, l_outlineColor, l_fillColor, (JV.bool true)]
    pure this


def jinit_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_absolute : JV := (JR.arg jargs 0)
    let mut l_filled : JV := (JR.arg jargs 1)
    let mut l_outlineSize : JV := (JR.asI (JR.arg jargs 2))
    let mut l_outlineColor : JV := (JR.asI (JR.arg jargs 3))
    let mut l_fillColor : JV := (JR.asI (JR.arg jargs 4))
    let mut l_clearBetweenFrames : JV := (JR.arg jargs 5)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "clearBetweenFrames" l_clearBetweenFrames
    JR.setField this "absolute" l_absolute
    JR.setField this "filled" l_filled
    JR.setField this "outlineSize" (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 0), l_outlineSize]))
    JR.setField this "outlineColor" (JR.asI l_outlineColor)
    JR.setField this "fillColor" (JR.asI l_fillColor)
    pure this

initialize JR.registerClass {
    name := "GDPrimitiveDrawingAnimationFactory",
    javaName := "org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory",
    super := "Object",
    interfaces := #["AnimationInterfaceFactoryInterface", "ProceduralAnimationInterfaceFactoryInterface"],
    isInterface := false,
    fields := #[("clearBetweenFrames", (JV.bool false)), ("absolute", (JV.bool false)), ("filled", (JV.bool false)), ("outlineSize", (JV.int 0)), ("outlineColor", (JV.int 0)), ("fillColor", (JV.int 0))],
    statics := #[],
    methods := #[
        ("drawing_0", #[], false, m_drawing_0), 
        ("getInstance_1", #["int"], false, m_getInstance_1), 
        ("getInstanceAnimation_1", #["Animation"], false, m_getInstanceAnimation_1), 
        ("setInitialScale_1", #["ScaleProperties"], false, m_setInitialScale_1), 
        ("jinit_0", #[], false, jinit_0), 
        ("jinit_5", #["boolean", "boolean", "int", "int", "int"], false, jinit_5), 
        ("jinit_6", #["boolean", "boolean", "int", "int", "int", "boolean"], false, jinit_6)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDPrimitiveDrawingAnimationFactory


