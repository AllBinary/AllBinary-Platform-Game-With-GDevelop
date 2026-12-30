-- Generated Code Do Not Modify
-- package org.allbinary.game.init
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDSwtRichText

def jfields (this : JV) : JM JV := do
    JR.setField this "cache" (<- JR.new "WeakHashMap" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDSwtRichText" "CONTEXT" (<- JR.new "FontRenderContext" #[(<- JR.new "AffineTransform" #[]), (JV.bool true), (JV.bool true)])
    pure JV.null


def m_parse_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_source : JV := (JR.arg jargs 0)
    let mut l_base : JV := (JR.arg jargs 1)
    let mut l_spans : JV := (JR.arg jargs 2)
    let mut l_stack : JV := (<- JR.new "ArrayList" #[])
    let mut l_plain : JV := (<- JR.new "StringBuilder" #[])
    let mut l_current : JV := (<- JR.new "GDSwtRichText_Span" #[l_base])
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        let mut jfor0 := true
        repeat
            if !jfor0 then
                l_i := (JR.inc l_i)
                pure ()
            jfor0 := false
            if !(JR.truth (<- JR.lt l_i (<- JR.call l_source "length_0" #[]))) then break
            let mut l_ch : JV := (JR.asC (<- JR.call l_source "charAt_1" #[l_i]))
            if JR.truth (<- JR.cand (<- JR.getField l_base "markup") (do pure (<- JR.eq l_ch (JV.char 91)))) then
                let mut l_end : JV := (JR.asI (<- JR.call l_source "indexOf_2" #[(JV.char 93), (<- JR.add l_i (JV.int 1))]))
                if JR.truth (<- JR.gt l_end l_i) then
                    let mut l_tag : JV := (<- JR.call l_source "substring_2" #[(<- JR.add l_i (JV.int 1)), l_end])
                    let mut l_close : JV := (<- JR.cand (<- JR.call l_tag "startsWith_1" #[(JV.str "/")]) (do pure (JR.not (<- JR.call l_stack "isEmpty_0" #[]))))
                    let mut l_next : JV := (<- JR.cond l_close (do pure (<- JR.new "GDSwtRichText_Span" #[(<- JR.call l_stack "get_1" #[(<- JR.sub (<- JR.call l_stack "size_0" #[]) (JV.int 1))])])) (do pure (<- JR.new "GDSwtRichText_Span" #[l_current])))
                    if JR.truth (<- JR.cor l_close (do pure (<- JR.call l_next "apply_1" #[l_tag]))) then
                        JR.setField l_current "end" (<- JR.call l_plain "length_0" #[])
                        if JR.truth (<- JR.gt (<- JR.getField l_current "end") (<- JR.getField l_current "begin")) then
                            let _ := (<- JR.call l_spans "add_1" #[l_current])
                            pure ()
                        if JR.truth l_close then
                            let _ := (<- JR.call l_stack "remove_1" #[(<- JR.sub (<- JR.call l_stack "size_0" #[]) (JV.int 1))])
                            pure ()
                        else
                            let _ := (<- JR.call l_stack "add_1" #[l_current])
                            pure ()
                        l_current := l_next
                        JR.setField l_current "begin" (<- JR.call l_plain "length_0" #[])
                        l_i := (JR.asI l_end)
                        continue
                    pure ()
                pure ()
            if JR.truth (<- JR.ne l_ch (JV.char 13)) then
                let _ := (<- JR.call l_plain "append_1" #[l_ch])
                pure ()
            pure ()
        pure ()
    JR.setField l_current "end" (<- JR.call l_plain "length_0" #[])
    if JR.truth (<- JR.gt (<- JR.getField l_current "end") (<- JR.getField l_current "begin")) then
        let _ := (<- JR.call l_spans "add_1" #[l_current])
        pure ()
    return (<- JR.call l_plain "toString_0" #[])


def m_paint_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_style : JV := (JR.arg jargs 0)
    let mut l_graphics : JV := (JR.arg jargs 1)
    let mut l_layer : JV := (JR.arg jargs 2)
    let mut l_x : JV := (JR.asI (JR.arg jargs 3))
    let mut l_y : JV := (JR.asI (JR.arg jargs 4))
    let mut l_content : JV := (<- JR.call l_layer "Text_0" #[])
    let mut l_signature : JV := (JR.asI (<- JR.callStatic "Objects" "hash_11" #[(<- JR.getField l_style "family"), (<- JR.getField l_style "align"), (<- JR.getField l_style "size"), (<- JR.getField l_style "color"), (<- JR.getField l_style "wrap"), (<- JR.getField l_style "shadow"), (<- JR.getField l_style "shadowColor"), (<- JR.getField l_style "outline"), (<- JR.getField l_style "outlineWidth"), (<- JR.getField l_style "distance"), (<- JR.getField l_style "direction")]))
    let mut l_frame : JV := (<- JR.call (<- JR.getField this "cache") "get_1" #[l_style])
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq l_frame JV.null) (do pure (<- JR.ne (<- JR.getField l_frame "signature") l_signature))) (do pure (JR.not (<- JR.call (<- JR.getField l_frame "source") "equals_1" #[l_content])))) then
        l_frame := (<- JR.new "GDSwtRichText_Frame" #[l_style, l_content, l_signature])
        let _ := (<- JR.call (<- JR.getField this "cache") "put_2" #[l_style, l_frame])
        let _ := (<- JR.call l_layer "setTextGeometry_2" #[(<- JR.getField l_frame "width"), (<- JR.getField l_frame "height")])
        pure ()
    let mut l_alpha : JV := (JR.asI (<- JR.callStatic "Math" "min_2" #[(JV.int 255), (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (JR.toI (<- JR.getField (<- JR.getField l_layer "gdObject") "opacity"))])]))
    if JR.truth (<- JR.gt l_alpha (JV.int 0)) then
        let mut l_pixels : JV := JV.null
        if JR.truth (<- JR.eq l_alpha (JV.int 255)) then
            l_pixels := (<- JR.getField l_frame "pixels")
            pure ()
        else
            l_pixels := (<- JR.newArray "I" 1 #[(<- JR.alen (<- JR.getField l_frame "pixels"))])
            if true then
                let mut l_i : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_i (<- JR.alen l_pixels))) then break
                    let mut l_rgba : JV := (JR.asI (<- JR.aget (<- JR.getField l_frame "pixels") l_i))
                    JR.aset l_pixels l_i (JR.asI (<- JR.bor ((<- JR.shl ((<- JR.div ((<- JR.mul ((<- JR.ushr l_rgba (JV.int 24))) l_alpha)) (JV.int 255))) (JV.int 24))) ((<- JR.band l_rgba (JV.int (JR.wrapI 0xffffff))))))
                    l_i := (JR.inc l_i)
                    pure ()
                pure ()
            pure ()
        let _ := (<- JR.call l_graphics "drawRGB_8" #[l_pixels, (JV.int 0), (<- JR.getField l_frame "width"), l_x, l_y, (<- JR.getField l_frame "width"), (<- JR.getField l_frame "height"), (JV.bool true)])
        pure ()
    return (JV.bool true)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "GDRichText_Renderer" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDSwtRichText",
    javaName := "org.allbinary.game.init.GDSwtRichText",
    super := "GDRichText_Renderer",
    interfaces := #[],
    isInterface := false,
    fields := #[("cache", JV.null)],
    statics := #[("CONTEXT", JV.null)],
    methods := #[
        ("parse_3", #["String", "GDRichText", "ArrayList"], true, m_parse_3), 
        ("paint_5", #["GDRichText", "Graphics", "GDGameLayer", "int", "int"], false, m_paint_5), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDSwtRichText


namespace jclass_GDSwtRichText_Span

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_color_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    let jsw0 : JV := (<- JR.call l_value "toLowerCase_1" #[(<- JR.getStatic "Locale" "ROOT")])
    let mut jfall0 := false
    repeat
        if jfall0 || JR.caseOf jsw0 #[(JV.str "red")] then
            jfall0 := true
            return (JR.asI (JV.int (JR.wrapI 0xff0000)))
        if jfall0 || JR.caseOf jsw0 #[(JV.str "blue")] then
            jfall0 := true
            return (JR.asI (JV.int (JR.wrapI 0x0000ff)))
        if jfall0 || JR.caseOf jsw0 #[(JV.str "green")] then
            jfall0 := true
            return (JR.asI (JV.int (JR.wrapI 0x008000)))
        if jfall0 || JR.caseOf jsw0 #[(JV.str "yellow")] then
            jfall0 := true
            return (JR.asI (JV.int (JR.wrapI 0xffff00)))
        if jfall0 || JR.caseOf jsw0 #[(JV.str "white")] then
            jfall0 := true
            return (JR.asI (JV.int (JR.wrapI 0xffffff)))
        if jfall0 || JR.caseOf jsw0 #[(JV.str "black")] then
            jfall0 := true
            return (JR.asI (JV.int 0))
        if jfall0 || !(JR.caseOf jsw0 #[(JV.str "red"), (JV.str "blue"), (JV.str "green"), (JV.str "yellow"), (JV.str "white"), (JV.str "black")]) then
            jfall0 := true
            return (JR.asI (<- JR.callStatic "GDRichText" "rgb_1" #[l_value]))
        break
    pure JV.null


def m_apply_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_tag : JV := (JR.arg jargs 0)
    let mut l_equal : JV := (JR.asI (<- JR.call l_tag "indexOf_1" #[(JV.char 61)]))
    let mut l_token : JV := (<- JR.cond (<- JR.lt l_equal (JV.int 0)) (do pure l_tag) (do pure (<- JR.call l_tag "substring_2" #[(JV.int 0), l_equal])))
    let mut l_value : JV := (<- JR.call l_tag "substring_1" #[(<- JR.add l_equal (JV.int 1))])
    try
        let jsw1 : JV := l_token
        let mut jfall1 := false
        repeat
            if jfall1 || JR.caseOf jsw1 #[(JV.str "b")] then
                jfall1 := true
                JR.setField this "style" (JR.castLike (<- JR.getField this "style") (<- JR.bor (<- JR.getField this "style") (<- JR.getStatic "Font" "BOLD")))
                break
            if jfall1 || JR.caseOf jsw1 #[(JV.str "i")] then
                jfall1 := true
                JR.setField this "style" (JR.castLike (<- JR.getField this "style") (<- JR.bor (<- JR.getField this "style") (<- JR.getStatic "Font" "ITALIC")))
                break
            if jfall1 || JR.caseOf jsw1 #[(JV.str "color")] then
                jfall1 := true
                JR.setField this "color" (JR.asI (<- JR.callStatic "GDSwtRichText_Span" "color_1" #[l_value]))
                break
            if jfall1 || JR.caseOf jsw1 #[(JV.str "outline")] then
                jfall1 := true
                JR.setField this "outline" (JR.asI (<- JR.callStatic "GDSwtRichText_Span" "color_1" #[l_value]))
                break
            if jfall1 || JR.caseOf jsw1 #[(JV.str "shadow")] then
                jfall1 := true
                JR.setField this "shadow" (JR.asI (<- JR.callStatic "GDSwtRichText_Span" "color_1" #[l_value]))
                break
            if jfall1 || JR.caseOf jsw1 #[(JV.str "font")] then
                jfall1 := true
                JR.setField this "family" (<- JR.cond (<- JR.call (JV.str "times") "equalsIgnoreCase_1" #[l_value]) (do pure (JV.str "Serif")) (do pure l_value))
                break
            if jfall1 || JR.caseOf jsw1 #[(JV.str "size")] then
                jfall1 := true
                JR.setField this "size" (JR.asI (<- JR.callStatic "Math" "min_2" #[(JV.int 512), (<- JR.callStatic "Math" "max_2" #[(JV.int 1), (<- JR.callStatic "Integer" "parseInt_1" #[l_value])])]))
                break
            if jfall1 || JR.caseOf jsw1 #[(JV.str "spacing")] then
                jfall1 := true
                JR.setField this "spacing" (JR.asF (<- JR.div (<- JR.callStatic "Float" "parseFloat_1" #[l_value]) (<- JR.callStatic "Math" "max_2" #[(JV.int 1), (<- JR.getField this "size")])))
                break
            if jfall1 || !(JR.caseOf jsw1 #[(JV.str "b"), (JV.str "i"), (JV.str "color"), (JV.str "outline"), (JV.str "shadow"), (JV.str "font"), (JV.str "size"), (JV.str "spacing")]) then
                jfall1 := true
                return (JV.bool false)
            break
        return (JV.bool true)
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["IllegalArgumentException"]) then
            let mut l_invalid : JV := jex0
            return (JV.bool false)
        else
            throw jex0
    pure JV.null


def m_attribute_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_text : JV := (JR.arg jargs 0)
    let mut l_font : JV := (<- JR.new "Font" #[(<- JR.getField this "family"), (<- JR.getField this "style"), (<- JR.getField this "size")])
    let _ := (<- JR.call l_text "addAttribute_4" #[(<- JR.getStatic "TextAttribute" "FAMILY"), (<- JR.call l_font "getFamily_0" #[]), (<- JR.getField this "begin"), (<- JR.getField this "end")])
    let _ := (<- JR.call l_text "addAttribute_4" #[(<- JR.getStatic "TextAttribute" "SIZE"), (JR.toF (<- JR.getField this "size")), (<- JR.getField this "begin"), (<- JR.getField this "end")])
    let _ := (<- JR.call l_text "addAttribute_4" #[(<- JR.getStatic "TextAttribute" "FOREGROUND"), (<- JR.new "Color" #[(<- JR.getField this "color")]), (<- JR.getField this "begin"), (<- JR.getField this "end")])
    if JR.truth (<- JR.call l_font "isBold_0" #[]) then
        let _ := (<- JR.call l_text "addAttribute_4" #[(<- JR.getStatic "TextAttribute" "WEIGHT"), (<- JR.getStatic "TextAttribute" "WEIGHT_BOLD"), (<- JR.getField this "begin"), (<- JR.getField this "end")])
        pure ()
    if JR.truth (<- JR.call l_font "isItalic_0" #[]) then
        let _ := (<- JR.call l_text "addAttribute_4" #[(<- JR.getStatic "TextAttribute" "POSTURE"), (<- JR.getStatic "TextAttribute" "POSTURE_OBLIQUE"), (<- JR.getField this "begin"), (<- JR.getField this "end")])
        pure ()
    if JR.truth (<- JR.ne (<- JR.getField this "spacing") (JV.float 0.0)) then
        let _ := (<- JR.call l_text "addAttribute_4" #[(<- JR.getStatic "TextAttribute" "TRACKING"), (<- JR.getField this "spacing"), (<- JR.getField this "begin"), (<- JR.getField this "end")])
        pure ()
    pure JV.null


def jinit_1_GDRichText (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_base : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "size" (JR.asI (<- JR.getField l_base "size"))
    JR.setField this "color" (JR.asI (<- JR.getField l_base "color"))
    JR.setField this "outline" (JR.asI (<- JR.cond (<- JR.gt (<- JR.getField l_base "outlineWidth") (JV.int 0)) (do pure (<- JR.getField l_base "outline")) (do pure (JV.int (-1)))))
    JR.setField this "shadow" (JR.asI (<- JR.cond (<- JR.getField l_base "shadow") (do pure (<- JR.getField l_base "shadowColor")) (do pure (JV.int (-1)))))
    JR.setField this "family" (<- JR.getField l_base "family")
    pure this


def jinit_1_Span (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_source : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "style" (JR.asI (<- JR.getField l_source "style"))
    JR.setField this "size" (JR.asI (<- JR.getField l_source "size"))
    JR.setField this "family" (<- JR.getField l_source "family")
    JR.setField this "color" (JR.asI (<- JR.getField l_source "color"))
    JR.setField this "spacing" (JR.asF (<- JR.getField l_source "spacing"))
    JR.setField this "outline" (JR.asI (<- JR.getField l_source "outline"))
    JR.setField this "shadow" (JR.asI (<- JR.getField l_source "shadow"))
    pure this

initialize JR.registerClass {
    name := "GDSwtRichText_Span",
    javaName := "org.allbinary.game.init.GDSwtRichText$Span",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("begin", (JV.int 0)), ("end", (JV.int 0)), ("style", (JV.int 0)), ("size", (JV.int 0)), ("color", (JV.int 0)), ("outline", (JV.int 0)), ("shadow", (JV.int 0)), ("spacing", (JV.float 0.0)), ("family", JV.null)],
    statics := #[],
    methods := #[
        ("color_1", #["String"], true, m_color_1), 
        ("apply_1", #["String"], false, m_apply_1), 
        ("attribute_1", #["AttributedString"], false, m_attribute_1), 
        ("jinit_1", #["GDRichText"], false, jinit_1_GDRichText), 
        ("jinit_1", #["Span"], false, jinit_1_Span)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDSwtRichText_Span


namespace jclass_GDSwtRichText_Line

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layout : JV := (JR.arg jargs 0)
    let mut l_start : JV := (JR.asI (JR.arg jargs 1))
    let mut l_baseline : JV := (JR.asI (JR.arg jargs 2))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "layout" l_layout
    JR.setField this "start" (JR.asI l_start)
    JR.setField this "baseline" (JR.asI l_baseline)
    pure this

initialize JR.registerClass {
    name := "GDSwtRichText_Line",
    javaName := "org.allbinary.game.init.GDSwtRichText$Line",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("layout", JV.null), ("start", (JV.int 0)), ("baseline", (JV.int 0))],
    statics := #[],
    methods := #[
        ("jinit_3", #["TextLayout", "int", "int"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDSwtRichText_Line


namespace jclass_GDSwtRichText_Frame

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_style : JV := (JR.arg jargs 0)
    let mut l_source : JV := (JR.arg jargs 1)
    let mut l_signature : JV := (JR.asI (JR.arg jargs 2))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "source" l_source
    JR.setField this "signature" (JR.asI l_signature)
    let mut l_spans : JV := (<- JR.new "ArrayList" #[])
    let mut l_plain : JV := (<- JR.callStatic "GDSwtRichText" "parse_3" #[l_source, l_style, l_spans])
    JR.setField l_style "drawnStyles" (JR.asI (<- JR.call l_spans "size_0" #[]))
    let mut l_text : JV := (<- JR.new "AttributedString" #[(<- JR.cond (<- JR.call l_plain "isEmpty_0" #[]) (do pure (JV.str " ")) (do pure l_plain))])
    for jeach0 in (<- JR.elements l_spans) do
        let mut l_span : JV := jeach0
        let _ := (<- JR.call l_span "attribute_1" #[l_text])
        pure ()
    if JR.truth (<- JR.call l_plain "isEmpty_0" #[]) then
        let _ := (<- JR.call l_text "addAttribute_2" #[(<- JR.getStatic "TextAttribute" "FONT"), (<- JR.new "Font" #[(<- JR.getField l_style "family"), (<- JR.getStatic "Font" "PLAIN"), (<- JR.getField l_style "size")])])
        pure ()
    let mut l_lines : JV := (<- JR.new "ArrayList" #[])
    let mut l_measure : JV := (<- JR.new "LineBreakMeasurer" #[(<- JR.call l_text "getIterator_0" #[]), (<- JR.getStatic "GDSwtRichText" "CONTEXT")])
    let mut l_top : JV := (JR.asI (JV.int 2))
    let mut l_widest : JV := (JR.asI (JV.int 1))
    let mut l_widthLimit : JV := (JR.asI (<- JR.cond (<- JR.gt (<- JR.getField l_style "wrap") (JV.int 0)) (do pure (<- JR.callStatic "Math" "min_2" #[(<- JR.getField l_style "wrap"), (JV.int 4096)])) (do pure (JV.int 4096))))
    repeat
        if !(JR.truth (<- JR.cand (<- JR.lt (<- JR.call l_measure "getPosition_0" #[]) (<- JR.call l_plain "length_0" #[])) (do pure (<- JR.lt l_top (JV.int 4096))))) then break
        let mut l_first : JV := (JR.asI (<- JR.call l_measure "getPosition_0" #[]))
        if JR.truth (<- JR.eq (<- JR.call l_plain "charAt_1" #[l_first]) (JV.char 10)) then
            let _ := (<- JR.call l_measure "setPosition_1" #[(<- JR.add l_first (JV.int 1))])
            l_top := (JR.castLike l_top (<- JR.add l_top (<- JR.getField l_style "size")))
            continue
        let mut l_next : JV := (JR.asI (<- JR.call l_plain "indexOf_2" #[(JV.char 10), l_first]))
        let mut l_layout : JV := (<- JR.call l_measure "nextLayout_3" #[l_widthLimit, (<- JR.cond (<- JR.lt l_next (JV.int 0)) (do pure (<- JR.call l_plain "length_0" #[])) (do pure l_next)), (JV.bool false)])
        l_top := (JR.castLike l_top (<- JR.add l_top (JR.toI (<- JR.callStatic "Math" "ceil_1" #[(<- JR.call l_layout "getAscent_0" #[])]))))
        let _ := (<- JR.call l_lines "add_1" #[(<- JR.new "GDSwtRichText_Line" #[l_layout, l_first, l_top])])
        l_widest := (JR.asI (<- JR.callStatic "Math" "max_2" #[l_widest, (JR.toI (<- JR.callStatic "Math" "ceil_1" #[(<- JR.call l_layout "getAdvance_0" #[])]))]))
        l_top := (JR.castLike l_top (<- JR.add l_top (JR.toI (<- JR.callStatic "Math" "ceil_1" #[(<- JR.add (<- JR.call l_layout "getDescent_0" #[]) (<- JR.call l_layout "getLeading_0" #[]))]))))
        if JR.truth (<- JR.eq l_next (<- JR.call l_measure "getPosition_0" #[])) then
            let _ := (<- JR.call l_measure "setPosition_1" #[(<- JR.add l_next (JV.int 1))])
            pure ()
        pure ()
    JR.setField l_style "drawnLines" (JR.asI (<- JR.call l_lines "size_0" #[]))
    JR.setField this "width" (JR.asI (<- JR.callStatic "Math" "min_2" #[(JV.int 4104), (<- JR.add ((<- JR.cond (<- JR.gt (<- JR.getField l_style "wrap") (JV.int 0)) (do pure l_widthLimit) (do pure l_widest))) (JV.int 8))]))
    JR.setField this "height" (JR.asI (<- JR.callStatic "Math" "min_2" #[(JV.int 4104), (<- JR.add l_top (JV.int 6))]))
    let mut l_image : JV := (<- JR.new "BufferedImage" #[(<- JR.getField this "width"), (<- JR.getField this "height"), (<- JR.getStatic "BufferedImage" "TYPE_INT_ARGB")])
    let mut l_g : JV := (<- JR.call l_image "createGraphics_0" #[])
    try
        let _ := (<- JR.call l_g "setRenderingHint_2" #[(<- JR.getStatic "RenderingHints" "KEY_ANTIALIASING"), (<- JR.getStatic "RenderingHints" "VALUE_ANTIALIAS_ON")])
        let _ := (<- JR.call l_g "setRenderingHint_2" #[(<- JR.getStatic "RenderingHints" "KEY_TEXT_ANTIALIASING"), (<- JR.getStatic "RenderingHints" "VALUE_TEXT_ANTIALIAS_ON")])
        for jeach1 in (<- JR.elements l_lines) do
            let mut l_line : JV := jeach1
            let mut l_layout : JV := (<- JR.getField l_line "layout")
            let mut l_spare : JV := (JR.asF (<- JR.sub (<- JR.sub (<- JR.getField this "width") (JV.int 8)) (<- JR.call l_layout "getAdvance_0" #[])))
            let mut l_x : JV := (JR.asF (<- JR.add (JV.int 2) ((<- JR.cond (<- JR.call (JV.str "center") "equals_1" #[(<- JR.getField l_style "align")]) (do pure (<- JR.div l_spare (JV.float 2.0))) (do pure (<- JR.cond (<- JR.call (JV.str "right") "equals_1" #[(<- JR.getField l_style "align")]) (do pure l_spare) (do pure (JV.int 0))))))))
            let mut l_position : JV := (<- JR.callStatic "AffineTransform" "getTranslateInstance_2" #[l_x, (<- JR.getField l_line "baseline")])
            for jeach2 in (<- JR.elements l_spans) do
                let mut l_span : JV := jeach2
                if JR.truth (<- JR.cand (<- JR.lt (<- JR.getField l_span "shadow") (JV.int 0)) (do pure (<- JR.lt (<- JR.getField l_span "outline") (JV.int 0)))) then
                    continue
                let mut l_start : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.sub (<- JR.getField l_span "begin") (<- JR.getField l_line "start"))]))
                let mut l_end : JV := (JR.asI (<- JR.callStatic "Math" "min_2" #[(<- JR.call l_layout "getCharacterCount_0" #[]), (<- JR.sub (<- JR.getField l_span "end") (<- JR.getField l_line "start"))]))
                if JR.truth (<- JR.ge l_start l_end) then
                    continue
                let mut l_glyphs : JV := (<- JR.call l_layout "getOutline_1" #[l_position])
                let mut l_selection : JV := (<- JR.call l_position "createTransformedShape_1" #[(<- JR.call l_layout "getLogicalHighlightShape_2" #[l_start, l_end])])
                let _ := (<- JR.call l_g "setClip_1" #[l_selection])
                if JR.truth (<- JR.ge (<- JR.getField l_span "shadow") (JV.int 0)) then
                    let mut l_distance : JV := (JR.asI (<- JR.cond (<- JR.getField l_style "markup") (do pure (JV.int 2)) (do pure (<- JR.getField l_style "distance"))))
                    let mut l_angle : JV := (JR.asD (<- JR.cond (<- JR.getField l_style "markup") (do pure (<- JR.div (<- JR.getStatic "Math" "PI") (JV.double 4.0))) (do pure (<- JR.callStatic "Math" "toRadians_1" #[(<- JR.getField l_style "direction")]))))
                    let mut l_shadow : JV := (<- JR.callStatic "AffineTransform" "getTranslateInstance_2" #[(<- JR.mul (JR.toD l_distance) (<- JR.callStatic "Math" "cos_1" #[l_angle])), (<- JR.mul (JR.toD l_distance) (<- JR.callStatic "Math" "sin_1" #[l_angle]))])
                    let _ := (<- JR.call l_g "setColor_1" #[(<- JR.new "Color" #[(<- JR.getField l_span "shadow")])])
                    let _ := (<- JR.call l_g "fill_1" #[(<- JR.call l_shadow "createTransformedShape_1" #[l_glyphs])])
                    pure ()
                if JR.truth (<- JR.ge (<- JR.getField l_span "outline") (JV.int 0)) then
                    let _ := (<- JR.call l_g "setColor_1" #[(<- JR.new "Color" #[(<- JR.getField l_span "outline")])])
                    let _ := (<- JR.call l_g "setStroke_1" #[(<- JR.new "BasicStroke" #[(<- JR.mul (<- JR.callStatic "Math" "max_2" #[(JV.int 1), (<- JR.getField l_style "outlineWidth")]) (JV.float 2.0))])])
                    let _ := (<- JR.call l_g "draw_1" #[l_glyphs])
                    pure ()
                let _ := (<- JR.call l_g "setClip_1" #[JV.null])
                pure ()
            let _ := (<- JR.call l_layout "draw_3" #[l_g, l_x, (<- JR.getField l_line "baseline")])
            pure ()
        pure ()
    finally
        let _ := (<- JR.call l_g "dispose_0" #[])
        pure ()
    JR.setField this "pixels" (<- JR.call ((<- JR.call (<- JR.call l_image "getRaster_0" #[]) "getDataBuffer_0" #[])) "getData_0" #[])
    pure this

initialize JR.registerClass {
    name := "GDSwtRichText_Frame",
    javaName := "org.allbinary.game.init.GDSwtRichText$Frame",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("source", JV.null), ("signature", (JV.int 0)), ("width", (JV.int 0)), ("height", (JV.int 0)), ("pixels", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_3", #["GDRichText", "String", "int"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDSwtRichText_Frame


