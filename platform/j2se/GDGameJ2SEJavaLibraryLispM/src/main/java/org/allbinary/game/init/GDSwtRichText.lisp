;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.init

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Lay out styled labels into transparent pixels for the existing game graphics surface. 
(defclass GDSwtRichText (GDRichText_Renderer)
  ((f_cache :initform nil)))

(defclass GDSwtRichText_Span (JObject)
  ((f_begin :initform 0)
   (f_end :initform 0)
   (f_style :initform 0)
   (f_size :initform 0)
   (f_color :initform 0)
   (f_outline :initform 0)
   (f_shadow :initform 0)
   (f_spacing :initform 0.0f0)
   (f_family :initform nil)))

        
(defun GDSwtRichText_Span.jnew_1 (_base)
  (declare (ignorable _base))
  (let ((this (make-instance 'GDSwtRichText_Span)))
    (JR.rememberOuter this)
    (GDSwtRichText_Span.jinit_1 this _base)
    this))

(defun GDSwtRichText_Span.jinit_1 (this _base)
  (JR.overload (list
    (list (function GDSwtRichText_Span.jinit_1__1) (list "?" "L:GDRichText"))
    (list (function GDSwtRichText_Span.jinit_1__2) (list "?" "L:GDSwtRichText_Span"))) this _base))

(defun GDSwtRichText_Span.jinit_1__1 (this _base)
  (declare (ignorable this _base))
        
        
        
        
        
        
        
        
        
  (let ()
    (block jreturn
            (setf (JR.lexicalField this 'f_size) (slot-value _base 'f_size))
            (setf (JR.lexicalField this 'f_color) (slot-value _base 'f_color))
            (setf (JR.lexicalField this 'f_outline) (if (> (slot-value _base 'f_outlineWidth) 0) (slot-value _base 'f_outline) (JR.i32 (- 1))))
            (setf (JR.lexicalField this 'f_shadow) (if (slot-value _base 'f_shadow) (slot-value _base 'f_shadowColor) (JR.i32 (- 1))))
            (setf (JR.lexicalField this 'f_family) (slot-value _base 'f_family))))
  this)

        
(defun GDSwtRichText_Span.jinit_1__2 (this _source)
  (declare (ignorable this _source))
        
        
        
        
        
        
        
        
        
  (let ()
    (block jreturn
            (setf (JR.lexicalField this 'f_style) (slot-value _source 'f_style))
            (setf (JR.lexicalField this 'f_size) (slot-value _source 'f_size))
            (setf (JR.lexicalField this 'f_family) (slot-value _source 'f_family))
            (setf (JR.lexicalField this 'f_color) (slot-value _source 'f_color))
            (setf (JR.lexicalField this 'f_spacing) (slot-value _source 'f_spacing))
            (setf (JR.lexicalField this 'f_outline) (slot-value _source 'f_outline))
            (setf (JR.lexicalField this 'f_shadow) (slot-value _source 'f_shadow))))
  this)

        
(defun GDSwtRichText_Span.jm_color_1 (_value)
  (declare (ignorable _value))
  (let ()
    (block jreturn
            (let ((jswitch (JR.toLowerCase _value (Locale.jstatic_ROOT))))
                (cond
                    ((or (equal jswitch "red"))
                    (return-from jreturn #xff0000))
                    ((or (equal jswitch "blue"))
                    (return-from jreturn #x0000ff))
                    ((or (equal jswitch "green"))
                    (return-from jreturn #x008000))
                    ((or (equal jswitch "yellow"))
                    (return-from jreturn #xffff00))
                    ((or (equal jswitch "white"))
                    (return-from jreturn #xffffff))
                    ((or (equal jswitch "black"))
                    (return-from jreturn 0))
                    (t
                    (return-from jreturn (GDRichText.jm_rgb_1 _value))))))))

        
(unless (fboundp 'jm_apply_1) (defgeneric jm_apply_1 (this p1)))
(defmethod jm_apply_1 ((this GDSwtRichText_Span) _tag)
  (declare (ignorable this _tag))
  (let (_equal _token _value)
  (declare (ignorable _equal _token _value))
    (block jreturn
            (setf _equal (JR.indexOf _tag (char-code #\=)))
            (setf _token (if (< _equal 0) _tag (JR.substring _tag 0 _equal)))
            (setf _value (JR.substring _tag (JR.i32 (+ _equal 1))))
            (handler-case (progn
                (let ((jswitch _token))
                    (cond
                        ((or (equal jswitch "b"))
                        (setf (JR.lexicalField this 'f_style) (logior (JR.lexicalField this 'f_style) (Font.jstatic_BOLD)))
                        nil)
                        ((or (equal jswitch "i"))
                        (setf (JR.lexicalField this 'f_style) (logior (JR.lexicalField this 'f_style) (Font.jstatic_ITALIC)))
                        nil)
                        ((or (equal jswitch "color"))
                        (setf (JR.lexicalField this 'f_color) (GDSwtRichText_Span.jm_color_1 _value))
                        nil)
                        ((or (equal jswitch "outline"))
                        (setf (JR.lexicalField this 'f_outline) (GDSwtRichText_Span.jm_color_1 _value))
                        nil)
                        ((or (equal jswitch "shadow"))
                        (setf (JR.lexicalField this 'f_shadow) (GDSwtRichText_Span.jm_color_1 _value))
                        nil)
                        ((or (equal jswitch "font"))
                        (setf (JR.lexicalField this 'f_family) (if (JR.equalsIgnoreCase "times" _value) "Serif" _value))
                        nil)
                        ((or (equal jswitch "size"))
                        (setf (JR.lexicalField this 'f_size) (min 512 (max 1 (Integer.jm_parseInt_1 _value))))
                        nil)
                        ((or (equal jswitch "spacing"))
                        (setf (JR.lexicalField this 'f_spacing) (JR.idiv (Float.jm_parseFloat_1 _value) (max 1 (JR.lexicalField this 'f_size))))
                        nil)
                        (t
                        (return-from jreturn nil))))
                (return-from jreturn t)) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (IllegalArgumentException ))) (let ((_invalid (JR.caught jcaught))) (declare (ignorable _invalid))
                (return-from jreturn nil))) (t (error jcaught))))))))

        
(unless (fboundp 'jm_attribute_1) (defgeneric jm_attribute_1 (this p1)))
(defmethod jm_attribute_1 ((this GDSwtRichText_Span) _text)
  (declare (ignorable this _text))
  (let (_font)
  (declare (ignorable _font))
    (block jreturn
            (setf _font (Font.jnew_3 (JR.lexicalField this 'f_family) (JR.lexicalField this 'f_style) (JR.lexicalField this 'f_size)))
            (jm_addAttribute_4 _text (TextAttribute.jstatic_FAMILY) (jm_getFamily_0 _font) (JR.lexicalField this 'f_begin) (JR.lexicalField this 'f_end))
            (jm_addAttribute_4 _text (TextAttribute.jstatic_SIZE) (coerce (JR.lexicalField this 'f_size) 'single-float) (JR.lexicalField this 'f_begin) (JR.lexicalField this 'f_end))
            (jm_addAttribute_4 _text (TextAttribute.jstatic_FOREGROUND) (Color.jnew_1 (JR.lexicalField this 'f_color)) (JR.lexicalField this 'f_begin) (JR.lexicalField this 'f_end))
            (if (jm_isBold_0 _font)
                (progn
                (jm_addAttribute_4 _text (TextAttribute.jstatic_WEIGHT) (TextAttribute.jstatic_WEIGHT_BOLD) (JR.lexicalField this 'f_begin) (JR.lexicalField this 'f_end))))
            (if (jm_isItalic_0 _font)
                (progn
                (jm_addAttribute_4 _text (TextAttribute.jstatic_POSTURE) (TextAttribute.jstatic_POSTURE_OBLIQUE) (JR.lexicalField this 'f_begin) (JR.lexicalField this 'f_end))))
            (if (/= (JR.lexicalField this 'f_spacing) 0.0f0)
                (progn
                (jm_addAttribute_4 _text (TextAttribute.jstatic_TRACKING) (JR.lexicalField this 'f_spacing) (JR.lexicalField this 'f_begin) (JR.lexicalField this 'f_end)))))))


(defclass GDSwtRichText_Line (JObject)
  ((f_layout :initform nil)
   (f_start :initform 0)
   (f_baseline :initform 0)))

        
(defun GDSwtRichText_Line.jnew_3 (_layout _start _baseline)
  (declare (ignorable _layout _start _baseline))
  (let ((this (make-instance 'GDSwtRichText_Line)))
    (JR.rememberOuter this)
    (GDSwtRichText_Line.jinit_3 this _layout _start _baseline)
    this))

(defun GDSwtRichText_Line.jinit_3 (this _layout _start _baseline)
  (declare (ignorable this _layout _start _baseline))
        
        
        
  (let ()
    (block jreturn
            (setf (JR.lexicalField this 'f_layout) _layout)
            (setf (JR.lexicalField this 'f_start) _start)
            (setf (JR.lexicalField this 'f_baseline) _baseline)))
  this)


(defclass GDSwtRichText_Frame (JObject)
  ((f_source :initform nil)
   (f_signature :initform 0)
   (f_width :initform 0)
   (f_height :initform 0)
   (f_pixels :initform nil)))

        
(defun GDSwtRichText_Frame.jnew_3 (_style _source _signature)
  (declare (ignorable _style _source _signature))
  (let ((this (make-instance 'GDSwtRichText_Frame)))
    (JR.rememberOuter this)
    (GDSwtRichText_Frame.jinit_3 this _style _source _signature)
    this))

(defun GDSwtRichText_Frame.jinit_3 (this _style _source _signature)
  (declare (ignorable this _style _source _signature))
        
        
        
        
        
  (let (_spans _plain _text _span _lines _measure _top _widest _widthLimit _first _next _layout _image _g _spare _x _position _start _end _glyphs _selection _distance _angle _shadow _line)
  (declare (ignorable _spans _plain _text _span _lines _measure _top _widest _widthLimit _first _next _layout _image _g _spare _x _position _start _end _glyphs _selection _distance _angle _shadow _line))
    (block jreturn
            (setf (JR.lexicalField this 'f_source) _source)
            (setf (JR.lexicalField this 'f_signature) _signature)
            (setf _spans (ArrayList.jnew_0))
            (setf _plain (GDSwtRichText.jm_parse_3 _source _style _spans))
            (setf (slot-value _style 'f_drawnStyles) (jm_size_0 _spans))
            (setf _text (AttributedString.jnew_1 (if (= (length _plain) 0) " " _plain)))
            (let* ((jitems _spans) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_span (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                    (block jcontinue
                (jm_attribute_1 _span _text))))))
            (if (= (length _plain) 0)
                (progn
                (jm_addAttribute_2 _text (TextAttribute.jstatic_FONT) (Font.jnew_3 (slot-value _style 'f_family) (Font.jstatic_PLAIN) (slot-value _style 'f_size)))))
            (setf _lines (ArrayList.jnew_0))
            (setf _measure (LineBreakMeasurer.jnew_2 (jm_getIterator_0 _text) (GDSwtRichText.jstatic_CONTEXT)))
            (setf _top 2)
            (setf _widest 1)
            (setf _widthLimit (if (> (slot-value _style 'f_wrap) 0) (min (slot-value _style 'f_wrap) 4096) 4096))
            (block jbreak (loop while (and (< (jm_getPosition_0 _measure) (length _plain)) (< _top 4096)) do
                    (block jcontinue
                (setf _first (jm_getPosition_0 _measure))
                (if (eq (JR.charAt _plain _first) 10)
                    (progn
                    (jm_setPosition_1 _measure (JR.i32 (+ _first 1)))
                    (setf _top (JR.i32 (+ _top (slot-value _style 'f_size))))
                    (return-from jcontinue)))
                (setf _next (JR.indexOf _plain 10 _first))
                (setf _layout (jm_nextLayout_3 _measure _widthLimit (if (< _next 0) (length _plain) _next) nil))
                (setf _top (JR.i32 (+ _top (JR.i32 (fceiling (jm_getAscent_0 _layout))))))
                (jm_add_1 _lines (let ((*JR.enclosingInstance* this)) (GDSwtRichText_Line.jnew_3 _layout _first _top)))
                (setf _widest (max _widest (JR.i32 (fceiling (jm_getAdvance_0 _layout)))))
                (setf _top (JR.i32 (+ _top (JR.i32 (fceiling (JR.i32 (+ (jm_getDescent_0 _layout) (jm_getLeading_0 _layout))))))))
                (if (= _next (jm_getPosition_0 _measure))
                    (progn
                    (jm_setPosition_1 _measure (JR.i32 (+ _next 1))))))))
            (setf (slot-value _style 'f_drawnLines) (jm_size_0 _lines))
            (setf (JR.lexicalField this 'f_width) (min 4104 (JR.i32 (+ (if (> (slot-value _style 'f_wrap) 0) _widthLimit _widest) 8))))
            (setf (JR.lexicalField this 'f_height) (min 4104 (JR.i32 (+ _top 6))))
            (setf _image (BufferedImage.jnew_3 (JR.lexicalField this 'f_width) (JR.lexicalField this 'f_height) (BufferedImage.jstatic_TYPE_INT_ARGB)))
            (setf _g (jm_createGraphics_0 _image))
            (unwind-protect (progn
                (jm_setRenderingHint_2 _g (RenderingHints.jstatic_KEY_ANTIALIASING) (RenderingHints.jstatic_VALUE_ANTIALIAS_ON))
                (jm_setRenderingHint_2 _g (RenderingHints.jstatic_KEY_TEXT_ANTIALIASING) (RenderingHints.jstatic_VALUE_TEXT_ANTIALIAS_ON))
                (let* ((jitems _lines) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_line (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                        (block jcontinue
                    (setf _layout (slot-value _line 'f_layout))
                    (setf _spare (JR.i32 (- (JR.i32 (- (JR.lexicalField this 'f_width) 8)) (jm_getAdvance_0 _layout))))
                    (setf _x (JR.i32 (+ 2 (if (equal "center" (slot-value _style 'f_align)) (/ _spare 2.0f0) (if (equal "right" (slot-value _style 'f_align)) _spare 0)))))
                    (setf _position (AffineTransform.jm_getTranslateInstance_2 _x (slot-value _line 'f_baseline)))
                    (let* ((jitems _spans) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                    (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_span (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                            (block jcontinue
                        (if (and (< (slot-value _span 'f_shadow) 0) (< (slot-value _span 'f_outline) 0))
                            (progn
                            (return-from jcontinue)))
                        (setf _start (max 0 (JR.i32 (- (slot-value _span 'f_begin) (slot-value _line 'f_start)))))
                        (setf _end (min (jm_getCharacterCount_0 _layout) (JR.i32 (- (slot-value _span 'f_end) (slot-value _line 'f_start)))))
                        (if (>= _start _end)
                            (progn
                            (return-from jcontinue)))
                        (setf _glyphs (jm_getOutline_1 _layout _position))
                        (setf _selection (jm_createTransformedShape_1 _position (jm_getLogicalHighlightShape_2 _layout _start _end)))
                        (jm_setClip_1 _g _selection)
                        (if (>= (slot-value _span 'f_shadow) 0)
                            (progn
                            (setf _distance (if (slot-value _style 'f_markup) 2 (slot-value _style 'f_distance)))
                            (setf _angle (if (slot-value _style 'f_markup) (/ (Math.jstatic_PI) 4.0d0) (JR.toRadians (slot-value _style 'f_direction))))
                            (setf _shadow (AffineTransform.jm_getTranslateInstance_2 (* (coerce _distance 'double-float) (cos _angle)) (* (coerce _distance 'double-float) (sin _angle))))
                            (jm_setColor_1 _g (Color.jnew_1 (slot-value _span 'f_shadow)))
                            (jm_fill_1 _g (jm_createTransformedShape_1 _shadow _glyphs))))
                        (if (>= (slot-value _span 'f_outline) 0)
                            (progn
                            (jm_setColor_1 _g (Color.jnew_1 (slot-value _span 'f_outline)))
                            (jm_setStroke_1 _g (BasicStroke.jnew_1 (* (max 1 (slot-value _style 'f_outlineWidth)) 2f0)))
                            (jm_draw_1 _g _glyphs)))
                        (jm_setClip_1 _g nil))))))
                    (jm_draw_3 _layout _g _x (slot-value _line 'f_baseline))))))))
                (progn
                (jm_dispose_0 _g)))
            (setf (JR.lexicalField this 'f_pixels) (jm_getData_0 (jm_getDataBuffer_0 (jm_getRaster_0 _image))))))
  this)


(defvar GDSwtRichText.jcell_CONTEXT :jnone)
(defun GDSwtRichText.jstatic_CONTEXT ()
  (when (eq GDSwtRichText.jcell_CONTEXT :jnone) (setf GDSwtRichText.jcell_CONTEXT (FontRenderContext.jnew_3 (AffineTransform.jnew_0) t t)))
  GDSwtRichText.jcell_CONTEXT)
(defun (setf GDSwtRichText.jstatic_CONTEXT) (value) (setf GDSwtRichText.jcell_CONTEXT value))

(defun GDSwtRichText.jnew_0 ()
  (let ((this (make-instance 'GDSwtRichText)))
    (GDSwtRichText.jinit_0 this)
    this))

(defun GDSwtRichText.jinit_0 (this)
  (JR.superInit "GDRichText_Renderer" 0 this)
    (setf (slot-value this 'f_cache) (WeakHashMap.jnew_0))
  this)

    
(defun GDSwtRichText.jm_parse_3 (_source _base _spans)
  (declare (ignorable _source _base _spans))
  (let (_stack _plain _current _ch _end _tag _close _next _i)
  (declare (ignorable _stack _plain _current _ch _end _tag _close _next _i))
    (block jreturn
        (setf _stack (ArrayList.jnew_0))
        (setf _plain (StringBuilder.jnew_0))
        (setf _current (GDSwtRichText_Span.jnew_1 _base))
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (length _source)) do
                (block jcontinue
            (setf _ch (JR.charAt _source _i))
            (if (and (slot-value _base 'f_markup) (= _ch (char-code #\[)))
                (progn
                (setf _end (JR.indexOf _source (char-code #\]) (JR.i32 (+ _i 1))))
                (if (> _end _i)
                    (progn
                    (setf _tag (JR.substring _source (JR.i32 (+ _i 1)) _end))
                    (setf _close (and (JR.startsWith _tag "/") (not (jm_isEmpty_0 _stack))))
                    (setf _next (if _close (GDSwtRichText_Span.jnew_1 (jm_get_1 _stack (JR.i32 (- (jm_size_0 _stack) 1)))) (GDSwtRichText_Span.jnew_1 _current)))
                    (if (or _close (jm_apply_1 _next _tag))
                        (progn
                        (setf (slot-value _current 'f_end) (jm_length_0 _plain))
                        (if (> (slot-value _current 'f_end) (slot-value _current 'f_begin))
                            (progn
                            (jm_add_1 _spans _current)))
                        (if _close
                            (progn
                            (jm_remove_1 _stack (JR.i32 (- (jm_size_0 _stack) 1))))
                            (progn
                            (jm_add_1 _stack _current)))
                        (setf _current _next)
                        (setf (slot-value _current 'f_begin) (jm_length_0 _plain))
                        (setf _i _end)
                        (return-from jcontinue)))))))
            (if (/= _ch 13)
                (progn
                (jm_append_1 _plain (code-char (logand #xffff _ch))))))
                (setf _i (JR.i32 (+ _i 1))))))
        (setf (slot-value _current 'f_end) (jm_length_0 _plain))
        (if (> (slot-value _current 'f_end) (slot-value _current 'f_begin))
            (progn
            (jm_add_1 _spans _current)))
        (return-from jreturn (jm_toString_0 _plain)))))

    
(unless (fboundp 'jm_paint_5) (defgeneric jm_paint_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_paint_5 ((this GDSwtRichText) _style _graphics _layer _x _y)
  (declare (ignorable this _style _graphics _layer _x _y))
  (let (_content _signature _frame _alpha _pixels _rgba _i)
  (declare (ignorable _content _signature _frame _alpha _pixels _rgba _i))
    (block jreturn
        (setf _content (jm_Text_0 _layer))
        (setf _signature (Objects.jm_hash_11 (slot-value _style 'f_family) (slot-value _style 'f_align) (slot-value _style 'f_size) (slot-value _style 'f_color) (slot-value _style 'f_wrap) (slot-value _style 'f_shadow) (slot-value _style 'f_shadowColor) (slot-value _style 'f_outline) (slot-value _style 'f_outlineWidth) (slot-value _style 'f_distance) (slot-value _style 'f_direction)))
        (setf _frame (jm_get_1 (JR.lexicalField this 'f_cache) _style))
        (if (or (or (null _frame) (not (eq (slot-value _frame 'f_signature) _signature))) (not (jm_equals_1 (slot-value _frame 'f_source) _content)))
            (progn
            (setf _frame (let ((*JR.enclosingInstance* this)) (GDSwtRichText_Frame.jnew_3 _style _content _signature)))
            (jm_put_2 (JR.lexicalField this 'f_cache) _style _frame)
            (jm_setTextGeometry_2 _layer (slot-value _frame 'f_width) (slot-value _frame 'f_height))))
        (setf _alpha (min 255 (max 0 (JR.i32 (slot-value (slot-value _layer 'f_gdObject) 'f_opacity)))))
        (if (> _alpha 0)
            (progn
            (setf _pixels nil)
            (if (= _alpha 255)
                (progn
                (setf _pixels (slot-value _frame 'f_pixels)))
                (progn
                (setf _pixels (JR.tagArray "I" (JR.newArray 0 (length (slot-value _frame 'f_pixels)))))
                (progn
                    (setf _i 0)
                    (block jbreak (loop while (< _i (length _pixels)) do
                        (block jcontinue
                    (setf _rgba (aref (slot-value _frame 'f_pixels) _i))
                    (setf (aref _pixels _i) (logior (JR.i32 (ash (JR.idiv (JR.i32 (* (JR.urshift _rgba 24) _alpha)) 255) (logand 24 31))) (logand _rgba #xffffff))))
                        (setf _i (JR.i32 (+ _i 1))))))))
            (jm_drawRGB_8 _graphics _pixels 0 (slot-value _frame 'f_width) _x _y (slot-value _frame 'f_width) (slot-value _frame 'f_height) t)))
        (return-from jreturn t))))
(JR.inheritStatics "GDSwtRichText" "GDRichText_Renderer")


(JR.classPackage "GDSwtRichText" "org.allbinary.game.init")

