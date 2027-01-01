# Generated Code Do Not Modify
# package org.allbinary.game.init

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/awt/BasicStroke :as BasicStroke)
(import ../../../../java/awt/Color :as Color)
(import ../../../../java/awt/Font :as Font)
(import ../../../../java/awt/Graphics2D :as Graphics2D)
(import ../../../../java/awt/RenderingHints :as RenderingHints)
(import ../../../../java/awt/Shape :as Shape)
(import ../../../../java/awt/font/FontRenderContext :as FontRenderContext)
(import ../../../../java/awt/font/LineBreakMeasurer :as LineBreakMeasurer)
(import ../../../../java/awt/font/TextAttribute :as TextAttribute)
(import ../../../../java/awt/font/TextLayout :as TextLayout)
(import ../../../../java/awt/geom/AffineTransform :as AffineTransform)
(import ../../../../java/awt/image/BufferedImage :as BufferedImage)
(import ../../../../java/awt/image/DataBufferInt :as DataBufferInt)
(import ../../../../java/text/AttributedString :as AttributedString)
(import ../../../../java/util/ArrayList :as ArrayList)
(import ../../../../java/util/Locale :as Locale)
(import ../../../../java/util/Objects :as Objects)
(import ../../../../java/util/WeakHashMap :as WeakHashMap)
(import ../../../../org/allbinary/game/layer/GDRichText :as GDRichText)
(import ../../../../java/lang/Integer :as Integer)
(import ../../../../java/lang/Float :as Float)
(import ../../../../java/lang/StringBuilder :as StringBuilder)
(import ../../../../java/lang/Math :as Math)

# Lay out styled labels into transparent pixels for the existing game graphics surface. 
# Java class GDSwtRichText
(var jproto nil)
(var jcell_CONTEXT :jnone)
(var jstatic_CONTEXT nil)
(var jsetstatic_CONTEXT nil)
(var jnew_0 nil)
(var jm_parse nil)
(var jm_paint nil)
(JR/aliasClass (curenv) "GDSwtRichText/")
(var Span/jproto nil)
(var Span/jnew_1 nil)
(var Span/jnew_1 nil)
(var Span/jm_color nil)
(var Span/jm_apply nil)
(var Span/jm_attribute nil)
(var Line/jproto nil)
(var Line/jnew_3 nil)
(var Frame/jproto nil)
(var Frame/jnew_3 nil)

# Java member class Span
(def- jenv_Span (make-env (curenv)))
(each jform '[
# Java class Span
(var jproto nil)
(var jnew_1 nil)
(var jnew_1 nil)
(var jm_color nil)
(var jm_apply nil)
(var jm_attribute nil)

        
(set jnew_1 (JR/overload jnew_1 ["GDRichText" ] (fn  [_base]
    (var this (JR/constructorTable @{:jclass "Span" :jname "org.allbinary.game.init.Span" :f_begin 0 :f_end 0 :f_style 0 :f_size 0 :f_color 0 :f_outline 0 :f_shadow 0 :f_spacing 0.0 :f_family nil} jproto))
        
        
        
        
        
        
        
        
        
            (set (this :f_size) (_base :f_size))
            (set (this :f_color) (_base :f_color))
            (set (this :f_outline) (if (> (_base :f_outlineWidth) 0) (_base :f_outline) (JR/i32 (- 1))))
            (set (this :f_shadow) (if (_base :f_shadow) (_base :f_shadowColor) (JR/i32 (- 1))))
            (set (this :f_family) (_base :f_family))
    this)))
        
(set jnew_1 (JR/overload jnew_1 ["Span" ] (fn  [_source]
    (var this (JR/constructorTable @{:jclass "Span" :jname "org.allbinary.game.init.Span" :f_begin 0 :f_end 0 :f_style 0 :f_size 0 :f_color 0 :f_outline 0 :f_shadow 0 :f_spacing 0.0 :f_family nil} jproto))
        
        
        
        
        
        
        
        
        
            (set (this :f_style) (_source :f_style))
            (set (this :f_size) (_source :f_size))
            (set (this :f_family) (_source :f_family))
            (set (this :f_color) (_source :f_color))
            (set (this :f_spacing) (_source :f_spacing))
            (set (this :f_outline) (_source :f_outline))
            (set (this :f_shadow) (_source :f_shadow))
    this)))
        
(set jm_color (fn jm_color [_value]
    (label jreturn
            (do (def jswitch (JR/toLowerCase _value (Locale/jstatic_ROOT)))
                (cond
                    (or (= jswitch "red")) (do
                    (return jreturn 0xff0000))
                    (or (= jswitch "blue")) (do
                    (return jreturn 0x0000ff))
                    (or (= jswitch "green")) (do
                    (return jreturn 0x008000))
                    (or (= jswitch "yellow")) (do
                    (return jreturn 0xffff00))
                    (or (= jswitch "white")) (do
                    (return jreturn 0xffffff))
                    (or (= jswitch "black")) (do
                    (return jreturn 0))
                    (do
                    (return jreturn (GDRichText/jm_rgb _value))))))))
        
(set jm_apply (fn jm_apply [this _tag]
    (label jreturn
            (var _equal (JR/indexOf _tag (get "=" 0)))
            (var _token (if (< _equal 0) _tag (JR/substring _tag 0 _equal)))
            (var _value (JR/substring _tag (JR/i32 (+ _equal 1))))
            (try
                (do
                (do (def jswitch _token)
                    (cond
                        (or (= jswitch "b")) (do
                        (set (this :f_style) (JR/bitOr (this :f_style) (Font/jstatic_BOLD)))
                        nil)
                        (or (= jswitch "i")) (do
                        (set (this :f_style) (JR/bitOr (this :f_style) (Font/jstatic_ITALIC)))
                        nil)
                        (or (= jswitch "color")) (do
                        (set (this :f_color) (jm_color _value))
                        nil)
                        (or (= jswitch "outline")) (do
                        (set (this :f_outline) (jm_color _value))
                        nil)
                        (or (= jswitch "shadow")) (do
                        (set (this :f_shadow) (jm_color _value))
                        nil)
                        (or (= jswitch "font")) (do
                        (set (this :f_family) (if (JR/equalsIgnoreCase "times" _value) "Serif" _value))
                        nil)
                        (or (= jswitch "size")) (do
                        (set (this :f_size) (min 512 (max 1 (Integer/jm_parseInt _value))))
                        nil)
                        (or (= jswitch "spacing")) (do
                        (set (this :f_spacing) (/ (Float/jm_parseFloat _value) (max 1 (this :f_size))))
                        nil)
                        (do
                        (return jreturn false))))
                (return jreturn true))
                ([jerror jfiber] (do (def jexception (JR/javaException jerror)) (cond (or (JR/exceptionIs jexception "IllegalArgumentException"))
                (do (var _invalid jexception)
                (return jreturn false)) (propagate jerror jfiber))))))))
        
(set jm_attribute (fn jm_attribute [this _text]
            (var _font (Font/jnew_3 (this :f_family) (this :f_style) (this :f_size)))
            (JR/invoke _text :jm_addAttribute (TextAttribute/jstatic_FAMILY) (JR/invoke _font :jm_getFamily) (this :f_begin) (this :f_end))
            (JR/invoke _text :jm_addAttribute (TextAttribute/jstatic_SIZE) (this :f_size) (this :f_begin) (this :f_end))
            (JR/invoke _text :jm_addAttribute (TextAttribute/jstatic_FOREGROUND) (Color/jnew_1 (this :f_color)) (this :f_begin) (this :f_end))
            (if (JR/invoke _font :jm_isBold)
                (do
                (JR/invoke _text :jm_addAttribute (TextAttribute/jstatic_WEIGHT) (TextAttribute/jstatic_WEIGHT_BOLD) (this :f_begin) (this :f_end))))
            (if (JR/invoke _font :jm_isItalic)
                (do
                (JR/invoke _text :jm_addAttribute (TextAttribute/jstatic_POSTURE) (TextAttribute/jstatic_POSTURE_OBLIQUE) (this :f_begin) (this :f_end))))
            (if (not= (this :f_spacing) 0)
                (do
                (JR/invoke _text :jm_addAttribute (TextAttribute/jstatic_TRACKING) (this :f_spacing) (this :f_begin) (this :f_end))))))

(set jproto @{:java-type "Span" :java-interfaces [] :jm_apply jm_apply :types_jm_apply_1 ["Any" "String" ]  :jm_apply_1 jm_apply :jm_attribute jm_attribute :types_jm_attribute_1 ["Any" "AttributedString" ]  :jm_attribute_1 jm_attribute})

] (eval jform jenv_Span))
(JR/mergeClass (curenv) jenv_Span "Span/")

# Java member class Line
(def- jenv_Line (make-env (curenv)))
(each jform '[
# Java class Line
(var jproto nil)
(var jnew_3 nil)

        
(set jnew_3 (fn jnew_3 [_layout _start _baseline]
    (var this (JR/constructorTable @{:jclass "Line" :jname "org.allbinary.game.init.Line" :f_layout nil :f_start 0 :f_baseline 0} jproto))
        
        
        
            (set (this :f_layout) _layout)
            (set (this :f_start) _start)
            (set (this :f_baseline) _baseline)
    this))

(set jproto @{:java-type "Line" :java-interfaces [] })

] (eval jform jenv_Line))
(JR/mergeClass (curenv) jenv_Line "Line/")

# Java member class Frame
(def- jenv_Frame (make-env (curenv)))
(each jform '[
# Java class Frame
(var jproto nil)
(var jnew_3 nil)

        
(set jnew_3 (fn jnew_3 [_style _source _signature]
    (var this (JR/constructorTable @{:jclass "Frame" :jname "org.allbinary.game.init.Frame" :f_source nil :f_signature 0 :f_width 0 :f_height 0 :f_pixels nil} jproto))
        
        
        
        
        
            (set (this :f_source) _source)
            (set (this :f_signature) _signature)
            (var _spans (ArrayList/jnew_0))
            (var _plain (GDSwtRichText/jm_parse _source _style _spans))
            (set (_style :f_drawnStyles) (JR/invoke _spans :jm_size))
            (var _text (AttributedString/jnew_1 (if (= _plain "") " " _plain)))
            (do (def jeach (JR/iterableValues _spans)) (var jindex 0)
                (while (< jindex (length jeach)) (var _span (jeach jindex)) (++ jindex)
                    (do
                (JR/invoke _span :jm_attribute _text))))
            (if (= _plain "")
                (do
                (JR/invoke _text :jm_addAttribute (TextAttribute/jstatic_FONT) (Font/jnew_3 (_style :f_family) (Font/jstatic_PLAIN) (_style :f_size)))))
            (var _lines (ArrayList/jnew_0))
            (var _measure (LineBreakMeasurer/jnew_2 (JR/invoke _text :jm_getIterator) (GDSwtRichText/jstatic_CONTEXT)))
            (var _top 2)
            (var _widest 1)
            (var _widthLimit (if (> (_style :f_wrap) 0) (min (_style :f_wrap) 4096) 4096))
            (do
                (while (and (< (JR/invoke _measure :jm_getPosition) (length _plain)) (< _top 4096))
                    (while true
                (var _first (JR/invoke _measure :jm_getPosition))
                (if (= (get _plain _first) (get "\n" 0))
                    (do
                    (JR/invoke _measure :jm_setPosition (JR/i32 (+ _first 1)))
                    (set _top (JR/i32 (+ _top (_style :f_size))))
                    (break)))
                (var _next (JR/indexOf _plain (get "\n" 0) _first))
                (var _layout (JR/invoke _measure :jm_nextLayout _widthLimit (if (< _next 0) (length _plain) _next) false))
                (set _top (JR/i32 (+ _top (JR/d2i (math/ceil (JR/invoke _layout :jm_getAscent))))))
                (JR/invoke _lines :jm_add (Line/jnew_3 _layout _first _top))
                (set _widest (max _widest (JR/d2i (math/ceil (JR/invoke _layout :jm_getAdvance)))))
                (set _top (JR/i32 (+ _top (JR/d2i (math/ceil (JR/i32 (+ (JR/invoke _layout :jm_getDescent) (JR/invoke _layout :jm_getLeading))))))))
                (if (= _next (JR/invoke _measure :jm_getPosition))
                    (do
                    (JR/invoke _measure :jm_setPosition (JR/i32 (+ _next 1))))) (break))))
            (set (_style :f_drawnLines) (JR/invoke _lines :jm_size))
            (set (this :f_width) (min 4104 (JR/i32 (+ (if (> (_style :f_wrap) 0) _widthLimit _widest) 8))))
            (set (this :f_height) (min 4104 (JR/i32 (+ _top 6))))
            (var _image (BufferedImage/jnew_3 (this :f_width) (this :f_height) (BufferedImage/jstatic_TYPE_INT_ARGB)))
            (var _g (JR/invoke _image :jm_createGraphics))
            (defer (do
                (JR/invoke _g :jm_dispose))
                (try
                (do
                (JR/invoke _g :jm_setRenderingHint (RenderingHints/jstatic_KEY_ANTIALIASING) (RenderingHints/jstatic_VALUE_ANTIALIAS_ON))
                (JR/invoke _g :jm_setRenderingHint (RenderingHints/jstatic_KEY_TEXT_ANTIALIASING) (RenderingHints/jstatic_VALUE_TEXT_ANTIALIAS_ON))
                (do (def jeach (JR/iterableValues _lines)) (var jindex 0)
                    (while (< jindex (length jeach)) (var _line (jeach jindex)) (++ jindex)
                        (do
                    (var _layout (_line :f_layout))
                    (var _spare (JR/i32 (- (JR/i32 (- (this :f_width) 8)) (JR/invoke _layout :jm_getAdvance))))
                    (var _x (+ 2 (if (= "center" (_style :f_align)) (/ _spare 2) (if (= "right" (_style :f_align)) _spare 0))))
                    (var _position (AffineTransform/jm_getTranslateInstance _x (_line :f_baseline)))
                    (do (def jeach (JR/iterableValues _spans)) (var jindex 0)
                        (while (< jindex (length jeach)) (var _span (jeach jindex)) (++ jindex)
                            (while true
                        (if (and (< (_span :f_shadow) 0) (< (_span :f_outline) 0))
                            (do
                            (break)))
                        (var _start (max 0 (JR/i32 (- (_span :f_begin) (_line :f_start)))))
                        (var _end (min (JR/invoke _layout :jm_getCharacterCount) (JR/i32 (- (_span :f_end) (_line :f_start)))))
                        (if (>= _start _end)
                            (do
                            (break)))
                        (var _glyphs (JR/invoke _layout :jm_getOutline _position))
                        (var _selection (JR/invoke _position :jm_createTransformedShape (JR/invoke _layout :jm_getLogicalHighlightShape _start _end)))
                        (JR/invoke _g :jm_setClip _selection)
                        (if (>= (_span :f_shadow) 0)
                            (do
                            (var _distance (if (_style :f_markup) 2 (_style :f_distance)))
                            (var _angle (if (_style :f_markup) (/ (Math/jstatic_PI) 4) (* (_style :f_direction) (/ math/pi 180))))
                            (var _shadow (AffineTransform/jm_getTranslateInstance (* _distance (math/cos _angle)) (* _distance (math/sin _angle))))
                            (JR/invoke _g :jm_setColor (Color/jnew_1 (_span :f_shadow)))
                            (JR/invoke _g :jm_fill (JR/invoke _shadow :jm_createTransformedShape _glyphs))))
                        (if (>= (_span :f_outline) 0)
                            (do
                            (JR/invoke _g :jm_setColor (Color/jnew_1 (_span :f_outline)))
                            (JR/invoke _g :jm_setStroke (BasicStroke/jnew_1 (* (max 1 (_style :f_outlineWidth)) 2)))
                            (JR/invoke _g :jm_draw _glyphs)))
                        (JR/invoke _g :jm_setClip nil) (break))))
                    (JR/invoke _layout :jm_draw _g _x (_line :f_baseline))))))
                ([jerror jfiber] (propagate jerror jfiber))))
            (set (this :f_pixels) (JR/invoke (JR/invoke (JR/invoke _image :jm_getRaster) :jm_getDataBuffer) :jm_getData))
    this))

(set jproto @{:java-type "Frame" :java-interfaces [] })

] (eval jform jenv_Frame))
(JR/mergeClass (curenv) jenv_Frame "Frame/")

(set jstatic_CONTEXT (fn jstatic_CONTEXT []
  (when (= jcell_CONTEXT :jnone) (set jcell_CONTEXT (FontRenderContext/jnew_3 (AffineTransform/jnew_0) true true)))
  jcell_CONTEXT))
(set jsetstatic_CONTEXT (fn jsetstatic_CONTEXT [value] (set jcell_CONTEXT value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDSwtRichText" :jname "org.allbinary.game.init.GDSwtRichText" :f_cache nil} jproto))
    (JR/initReceiver this GDRichText/Renderer/jproto GDRichText/Renderer/jnew_0)
    (put this :f_cache (WeakHashMap/jnew_0))
    this))

    
(set jm_parse (fn jm_parse [_source _base _spans]
        (var _stack (ArrayList/jnew_0))
        (var _plain (StringBuilder/jnew_0))
        (var _current (Span/jnew_1 _base))
        (do
            (var _i 0)
            (while (< (let [jv _i] jv) (length _source))
                (while true
            (var _ch (get _source _i))
            (if (and (_base :f_markup) (= _ch (get "[" 0)))
                (do
                (var _end (JR/indexOf _source (get "]" 0) (JR/i32 (+ _i 1))))
                (if (> _end _i)
                    (do
                    (var _tag (JR/substring _source (JR/i32 (+ _i 1)) _end))
                    (var _close (and (JR/startsWith _tag "/") (not (JR/invoke _stack :jm_isEmpty))))
                    (var _next (if _close (Span/jnew_1 (JR/invoke _stack :jm_get (JR/i32 (- (JR/invoke _stack :jm_size) 1)))) (Span/jnew_1 _current)))
                    (if (or _close (JR/invoke _next :jm_apply _tag))
                        (do
                        (set (_current :f_end) (JR/invoke _plain :jm_length))
                        (if (> (_current :f_end) (_current :f_begin))
                            (do
                            (JR/invoke _spans :jm_add _current)))
                        (if _close
                            (do
                            (JR/invoke _stack :jm_remove (JR/i32 (- (JR/invoke _stack :jm_size) 1))))
                            (do
                            (JR/invoke _stack :jm_add _current)))
                        (set _current _next)
                        (set (_current :f_begin) (JR/invoke _plain :jm_length))
                        (set _i _end)
                        (break)))))))
            (if (not= _ch (get "\r" 0))
                (do
                (JR/invoke _plain :jm_append (JR/charString _ch)))) (break))
                (do (set _i (JR/i32 (+ _i 1))))))
        (set (_current :f_end) (JR/invoke _plain :jm_length))
        (if (> (_current :f_end) (_current :f_begin))
            (do
            (JR/invoke _spans :jm_add _current)))
        (JR/invoke _plain :jm_toString)))
    
(set jm_paint (fn jm_paint [this _style _graphics _layer _x _y]
        (var _content (JR/invoke _layer :jm_Text))
        (var _signature (Objects/jm_hash (_style :f_family) (_style :f_align) (_style :f_size) (_style :f_color) (_style :f_wrap) (_style :f_shadow) (_style :f_shadowColor) (_style :f_outline) (_style :f_outlineWidth) (_style :f_distance) (_style :f_direction)))
        (var _frame (JR/invoke (this :f_cache) :jm_get _style))
        (if (or (or (nil? _frame) (not= (_frame :f_signature) _signature)) (not (= (_frame :f_source) _content)))
            (do
            (set _frame (Frame/jnew_3 _style _content _signature))
            (JR/invoke (this :f_cache) :jm_put _style _frame)
            (JR/invoke _layer :jm_setTextGeometry (_frame :f_width) (_frame :f_height))))
        (var _alpha (min 255 (max 0 (JR/d2i ((_layer :f_gdObject) :f_opacity)))))
        (if (> _alpha 0)
            (do
            (var _pixels nil)
            (if (= _alpha 255)
                (do
                (set _pixels (_frame :f_pixels)))
                (do
                (set _pixels (JR/tagArray "I" (array/new-filled (length (_frame :f_pixels)) 0)))
                (do
                    (var _i 0)
                    (while (< (let [jv _i] jv) (length _pixels))
                        (do
                    (var _rgba ((_frame :f_pixels) _i))
                    (set (_pixels _i) (JR/bitOr (JR/i32 (blshift (JR/idiv (JR/imul (JR/urshift _rgba 24) _alpha) 255) 24)) (JR/bitAnd _rgba 0xffffff))))
                        (do (set _i (JR/i32 (+ _i 1))))))))
            (JR/invoke _graphics :jm_drawRGB _pixels 0 (_frame :f_width) _x _y (_frame :f_width) (_frame :f_height) true)))
        true))

(set jproto (table/setproto @{:java-type "GDSwtRichText" :java-interfaces [] :jm_paint jm_paint :types_jm_paint_5 ["Any" "GDRichText" "Graphics" "GDGameLayer" "INT" "INT" ]  :jm_paint_5 jm_paint} GDRichText/Renderer/jproto))


