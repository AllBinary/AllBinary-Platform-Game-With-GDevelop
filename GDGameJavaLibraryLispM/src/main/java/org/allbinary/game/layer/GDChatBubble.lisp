;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Screen-space speech bubble with a multiline label and optional name tag. 
(defclass GDChatBubble (JObject)
  ((f_background :initform 0)
   (f_tag :initform 0)
   (f_message :initform nil)
   (f_title :initform nil)
   (f_lines :initform nil)
   (f_x :initform 0)
   (f_y :initform 0)
   (f_width :initform 0)
   (f_height :initform 0)
   (f_style :initform nil)
   (f_nameStyle :initform nil)
   (f_nameLayers :initform nil)
   (f_pixels :initform nil)
   (f_heading :initform nil)))

(defvar GDChatBubble.jcell_NONE :jnone)
(defun GDChatBubble.jstatic_NONE ()
  (when (eq GDChatBubble.jcell_NONE :jnone) (setf GDChatBubble.jcell_NONE (GDChatBubble.jnew_2 "255;255;255" "")))
  GDChatBubble.jcell_NONE)
(defun (setf GDChatBubble.jstatic_NONE) (value) (setf GDChatBubble.jcell_NONE value))

    
(defun GDChatBubble.jnew_2 (_background _tag)
  (declare (ignorable _background _tag))
  (let ((this (make-instance 'GDChatBubble)))
    (GDChatBubble.jinit_2 this _background _tag)
    this))

(defun GDChatBubble.jinit_2 (this _background _tag)
  (declare (ignorable this _background _tag))
    
    
    (setf (slot-value this 'f_message) "")
    (setf (slot-value this 'f_title) "")
    (setf (slot-value this 'f_lines) (JR.newArray nil 0))
    
    
    
    
    (setf (slot-value this 'f_style) (GDRichText.jnew_0))
    (setf (slot-value this 'f_nameStyle) (GDRichText.jnew_0))
    (setf (slot-value this 'f_nameLayers) (JR.newArray nil 0))
    (setf (slot-value this 'f_pixels) (JR.tagArray "I" (JR.newArray 0 0)))
    (setf (slot-value this 'f_heading) (JR.tagArray "I" (JR.newArray 0 0)))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_background) (GDRichText.jm_rgb_1 _background))
        (setf (JR.lexicalField this 'f_tag) (if (= (length _tag) 0) (JR.lexicalField this 'f_background) (GDRichText.jm_rgb_1 _tag)))))
  this)

    
(unless (fboundp 'jm_update_4) (defgeneric jm_update_4 (this p1 p2 p3 p4)))
(defmethod jm_update_4 ((this GDChatBubble) _x _y _message _title)
  (declare (ignorable this _x _y _message _title))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_x) _x)
        (setf (JR.lexicalField this 'f_y) _y)
        (setf (JR.lexicalField this 'f_title) _title)
        (if (not (equal (JR.lexicalField this 'f_message) _message))
            (progn
            (setf (JR.lexicalField this 'f_message) _message)
            (setf (JR.lexicalField this 'f_lines) (JR.split _message (JR.unescape "\\n") (JR.i32 (- 1)))))))))

    
(unless (fboundp 'jm_nameLayer_1) (defgeneric jm_nameLayer_1 (this p1)))
(defmethod jm_nameLayer_1 ((this GDChatBubble) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (if (or (= (length (JR.lexicalField this 'f_nameLayers)) 0) (not (eq (aref (JR.lexicalField this 'f_nameLayers) 0) _layer)))
            (progn
            (setf (JR.lexicalField this 'f_nameLayers) (vector _layer)))))))

    
(unless (fboundp 'jm_paint_2) (defgeneric jm_paint_2 (this p1 p2)))
(defmethod jm_paint_2 ((this GDChatBubble) _graphics _layer)
  (declare (ignorable this _graphics _layer))
  (let (_w _h _px _py _radius _inset _start _end _col _row _labelWidth _i)
  (declare (ignorable _w _h _px _py _radius _inset _start _end _col _row _labelWidth _i))
    (block jreturn
        (setf (slot-value (JR.lexicalField this 'f_style) 'f_size) (if (> (length (JR.lexicalField this 'f_lines)) 4) 16 20))
        (setf (slot-value (JR.lexicalField this 'f_style) 'f_color) 0)
        (setf _w (max 100 (JR.i32 (+ (slot-value (slot-value _layer 'f_gdObject) 'f_width) 48))))
        (setf _h (max 60 (JR.i32 (+ (slot-value (slot-value _layer 'f_gdObject) 'f_height) 36))))
        (setf _px (JR.i32 (- (JR.lexicalField this 'f_x) 32)))
        (setf _py (JR.i32 (- (JR.i32 (- (JR.lexicalField this 'f_y) 24)) _h)))
        (if (or (/= _w (JR.lexicalField this 'f_width)) (/= _h (JR.lexicalField this 'f_height)))
            (progn
            (setf (JR.lexicalField this 'f_width) _w)
            (setf (JR.lexicalField this 'f_height) _h)
            (setf (JR.lexicalField this 'f_pixels) (JR.tagArray "I" (JR.newArray 0 (JR.i32 (* _w (JR.i32 (+ _h 24)))))))
            (progn
                (setf _row 0)
                (block jbreak (loop while (< _row (JR.i32 (+ _h 24))) do
                    (block jcontinue
                (setf _radius (max 0 (JR.i32 (- 10 (min _row (JR.i32 (- (JR.i32 (- _h 1)) _row)))))))
                (setf _inset (if (< _row _h) (JR.i32 (- 10 (JR.i32 (sqrt (JR.i32 (- 100 (JR.i32 (* _radius _radius)))))))) 0))
                (setf _start (if (< _row _h) _inset 32))
                (setf _end (if (< _row _h) (JR.i32 (- _w _inset)) (JR.i32 (- (JR.i32 (+ (JR.i32 (+ 32 _h)) 24)) _row))))
                (progn
                    (setf _col _start)
                    (block jbreak (loop while (< _col _end) do
                        (block jcontinue
                    (setf (aref (JR.lexicalField this 'f_pixels) (JR.i32 (+ (JR.i32 (* _row _w)) _col))) (logior (JR.i32 #xff000000) (JR.lexicalField this 'f_background))))
                        (setf _col (JR.i32 (+ _col 1)))))))
                    (setf _row (JR.i32 (+ _row 1))))))))
        (jm_drawRGB_8 _graphics (JR.lexicalField this 'f_pixels) 0 _w _px _py _w (JR.i32 (+ _h 24)) t)
        (if (not (= (length (JR.lexicalField this 'f_title)) 0))
            (progn
            (setf _labelWidth (JR.i32 (+ 15 (JR.i32 (* (length (JR.lexicalField this 'f_title)) 10)))))
            (if (/= (length (JR.lexicalField this 'f_heading)) (JR.i32 (* _labelWidth 24)))
                (progn
                (setf (JR.lexicalField this 'f_heading) (JR.tagArray "I" (JR.newArray 0 (JR.i32 (* _labelWidth 24)))))
                (progn
                    (setf _i 0)
                    (block jbreak (loop while (< _i (length (JR.lexicalField this 'f_heading))) do
                        (block jcontinue
                    (setf (aref (JR.lexicalField this 'f_heading) _i) (logior (JR.i32 #xff000000) (JR.lexicalField this 'f_tag))))
                        (setf _i (JR.i32 (+ _i 1))))))))
            (jm_drawRGB_8 _graphics (JR.lexicalField this 'f_heading) 0 _labelWidth (JR.i32 (- _px 3)) (JR.i32 (- _py 15)) _labelWidth 24 t)
            (if (/= (length (JR.lexicalField this 'f_nameLayers)) 0)
                (progn
                (setf (slot-value (JR.lexicalField this 'f_nameStyle) 'f_size) 15)
                (setf (slot-value (JR.lexicalField this 'f_nameStyle) 'f_color) #xffffff)
                (jm_paint_4 (JR.lexicalField this 'f_nameStyle) _graphics (aref (JR.lexicalField this 'f_nameLayers) 0) (JR.i32 (+ _px 4)) (JR.i32 (- _py 12)))))))
        (if (not (jm_paint_4 (JR.lexicalField this 'f_style) _graphics _layer (JR.i32 (+ _px 24)) (JR.i32 (+ _py 18))))
            (progn
            (jm_fallback_1 this _graphics))))))

    
(unless (fboundp 'jm_fallback_1) (defgeneric jm_fallback_1 (this p1)))
(defmethod jm_fallback_1 ((this GDChatBubble) _graphics)
  (declare (ignorable this _graphics))
  (let (_font _row _longest _line _left _top _previous _index)
  (declare (ignorable _font _row _longest _line _left _top _previous _index))
    (block jreturn
        (setf _font (jm_getFont_0 _graphics))
        (setf _row (jm_getHeight_0 _font))
        (setf _longest (jm_stringWidth_1 _font (JR.lexicalField this 'f_title)))
        (let* ((jitems (JR.lexicalField this 'f_lines)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_line (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (setf _longest (max _longest (jm_stringWidth_1 _font _line))))))))
        (setf _left (JR.i32 (- (JR.lexicalField this 'f_x) 32)))
        (setf _top (JR.i32 (- (JR.i32 (- (JR.lexicalField this 'f_y) 24)) (JR.lexicalField this 'f_height))))
        (setf _previous (jm_getColor_0 _graphics))
        (jm_setColor_1 _graphics (JR.lexicalField this 'f_background))
        (jm_fillRoundRect_6 _graphics _left _top (JR.i32 (+ _longest 48)) (JR.i32 (+ (JR.i32 (* _row (length (JR.lexicalField this 'f_lines)))) 36)) 20 20)
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index 25) do
                (block jcontinue
            (jm_drawLine_4 _graphics (JR.lexicalField this 'f_x) (JR.i32 (- (JR.lexicalField this 'f_y) _index)) (JR.i32 (+ (JR.lexicalField this 'f_x) _index)) (JR.i32 (- (JR.lexicalField this 'f_y) _index))))
                (setf _index (JR.i32 (+ _index 1))))))
        (jm_setColor_1 _graphics 0)
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index (length (JR.lexicalField this 'f_lines))) do
                (block jcontinue
            (jm_drawString_4 _graphics (aref (JR.lexicalField this 'f_lines) _index) (JR.i32 (+ _left 24)) (JR.i32 (+ (JR.i32 (+ _top 18)) (JR.i32 (* _index _row)))) (logior (Graphics.jstatic_LEFT) (Graphics.jstatic_TOP))))
                (setf _index (JR.i32 (+ _index 1))))))
        (if (not (= (length (JR.lexicalField this 'f_title)) 0))
            (progn
            (jm_setColor_1 _graphics (JR.lexicalField this 'f_tag))
            (jm_fillRoundRect_6 _graphics (JR.i32 (- _left 3)) (JR.i32 (- _top (JR.idiv _row 2))) (JR.i32 (+ (jm_stringWidth_1 _font (JR.lexicalField this 'f_title)) 16)) (JR.i32 (+ _row 6)) 10 10)
            (jm_setColor_1 _graphics #xffffff)
            (jm_drawString_4 _graphics (JR.lexicalField this 'f_title) (JR.i32 (+ _left 4)) (JR.i32 (+ (JR.i32 (- _top (JR.idiv _row 2))) 3)) (logior (Graphics.jstatic_LEFT) (Graphics.jstatic_TOP)))))
        (jm_setColor_1 _graphics _previous))))


(JR.classPackage "GDChatBubble" "org.allbinary.game.layer")

