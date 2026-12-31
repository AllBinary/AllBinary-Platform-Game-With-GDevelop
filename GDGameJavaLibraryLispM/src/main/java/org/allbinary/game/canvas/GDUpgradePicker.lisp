;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Upgrade picker cards, selection and rerolls for layouts using the GDevelop custom object. 
(defclass GDUpgradePicker (JObject)
  ((f_cards :initform nil)
   (f_originalTitle :initform nil)
   (f_originalSubtitle :initform nil)
   (f_originalRerollText :initform nil)
   (f_originalCount :initform 0)
   (f_spacing :initform 0)
   (f_pause :initform nil)
   (f_darken :initform nil)
   (f_escape :initform nil)
   (f_lastFrame :initform 0)
   (f_pickedFrame :initform 0)
   (f_rerollFrame :initform 0)
   (f_picked :initform nil)
   (f_focused :initform 0)
   (f_bounds :initform nil)
   (f_opened :initform nil)
   (f_previousScale :initform 0.0d0)
   (f_title :initform nil)
   (f_subtitle :initform nil)
   (f_rerollText :initform nil)
   (f_rerolls :initform 0)))

(defclass GDUpgradePicker_Card (JObject)
  ((f_id :initform nil)
   (f_title :initform nil)
   (f_description :initform nil)
   (f_icon :initform nil)
   (f_rarity :initform nil)
   (f_badge :initform nil)
   (f_stat :initform nil)))

        
(defun GDUpgradePicker_Card.jnew_7 (_id _title _description _icon _rarity _badge _stat)
  (declare (ignorable _id _title _description _icon _rarity _badge _stat))
  (let ((this (make-instance 'GDUpgradePicker_Card)))
    (JR.rememberOuter this)
    (GDUpgradePicker_Card.jinit_7 this _id _title _description _icon _rarity _badge _stat)
    this))

(defun GDUpgradePicker_Card.jinit_7 (this _id _title _description _icon _rarity _badge _stat)
  (declare (ignorable this _id _title _description _icon _rarity _badge _stat))
        
        
        
        
        
        
        
  (let ()
    (block jreturn
            (setf (JR.lexicalField this 'f_id) _id)
            (setf (JR.lexicalField this 'f_title) _title)
            (setf (JR.lexicalField this 'f_description) _description)
            (setf (JR.lexicalField this 'f_icon) _icon)
            (setf (JR.lexicalField this 'f_rarity) _rarity)
            (setf (JR.lexicalField this 'f_badge) _badge)
            (setf (JR.lexicalField this 'f_stat) _stat)))
  this)

        
(unless (fboundp 'jm_color_0) (defgeneric jm_color_0 (this)))
(defmethod jm_color_0 ((this GDUpgradePicker_Card))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (if (JR.equalsIgnoreCase "Legendary" (JR.lexicalField this 'f_rarity))
                (progn
                (return-from jreturn #xffbd42)))
            (if (JR.equalsIgnoreCase "Epic" (JR.lexicalField this 'f_rarity))
                (progn
                (return-from jreturn #xc48aff)))
            (if (JR.equalsIgnoreCase "Rare" (JR.lexicalField this 'f_rarity))
                (progn
                (return-from jreturn #x61c9ff)))
            (return-from jreturn #x7be3b2))))


(defvar GDUpgradePicker.jcell_EMPTY :jnone)
(defun GDUpgradePicker.jstatic_EMPTY ()
  (when (eq GDUpgradePicker.jcell_EMPTY :jnone) (setf GDUpgradePicker.jcell_EMPTY (GDUpgradePicker.jnew_8 "" "" "" 0 0 nil nil nil)))
  GDUpgradePicker.jcell_EMPTY)
(defun (setf GDUpgradePicker.jstatic_EMPTY) (value) (setf GDUpgradePicker.jcell_EMPTY value))

    
(defun GDUpgradePicker.jnew_8 (_title _subtitle _rerollText _rerolls _spacing _pause _darken _escape)
  (declare (ignorable _title _subtitle _rerollText _rerolls _spacing _pause _darken _escape))
  (let ((this (make-instance 'GDUpgradePicker)))
    (GDUpgradePicker.jinit_8 this _title _subtitle _rerollText _rerolls _spacing _pause _darken _escape)
    this))

(defun GDUpgradePicker.jinit_8 (this _title _subtitle _rerollText _rerolls _spacing _pause _darken _escape)
  (declare (ignorable this _title _subtitle _rerollText _rerolls _spacing _pause _darken _escape))
    (setf (slot-value this 'f_cards) (ArrayList.jnew_0))
    
    
    
    
    
    
    
    
    (setf (slot-value this 'f_lastFrame) (JR.i64 (JR.i32 (- 1))))
    (setf (slot-value this 'f_pickedFrame) (JR.i64 (JR.i32 (- 1))))
    (setf (slot-value this 'f_rerollFrame) (JR.i64 (JR.i32 (- 1))))
    (setf (slot-value this 'f_picked) "")
    
    (setf (slot-value this 'f_bounds) (JR.tagArray "I" (JR.newArray 0 0)))
    
    (setf (slot-value this 'f_previousScale) 1.0d0)
    
    
    
    
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_originalTitle) _title)
        (setf (JR.lexicalField this 'f_originalSubtitle) _subtitle)
        (setf (JR.lexicalField this 'f_originalRerollText) _rerollText)
        (setf (JR.lexicalField this 'f_originalCount) (max 0 _rerolls))
        (setf (JR.lexicalField this 'f_spacing) (max 0 _spacing))
        (setf (JR.lexicalField this 'f_pause) _pause)
        (setf (JR.lexicalField this 'f_darken) _darken)
        (setf (JR.lexicalField this 'f_escape) _escape)
        (jm_reset_0 this)))
  this)

    
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this GDUpgradePicker))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_clear_0 this)
        (setf (JR.lexicalField this 'f_title) (JR.lexicalField this 'f_originalTitle))
        (setf (JR.lexicalField this 'f_subtitle) (JR.lexicalField this 'f_originalSubtitle))
        (setf (JR.lexicalField this 'f_rerollText) (JR.lexicalField this 'f_originalRerollText))
        (setf (JR.lexicalField this 'f_rerolls) (JR.lexicalField this 'f_originalCount))
        (setf (JR.lexicalField this 'f_opened) nil)
        (setf (JR.lexicalField this 'f_lastFrame) (JR.i64 (JR.i32 (- 1))))
        (setf (JR.lexicalField this 'f_pickedFrame) (JR.i64 (JR.i32 (- 1))))
        (setf (JR.lexicalField this 'f_rerollFrame) (JR.i64 (JR.i32 (- 1))))
        (setf (JR.lexicalField this 'f_picked) ""))))

    
(unless (fboundp 'jm_clear_0) (defgeneric jm_clear_0 (this)))
(defmethod jm_clear_0 ((this GDUpgradePicker))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_cards))
        (setf (JR.lexicalField this 'f_focused) 0)
        (setf (JR.lexicalField this 'f_bounds) (JR.tagArray "I" (JR.newArray 0 0))))))

    
(unless (fboundp 'jm_add_7) (defgeneric jm_add_7 (this p1 p2 p3 p4 p5 p6 p7)))
(defmethod jm_add_7 ((this GDUpgradePicker) _id _title _description _icon _rarity _badge _stat)
  (declare (ignorable this _id _title _description _icon _rarity _badge _stat))
  (let ()
    (block jreturn
        (jm_add_1 (JR.lexicalField this 'f_cards) (let ((*JR.enclosingInstance* this)) (GDUpgradePicker_Card.jnew_7 _id _title _description _icon _rarity _badge _stat))))))

    
(unless (fboundp 'jm_count_0) (defgeneric jm_count_0 (this)))
(defmethod jm_count_0 ((this GDUpgradePicker))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_size_0 (JR.lexicalField this 'f_cards))))))

    
(unless (fboundp 'jm_isOpen_0) (defgeneric jm_isOpen_0 (this)))
(defmethod jm_isOpen_0 ((this GDUpgradePicker))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_opened)))))

    
(unless (fboundp 'jm_rerolled_1) (defgeneric jm_rerolled_1 (this p1)))
(defmethod jm_rerolled_1 ((this GDUpgradePicker) _frame)
  (declare (ignorable this _frame))
  (let ()
    (block jreturn
        (return-from jreturn (= (JR.lexicalField this 'f_rerollFrame) _frame)))))

    
(unless (fboundp 'jm_wasPicked_1) (defgeneric jm_wasPicked_1 (this p1)))
(defmethod jm_wasPicked_1 ((this GDUpgradePicker) _frame)
  (declare (ignorable this _frame))
  (let ()
    (block jreturn
        (return-from jreturn (= (JR.lexicalField this 'f_pickedFrame) _frame)))))

    
(unless (fboundp 'jm_picked_2) (defgeneric jm_picked_2 (this p1 p2)))
(defmethod jm_picked_2 ((this GDUpgradePicker) _frame _id)
  (declare (ignorable this _frame _id))
  (let ()
    (block jreturn
        (return-from jreturn (and (jm_wasPicked_1 this _frame) (equal (JR.lexicalField this 'f_picked) _id))))))

    
(unless (fboundp 'jm_open_1) (defgeneric jm_open_1 (this p1)))
(defmethod jm_open_1 ((this GDUpgradePicker) _state)
  (declare (ignorable this _state))
  (let ()
    (block jreturn
        (if (and (not (JR.lexicalField this 'f_opened)) (JR.lexicalField this 'f_pause))
            (progn
            (setf (JR.lexicalField this 'f_previousScale) (slot-value _state 'f_timeScale))
            (setf (slot-value _state 'f_timeScale) 0.0d0)))
        (setf (JR.lexicalField this 'f_opened) t)
        (setf (JR.lexicalField this 'f_lastFrame) (jm_frameIndex_0 _state))
        (setf (JR.lexicalField this 'f_focused) 0))))

    
(unless (fboundp 'jm_close_1) (defgeneric jm_close_1 (this p1)))
(defmethod jm_close_1 ((this GDUpgradePicker) _state)
  (declare (ignorable this _state))
  (let ()
    (block jreturn
        (if (and (JR.lexicalField this 'f_opened) (JR.lexicalField this 'f_pause))
            (progn
            (setf (slot-value _state 'f_timeScale) (JR.lexicalField this 'f_previousScale))))
        (setf (JR.lexicalField this 'f_opened) nil))))

    
(unless (fboundp 'jm_layout_2) (defgeneric jm_layout_2 (this p1 p2)))
(defmethod jm_layout_2 ((this GDUpgradePicker) _width _height)
  (declare (ignorable this _width _height))
  (let (_count _length _gap _cardWidth _start _i)
  (declare (ignorable _count _length _gap _cardWidth _start _i))
    (block jreturn
        (setf _count (jm_size_0 (JR.lexicalField this 'f_cards)))
        (setf _length (JR.i32 (+ 2 (JR.i32 (* 4 (JR.i32 (+ _count 1)))))))
        (if (and (and (= (length (JR.lexicalField this 'f_bounds)) _length) (= (aref (JR.lexicalField this 'f_bounds) 0) _width)) (= (aref (JR.lexicalField this 'f_bounds) 1) _height))
            (progn
            (return-from jreturn)))
        (setf (JR.lexicalField this 'f_bounds) (JR.tagArray "I" (JR.newArray 0 _length)))
        (setf (aref (JR.lexicalField this 'f_bounds) 0) _width)
        (setf (aref (JR.lexicalField this 'f_bounds) 1) _height)
        (setf _gap (min (JR.lexicalField this 'f_spacing) (JR.idiv _width (JR.i32 (* 3 (JR.i32 (+ _count 1)))))))
        (setf _cardWidth (JR.idiv (JR.i32 (- _width (JR.i32 (* (JR.i32 (+ _count 1)) _gap)))) (max 1 _count)))
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i _count) do
                (block jcontinue
            (setf _start (JR.i32 (+ 2 (JR.i32 (* 4 _i)))))
            (setf (aref (JR.lexicalField this 'f_bounds) _start) (JR.i32 (+ _gap (JR.i32 (* _i (JR.i32 (+ _cardWidth _gap)))))))
            (setf (aref (JR.lexicalField this 'f_bounds) (JR.i32 (+ _start 1))) (JR.idiv _height 5))
            (setf (aref (JR.lexicalField this 'f_bounds) (JR.i32 (+ _start 2))) _cardWidth)
            (setf (aref (JR.lexicalField this 'f_bounds) (JR.i32 (+ _start 3))) (JR.idiv (JR.i32 (* _height 3)) 5)))
                (setf _i (JR.i32 (+ _i 1))))))
        (setf (aref (JR.lexicalField this 'f_bounds) (JR.i32 (- _length 4))) (JR.idiv _width 3))
        (setf (aref (JR.lexicalField this 'f_bounds) (JR.i32 (- _length 3))) (JR.idiv (JR.i32 (* _height 5)) 6))
        (setf (aref (JR.lexicalField this 'f_bounds) (JR.i32 (- _length 2))) (JR.idiv _width 3))
        (setf (aref (JR.lexicalField this 'f_bounds) (JR.i32 (- _length 1))) (JR.idiv _height 8)))))

    
(unless (fboundp 'jm_input_2) (defgeneric jm_input_2 (this p1 p2)))
(defmethod jm_input_2 ((this GDUpgradePicker) _state _layer)
  (declare (ignorable this _state _layer))
  (let (_frame _hit _count _selection _i)
  (declare (ignorable _frame _hit _count _selection _i))
    (block jreturn
        (setf _frame (jm_frameIndex_0 _state))
        (if (or (or (or (not (JR.lexicalField this 'f_opened)) (= (JR.lexicalField this 'f_lastFrame) _frame)) (jm_isEmpty_0 (JR.lexicalField this 'f_cards))) (not (jm_isVisible_0 _layer)))
            (progn
            (return-from jreturn)))
        (setf (JR.lexicalField this 'f_lastFrame) _frame)
        (jm_layout_2 this (slot-value (slot-value _layer 'f_gdObject) 'f_width) (slot-value (slot-value _layer 'f_gdObject) 'f_height))
        (setf _hit (jm_titleHit_2 _state _layer (JR.lexicalField this 'f_bounds)))
        (setf _count (jm_size_0 (JR.lexicalField this 'f_cards)))
        (if (and (JR.lexicalField this 'f_escape) (jm_justPressed_1 _state "Escape"))
            (progn
            (jm_close_1 this _state)
            (return-from jreturn)))
        (setf _selection _hit)
        (if (< _selection 0)
            (progn
            (progn
                (setf _i 0)
                (block jbreak (loop while (< _i (min 4 _count)) do
                    (block jcontinue
                (if (jm_justPressed_1 _state (JR.concat "Num" (JR.str (JR.i32 (+ _i 1)))))
                    (progn
                    (setf _selection _i)
                    (return-from jbreak))))
                    (setf _i (JR.i32 (+ _i 1))))))))
        (if (and (> (JR.lexicalField this 'f_rerolls) 0) (or (= _hit _count) (and (< _selection 0) (jm_justPressed_1 _state "r"))))
            (progn
            (setf (JR.lexicalField this 'f_rerolls) (JR.i32 (- (JR.lexicalField this 'f_rerolls) 1)))
            (setf (JR.lexicalField this 'f_rerollFrame) _frame)
            (return-from jreturn)))
        (if (< _selection 0)
            (progn
            (if (or (jm_justPressed_1 _state "Right") (jm_justPressed_1 _state "d"))
                (progn
                (setf (JR.lexicalField this 'f_focused) (rem (JR.i32 (+ (JR.lexicalField this 'f_focused) 1)) _count)))
                (if (or (jm_justPressed_1 _state "Left") (jm_justPressed_1 _state "a"))
                (progn
                (setf (JR.lexicalField this 'f_focused) (rem (JR.i32 (- (JR.i32 (+ (JR.lexicalField this 'f_focused) _count)) 1)) _count)))))
            (if (or (jm_justPressed_1 _state "Space") (jm_justPressed_1 _state "Return"))
                (progn
                (setf _selection (JR.lexicalField this 'f_focused))))))
        (if (and (>= _selection 0) (< _selection _count))
            (progn
            (setf (JR.lexicalField this 'f_picked) (slot-value (jm_get_1 (JR.lexicalField this 'f_cards) _selection) 'f_id))
            (setf (JR.lexicalField this 'f_pickedFrame) _frame)
            (jm_close_1 this _state))))))

    
(defun GDUpgradePicker.jm_description_5 (_graphics _text _center _y _width)
  (declare (ignorable _graphics _text _center _y _width))
  (let (_font _start _end _space _row)
  (declare (ignorable _font _start _end _space _row))
    (block jreturn
        (setf _font (jm_getFont_0 _graphics))
        (setf _start 0)
        (progn
            (setf _row 0)
            (block jbreak (loop while (and (< _row 3) (< _start (length _text))) do
                (block jcontinue
            (setf _end (length _text))
            (block jbreak (loop while (and (> _end (JR.i32 (+ _start 1))) (> (jm_stringWidth_1 _font (JR.substring _text _start _end)) _width)) do
                    (block jcontinue
                (setf _end (JR.i32 (- _end 1))))))
            (if (< _end (length _text))
                (progn
                (setf _space (JR.lastIndexOf _text (char-code #\ ) _end))
                (if (> _space _start)
                    (progn
                    (setf _end _space)))))
            (GDSettingsDialog.jm_center_4 _graphics (JR.substring _text _start _end) _center (JR.i32 (+ _y (JR.i32 (* _row (jm_getHeight_0 _font))))))
            (setf _start _end)
            (block jbreak (loop while (and (< _start (length _text)) (eq (JR.charAt _text _start) (char-code #\ ))) do
                    (block jcontinue
                (setf _start (JR.i32 (+ _start 1)))))))
                (setf _row (JR.i32 (+ _row 1)))))))))

    
(unless (fboundp 'jm_paint_5) (defgeneric jm_paint_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_paint_5 ((this GDUpgradePicker) _graphics _x _y _width _height)
  (declare (ignorable this _graphics _x _y _width _height))
  (let (_font _color _regular _card _offset _left _top _w _h _center _i _button)
  (declare (ignorable _font _color _regular _card _offset _left _top _w _h _center _i _button))
    (block jreturn
        (if (or (or (not (JR.lexicalField this 'f_opened)) (<= _width 0)) (<= _height 0))
            (progn
            (return-from jreturn)))
        (jm_layout_2 this _width _height)
        (setf _font (jm_getFont_0 _graphics))
        (setf _color (jm_getColor_0 _graphics))
        (unwind-protect (progn
            (if (JR.lexicalField this 'f_darken)
                (progn
                (GDSettingsDialog.jm_box_6 _graphics _x _y _width _height #x141a30)))
            (jm_setFont_1 _graphics (Font.jm_getFont_3 (Font.jstatic_FACE_SYSTEM) (Font.jstatic_STYLE_BOLD) (max 12 (JR.idiv _height 16))))
            (GDSettingsDialog.jm_center_4 _graphics (JR.lexicalField this 'f_title) (JR.i32 (+ _x (JR.idiv _width 2))) (JR.i32 (+ _y (JR.idiv _height 15))))
            (setf _regular (Font.jm_getFont_3 (Font.jstatic_FACE_SYSTEM) (Font.jstatic_STYLE_PLAIN) (max 10 (JR.idiv _height 30))))
            (jm_setFont_1 _graphics _regular)
            (GDSettingsDialog.jm_center_4 _graphics (JR.lexicalField this 'f_subtitle) (JR.i32 (+ _x (JR.idiv _width 2))) (JR.i32 (+ _y (JR.idiv _height 7))))
            (progn
                (setf _i 0)
                (block jbreak (loop while (< _i (jm_size_0 (JR.lexicalField this 'f_cards))) do
                    (block jcontinue
                (setf _card (jm_get_1 (JR.lexicalField this 'f_cards) _i))
                (setf _offset (JR.i32 (+ 2 (JR.i32 (* 4 _i)))))
                (setf _left (JR.i32 (+ _x (aref (JR.lexicalField this 'f_bounds) _offset))))
                (setf _top (JR.i32 (+ _y (aref (JR.lexicalField this 'f_bounds) (JR.i32 (+ _offset 1))))))
                (setf _w (aref (JR.lexicalField this 'f_bounds) (JR.i32 (+ _offset 2))))
                (setf _h (aref (JR.lexicalField this 'f_bounds) (JR.i32 (+ _offset 3))))
                (setf _center (JR.i32 (+ _left (JR.idiv _w 2))))
                (GDSettingsDialog.jm_box_6 _graphics _left _top _w _h (if (= _i (JR.lexicalField this 'f_focused)) #xffffff (jm_color_0 _card)))
                (GDSettingsDialog.jm_box_6 _graphics (JR.i32 (+ _left 4)) (JR.i32 (+ _top 4)) (JR.i32 (- _w 8)) (JR.i32 (- _h 8)) (if (= _i (JR.lexicalField this 'f_focused)) #x394575 #x283253))
                (GDSettingsDialog.jm_text_5 _graphics (JR.concat (JR.concat (JR.str (JR.i32 (+ _i 1))) "  ") (JR.str (slot-value _card 'f_rarity))) (JR.i32 (+ _left 14)) (JR.i32 (+ _top (JR.idiv _h 10))) (jm_color_0 _card))
                (GDSettingsDialog.jm_center_4 _graphics (slot-value _card 'f_badge) _center (JR.i32 (+ _top (JR.idiv _h 4))))
                (jm_setFont_1 _graphics (Font.jm_getFont_3 (Font.jstatic_FACE_SYSTEM) (Font.jstatic_STYLE_BOLD) (max 11 (min (JR.idiv _w 10) (JR.idiv _h 13)))))
                (GDSettingsDialog.jm_center_4 _graphics (slot-value _card 'f_title) _center (JR.i32 (+ _top (JR.idiv (JR.i32 (* _h 2)) 5))))
                (jm_setFont_1 _graphics _regular)
                (GDUpgradePicker.jm_description_5 _graphics (slot-value _card 'f_description) _center (JR.i32 (+ _top (JR.idiv (JR.i32 (* _h 11)) 20))) (JR.i32 (- _w 26)))
                (GDSettingsDialog.jm_center_4 _graphics (slot-value _card 'f_stat) _center (JR.i32 (+ _top (JR.idiv (JR.i32 (* _h 7)) 8)))))
                    (setf _i (JR.i32 (+ _i 1))))))
            (setf _button (JR.i32 (- (length (JR.lexicalField this 'f_bounds)) 4)))
            (GDSettingsDialog.jm_box_6 _graphics (JR.i32 (+ _x (aref (JR.lexicalField this 'f_bounds) _button))) (JR.i32 (+ _y (aref (JR.lexicalField this 'f_bounds) (JR.i32 (+ _button 1))))) (aref (JR.lexicalField this 'f_bounds) (JR.i32 (+ _button 2))) (aref (JR.lexicalField this 'f_bounds) (JR.i32 (+ _button 3))) (if (> (JR.lexicalField this 'f_rerolls) 0) #x395d90 #x3e4353))
            (GDSettingsDialog.jm_center_4 _graphics (JR.concat (JR.concat (JR.concat (JR.lexicalField this 'f_rerollText) " (") (JR.str (JR.lexicalField this 'f_rerolls))) ")") (JR.i32 (+ _x (JR.idiv _width 2))) (JR.i32 (+ (JR.i32 (+ _y (aref (JR.lexicalField this 'f_bounds) (JR.i32 (+ _button 1))))) (JR.idiv (aref (JR.lexicalField this 'f_bounds) (JR.i32 (+ _button 3))) 2)))))
            (progn
            (jm_setFont_1 _graphics _font)
            (jm_setColor_1 _graphics _color))))))


(JR.classPackage "GDUpgradePicker" "org.allbinary.game.canvas")

