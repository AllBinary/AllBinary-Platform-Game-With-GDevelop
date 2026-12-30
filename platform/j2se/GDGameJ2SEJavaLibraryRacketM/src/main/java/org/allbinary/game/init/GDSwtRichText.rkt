#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.init

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/awt/BasicStroke.rkt"
  "../../../../java/awt/Color.rkt"
  "../../../../java/awt/Font.rkt"
  "../../../../java/awt/Graphics2D.rkt"
  "../../../../java/awt/RenderingHints.rkt"
  "../../../../java/awt/Shape.rkt"
  "../../../../java/awt/font/FontRenderContext.rkt"
  "../../../../java/awt/font/LineBreakMeasurer.rkt"
  "../../../../java/awt/font/TextAttribute.rkt"
  "../../../../java/awt/font/TextLayout.rkt"
  "../../../../java/awt/geom/AffineTransform.rkt"
  "../../../../java/awt/image/BufferedImage.rkt"
  "../../../../java/awt/image/DataBufferInt.rkt"
  "../../../../java/text/AttributedString.rkt"
  "../../../../java/util/ArrayList.rkt"
  "../../../../java/util/Locale.rkt"
  "../../../../java/util/Objects.rkt"
  "../../../../java/util/WeakHashMap.rkt"
  "../../../../java/lang/Integer.rkt"
  "../../../../java/lang/Float.rkt"
  "../../../../java/lang/StringBuilder.rkt"
  "./GDRichText_Renderer.rkt")
(lazy-require ["../../../../org/allbinary/game/layer/GDRichText.rkt" (GDRichText.jm_rgb_1)])
(provide (all-defined-out))

; Lay out styled labels into transparent pixels for the existing game graphics surface. 
(define GDSwtRichText%
  (class GDRichText_Renderer%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.init.GDSwtRichText")
    (field [f_cache JR.null])
    (define/override (jm_paint_5 _style _graphics _layer _x _y)
    (let ([_content JR.null][_signature JR.null][_frame JR.null][_alpha JR.null][_pixels JR.null][_rgba JR.null][_i JR.null])
      (let/ec jreturn
        (set! _content (JR.send _layer jm_Text_0))
        (set! _signature (Objects.jm_hash_11 (JR.get-field f_family _style) (JR.get-field f_align _style) (JR.get-field f_size _style) (JR.get-field f_color _style) (JR.get-field f_wrap _style) (JR.get-field f_shadow _style) (JR.get-field f_shadowColor _style) (JR.get-field f_outline _style) (JR.get-field f_outlineWidth _style) (JR.get-field f_distance _style) (JR.get-field f_direction _style)))
        (set! _frame (JR.send (JR.get-field f_cache this) jm_get_1 _style))
        (when (or (or (JR.null? _frame) (not (= (JR.get-field f_signature _frame) _signature))) (not (JR.equals (JR.get-field f_source _frame) _content)))
            (begin
            (set! _frame (GDSwtRichText_Frame.jnew_3 _style _content _signature))
            (JR.send (JR.get-field f_cache this) jm_put_2 _style _frame)
            (JR.send _layer jm_setTextGeometry_2 (JR.get-field f_width _frame) (JR.get-field f_height _frame))))
        (set! _alpha (min 255 (max 0 (JR.castIntegral 'INT (JR.get-field f_opacity (JR.get-field f_gdObject _layer))))))
        (when (> _alpha 0)
            (begin
            (set! _pixels JR.null)
            (if (= _alpha 255)
                (begin
                (set! _pixels (JR.get-field f_pixels _frame)))
                (begin
                (set! _pixels (JR.newTypedArray #\I 0 (JR.length (JR.get-field f_pixels _frame))))
                (begin
                    (set! _i 0)
                    (let/ec jbreak (let jloop () (when (< _i (JR.length _pixels))
                        (let/ec jcontinue
                    (set! _rgba (vector-ref (JR.get-field f_pixels _frame) _i))
                    (vector-set! _pixels _i (bitwise-ior (JR.i32 (arithmetic-shift (JR.idiv (JR.i32 (* (JR.urshift _rgba 24) _alpha)) 255) (bitwise-and 24 31))) (bitwise-and _rgba #xffffff))))
                        (set! _i (JR.i32 (+ _i 1))) (jloop)))))))
            (JR.send _graphics jm_drawRGB_8 _pixels 0 (JR.get-field f_width _frame) _x _y (JR.get-field f_width _frame) (JR.get-field f_height _frame) #t)))
        (jreturn #t))))))
(define (GDSwtRichText.jclassValue) GDSwtRichText%)
(JR.registerType "GDSwtRichText" GDSwtRichText%)

(define GDSwtRichText.jcell_CONTEXT 'jnone)
(define (GDSwtRichText.jstatic_CONTEXT)
  (when (eq? GDSwtRichText.jcell_CONTEXT 'jnone) (set! GDSwtRichText.jcell_CONTEXT (FontRenderContext.jnew_3 (AffineTransform.jnew_0) #t #t)))
  GDSwtRichText.jcell_CONTEXT)
(define (GDSwtRichText.jsetstatic_CONTEXT value) (set! GDSwtRichText.jcell_CONTEXT value))

(define (GDSwtRichText.jinit_0 this)
    (set-field! f_cache this (WeakHashMap.jnew_0))
  (void))
(define (GDSwtRichText.jnew_0)
  (define this (new GDSwtRichText% [jclass "GDSwtRichText"]))
  (GDSwtRichText.jinit_0 this)
  this)

(define (GDSwtRichText.jm_parse_3 _source _base _spans)
    (let ([_stack JR.null][_plain JR.null][_current JR.null][_ch JR.null][_end JR.null][_tag JR.null][_close JR.null][_next JR.null][_i JR.null])
      (let/ec jreturn
        (set! _stack (ArrayList.jnew_0))
        (set! _plain (StringBuilder.jnew_0))
        (set! _current (GDSwtRichText_Span.jnew_1 _base))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (string-length _source))
                (let/ec jcontinue
            (set! _ch (JR.charAt _source _i))
            (when (and (JR.get-field f_markup _base) (= _ch (char->integer #\[)))
                (begin
                (set! _end (JR.indexOf _source (char->integer #\]) (JR.i32 (+ _i 1))))
                (when (> _end _i)
                    (begin
                    (set! _tag (JR.substring _source (JR.i32 (+ _i 1)) _end))
                    (set! _close (and (JR.startsWith _tag "/") (not (JR.send _stack jm_isEmpty_0))))
                    (set! _next (if _close (GDSwtRichText_Span.jnew_1 (JR.send _stack jm_get_1 (JR.i32 (- (JR.send _stack jm_size_0) 1)))) (GDSwtRichText_Span.jnew_1 _current)))
                    (when (or _close (JR.send _next jm_apply_1 _tag))
                        (begin
                        (JR.set-field! f_end _current (JR.valueCall _plain 'jm_length_0))
                        (when (> (JR.get-field f_end _current) (JR.get-field f_begin _current))
                            (begin
                            (JR.send _spans jm_add_1 _current)))
                        (if _close
                            (begin
                            (JR.send _stack jm_remove_1 (JR.i32 (- (JR.send _stack jm_size_0) 1))))
                            (begin
                            (JR.send _stack jm_add_1 _current)))
                        (set! _current _next)
                        (JR.set-field! f_begin _current (JR.valueCall _plain 'jm_length_0))
                        (set! _i _end)
                        (jcontinue (void))))))))
            (when (not (= _ch 13))
                (begin
                (send _plain jm_append_1 (JR.charString _ch)))))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (JR.set-field! f_end _current (JR.valueCall _plain 'jm_length_0))
        (when (> (JR.get-field f_end _current) (JR.get-field f_begin _current))
            (begin
            (JR.send _spans jm_add_1 _current)))
        (jreturn (JR.send _plain jm_toString_0)))))

(define GDSwtRichText_Span%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.init.GDSwtRichText_Span")
    (field [f_begin 0])
    (field [f_end 0])
    (field [f_style 0])
    (field [f_size 0])
    (field [f_color 0])
    (field [f_outline 0])
    (field [f_shadow 0])
    (field [f_spacing 0.0])
    (field [f_family JR.null])
    (define/public (jm_apply_1 _tag)
    (let ([_equal JR.null][_token JR.null][_value JR.null])
      (let/ec jreturn
            (set! _equal (JR.indexOf _tag (char->integer #\=)))
            (set! _token (if (< _equal 0) _tag (JR.substring _tag 0 _equal)))
            (set! _value (JR.substring _tag (JR.i32 (+ _equal 1))))
            (with-handlers ([(lambda (jerror) (JR.catches? jerror "IllegalArgumentException")) (lambda (jerror) (let ([_invalid (JR.caughtThrowable jerror)])
                (jreturn #f)))])
                (let ([jswitch _token]) (let/ec jbreak (letrec (
                [jcase1 (lambda () (void)
                        (JR.update! (JR.get-field f_style this) jold (bitwise-ior jold (Font.jstatic_BOLD)))
                        (jbreak (void)) (jcase2))]
                [jcase2 (lambda () (void)
                        (JR.update! (JR.get-field f_style this) jold (bitwise-ior jold (Font.jstatic_ITALIC)))
                        (jbreak (void)) (jcase3))]
                [jcase3 (lambda () (void)
                        (JR.set-field! f_color this (GDSwtRichText_Span.jm_color_1 _value))
                        (jbreak (void)) (jcase4))]
                [jcase4 (lambda () (void)
                        (JR.set-field! f_outline this (GDSwtRichText_Span.jm_color_1 _value))
                        (jbreak (void)) (jcase5))]
                [jcase5 (lambda () (void)
                        (JR.set-field! f_shadow this (GDSwtRichText_Span.jm_color_1 _value))
                        (jbreak (void)) (jcase6))]
                [jcase6 (lambda () (void)
                        (JR.set-field! f_family this (if (JR.equalsIgnoreCase "times" _value) "Serif" _value))
                        (jbreak (void)) (jcase7))]
                [jcase7 (lambda () (void)
                        (JR.set-field! f_size this (min 512 (max 1 (Integer.jm_parseInt_1 _value))))
                        (jbreak (void)) (jcase8))]
                [jcase8 (lambda () (void)
                        (JR.set-field! f_spacing this (JR.idiv (Float.jm_parseFloat_1 _value) (max 1 (JR.get-field f_size this))))
                        (jbreak (void)) (jcase9))]
                [jcase9 (lambda () (void)
                        (jreturn #f))]) (cond
                [(or (equal? jswitch "b")) (jcase1)]
                [(or (equal? jswitch "i")) (jcase2)]
                [(or (equal? jswitch "color")) (jcase3)]
                [(or (equal? jswitch "outline")) (jcase4)]
                [(or (equal? jswitch "shadow")) (jcase5)]
                [(or (equal? jswitch "font")) (jcase6)]
                [(or (equal? jswitch "size")) (jcase7)]
                [(or (equal? jswitch "spacing")) (jcase8)] [else (jcase9)]))))
                (jreturn #t)))))
    (define/public (jm_attribute_1 _text)
    (let ([_font JR.null])
      (let/ec jreturn
            (set! _font (Font.jnew_3 (JR.get-field f_family this) (JR.get-field f_style this) (JR.get-field f_size this)))
            (JR.send _text jm_addAttribute_4 (TextAttribute.jstatic_FAMILY) (JR.send _font jm_getFamily_0) (JR.get-field f_begin this) (JR.get-field f_end this))
            (JR.send _text jm_addAttribute_4 (TextAttribute.jstatic_SIZE) (JR.f32 (JR.get-field f_size this)) (JR.get-field f_begin this) (JR.get-field f_end this))
            (JR.send _text jm_addAttribute_4 (TextAttribute.jstatic_FOREGROUND) (Color.jnew_1 (JR.get-field f_color this)) (JR.get-field f_begin this) (JR.get-field f_end this))
            (when (JR.send _font jm_isBold_0)
                (begin
                (JR.send _text jm_addAttribute_4 (TextAttribute.jstatic_WEIGHT) (TextAttribute.jstatic_WEIGHT_BOLD) (JR.get-field f_begin this) (JR.get-field f_end this))))
            (when (JR.send _font jm_isItalic_0)
                (begin
                (JR.send _text jm_addAttribute_4 (TextAttribute.jstatic_POSTURE) (TextAttribute.jstatic_POSTURE_OBLIQUE) (JR.get-field f_begin this) (JR.get-field f_end this))))
            (when (not (= (JR.get-field f_spacing this) 0.0))
                (begin
                (JR.send _text jm_addAttribute_4 (TextAttribute.jstatic_TRACKING) (JR.get-field f_spacing this) (JR.get-field f_begin this) (JR.get-field f_end this)))))))))
(define (GDSwtRichText_Span.jclassValue) GDSwtRichText_Span%)
(JR.registerType "GDSwtRichText_Span" GDSwtRichText_Span%)

(define (GDSwtRichText_Span.jinit_1 this jp1)
      (cond
        [(and (or (JR.null? jp1) (is-a? jp1 GDSwtRichText_Span%)))
         ((lambda (_source)
        
        
        
        
        
        
        
        
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_style this (JR.get-field f_style _source))
            (JR.set-field! f_size this (JR.get-field f_size _source))
            (JR.set-field! f_family this (JR.get-field f_family _source))
            (JR.set-field! f_color this (JR.get-field f_color _source))
            (JR.set-field! f_spacing this (JR.get-field f_spacing _source))
            (JR.set-field! f_outline this (JR.get-field f_outline _source))
            (JR.set-field! f_shadow this (JR.get-field f_shadow _source))))) jp1)]
        [else
         ((lambda (_base)
        
        
        
        
        
        
        
        
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_size this (JR.get-field f_size _base))
            (JR.set-field! f_color this (JR.get-field f_color _base))
            (JR.set-field! f_outline this (if (> (JR.get-field f_outlineWidth _base) 0) (JR.get-field f_outline _base) (JR.i32 (- 1))))
            (JR.set-field! f_shadow this (if (JR.get-field f_shadow _base) (JR.get-field f_shadowColor _base) (JR.i32 (- 1))))
            (JR.set-field! f_family this (JR.get-field f_family _base))))) jp1)]))

(define (GDSwtRichText_Span.jnew_1 jp1)
  (define this (new GDSwtRichText_Span% [jclass "GDSwtRichText_Span"]))
  (GDSwtRichText_Span.jinit_1 this jp1)
  this)

(define (GDSwtRichText_Span.jm_color_1 _value)
    (let ()
      (let/ec jreturn
            (let ([jswitch (JR.toLowerCase _value (Locale.jstatic_ROOT))]) (let/ec jbreak (letrec (
            [jcase1 (lambda () (void)
                    (jreturn #xff0000) (jcase2))]
            [jcase2 (lambda () (void)
                    (jreturn #x0000ff) (jcase3))]
            [jcase3 (lambda () (void)
                    (jreturn #x008000) (jcase4))]
            [jcase4 (lambda () (void)
                    (jreturn #xffff00) (jcase5))]
            [jcase5 (lambda () (void)
                    (jreturn #xffffff) (jcase6))]
            [jcase6 (lambda () (void)
                    (jreturn 0) (jcase7))]
            [jcase7 (lambda () (void)
                    (jreturn (GDRichText.jm_rgb_1 _value)))]) (cond
            [(or (equal? jswitch "red")) (jcase1)]
            [(or (equal? jswitch "blue")) (jcase2)]
            [(or (equal? jswitch "green")) (jcase3)]
            [(or (equal? jswitch "yellow")) (jcase4)]
            [(or (equal? jswitch "white")) (jcase5)]
            [(or (equal? jswitch "black")) (jcase6)] [else (jcase7)])))))))


(define GDSwtRichText_Line%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.init.GDSwtRichText_Line")
    (field [f_layout JR.null])
    (field [f_start 0])
    (field [f_baseline 0])))
(define (GDSwtRichText_Line.jclassValue) GDSwtRichText_Line%)
(JR.registerType "GDSwtRichText_Line" GDSwtRichText_Line%)

(define (GDSwtRichText_Line.jinit_3 this _layout _start _baseline)
        
        
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_layout this _layout)
            (JR.set-field! f_start this _start)
            (JR.set-field! f_baseline this _baseline))))
(define (GDSwtRichText_Line.jnew_3 _layout _start _baseline)
  (define this (new GDSwtRichText_Line% [jclass "GDSwtRichText_Line"]))
  (GDSwtRichText_Line.jinit_3 this _layout _start _baseline)
  this)


(define GDSwtRichText_Frame%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.init.GDSwtRichText_Frame")
    (field [f_source JR.null])
    (field [f_signature 0])
    (field [f_width 0])
    (field [f_height 0])
    (field [f_pixels JR.null])))
(define (GDSwtRichText_Frame.jclassValue) GDSwtRichText_Frame%)
(JR.registerType "GDSwtRichText_Frame" GDSwtRichText_Frame%)

(define (GDSwtRichText_Frame.jinit_3 this _style _source _signature)
        
        
        
        
        
    (let ([_spans JR.null][_plain JR.null][_text JR.null][_span JR.null][_lines JR.null][_measure JR.null][_top JR.null][_widest JR.null][_widthLimit JR.null][_first JR.null][_next JR.null][_layout JR.null][_image JR.null][_g JR.null][_spare JR.null][_x JR.null][_position JR.null][_start JR.null][_end JR.null][_glyphs JR.null][_selection JR.null][_distance JR.null][_angle JR.null][_shadow JR.null][_line JR.null])
      (let/ec jreturn
            (JR.set-field! f_source this _source)
            (JR.set-field! f_signature this _signature)
            (set! _spans (ArrayList.jnew_0))
            (set! _plain (GDSwtRichText.jm_parse_3 _source _style _spans))
            (JR.set-field! f_drawnStyles _style (JR.send _spans jm_size_0))
            (set! _text (AttributedString.jnew_1 (if (= (string-length _plain) 0) " " _plain)))
            (let/ec jbreak (JR.forEach _spans (lambda (_span)
                    (let/ec jcontinue
                (JR.send _span jm_attribute_1 _text)))))
            (when (= (string-length _plain) 0)
                (begin
                (JR.send _text jm_addAttribute_2 (TextAttribute.jstatic_FONT) (Font.jnew_3 (JR.get-field f_family _style) (Font.jstatic_PLAIN) (JR.get-field f_size _style)))))
            (set! _lines (ArrayList.jnew_0))
            (set! _measure (LineBreakMeasurer.jnew_2 (JR.send _text jm_getIterator_0) (GDSwtRichText.jstatic_CONTEXT)))
            (set! _top 2)
            (set! _widest 1)
            (set! _widthLimit (if (> (JR.get-field f_wrap _style) 0) (min (JR.get-field f_wrap _style) 4096) 4096))
            (let/ec jbreak (let jloop () (when (and (< (JR.send _measure jm_getPosition_0) (string-length _plain)) (< _top 4096))
                    (let/ec jcontinue
                (set! _first (JR.send _measure jm_getPosition_0))
                (when (eq? (JR.charAt _plain _first) 10)
                    (begin
                    (JR.send _measure jm_setPosition_1 (JR.i32 (+ _first 1)))
                    (set! _top (JR.i32 (+ _top (JR.get-field f_size _style))))
                    (jcontinue (void))))
                (set! _next (JR.indexOf _plain 10 _first))
                (set! _layout (JR.send _measure jm_nextLayout_3 _widthLimit (if (< _next 0) (string-length _plain) _next) #f))
                (set! _top (JR.i32 (+ _top (JR.castIntegral 'INT (ceil (JR.send _layout jm_getAscent_0))))))
                (JR.send _lines jm_add_1 (GDSwtRichText_Line.jnew_3 _layout _first _top))
                (set! _widest (max _widest (JR.castIntegral 'INT (ceil (JR.send _layout jm_getAdvance_0)))))
                (set! _top (JR.i32 (+ _top (JR.castIntegral 'INT (ceil (JR.i32 (+ (JR.send _layout jm_getDescent_0) (JR.send _layout jm_getLeading_0))))))))
                (when (= _next (JR.send _measure jm_getPosition_0))
                    (begin
                    (JR.send _measure jm_setPosition_1 (JR.i32 (+ _next 1)))))) (jloop))))
            (JR.set-field! f_drawnLines _style (JR.send _lines jm_size_0))
            (JR.set-field! f_width this (min 4104 (JR.i32 (+ (if (> (JR.get-field f_wrap _style) 0) _widthLimit _widest) 8))))
            (JR.set-field! f_height this (min 4104 (JR.i32 (+ _top 6))))
            (set! _image (BufferedImage.jnew_3 (JR.get-field f_width this) (JR.get-field f_height this) (BufferedImage.jstatic_TYPE_INT_ARGB)))
            (set! _g (JR.send _image jm_createGraphics_0))
            (dynamic-wind void (lambda () (begin
                (JR.send _g jm_setRenderingHint_2 (RenderingHints.jstatic_KEY_ANTIALIASING) (RenderingHints.jstatic_VALUE_ANTIALIAS_ON))
                (JR.send _g jm_setRenderingHint_2 (RenderingHints.jstatic_KEY_TEXT_ANTIALIASING) (RenderingHints.jstatic_VALUE_TEXT_ANTIALIAS_ON))
                (let/ec jbreak (JR.forEach _lines (lambda (_line)
                        (let/ec jcontinue
                    (set! _layout (JR.get-field f_layout _line))
                    (set! _spare (JR.i32 (- (JR.i32 (- (JR.get-field f_width this) 8)) (JR.send _layout jm_getAdvance_0))))
                    (set! _x (JR.i32 (+ 2 (if (equal? "center" (JR.get-field f_align _style)) (JR.f32 (/ _spare 2.0)) (if (equal? "right" (JR.get-field f_align _style)) _spare (JR.f32 0))))))
                    (set! _position (AffineTransform.jm_getTranslateInstance_2 _x (JR.get-field f_baseline _line)))
                    (let/ec jbreak (JR.forEach _spans (lambda (_span)
                            (let/ec jcontinue
                        (when (and (< (JR.get-field f_shadow _span) 0) (< (JR.get-field f_outline _span) 0))
                            (begin
                            (jcontinue (void))))
                        (set! _start (max 0 (JR.i32 (- (JR.get-field f_begin _span) (JR.get-field f_start _line)))))
                        (set! _end (min (JR.send _layout jm_getCharacterCount_0) (JR.i32 (- (JR.get-field f_end _span) (JR.get-field f_start _line)))))
                        (when (>= _start _end)
                            (begin
                            (jcontinue (void))))
                        (set! _glyphs (JR.send _layout jm_getOutline_1 _position))
                        (set! _selection (JR.send _position jm_createTransformedShape_1 (JR.send _layout jm_getLogicalHighlightShape_2 _start _end)))
                        (JR.send _g jm_setClip_1 _selection)
                        (when (>= (JR.get-field f_shadow _span) 0)
                            (begin
                            (set! _distance (if (JR.get-field f_markup _style) 2 (JR.get-field f_distance _style)))
                            (set! _angle (if (JR.get-field f_markup _style) (/ (Math.jstatic_PI) 4.0) (toRadians (JR.get-field f_direction _style))))
                            (set! _shadow (AffineTransform.jm_getTranslateInstance_2 (* (JR.toDouble _distance) (cos _angle)) (* (JR.toDouble _distance) (sin _angle))))
                            (JR.send _g jm_setColor_1 (Color.jnew_1 (JR.get-field f_shadow _span)))
                            (JR.send _g jm_fill_1 (JR.send _shadow jm_createTransformedShape_1 _glyphs))))
                        (when (>= (JR.get-field f_outline _span) 0)
                            (begin
                            (JR.send _g jm_setColor_1 (Color.jnew_1 (JR.get-field f_outline _span)))
                            (JR.send _g jm_setStroke_1 (BasicStroke.jnew_1 (* (max 1 (JR.get-field f_outlineWidth _style)) (JR.f32 2.0))))
                            (JR.send _g jm_draw_1 _glyphs)))
                        (JR.send _g jm_setClip_1 JR.null)))))
                    (JR.send _layout jm_draw_3 _g _x (JR.get-field f_baseline _line))))))))
                (lambda ()
                (JR.send _g jm_dispose_0)))
            (JR.set-field! f_pixels this (JR.send (JR.send (JR.send _image jm_getRaster_0) jm_getDataBuffer_0) jm_getData_0)))))
(define (GDSwtRichText_Frame.jnew_3 _style _source _signature)
  (define this (new GDSwtRichText_Frame% [jclass "GDSwtRichText_Frame"]))
  (GDSwtRichText_Frame.jinit_3 this _style _source _signature)
  this)




