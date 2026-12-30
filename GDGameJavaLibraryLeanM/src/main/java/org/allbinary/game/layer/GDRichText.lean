-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDRichText

def jfields (this : JV) : JM JV := do
    JR.setField this "family" (JV.str "Arial")
    JR.setField this "align" (JV.str "left")
    JR.setField this "size" (JR.asI (JV.int 24))
    JR.setField this "fontScale" (JR.asD (JV.double 1.0))
    JR.setField this "fontPixels" (JR.asD (JV.double 24.0))
    JR.setField this "color" (JR.asI (JV.int (JR.wrapI 0xffffff)))
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDRichText" "NONE" (<- JR.new "GDRichText" #[])
    JR.setStatic "GDRichText" "renderer" (<- JR.new "GDRichText_Renderer" #[])
    pure JV.null


def m_install_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_renderer : JV := (JR.arg jargs 0)
    JR.setStatic "GDRichText" "renderer" l_renderer
    pure JV.null


def m_refreshDimensions_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "size" (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 1), (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (<- JR.getField this "fontPixels") (<- JR.getField this "fontScale"))]))]))
    JR.setField this "wrap" (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (<- JR.getField this "naturalWrap") (<- JR.getField this "fontScale"))]))]))
    pure JV.null


def m_configure_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_font : JV := (JR.arg jargs 0)
    let mut l_alignment : JV := (JR.arg jargs 1)
    let mut l_fontSize : JV := (JR.asI (JR.arg jargs 2))
    let mut l_color : JV := (JR.asI (JR.arg jargs 3))
    let mut l_width : JV := (JR.asI (JR.arg jargs 4))
    JR.setField this "markup" (JV.bool true)
    JR.setField this "family" l_font
    JR.setField this "align" l_alignment
    JR.setField this "size" (JR.asI l_fontSize)
    JR.setField this "fontPixels" (JR.asD (JR.toD l_fontSize))
    JR.setField this "naturalWrap" (JR.asD (JR.toD l_width))
    JR.setField this "color" (JR.asI l_color)
    JR.setField this "wrap" (JR.asI l_width)
    pure JV.null


def m_configureOutlined_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_alignment : JV := (JR.arg jargs 0)
    let mut l_fontSize : JV := (JR.asI (JR.arg jargs 1))
    let mut l_color : JV := (JR.asI (JR.arg jargs 2))
    let mut l_width : JV := (JR.asI (JR.arg jargs 3))
    let mut l_strokeColor : JV := (JR.arg jargs 4)
    let mut l_strokeWidth : JV := (JR.asI (JR.arg jargs 5))
    let _ := (<- JR.call this "configure_5" #[(<- JR.getField this "family"), l_alignment, l_fontSize, l_color, l_width])
    JR.setField this "markup" (JV.bool false)
    JR.setField this "outline" (JR.asI (<- JR.callStatic "GDRichText" "rgb_1" #[l_strokeColor]))
    JR.setField this "outlineWidth" (JR.asI l_strokeWidth)
    pure JV.null


def m_rgb_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.call l_value "startsWith_1" #[(JV.str "#")]) then
        return (JR.asI (<- JR.callStatic "Integer" "parseInt_2" #[(<- JR.call l_value "substring_1" #[(JV.int 1)]), (JV.int 16)]))
    let mut l_first : JV := (JR.asI (<- JR.call l_value "indexOf_1" #[(JV.char 59)]))
    let mut l_last : JV := (JR.asI (<- JR.call l_value "lastIndexOf_1" #[(JV.char 59)]))
    if JR.truth (<- JR.cor (<- JR.le l_first (JV.int 0)) (do pure (<- JR.eq l_first l_last))) then
        throw (<- JR.new "IllegalArgumentException" #[l_value])
    return (JR.asI (<- JR.bor (<- JR.bor ((<- JR.shl (<- JR.callStatic "Integer" "parseInt_1" #[(<- JR.call l_value "substring_2" #[(JV.int 0), l_first])]) (JV.int 16))) ((<- JR.shl (<- JR.callStatic "Integer" "parseInt_1" #[(<- JR.call l_value "substring_2" #[(<- JR.add l_first (JV.int 1)), l_last])]) (JV.int 8)))) (<- JR.callStatic "Integer" "parseInt_1" #[(<- JR.call l_value "substring_1" #[(<- JR.add l_last (JV.int 1))])])))


def m_paint_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_layer : JV := (JR.arg jargs 1)
    let mut l_x : JV := (JR.asI (JR.arg jargs 2))
    let mut l_y : JV := (JR.asI (JR.arg jargs 3))
    return (<- JR.call (<- JR.getStatic "GDRichText" "renderer") "paint_5" #[this, l_graphics, l_layer, l_x, l_y])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDRichText",
    javaName := "org.allbinary.game.layer.GDRichText",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("markup", (JV.bool false)), ("family", JV.null), ("align", JV.null), ("size", (JV.int 0)), ("fontScale", (JV.double 0.0)), ("fontPixels", (JV.double 0.0)), ("naturalWrap", (JV.double 0.0)), ("wrap", (JV.int 0)), ("color", (JV.int 0)), ("outline", (JV.int 0)), ("outlineWidth", (JV.int 0)), ("shadow", (JV.bool false)), ("shadowColor", (JV.int 0)), ("distance", (JV.int 0)), ("direction", (JV.double 0.0)), ("drawnLines", (JV.int 0)), ("drawnStyles", (JV.int 0))],
    statics := #[("NONE", JV.null), ("renderer", JV.null)],
    methods := #[
        ("install_1", #["Renderer"], true, m_install_1), 
        ("refreshDimensions_0", #[], false, m_refreshDimensions_0), 
        ("configure_5", #["String", "String", "int", "int", "int"], false, m_configure_5), 
        ("configureOutlined_6", #["String", "int", "int", "int", "String", "int"], false, m_configureOutlined_6), 
        ("rgb_1", #["String"], true, m_rgb_1), 
        ("paint_4", #["Graphics", "GDGameLayer", "int", "int"], false, m_paint_4), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDRichText


namespace jclass_GDRichText_Renderer

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_paint_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_style : JV := (JR.arg jargs 0)
    let mut l_graphics : JV := (JR.arg jargs 1)
    let mut l_layer : JV := (JR.arg jargs 2)
    let mut l_x : JV := (JR.asI (JR.arg jargs 3))
    let mut l_y : JV := (JR.asI (JR.arg jargs 4))
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDRichText_Renderer",
    javaName := "org.allbinary.game.layer.GDRichText$Renderer",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("paint_5", #["GDRichText", "Graphics", "GDGameLayer", "int", "int"], false, m_paint_5), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDRichText_Renderer


