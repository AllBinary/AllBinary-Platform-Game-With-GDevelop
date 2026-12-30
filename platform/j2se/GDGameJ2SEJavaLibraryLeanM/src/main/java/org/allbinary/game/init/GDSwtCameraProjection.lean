-- Generated Code Do Not Modify
-- package org.allbinary.game.init
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDSwtCameraProjection

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_readFrame_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_pixels : JV := (JR.arg jargs 1)
    let mut l_width : JV := (JR.asI (JR.arg jargs 2))
    let mut l_height : JV := (JR.asI (JR.arg jargs 3))
    if JR.truth (JR.not ((<- JR.instanceOf l_graphics "SwtDisplayGraphics"))) then
        return (JV.bool false)
    let mut l_display : JV := l_graphics
    if JR.truth (JR.not ((<- JR.instanceOf (<- JR.call l_display "getImage_0" #[]) "SwtMutableImage"))) then
        return (JV.bool false)
    let mut l_image : JV := (<- JR.call l_display "getImage_0" #[])
    if JR.truth (<- JR.cor (<- JR.lt (<- JR.call l_image "getWidth_0" #[]) l_width) (do pure (<- JR.lt (<- JR.call l_image "getHeight_0" #[]) l_height))) then
        return (JV.bool false)
    let mut l_data : JV := (<- JR.call ((<- JR.call l_image "getImage_0" #[])) "getImageData_0" #[])
    if JR.truth (JR.not (<- JR.getField (<- JR.getField l_data "palette") "isDirect")) then
        return (JV.bool false)
    if true then
        let mut l_y : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_y l_height)) then break
            let _ := (<- JR.call l_data "getPixels_5" #[(JV.int 0), l_y, l_width, l_pixels, (<- JR.mul l_y l_width)])
            l_y := (JR.inc l_y)
            pure ()
        pure ()
    let mut l_red : JV := (JR.asI (<- JR.getField (<- JR.getField l_data "palette") "redMask"))
    let mut l_green : JV := (JR.asI (<- JR.getField (<- JR.getField l_data "palette") "greenMask"))
    let mut l_blue : JV := (JR.asI (<- JR.getField (<- JR.getField l_data "palette") "blueMask"))
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.ne l_red (JV.int (JR.wrapI 0xff0000))) (do pure (<- JR.ne l_green (JV.int (JR.wrapI 0xff00))))) (do pure (<- JR.ne l_blue (JV.int (JR.wrapI 0xff))))) then
        let mut l_r : JV := (JR.asI (<- JR.callStatic "Integer" "numberOfTrailingZeros_1" #[l_red]))
        let mut l_g : JV := (JR.asI (<- JR.callStatic "Integer" "numberOfTrailingZeros_1" #[l_green]))
        let mut l_b : JV := (JR.asI (<- JR.callStatic "Integer" "numberOfTrailingZeros_1" #[l_blue]))
        if true then
            let mut l_i : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_i (<- JR.mul l_width l_height))) then break
                let mut l_pixel : JV := (JR.asI (<- JR.aget l_pixels l_i))
                JR.aset l_pixels l_i (JR.asI (<- JR.bor (<- JR.bor ((<- JR.shl ((<- JR.ushr ((<- JR.band l_pixel l_red)) l_r)) (JV.int 16))) ((<- JR.shl ((<- JR.ushr ((<- JR.band l_pixel l_green)) l_g)) (JV.int 8)))) ((<- JR.ushr ((<- JR.band l_pixel l_blue)) l_b))))
                l_i := (JR.inc l_i)
                pure ()
            pure ()
        pure ()
    return (JV.bool true)


def m_viewport_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_scaleX : JV := (JR.asF (JR.arg jargs 3))
    let mut l_scaleY : JV := (JR.asF (JR.arg jargs 4))
    if JR.truth (JR.not ((<- JR.instanceOf l_graphics "SwtDisplayGraphics"))) then
        return (JV.bool false)
    let mut l_transform : JV := (<- JR.new "Transform" #[(<- JR.callStatic "EclipseDisplay" "getDefault_0" #[])])
    try
        let _ := (<- JR.call l_transform "setElements_6" #[l_scaleX, (JV.int 0), (JV.int 0), l_scaleY, l_x, l_y])
        let _ := (<- JR.call (<- JR.getField (l_graphics) "g") "setTransform_1" #[l_transform])
        pure ()
    finally
        let _ := (<- JR.call l_transform "dispose_0" #[])
        pure ()
    return (JV.bool true)


def m_supportsSliderRotation_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.bool true)


def m_rotateSlider_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_zoom : JV := (JR.asD (JR.arg jargs 1))
    let mut l_angle : JV := (JR.asI (JR.arg jargs 2))
    let mut l_centerX : JV := (JR.asI (JR.arg jargs 3))
    let mut l_centerY : JV := (JR.asI (JR.arg jargs 4))
    if JR.truth (JR.not ((<- JR.instanceOf l_graphics "SwtDisplayGraphics"))) then
        return JV.null
    let mut l_matrix : JV := (<- JR.new "Transform" #[(<- JR.callStatic "EclipseDisplay" "getDefault_0" #[])])
    try
        let mut l_swt : JV := l_graphics
        let mut l_util : JV := (<- JR.callStatic "GDUtil" "getInstance_0" #[])
        let mut l_scale : JV := (JR.asF (JR.toF l_zoom))
        let _ := (<- JR.call l_matrix "setElements_6" #[l_scale, (JV.int 0), (JV.int 0), l_scale, (<- JR.div (<- JR.mul (JR.toF (<- JR.call l_util "SceneWindowWidth_0" #[])) ((<- JR.sub (JV.float 1.0) l_scale))) (JV.float 2.0)), (<- JR.div (<- JR.mul (JR.toF (<- JR.call l_util "SceneWindowHeight_0" #[])) ((<- JR.sub (JV.float 1.0) l_scale))) (JV.float 2.0))])
        let _ := (<- JR.call l_matrix "translate_2" #[l_centerX, l_centerY])
        let _ := (<- JR.call l_matrix "rotate_1" #[l_angle])
        let _ := (<- JR.call l_matrix "translate_2" #[(JR.neg l_centerX), (JR.neg l_centerY)])
        let _ := (<- JR.call (<- JR.getField l_swt "g") "setTransform_1" #[l_matrix])
        pure ()
    finally
        let _ := (<- JR.call l_matrix "dispose_0" #[])
        pure ()
    pure JV.null


def m_supportsWidthScale_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.bool true)


def m_scaleWidth_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_widthScale : JV := (JR.asF (JR.arg jargs 1))
    let mut l_originX : JV := (JR.asI (JR.arg jargs 2))
    if JR.truth (JR.not ((<- JR.instanceOf l_graphics "SwtDisplayGraphics"))) then
        return l_graphics
    return (<- JR.new "GDSwtCameraProjection_WidthGraphics" #[l_graphics, l_widthScale, l_originX])


def m_reflect_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_zoom : JV := (JR.asD (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_height : JV := (JR.asI (JR.arg jargs 3))
    if JR.truth (JR.not ((<- JR.instanceOf l_graphics "SwtDisplayGraphics"))) then
        return JV.null
    let mut l_matrix : JV := (<- JR.new "Transform" #[(<- JR.callStatic "EclipseDisplay" "getDefault_0" #[])])
    try
        let mut l_util : JV := (<- JR.callStatic "GDUtil" "getInstance_0" #[])
        let mut l_scale : JV := (JR.asF (JR.toF l_zoom))
        let _ := (<- JR.call l_matrix "setElements_6" #[l_scale, (JV.int 0), (JV.int 0), (JR.neg l_scale), (<- JR.div (<- JR.mul (JR.toF (<- JR.call l_util "SceneWindowWidth_0" #[])) ((<- JR.sub (JV.float 1.0) l_scale))) (JV.float 2.0)), (<- JR.add (<- JR.div (<- JR.mul (JR.toF (<- JR.call l_util "SceneWindowHeight_0" #[])) ((<- JR.sub (JV.float 1.0) l_scale))) (JV.float 2.0)) (<- JR.mul (JR.toF ((<- JR.add (<- JR.mul (JV.int 2) l_y) l_height))) l_scale))])
        let _ := (<- JR.call (<- JR.getField (l_graphics) "g") "setTransform_1" #[l_matrix])
        pure ()
    finally
        let _ := (<- JR.call l_matrix "dispose_0" #[])
        pure ()
    pure JV.null


def m_transform_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_zoom : JV := (JR.asD (JR.arg jargs 1))
    if JR.truth (JR.not ((<- JR.instanceOf l_graphics "SwtDisplayGraphics"))) then
        return JV.null
    let mut l_matrix : JV := (<- JR.new "Transform" #[(<- JR.callStatic "EclipseDisplay" "getDefault_0" #[])])
    try
        let mut l_util : JV := (<- JR.callStatic "GDUtil" "getInstance_0" #[])
        let mut l_scale : JV := (JR.asF (JR.toF l_zoom))
        let _ := (<- JR.call l_matrix "setElements_6" #[l_scale, (JV.int 0), (JV.int 0), l_scale, (<- JR.div (<- JR.mul (JR.toF (<- JR.call l_util "SceneWindowWidth_0" #[])) ((<- JR.sub (JV.float 1.0) l_scale))) (JV.float 2.0)), (<- JR.div (<- JR.mul (JR.toF (<- JR.call l_util "SceneWindowHeight_0" #[])) ((<- JR.sub (JV.float 1.0) l_scale))) (JV.float 2.0))])
        let _ := (<- JR.call (<- JR.getField (l_graphics) "g") "setTransform_1" #[l_matrix])
        pure ()
    finally
        let _ := (<- JR.call l_matrix "dispose_0" #[])
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "GDCameraProjection" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDSwtCameraProjection",
    javaName := "org.allbinary.game.init.GDSwtCameraProjection",
    super := "GDCameraProjection",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("readFrame_4", #["Graphics", "intArr", "int", "int"], false, m_readFrame_4), 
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

end jclass_GDSwtCameraProjection


namespace jclass_GDSwtCameraProjection_WidthGraphics

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_drawImage_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_image : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_anchor : JV := (JR.asI (JR.arg jargs 3))
    let mut l_sourceWidth : JV := (JR.asI (<- JR.call l_image "getWidth_0" #[]))
    let mut l_height : JV := (JR.asI (<- JR.call l_image "getHeight_0" #[]))
    let mut l_width : JV := (JR.asI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (JR.toF l_sourceWidth) (<- JR.getField this "scale"))]))
    if JR.truth (<- JR.le l_width (JV.int 0)) then
        return JV.null
    let mut l_left : JV := (JR.asI (<- JR.add (<- JR.getField this "origin") (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (JR.toF ((<- JR.sub l_x (<- JR.getField this "origin")))) (<- JR.getField this "scale"))])))
    let mut l_dx : JV := (JR.asI (<- JR.cond (<- JR.ne ((<- JR.band l_anchor (<- JR.getStatic "Graphics" "RIGHT"))) (JV.int 0)) (do pure l_width) (do pure (<- JR.cond (<- JR.ne ((<- JR.band l_anchor (<- JR.getStatic "Graphics" "HCENTER"))) (JV.int 0)) (do pure (<- JR.div l_width (JV.int 2))) (do pure (JV.int 0))))))
    let mut l_dy : JV := (JR.asI (<- JR.cond (<- JR.ne ((<- JR.band l_anchor (<- JR.getStatic "Graphics" "BOTTOM"))) (JV.int 0)) (do pure l_height) (do pure (<- JR.cond (<- JR.ne ((<- JR.band l_anchor (<- JR.getStatic "Graphics" "VCENTER"))) (JV.int 0)) (do pure (<- JR.div l_height (JV.int 2))) (do pure (JV.int 0))))))
    let _ := (<- JR.call (<- JR.getInherited this "GDSwtCameraProjection_WidthGraphics" "g") "drawImage_9" #[(<- JR.call l_image "getImage_0" #[]), (JV.int 0), (JV.int 0), l_sourceWidth, l_height, (<- JR.sub l_left l_dx), (<- JR.sub l_y l_dy), l_width, l_height])
    pure JV.null


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_scale : JV := (JR.asF (JR.arg jargs 1))
    let mut l_origin : JV := (JR.asI (JR.arg jargs 2))
    let _ <- JR.superInit "SwtDisplayGraphics" this #[(<- JR.getField l_graphics "g"), (<- JR.call l_graphics "getImage_0" #[])]
    let _ <- jfields this
    JR.setField this "scale" (JR.asF l_scale)
    JR.setField this "origin" (JR.asI l_origin)
    pure this

initialize JR.registerClass {
    name := "GDSwtCameraProjection_WidthGraphics",
    javaName := "org.allbinary.game.init.GDSwtCameraProjection$WidthGraphics",
    super := "SwtDisplayGraphics",
    interfaces := #[],
    isInterface := false,
    fields := #[("scale", (JV.float 0.0)), ("origin", (JV.int 0))],
    statics := #[],
    methods := #[
        ("drawImage_4", #["J_javax_microedition_lcdui_Image", "int", "int", "int"], false, m_drawImage_4), 
        ("jinit_3", #["SwtDisplayGraphics", "float", "int"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDSwtCameraProjection_WidthGraphics


