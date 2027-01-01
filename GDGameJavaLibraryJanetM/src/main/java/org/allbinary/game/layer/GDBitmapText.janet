# Generated Code Do Not Modify
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/util/HashMap :as HashMap)
(import ../../../../java/lang/Integer :as Integer)
(import ../../../../java/lang/Character :as Character)
(import ../../../../java/lang/StringBuilder :as StringBuilder)
(import ../../../../java/lang/Math :as Math)
(defn- GDRichText/jm_rgb [& args] (JR/call jfile "./GDRichText" "jm_rgb" args))
(defn- GDWorldImage/jm_load [& args] (JR/call jfile "./GDWorldImage" "jm_load" args))

# Single-page bitmap fonts. Layout uses BMFont advance and offset metrics. 
# Java class GDBitmapText
(var jproto nil)
(var jcell_EMPTY :jnone)
(var jstatic_EMPTY nil)
(var jsetstatic_EMPTY nil)
(var jnew_0 nil)
(var jnew_6 nil)
(var jm_buttonOutline nil)
(var jm_text nil)
(var jm_tint nil)
(var jm_width nil)
(var jm_height nil)
(var jm_setTint nil)
(var jm_wordWidth nil)
(var jm_colorGlyphs nil)
(var jm_setText nil)
(var jm_drawGlyph nil)
(var jm_outline nil)
(var jm_paint nil)

(set jstatic_EMPTY (fn jstatic_EMPTY []
  (when (= jcell_EMPTY :jnone) (set jcell_EMPTY (jnew_0)))
  jcell_EMPTY))
(set jsetstatic_EMPTY (fn jsetstatic_EMPTY [value] (set jcell_EMPTY value)))

    
(set jm_buttonOutline (fn jm_buttonOutline [this _thickness _color]
        (if (= this (jstatic_EMPTY))
            (do
            (break)))
        (var _edge (if (and (> _thickness 0) (not (= _color ""))) (GDRichText/jm_rgb _color) 0))
        (if (and (= (this :f_buttonThickness) _thickness) (= (this :f_buttonColor) _edge))
            (do
            (break)))
        (set (this :f_buttonThickness) _thickness)
        (set (this :f_buttonColor) _edge)
        (set (this :f_recolor) true)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDBitmapText" :jname "org.allbinary.game.layer.GDBitmapText" :f_glyphs nil :f_lineHeight 0 :f_wrap 0 :f_atlasWidth 0 :f_scale 0.0 :f_atlas nil :f_pixels nil :f_mask nil :f_width 0 :f_height 0 :f_tint 0 :f_text nil :f_recolor false :f_outlined nil :f_buttonThickness 0 :f_buttonColor 0 :f_buttonPixels nil} jproto))
    (put this :f_glyphs (HashMap/jnew_0))
    
    
    
    
    (put this :f_atlas (JR/tagArray "I" (array/new-filled 0 0)))
    (put this :f_pixels (JR/tagArray "I" (array/new-filled 0 0)))
    (put this :f_mask (JR/tagArray "I" (array/new-filled 0 0)))
    
    
    
    (put this :f_text "")
    (put this :f_recolor true)
    (put this :f_outlined "")
    
    
    (put this :f_buttonPixels (JR/tagArray "I" (array/new-filled 0 0)))
    this))
    
(set jnew_6 (fn jnew_6 [_asset _metrics _scale _wrap _tint _initial]
    (var this (JR/constructorTable @{:jclass "GDBitmapText" :jname "org.allbinary.game.layer.GDBitmapText" :f_glyphs nil :f_lineHeight 0 :f_wrap 0 :f_atlasWidth 0 :f_scale 0.0 :f_atlas nil :f_pixels nil :f_mask nil :f_width 0 :f_height 0 :f_tint 0 :f_text nil :f_recolor false :f_outlined nil :f_buttonThickness 0 :f_buttonColor 0 :f_buttonPixels nil} jproto))
    (put this :f_glyphs (HashMap/jnew_0))
    
    
    
    
    (put this :f_atlas (JR/tagArray "I" (array/new-filled 0 0)))
    (put this :f_pixels (JR/tagArray "I" (array/new-filled 0 0)))
    (put this :f_mask (JR/tagArray "I" (array/new-filled 0 0)))
    
    
    
    (put this :f_text "")
    (put this :f_recolor true)
    (put this :f_outlined "")
    
    
    (put this :f_buttonPixels (JR/tagArray "I" (array/new-filled 0 0)))
        (var _image (GDWorldImage/jm_load _asset))
        (set (this :f_atlasWidth) (JR/invoke _image :jm_getWidth))
        (set (this :f_atlas) (JR/tagArray "I" (array/new-filled (JR/imul (this :f_atlasWidth) (JR/invoke _image :jm_getHeight)) 0)))
        (JR/invoke _image :jm_getRGB (this :f_atlas) 0 (this :f_atlasWidth) 0 0 (this :f_atlasWidth) (JR/invoke _image :jm_getHeight))
        (set (this :f_scale) _scale)
        (set (this :f_wrap) _wrap)
        (set (this :f_tint) _tint)
        (var _fields (JR/split _metrics ","))
        (set (this :f_lineHeight) (Integer/jm_parseInt (_fields 0)))
        (do
            (var _i 1)
            (while (< (JR/i32 (+ (let [jv _i] jv) 7)) (length _fields))
                (do
            (var _glyph (JR/tagArray "I" (array/new-filled 7 0)))
            (do
                (var _k 0)
                (while (< (let [jv _k] jv) 7)
                    (do
                (set (_glyph _k) (Integer/jm_parseInt (_fields (JR/i32 (+ (JR/i32 (+ _i _k)) 1))))))
                    (do (set _k (JR/i32 (+ _k 1))))))
            (JR/invoke (this :f_glyphs) :jm_put (Integer/jm_parseInt (_fields _i)) _glyph))
                (do (set _i (JR/i32 (+ _i 8))))))
        (var _value (StringBuilder/jnew_0))
        (if (not (= _initial ""))
            (do
            (do (def jeach (JR/iterableValues (JR/split _initial ","))) (var jindex 0)
                (while (< jindex (length jeach)) (var _code (jeach jindex)) (++ jindex)
                    (do
                (JR/invoke _value :jm_append (JR/charString (JR/char16 (Integer/jm_parseInt _code)))))))))
        (JR/invoke this :jm_setText (JR/invoke _value :jm_toString))
    this))
    
(set jm_text (fn jm_text [this]
        (this :f_text)))
    
(set jm_tint (fn jm_tint [this]
        (this :f_tint)))
    
(set jm_width (fn jm_width [this]
        (this :f_width)))
    
(set jm_height (fn jm_height [this]
        (this :f_height)))
    
(set jm_setTint (fn jm_setTint [this _color]
        (if (and (not= this (jstatic_EMPTY)) (not= (this :f_tint) _color))
            (do
            (set (this :f_tint) _color)
            (set (this :f_recolor) true)))))
    
(set jm_wordWidth (fn jm_wordWidth [this _start]
        (var _length 0)
        (do
            (var _i _start)
            (while (and (< (let [jv _i] jv) (length (this :f_text))) (not (Character/jm_isWhitespace (get (this :f_text) (let [jv _i] jv)))))
                (do
            (var _glyph (JR/invoke (this :f_glyphs) :jm_get (get (this :f_text) _i)))
            (if (not (nil? _glyph))
                (do
                (set _length (JR/i32 (+ _length (_glyph 6)))))))
                (do (set _i (JR/i32 (+ _i 1))))))
        _length))
    
(set jm_colorGlyphs (fn jm_colorGlyphs [this _symbols _rgb]
        (set (this :f_outlined) (if (= (JR/bitAnd _rgb 0xffffff) 0xffffff) _symbols ""))
        (do
            (var _i 0)
            (while (< (let [jv _i] jv) (length _symbols))
                (while true
            (var _glyph (JR/invoke (this :f_glyphs) :jm_get (get _symbols _i)))
            (if (nil? _glyph)
                (do
                (break)))
            (do
                (var _y 0)
                (while (< (let [jv _y] jv) (_glyph 3))
                    (do
                (var _start (JR/i32 (+ (JR/imul (JR/i32 (+ (_glyph 1) _y)) (this :f_atlasWidth)) (_glyph 0))))
                (do
                    (var _x 0)
                    (while (< (let [jv _x] jv) (_glyph 2))
                        (do
                    (set ((this :f_atlas) (JR/i32 (+ _start _x))) (JR/bitOr (JR/bitAnd ((this :f_atlas) (JR/i32 (+ _start _x))) (JR/i32 0xff000000)) (JR/bitAnd _rgb 0xffffff))))
                        (do (set _x (JR/i32 (+ _x 1)))))))
                    (do (set _y (JR/i32 (+ _y 1)))))) (break))
                (do (set _i (JR/i32 (+ _i 1))))))))
    
(set jm_setText (fn jm_setText [this _value]
    (label jreturn
        (if (or (= this (jstatic_EMPTY)) (= (this :f_text) _value))
            (do
            (return jreturn)))
        (set (this :f_text) _value)
        (var _maxWidth 0)
        (do
            (var _pass 0)
            (while (< (let [jv _pass] jv) 2)
                (do
            (var _x 0)
            (var _y 0)
            (do
                (var _i 0)
                (while (< (let [jv _i] jv) (length _value))
                    (while true
                (var _letter (get _value _i))
                (if (= _letter (get "\n" 0))
                    (do
                    (set _x 0)
                    (set _y (JR/i32 (+ _y (this :f_lineHeight))))
                    (break)))
                (var _glyph (JR/invoke (this :f_glyphs) :jm_get _letter))
                (if (nil? _glyph)
                    (do
                    (break)))
                (if (and (and (and (and (> (this :f_wrap) 0) (> _x 0)) (> _i 0)) (Character/jm_isWhitespace (get _value (JR/i32 (- _i 1))))) (> (* (JR/i32 (+ _x (JR/invoke this :jm_wordWidth _i))) (this :f_scale)) (this :f_wrap)))
                    (do
                    (set _x 0)
                    (set _y (JR/i32 (+ _y (this :f_lineHeight))))))
                (if (= _pass 1)
                    (do
                    (if (>= (JR/indexOf (this :f_outlined) _letter) 0)
                        (do
                        (JR/invoke this :jm_outline _glyph (JR/i32 (+ _x (_glyph 4))) (JR/i32 (+ _y (_glyph 5))))))
                    (JR/invoke this :jm_drawGlyph _glyph (JR/i32 (+ _x (_glyph 4))) (JR/i32 (+ _y (_glyph 5))))))
                (set _maxWidth (max _maxWidth (JR/i32 (+ (JR/i32 (+ _x (_glyph 4))) (_glyph 2)))))
                (set _x (JR/i32 (+ _x (_glyph 6)))) (break))
                    (do (set _i (JR/i32 (+ _i 1))))))
            (if (= _pass 0)
                (do
                (set (this :f_width) (max 1 (JR/d2i (math/ceil (* _maxWidth (this :f_scale))))))
                (set (this :f_height) (max 1 (JR/d2i (math/ceil (* (JR/i32 (+ _y (this :f_lineHeight))) (this :f_scale))))))
                (set (this :f_mask) (JR/tagArray "I" (array/new-filled (JR/imul (this :f_width) (this :f_height)) 0)))
                (set (this :f_pixels) (JR/tagArray "I" (array/new-filled (length (this :f_mask)) 0))))))
                (do (set _pass (JR/i32 (+ _pass 1))))))
        (set (this :f_recolor) true))))
    
(set jm_drawGlyph (fn jm_drawGlyph [this _glyph _dx _dy]
        (var _left (JR/l2i (JR/javaRound (* _dx (this :f_scale)) false)))
        (var _top (JR/l2i (JR/javaRound (* _dy (this :f_scale)) false)))
        (do
            (var _y 0)
            (while (and (< (let [jv _y] jv) (* (_glyph 3) (this :f_scale))) (< (JR/i32 (+ _top (let [jv _y] jv))) (this :f_height)))
                (while true
            (if (< (JR/i32 (+ _top _y)) 0)
                (do
                (break)))
            (do
                (var _x 0)
                (while (and (< (let [jv _x] jv) (* (_glyph 2) (this :f_scale))) (< (JR/i32 (+ _left (let [jv _x] jv))) (this :f_width)))
                    (while true
                (if (< (JR/i32 (+ _left _x)) 0)
                    (do
                    (break)))
                (var _pixel ((this :f_atlas) (JR/i32 (+ (JR/i32 (+ (JR/imul (JR/i32 (+ (_glyph 1) (JR/d2i (/ _y (this :f_scale))))) (this :f_atlasWidth)) (_glyph 0))) (JR/d2i (/ _x (this :f_scale)))))))
                (if (not= (JR/urshift _pixel 24) 0)
                    (do
                    (set ((this :f_mask) (JR/i32 (+ (JR/i32 (+ (JR/imul (JR/i32 (+ _top _y)) (this :f_width)) _left)) _x))) _pixel))) (break))
                    (do (set _x (JR/i32 (+ _x 1)))))) (break))
                (do (set _y (JR/i32 (+ _y 1))))))))
    
(set jm_outline (fn jm_outline [this _glyph _dx _dy]
        (var _left (JR/d2i (* _dx (this :f_scale))))
        (var _top (JR/d2i (* _dy (this :f_scale))))
        (do
            (var _y 0)
            (while (< (let [jv _y] jv) (* (_glyph 3) (this :f_scale)))
                (do
            (do
                (var _x 0)
                (while (< (let [jv _x] jv) (* (_glyph 2) (this :f_scale)))
                    (while true
                (var _pixel ((this :f_atlas) (JR/i32 (+ (JR/i32 (+ (JR/imul (JR/i32 (+ (_glyph 1) (JR/d2i (/ _y (this :f_scale))))) (this :f_atlasWidth)) (_glyph 0))) (JR/d2i (/ _x (this :f_scale)))))))
                (if (< (JR/urshift _pixel 24) 128)
                    (do
                    (break)))
                (do
                    (var _row (max 0 (JR/i32 (- (JR/i32 (+ _top _y)) 1))))
                    (while (<= (let [jv _row] jv) (min (JR/i32 (- (this :f_height) 1)) (JR/i32 (+ (JR/i32 (+ _top _y)) 1))))
                        (do
                    (do
                        (var _col (max 0 (JR/i32 (- (JR/i32 (+ _left _x)) 1))))
                        (while (<= (let [jv _col] jv) (min (JR/i32 (- (this :f_width) 1)) (JR/i32 (+ (JR/i32 (+ _left _x)) 1))))
                            (do
                        (var _index (JR/i32 (+ (JR/imul _row (this :f_width)) _col)))
                        (if (= ((this :f_mask) _index) 0)
                            (do
                            (set ((this :f_mask) _index) (JR/i32 0xff202020)))))
                            (do (set _col (JR/i32 (+ _col 1)))))))
                        (do (set _row (JR/i32 (+ _row 1)))))) (break))
                    (do (set _x (JR/i32 (+ _x 1)))))))
                (do (set _y (JR/i32 (+ _y 1))))))))
    
(set jm_paint (fn jm_paint [this _graphics _x _y]
    (label jreturn
        (if (= (length (this :f_pixels)) 0)
            (do
            (return jreturn)))
        (if (this :f_recolor)
            (do
            (if (and (> (this :f_buttonThickness) 0) (not= (length (this :f_buttonPixels)) (length (this :f_mask))))
                (do
                (set (this :f_buttonPixels) (JR/tagArray "I" (array/new-filled (length (this :f_mask)) 0)))))
            (do
                (var _i 0)
                (while (< (let [jv _i] jv) (length (this :f_mask)))
                    (do
                (var _pixel ((this :f_mask) _i))
                (if (> (this :f_buttonThickness) 0)
                    (do
                    (set ((this :f_buttonPixels) _i) (JR/bitOr (JR/bitAnd _pixel (JR/i32 0xff000000)) (JR/bitAnd (this :f_buttonColor) 0xffffff)))))
                (var _red (JR/idiv (JR/imul (JR/bitAnd (JR/urshift _pixel 16) 255) (JR/bitAnd (JR/urshift (this :f_tint) 16) 255)) 255))
                (var _green (JR/idiv (JR/imul (JR/bitAnd (JR/urshift _pixel 8) 255) (JR/bitAnd (JR/urshift (this :f_tint) 8) 255)) 255))
                (var _blue (JR/idiv (JR/imul (JR/bitAnd _pixel 255) (JR/bitAnd (this :f_tint) 255)) 255))
                (set ((this :f_pixels) _i) (JR/bitOr (JR/bitOr (JR/bitOr (JR/bitAnd _pixel (JR/i32 0xff000000)) (JR/i32 (blshift _red 16))) (JR/i32 (blshift _green 8))) _blue)))
                    (do (set _i (JR/i32 (+ _i 1))))))
            (set (this :f_recolor) false)))
        (if (> (this :f_buttonThickness) 0)
            (do
            (do
                (var _step 0)
                (while (< (let [jv _step] jv) 16)
                    (do
                (var _dx (JR/l2i (JR/javaRound (* (this :f_buttonThickness) (math/cos (/ (* _step (Math/jstatic_PI)) 8))) false)))
                (var _dy (JR/l2i (JR/javaRound (* (this :f_buttonThickness) (math/sin (/ (* _step (Math/jstatic_PI)) 8))) false)))
                (JR/invoke _graphics :jm_drawRGB (this :f_buttonPixels) 0 (this :f_width) (JR/i32 (+ _x _dx)) (JR/i32 (+ _y _dy)) (this :f_width) (this :f_height) true))
                    (do (set _step (JR/i32 (+ _step 1))))))))
        (JR/invoke _graphics :jm_drawRGB (this :f_pixels) 0 (this :f_width) _x _y (this :f_width) (this :f_height) true))))

(set jproto @{:java-type "GDBitmapText" :java-interfaces [] :jm_buttonOutline jm_buttonOutline :types_jm_buttonOutline_2 ["Any" "INT" "String" ]  :jm_buttonOutline_2 jm_buttonOutline :jm_text jm_text :jm_text_0 jm_text :jm_tint jm_tint :jm_tint_0 jm_tint :jm_width jm_width :jm_width_0 jm_width :jm_height jm_height :jm_height_0 jm_height :jm_setTint jm_setTint :jm_setTint_1 jm_setTint :jm_wordWidth jm_wordWidth :jm_wordWidth_1 jm_wordWidth :jm_colorGlyphs jm_colorGlyphs :types_jm_colorGlyphs_2 ["Any" "String" "INT" ]  :jm_colorGlyphs_2 jm_colorGlyphs :jm_setText jm_setText :types_jm_setText_1 ["Any" "String" ]  :jm_setText_1 jm_setText :jm_drawGlyph jm_drawGlyph :jm_drawGlyph_3 jm_drawGlyph :jm_outline jm_outline :jm_outline_3 jm_outline :jm_paint jm_paint :types_jm_paint_3 ["Any" "Graphics" "INT" "INT" ]  :jm_paint_3 jm_paint})


