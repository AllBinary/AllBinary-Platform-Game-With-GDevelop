;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Runtime for the standard AbilityBar slot list. Times are measured on the scene clock. 
(defclass GDAbilityBar (JObject)
  ((f_slots :initform nil)
   (f_icons :initform nil)
   (f_startX :initform 0)
   (f_startY :initform 0)
   (f_stepX :initform 0)
   (f_stepY :initform 0)
   (f_size :initform 0)
   (f_width :initform 0)
   (f_height :initform 0)
   (f_stride :initform 0)
   (f_pixels :initform nil)
   (f_useKeys :initform nil)
   (f_time :initform 0)))

(defclass GDAbilityBar_Slot (JObject)
  ((f_id :initform nil)
   (f_name :initform nil)
   (f_key :initform nil)
   (f_icon :initform 0)
   (f_interval :initform 0)
   (f_deadline :initform 0)
   (f_maximum :initform 0)
   (f_charges :initform 0)
   (f_locked :initform nil)
   (f_highlighted :initform nil)
   (f_triggered :initform nil)
   (f_held :initform nil)))

(defun GDAbilityBar_Slot.jnew_0 ()
  (let ((this (make-instance 'GDAbilityBar_Slot)))
    (JR.rememberOuter this)
    (GDAbilityBar_Slot.jinit_0 this)
    this))

(defun GDAbilityBar_Slot.jinit_0 (this)
        (setf (slot-value this 'f_id) "")
        (setf (slot-value this 'f_name) "")
        (setf (slot-value this 'f_key) "")
        
        
        
        
        
        
        
        
        
  this)

        
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this GDAbilityBar_Slot))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (setf (JR.lexicalField this 'f_deadline) 0)
            (setf (JR.lexicalField this 'f_charges) (JR.lexicalField this 'f_maximum)))))

        
(unless (fboundp 'jm_advance_1) (defgeneric jm_advance_1 (this p1)))
(defmethod jm_advance_1 ((this GDAbilityBar_Slot) _now)
  (declare (ignorable this _now))
  (let ()
    (block jreturn
            (setf (JR.lexicalField this 'f_triggered) nil)
            (if (or (= (JR.lexicalField this 'f_deadline) 0) (> (JR.lexicalField this 'f_deadline) _now))
                (progn
                (return-from jreturn)))
            (if (and (> (JR.lexicalField this 'f_maximum) 0) (< (JR.lexicalField this 'f_charges) (JR.lexicalField this 'f_maximum)))
                (progn
                (setf (JR.lexicalField this 'f_charges) (JR.i32 (+ (JR.lexicalField this 'f_charges) 1)))))
            (setf (JR.lexicalField this 'f_deadline) (if (< (JR.lexicalField this 'f_charges) (JR.lexicalField this 'f_maximum)) (JR.i64 (+ _now (JR.lexicalField this 'f_interval))) 0)))))

        
(unless (fboundp 'jm_trigger_1) (defgeneric jm_trigger_1 (this p1)))
(defmethod jm_trigger_1 ((this GDAbilityBar_Slot) _now)
  (declare (ignorable this _now))
  (let ()
    (block jreturn
            (if (or (or (JR.lexicalField this 'f_locked) (JR.lexicalField this 'f_triggered)) (if (= (JR.lexicalField this 'f_maximum) 0) (> (JR.lexicalField this 'f_deadline) _now) (= (JR.lexicalField this 'f_charges) 0)))
                (progn
                (return-from jreturn)))
            (if (> (JR.lexicalField this 'f_maximum) 0)
                (progn
                (setf (JR.lexicalField this 'f_charges) (JR.i32 (- (JR.lexicalField this 'f_charges) 1)))))
            (if (and (> (JR.lexicalField this 'f_interval) 0) (= (JR.lexicalField this 'f_deadline) 0))
                (progn
                (setf (JR.lexicalField this 'f_deadline) (JR.i64 (+ _now (JR.lexicalField this 'f_interval))))))
            (setf (JR.lexicalField this 'f_triggered) t))))


(defvar GDAbilityBar.jcell_EMPTY :jnone)
(defun GDAbilityBar.jstatic_EMPTY ()
  (when (eq GDAbilityBar.jcell_EMPTY :jnone) (setf GDAbilityBar.jcell_EMPTY (GDAbilityBar.jnew_0)))
  GDAbilityBar.jcell_EMPTY)
(defun (setf GDAbilityBar.jstatic_EMPTY) (value) (setf GDAbilityBar.jcell_EMPTY value))

    
(defun GDAbilityBar.jnew_0 ()
  (let ((this (make-instance 'GDAbilityBar)))
    (GDAbilityBar.jinit_0 this)
    this))

(defun GDAbilityBar.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_slots) (ArrayList.jnew_0))
    (setf (slot-value this 'f_icons) (ArrayList.jnew_0))
    
    
    
    
    
    
    
    
    (setf (slot-value this 'f_pixels) (JR.tagArray "I" (JR.newArray 0 0)))
    
    
  (let ()
    (block jreturn nil))
  this)

    
(defun GDAbilityBar.jnew_10 (_atlas _names _width _height _x _y _size _spacing _vertical _keys)
  (declare (ignorable _atlas _names _width _height _x _y _size _spacing _vertical _keys))
  (let ((this (make-instance 'GDAbilityBar)))
    (GDAbilityBar.jinit_10 this _atlas _names _width _height _x _y _size _spacing _vertical _keys)
    this))

(defun GDAbilityBar.jinit_10 (this _atlas _names _width _height _x _y _size _spacing _vertical _keys)
  (declare (ignorable this _atlas _names _width _height _x _y _size _spacing _vertical _keys))
    (setf (slot-value this 'f_slots) (ArrayList.jnew_0))
    (setf (slot-value this 'f_icons) (ArrayList.jnew_0))
    
    
    
    
    
    
    
    
    (setf (slot-value this 'f_pixels) (JR.tagArray "I" (JR.newArray 0 0)))
    
    
  (let (_icon _image)
  (declare (ignorable _icon _image))
    (block jreturn
        (setf (JR.lexicalField this 'f_width) _width)
        (setf (JR.lexicalField this 'f_height) _height)
        (setf (JR.lexicalField this 'f_startX) _x)
        (setf (JR.lexicalField this 'f_startY) _y)
        (setf (JR.lexicalField this 'f_size) _size)
        (setf (JR.lexicalField this 'f_stepX) (if _vertical 0 (JR.i32 (+ _size _spacing))))
        (setf (JR.lexicalField this 'f_stepY) (if _vertical (JR.i32 (+ _size _spacing)) 0))
        (setf (JR.lexicalField this 'f_useKeys) _keys)
        (let* ((jitems (JR.split _names ",")) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_icon (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (jm_add_1 (JR.lexicalField this 'f_icons) _icon))))))
        (setf _image (GDWorldImage.jm_load_1 _atlas))
        (setf (JR.lexicalField this 'f_stride) (jm_getWidth_0 _image))
        (setf (JR.lexicalField this 'f_pixels) (JR.tagArray "I" (JR.newArray 0 (JR.i32 (* (JR.lexicalField this 'f_stride) (jm_getHeight_0 _image))))))
        (jm_getRGB_7 _image (JR.lexicalField this 'f_pixels) 0 (JR.lexicalField this 'f_stride) 0 0 (JR.lexicalField this 'f_stride) (jm_getHeight_0 _image))))
  this)

    
(unless (fboundp 'jm_slot_1) (defgeneric jm_slot_1 (this p1)))
(defmethod jm_slot_1 ((this GDAbilityBar) _id)
  (declare (ignorable this _id))
  (let (_slot)
  (declare (ignorable _slot))
    (block jreturn
        (let* ((jitems (JR.lexicalField this 'f_slots)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_slot (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (jm_equals_1 (slot-value _slot 'f_id) _id)
                (progn
                (return-from jreturn _slot))))))))
        (JR.throw (JR.newException "IllegalArgumentException" (JR.concat "Unknown ability " _id))))))

    
(unless (fboundp 'jm_add_6) (defgeneric jm_add_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_add_6 ((this GDAbilityBar) _id _name _icon _key _seconds _maximum)
  (declare (ignorable this _id _name _icon _key _seconds _maximum))
  (let (_found _existing _slot)
  (declare (ignorable _found _existing _slot))
    (block jreturn
        (if (eq this (GDAbilityBar.jstatic_EMPTY))
            (progn
            (JR.throw (JR.newException "IllegalStateException" "Uninitialized ability bar"))))
        (setf _found nil)
        (let* ((jitems (JR.lexicalField this 'f_slots)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_existing (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (jm_equals_1 (slot-value _existing 'f_id) _id)
                (progn
                (setf _found t)
                (return-from jbreak))))))))
        (setf _slot (if _found (jm_slot_1 this _id) (let ((*JR.enclosingInstance* this)) (GDAbilityBar_Slot.jnew_0))))
        (setf (slot-value _slot 'f_id) _id)
        (setf (slot-value _slot 'f_name) _name)
        (setf (slot-value _slot 'f_key) _key)
        (setf (slot-value _slot 'f_icon) (jm_indexOf_1 (JR.lexicalField this 'f_icons) _icon))
        (if (< (slot-value _slot 'f_icon) 0)
            (progn
            (JR.throw (JR.newException "IllegalArgumentException" (JR.concat "Missing ability icon " _icon)))))
        (setf (slot-value _slot 'f_interval) (max 0 (JR.round (* _seconds 1000.0d0))))
        (setf (slot-value _slot 'f_maximum) (max 0 _maximum))
        (jm_reset_0 _slot)
        (if (not _found)
            (progn
            (jm_add_1 (JR.lexicalField this 'f_slots) _slot))))))

    
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this GDAbilityBar))
  (declare (ignorable this))
  (let (_item)
  (declare (ignorable _item))
    (block jreturn
        (let* ((jitems (JR.lexicalField this 'f_slots)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_item (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (jm_reset_0 _item)))))))))

    
(unless (fboundp 'jm_lock_2) (defgeneric jm_lock_2 (this p1 p2)))
(defmethod jm_lock_2 ((this GDAbilityBar) _id _locked)
  (declare (ignorable this _id _locked))
  (let ()
    (block jreturn
        (setf (slot-value (jm_slot_1 this _id) 'f_locked) _locked))))

    
(unless (fboundp 'jm_highlight_2) (defgeneric jm_highlight_2 (this p1 p2)))
(defmethod jm_highlight_2 ((this GDAbilityBar) _id _active)
  (declare (ignorable this _id _active))
  (let ()
    (block jreturn
        (setf (slot-value (jm_slot_1 this _id) 'f_highlighted) _active))))

    
(unless (fboundp 'jm_triggered_1) (defgeneric jm_triggered_1 (this p1)))
(defmethod jm_triggered_1 ((this GDAbilityBar) _id)
  (declare (ignorable this _id))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value (jm_slot_1 this _id) 'f_triggered)))))

    
(unless (fboundp 'jm_locked_1) (defgeneric jm_locked_1 (this p1)))
(defmethod jm_locked_1 ((this GDAbilityBar) _id)
  (declare (ignorable this _id))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value (jm_slot_1 this _id) 'f_locked)))))

    
(unless (fboundp 'jm_charges_1) (defgeneric jm_charges_1 (this p1)))
(defmethod jm_charges_1 ((this GDAbilityBar) _id)
  (declare (ignorable this _id))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value (jm_slot_1 this _id) 'f_charges)))))

    
(unless (fboundp 'jm_count_0) (defgeneric jm_count_0 (this)))
(defmethod jm_count_0 ((this GDAbilityBar))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_size_0 (JR.lexicalField this 'f_slots))))))

    
(unless (fboundp 'jm_key_1) (defgeneric jm_key_1 (this p1)))
(defmethod jm_key_1 ((this GDAbilityBar) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value (jm_get_1 (JR.lexicalField this 'f_slots) _index) 'f_key)))))

    
(unless (fboundp 'jm_keys_0) (defgeneric jm_keys_0 (this)))
(defmethod jm_keys_0 ((this GDAbilityBar))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_useKeys)))))

    
(unless (fboundp 'jm_remaining_1) (defgeneric jm_remaining_1 (this p1)))
(defmethod jm_remaining_1 ((this GDAbilityBar) _id)
  (declare (ignorable this _id))
  (let ()
    (block jreturn
        (return-from jreturn (max 0 (JR.i64 (- (slot-value (jm_slot_1 this _id) 'f_deadline) (JR.lexicalField this 'f_time))))))))

    
(unless (fboundp 'jm_begin_1) (defgeneric jm_begin_1 (this p1)))
(defmethod jm_begin_1 ((this GDAbilityBar) _now)
  (declare (ignorable this _now))
  (let (_item)
  (declare (ignorable _item))
    (block jreturn
        (setf (JR.lexicalField this 'f_time) _now)
        (let* ((jitems (JR.lexicalField this 'f_slots)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_item (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (jm_advance_1 _item _now)))))))))

    
(unless (fboundp 'jm_input_3) (defgeneric jm_input_3 (this p1 p2 p3)))
(defmethod jm_input_3 ((this GDAbilityBar) _index _held _pressed)
  (declare (ignorable this _index _held _pressed))
  (let (_slot)
  (declare (ignorable _slot))
    (block jreturn
        (setf _slot (jm_get_1 (JR.lexicalField this 'f_slots) _index))
        (if (or _pressed (and _held (not (slot-value _slot 'f_held))))
            (progn
            (jm_trigger_1 _slot (JR.lexicalField this 'f_time))))
        (setf (slot-value _slot 'f_held) _held))))

    
(unless (fboundp 'jm_at_2) (defgeneric jm_at_2 (this p1 p2)))
(defmethod jm_at_2 ((this GDAbilityBar) _x _y)
  (declare (ignorable this _x _y))
  (let (_dx _dy _index)
  (declare (ignorable _dx _dy _index))
    (block jreturn
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index (jm_size_0 (JR.lexicalField this 'f_slots))) do
                (block jcontinue
            (setf _dx (JR.i32 (- (JR.i32 (- _x (JR.lexicalField this 'f_startX))) (JR.i32 (* _index (JR.lexicalField this 'f_stepX))))))
            (setf _dy (JR.i32 (- (JR.i32 (- _y (JR.lexicalField this 'f_startY))) (JR.i32 (* _index (JR.lexicalField this 'f_stepY))))))
            (if (and (and (and (>= _dx 0) (< _dx (JR.lexicalField this 'f_size))) (>= _dy 0)) (< _dy (JR.lexicalField this 'f_size)))
                (progn
                (return-from jreturn _index))))
                (setf _index (JR.i32 (+ _index 1))))))
        (return-from jreturn (JR.i32 (- 1))))))

    
(unless (fboundp 'jm_click_4) (defgeneric jm_click_4 (this p1 p2 p3 p4)))
(defmethod jm_click_4 ((this GDAbilityBar) _x1 _y1 _x2 _y2)
  (declare (ignorable this _x1 _y1 _x2 _y2))
  (let (_index)
  (declare (ignorable _index))
    (block jreturn
        (setf _index (jm_at_2 this _x1 _y1))
        (if (and (>= _index 0) (= _index (jm_at_2 this _x2 _y2)))
            (progn
            (jm_trigger_1 (jm_get_1 (JR.lexicalField this 'f_slots) _index) (JR.lexicalField this 'f_time)))))))

    
(unless (fboundp 'jm_draw_5) (defgeneric jm_draw_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_draw_5 ((this GDAbilityBar) _graphics _index _x _y _rows)
  (declare (ignorable this _graphics _index _x _y _rows))
  (let (_start _offset)
  (declare (ignorable _start _offset))
    (block jreturn
        (setf _start (JR.i32 (- (JR.lexicalField this 'f_size) _rows)))
        (if (> _rows 0)
            (progn
            (setf _offset (JR.i32 (+ (JR.i32 (* (JR.i32 (+ (JR.i32 (+ (JR.lexicalField this 'f_height) (JR.i32 (* (JR.idiv _index 4) (JR.lexicalField this 'f_size))))) _start)) (JR.lexicalField this 'f_stride))) (JR.i32 (* (rem _index 4) (JR.lexicalField this 'f_size))))))
            (jm_drawRGB_8 _graphics (JR.lexicalField this 'f_pixels) _offset (JR.lexicalField this 'f_stride) _x (JR.i32 (+ _y _start)) (JR.lexicalField this 'f_size) _rows t))))))

    
(unless (fboundp 'jm_label_5) (defgeneric jm_label_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_label_5 ((this GDAbilityBar) _graphics _value _kind _x _y)
  (declare (ignorable this _graphics _value _kind _x _y))
  (let (_first _glyph _offset _i)
  (declare (ignorable _first _glyph _offset _i))
    (block jreturn
        (setf _first (JR.i32 (+ (JR.lexicalField this 'f_height) (JR.i32 (* (JR.lexicalField this 'f_size) (JR.idiv (JR.i32 (+ (jm_size_0 (JR.lexicalField this 'f_icons)) 6)) 4))))))
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (length _value)) do
                (block jcontinue
            (setf _glyph (JR.indexOf "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ" (Character.jm_toUpperCase_1 (JR.charAt _value _i))))
            (if (< _glyph 0)
                (progn
                (return-from jcontinue)))
            (setf _offset (JR.i32 (+ (JR.i32 (* (JR.i32 (+ _first (JR.i32 (* (JR.i32 (+ _kind (JR.idiv _glyph 10))) 30)))) (JR.lexicalField this 'f_stride))) (JR.i32 (* (rem _glyph 10) 28)))))
            (jm_drawRGB_8 _graphics (JR.lexicalField this 'f_pixels) _offset (JR.lexicalField this 'f_stride) (JR.i32 (+ _x (JR.i32 (* _i 16)))) _y 28 30 t))
                (setf _i (JR.i32 (+ _i 1)))))))))

    
(unless (fboundp 'jm_paint_3) (defgeneric jm_paint_3 (this p1 p2 p3)))
(defmethod jm_paint_3 ((this GDAbilityBar) _graphics _x _y)
  (declare (ignorable this _graphics _x _y))
  (let (_slot _left _top _remaining _index)
  (declare (ignorable _slot _left _top _remaining _index))
    (block jreturn
        (jm_drawRGB_8 _graphics (JR.lexicalField this 'f_pixels) 0 (JR.lexicalField this 'f_stride) _x _y (JR.lexicalField this 'f_width) (JR.lexicalField this 'f_height) t)
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index (jm_size_0 (JR.lexicalField this 'f_slots))) do
                (block jcontinue
            (setf _slot (jm_get_1 (JR.lexicalField this 'f_slots) _index))
            (setf _left (JR.i32 (+ (JR.i32 (+ _x (JR.lexicalField this 'f_startX))) (JR.i32 (* _index (JR.lexicalField this 'f_stepX))))))
            (setf _top (JR.i32 (+ (JR.i32 (+ _y (JR.lexicalField this 'f_startY))) (JR.i32 (* _index (JR.lexicalField this 'f_stepY))))))
            (jm_draw_5 this _graphics (slot-value _slot 'f_icon) _left _top (JR.lexicalField this 'f_size))
            (if (slot-value _slot 'f_highlighted)
                (progn
                (jm_draw_5 this _graphics (JR.i32 (+ (jm_size_0 (JR.lexicalField this 'f_icons)) 1)) _left _top (JR.lexicalField this 'f_size))))
            (if (slot-value _slot 'f_locked)
                (progn
                (jm_draw_5 this _graphics (jm_size_0 (JR.lexicalField this 'f_icons)) _left _top (JR.lexicalField this 'f_size))))
            (setf _remaining (max 0 (JR.i64 (- (slot-value _slot 'f_deadline) (JR.lexicalField this 'f_time)))))
            (if (and (> _remaining 0) (> (slot-value _slot 'f_interval) 0))
                (progn
                (jm_draw_5 this _graphics (JR.i32 (+ (jm_size_0 (JR.lexicalField this 'f_icons)) 2)) _left _top (JR.i32 (min (JR.lexicalField this 'f_size) (JR.ldiv (JR.i64 (* _remaining (JR.i64 (JR.lexicalField this 'f_size)))) (slot-value _slot 'f_interval)))))
                (jm_label_5 this _graphics (JR.str (JR.ldiv (JR.i64 (+ _remaining 999)) 1000)) 5 (JR.i32 (- (JR.i32 (+ _left (JR.idiv (JR.lexicalField this 'f_size) 2))) 14)) (JR.i32 (- (JR.i32 (+ _top (JR.idiv (JR.lexicalField this 'f_size) 2))) 12)))))
            (if (JR.lexicalField this 'f_useKeys)
                (progn
                (jm_label_5 this _graphics (slot-value _slot 'f_key) 0 _left (JR.i32 (- _top 3)))))
            (if (> (slot-value _slot 'f_maximum) 0)
                (progn
                (jm_label_5 this _graphics (JR.str (slot-value _slot 'f_charges)) 4 (JR.i32 (- (JR.i32 (+ _left (JR.lexicalField this 'f_size))) 29)) (JR.i32 (- (JR.i32 (+ _top (JR.lexicalField this 'f_size))) 31))))))
                (setf _index (JR.i32 (+ _index 1)))))))))


(JR.classPackage "GDAbilityBar" "org.allbinary.game.layer")

