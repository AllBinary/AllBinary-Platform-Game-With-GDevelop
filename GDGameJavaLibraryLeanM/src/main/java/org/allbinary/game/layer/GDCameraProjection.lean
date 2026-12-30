-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDCameraProjection

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDCameraProjection" "instance" (<- JR.new "GDCameraProjection" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "GDCameraProjection" "instance")


def m_install_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_projection : JV := (JR.arg jargs 0)
    JR.setStatic "GDCameraProjection" "instance" l_projection
    pure JV.null


def m_prepareSprite_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_animation : JV := (JR.arg jargs 0)
    pure JV.null


def m_beginOpacity_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_fraction : JV := (JR.asF (JR.arg jargs 1))
    return (JR.asF (JV.float 1.0))


def m_endOpacity_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_previous : JV := (JR.asF (JR.arg jargs 1))
    pure JV.null


def m_textBackdrop_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_resource : JV := (JR.arg jargs 1)
    pure JV.null


def m_labelButtons_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_buttons : JV := (JR.arg jargs 0)
    pure JV.null


def m_beginLighting_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    return l_graphics


def m_finishLighting_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_screen : JV := (JR.arg jargs 0)
    let mut l_scene : JV := (JR.arg jargs 1)
    pure JV.null


def m_publishFrame_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_scene : JV := (JR.arg jargs 0)
    pure JV.null


def m_readFrame_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_pixels : JV := (JR.arg jargs 1)
    let mut l_width : JV := (JR.asI (JR.arg jargs 2))
    let mut l_height : JV := (JR.asI (JR.arg jargs 3))
    return (JV.bool false)


def m_clipViewport_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_width : JV := (JR.asI (JR.arg jargs 3))
    let mut l_height : JV := (JR.asI (JR.arg jargs 4))
    let _ := (<- JR.call l_graphics "clipRect_4" #[l_x, l_y, l_width, l_height])
    return (JR.asI (JV.int 0))


def m_restoreViewport_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_saved : JV := (JR.asI (JR.arg jargs 1))
    let mut l_x : JV := (JR.asI (JR.arg jargs 2))
    let mut l_y : JV := (JR.asI (JR.arg jargs 3))
    let mut l_width : JV := (JR.asI (JR.arg jargs 4))
    let mut l_height : JV := (JR.asI (JR.arg jargs 5))
    let _ := (<- JR.call l_graphics "setClip_4" #[l_x, l_y, l_width, l_height])
    pure JV.null


def m_viewport_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_scaleX : JV := (JR.asF (JR.arg jargs 3))
    let mut l_scaleY : JV := (JR.asF (JR.arg jargs 4))
    return (JV.bool false)


def m_supportsSliderRotation_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.bool false)


def m_rotateSlider_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_zoom : JV := (JR.asD (JR.arg jargs 1))
    let mut l_angle : JV := (JR.asI (JR.arg jargs 2))
    let mut l_centerX : JV := (JR.asI (JR.arg jargs 3))
    let mut l_centerY : JV := (JR.asI (JR.arg jargs 4))
    pure JV.null


def m_supportsWidthScale_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.bool false)


def m_scaleWidth_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_widthScale : JV := (JR.asF (JR.arg jargs 1))
    let mut l_originX : JV := (JR.asI (JR.arg jargs 2))
    return l_graphics


def m_reflect_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_zoom : JV := (JR.asD (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_height : JV := (JR.asI (JR.arg jargs 3))
    let _ := (<- JR.call this "transform_2" #[l_graphics, l_zoom])
    pure JV.null


def m_transform_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_zoom : JV := (JR.asD (JR.arg jargs 1))
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDCameraProjection",
    javaName := "org.allbinary.game.layer.GDCameraProjection",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("install_1", #["GDCameraProjection"], true, m_install_1), 
        ("prepareSprite_1", #["IndexedAnimation"], false, m_prepareSprite_1), 
        ("beginOpacity_2", #["Graphics", "float"], false, m_beginOpacity_2), 
        ("endOpacity_2", #["Graphics", "float"], false, m_endOpacity_2), 
        ("textBackdrop_2", #["GDGameLayer", "String"], false, m_textBackdrop_2), 
        ("labelButtons_1", #["BasicArrayList"], false, m_labelButtons_1), 
        ("beginLighting_1", #["Graphics"], false, m_beginLighting_1), 
        ("finishLighting_2", #["Graphics", "Graphics"], false, m_finishLighting_2), 
        ("publishFrame_1", #["Graphics"], false, m_publishFrame_1), 
        ("readFrame_4", #["Graphics", "intArr", "int", "int"], false, m_readFrame_4), 
        ("clipViewport_5", #["Graphics", "int", "int", "int", "int"], false, m_clipViewport_5), 
        ("restoreViewport_6", #["Graphics", "int", "int", "int", "int", "int"], false, m_restoreViewport_6), 
        ("viewport_5", #["Graphics", "int", "int", "float", "float"], false, m_viewport_5), 
        ("supportsSliderRotation_0", #[], false, m_supportsSliderRotation_0), 
        ("rotateSlider_5", #["Graphics", "double", "int", "int", "int"], false, m_rotateSlider_5), 
        ("supportsWidthScale_0", #[], false, m_supportsWidthScale_0), 
        ("scaleWidth_3", #["Graphics", "float", "int"], false, m_scaleWidth_3), 
        ("reflect_4", #["Graphics", "double", "int", "int"], false, m_reflect_4), 
        ("transform_2", #["Graphics", "double"], false, m_transform_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDCameraProjection


