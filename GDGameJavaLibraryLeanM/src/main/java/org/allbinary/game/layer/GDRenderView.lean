-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDRenderView

def jfields (this : JV) : JM JV := do
    JR.setField this "layers" (<- JR.callStatic "AllBinaryGameLayerManager" "getNullInstance_0" #[])
    JR.setField this "excluded" (JV.str "")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDRenderView" "EMPTY" (<- JR.new "GDRenderView" #[])
    pure JV.null


def m_capture_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layers : JV := (JR.arg jargs 0)
    let mut l_left : JV := (JR.asI (JR.arg jargs 1))
    let mut l_top : JV := (JR.asI (JR.arg jargs 2))
    let mut l_width : JV := (JR.asI (JR.arg jargs 3))
    let mut l_height : JV := (JR.asI (JR.arg jargs 4))
    let mut l_excluded : JV := (JR.arg jargs 5)
    JR.setField this "layers" l_layers
    JR.setField this "left" (JR.asI l_left)
    JR.setField this "top" (JR.asI l_top)
    JR.setField this "width" (JR.asI l_width)
    JR.setField this "height" (JR.asI l_height)
    JR.setField this "excluded" l_excluded
    pure JV.null


def m_paint_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_width : JV := (JR.asI (JR.arg jargs 3))
    let mut l_height : JV := (JR.asI (JR.arg jargs 4))
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.le (<- JR.getField this "width") (JV.int 0)) (do pure (<- JR.le (<- JR.getField this "height") (JV.int 0)))) (do pure (<- JR.le l_width (JV.int 0)))) (do pure (<- JR.le l_height (JV.int 0)))) then
        return (JV.bool false)
    let mut l_clipX : JV := (JR.asI (<- JR.call l_graphics "getClipX_0" #[]))
    let mut l_clipY : JV := (JR.asI (<- JR.call l_graphics "getClipY_0" #[]))
    let mut l_clipW : JV := (JR.asI (<- JR.call l_graphics "getClipWidth_0" #[]))
    let mut l_clipH : JV := (JR.asI (<- JR.call l_graphics "getClipHeight_0" #[]))
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.ge l_x (<- JR.add l_clipX l_clipW)) (do pure (<- JR.ge l_y (<- JR.add l_clipY l_clipH)))) (do pure (<- JR.le (<- JR.add l_x l_width) l_clipX))) (do pure (<- JR.le (<- JR.add l_y l_height) l_clipY))) then
        return (JV.bool true)
    let mut l_projection : JV := (<- JR.callStatic "GDCameraProjection" "getInstance_0" #[])
    let mut l_saved : JV := (JR.asI (<- JR.call l_projection "clipViewport_5" #[l_graphics, l_x, l_y, l_width, l_height]))
    let mut l_mapped : JV := (JV.bool false)
    try
        l_mapped := (<- JR.call l_projection "viewport_5" #[l_graphics, l_x, l_y, (<- JR.div (JR.toF l_width) (JR.toF (<- JR.getField this "width"))), (<- JR.div (JR.toF l_height) (JR.toF (<- JR.getField this "height")))])
        if JR.truth (JR.not l_mapped) then
            return (JV.bool false)
        if true then
            let mut l_i : JV := (JR.asI (<- JR.sub (<- JR.call (<- JR.getField this "layers") "getSize_0" #[]) (JV.int 1)))
            let mut jfor0 := true
            repeat
                if !jfor0 then
                    l_i := (JR.dec l_i)
                    pure ()
                jfor0 := false
                if !(JR.truth (<- JR.ge l_i (JV.int 0))) then break
                if JR.truth (JR.not ((<- JR.instanceOf (<- JR.call (<- JR.getField this "layers") "getLayerAt_1" #[l_i]) "GDGameLayer"))) then
                    continue
                let mut l_item : JV := (<- JR.call (<- JR.getField this "layers") "getLayerAt_1" #[l_i])
                if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (JR.not (<- JR.call l_item "isVisible_0" #[])) (do pure (<- JR.call l_item "isDestroyed_0" #[]))) (do pure (<- JR.ne (<- JR.getField l_item "renderView") (<- JR.getStatic "GDRenderView" "EMPTY")))) (do pure (<- JR.call (<- JR.getField this "excluded") "equals_1" #[(<- JR.getField (<- JR.getField l_item "gdObject") "name")]))) then
                    continue
                let _ := (<- JR.call l_item "paintView_4" #[l_graphics, (<- JR.getField this "left"), (<- JR.getField this "top"), (JV.bool true)])
                pure ()
            pure ()
        pure ()
    finally
        if JR.truth l_mapped then
            let _ := (<- JR.call l_projection "transform_2" #[l_graphics, (JV.double 1.0)])
            pure ()
        let _ := (<- JR.call l_projection "restoreViewport_6" #[l_graphics, l_saved, l_clipX, l_clipY, l_clipW, l_clipH])
        pure ()
    return (JV.bool true)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDRenderView",
    javaName := "org.allbinary.game.layer.GDRenderView",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("layers", JV.null), ("left", (JV.int 0)), ("top", (JV.int 0)), ("width", (JV.int 0)), ("height", (JV.int 0)), ("excluded", JV.null)],
    statics := #[("EMPTY", JV.null)],
    methods := #[
        ("capture_6", #["AllBinaryGameLayerManager", "int", "int", "int", "int", "String"], false, m_capture_6), 
        ("paint_5", #["Graphics", "int", "int", "int", "int"], false, m_paint_5), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDRenderView


