;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; CharacterSelector carousel. The selected item is distinct from the currently focused card. 
(defclass GDCharacterSelector (JObject)
  ((f_cards :initform nil)
   (f_labels :initform nil)
   (f_bounds :initform nil)
   (f_animations :initform nil)
   (f_focused :initform 0)
   (f_selected :initform nil)
   (f_lockedChoice :initform nil)
   (f_selectedFrame :initform 0)
   (f_lockedFrame :initform 0)
   (f_inputFrame :initform 0)))

(defclass GDCharacterSelector_Card (JObject)
  ((f_id :initform nil)
   (f_name :initform nil)
   (f_description :initform nil)
   (f_animation :initform nil)
   (f_stats :initform nil)
   (f_images :initform nil)
   (f_locked :initform nil)
   (f_price :initform 0)))

        
(defun GDCharacterSelector_Card.jnew_4 (_id _name _description _animation)
  (declare (ignorable _id _name _description _animation))
  (let ((this (make-instance 'GDCharacterSelector_Card)))
    (JR.rememberOuter this)
    (GDCharacterSelector_Card.jinit_4 this _id _name _description _animation)
    this))

(defun GDCharacterSelector_Card.jinit_4 (this _id _name _description _animation)
  (declare (ignorable this _id _name _description _animation))
        
        
        
        
        (setf (slot-value this 'f_stats) (JR.tagArray "I" (JR.newArray 0 3)))
        (setf (slot-value this 'f_images) (JR.newArray nil 0))
        
        
  (let ()
    (block jreturn
            (setf (JR.lexicalField this 'f_id) _id)
            (setf (JR.lexicalField this 'f_name) _name)
            (setf (JR.lexicalField this 'f_description) _description)
            (setf (JR.lexicalField this 'f_animation) _animation)))
  this)


(defvar GDCharacterSelector.jcell_EMPTY :jnone)
(defun GDCharacterSelector.jstatic_EMPTY ()
  (when (eq GDCharacterSelector.jcell_EMPTY :jnone) (setf GDCharacterSelector.jcell_EMPTY (GDCharacterSelector.jnew_3 (JR.newArray nil 0) (JR.tagArray "I" (JR.newArray 0 0)) (JR.newArray nil 0))))
  GDCharacterSelector.jcell_EMPTY)
(defun (setf GDCharacterSelector.jstatic_EMPTY) (value) (setf GDCharacterSelector.jcell_EMPTY value))

    
(defun GDCharacterSelector.jnew_3 (_labels _bounds _animations)
  (declare (ignorable _labels _bounds _animations))
  (let ((this (make-instance 'GDCharacterSelector)))
    (GDCharacterSelector.jinit_3 this _labels _bounds _animations)
    this))

(defun GDCharacterSelector.jinit_3 (this _labels _bounds _animations)
  (declare (ignorable this _labels _bounds _animations))
    (setf (slot-value this 'f_cards) (ArrayList.jnew_0))
    
    
    
    
    (setf (slot-value this 'f_selected) "")
    (setf (slot-value this 'f_lockedChoice) "")
    (setf (slot-value this 'f_selectedFrame) (JR.i64 (JR.i32 (- 1))))
    (setf (slot-value this 'f_lockedFrame) (JR.i64 (JR.i32 (- 1))))
    (setf (slot-value this 'f_inputFrame) (JR.i64 (JR.i32 (- 1))))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_labels) _labels)
        (setf (JR.lexicalField this 'f_bounds) _bounds)
        (setf (JR.lexicalField this 'f_animations) _animations)))
  this)

    
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this GDCharacterSelector))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_cards))
        (setf (JR.lexicalField this 'f_focused) 0)
        (setf (JR.lexicalField this 'f_selected) "")
        (setf (JR.lexicalField this 'f_lockedChoice) "")
        (setf (JR.lexicalField this 'f_selectedFrame) (JR.i64 (JR.i32 (- 1))))
        (setf (JR.lexicalField this 'f_lockedFrame) (JR.i64 (JR.i32 (- 1))))
        (setf (JR.lexicalField this 'f_inputFrame) (JR.i64 (JR.i32 (- 1)))))))

    
(unless (fboundp 'jm_find_1) (defgeneric jm_find_1 (this p1)))
(defmethod jm_find_1 ((this GDCharacterSelector) _id)
  (declare (ignorable this _id))
  (let (_index)
  (declare (ignorable _index))
    (block jreturn
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index (jm_size_0 (JR.lexicalField this 'f_cards))) do
                (block jcontinue
            (if (equal _id (slot-value (jm_get_1 (JR.lexicalField this 'f_cards) _index) 'f_id))
                (progn
                (return-from jreturn _index))))
                (setf _index (JR.i32 (+ _index 1))))))
        (return-from jreturn (JR.i32 (- 1))))))

    
(unless (fboundp 'jm_add_2) (defgeneric jm_add_2 (this p1 p2)))
(defmethod jm_add_2 ((this GDCharacterSelector) _state _card)
  (declare (ignorable this _state _card))
  (let (_i _frames _index)
  (declare (ignorable _i _frames _index))
    (block jreturn
        (let* ((jitems (JR.lexicalField this 'f_animations)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_frames (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (and (> (length _frames) 1) (jm_equals_1 (aref _frames 0) (slot-value _card 'f_animation)))
                (progn
                (setf (slot-value _card 'f_images) (JR.newArray nil (JR.i32 (- (length _frames) 1))))
                (progn
                    (setf _i 1)
                    (block jbreak (loop while (< _i (length _frames)) do
                        (block jcontinue
                    (setf (aref (slot-value _card 'f_images) (JR.i32 (- _i 1))) (aref (jm_worldImage_1 _state (aref _frames _i)) 0)))
                        (setf _i (JR.i32 (+ _i 1))))))
                (return-from jbreak))))))))
        (setf _index (jm_find_1 this (slot-value _card 'f_id)))
        (if (< _index 0)
            (progn
            (jm_add_1 (JR.lexicalField this 'f_cards) _card))
            (progn
            (jm_set_2 (JR.lexicalField this 'f_cards) _index _card))))))

    
(unless (fboundp 'jm_confirm_2) (defgeneric jm_confirm_2 (this p1 p2)))
(defmethod jm_confirm_2 ((this GDCharacterSelector) _card _frame)
  (declare (ignorable this _card _frame))
  (let ()
    (block jreturn
        (if (slot-value _card 'f_locked)
            (progn
            (setf (JR.lexicalField this 'f_lockedChoice) (slot-value _card 'f_id))
            (setf (JR.lexicalField this 'f_lockedFrame) _frame))
            (progn
            (setf (JR.lexicalField this 'f_selected) (slot-value _card 'f_id))
            (setf (JR.lexicalField this 'f_selectedFrame) _frame))))))

    
(unless (fboundp 'jm_input_2) (defgeneric jm_input_2 (this p1 p2)))
(defmethod jm_input_2 ((this GDCharacterSelector) _state _layer)
  (declare (ignorable this _state _layer))
  (let (_frame _hit)
  (declare (ignorable _frame _hit))
    (block jreturn
        (setf _frame (jm_frameIndex_0 _state))
        (if (or (or (= (JR.lexicalField this 'f_inputFrame) _frame) (jm_isEmpty_0 (JR.lexicalField this 'f_cards))) (not (jm_isVisible_0 _layer)))
            (progn
            (return-from jreturn)))
        (setf (JR.lexicalField this 'f_inputFrame) _frame)
        (setf _hit (jm_titleHit_2 _state _layer (JR.lexicalField this 'f_bounds)))
        (if (or (or (= _hit 0) (jm_justPressed_1 _state "Left")) (jm_justPressed_1 _state "a"))
            (progn
            (setf (JR.lexicalField this 'f_focused) (rem (JR.i32 (- (JR.i32 (+ (JR.lexicalField this 'f_focused) (jm_size_0 (JR.lexicalField this 'f_cards)))) 1)) (jm_size_0 (JR.lexicalField this 'f_cards)))))
            (if (or (or (= _hit 1) (jm_justPressed_1 _state "Right")) (jm_justPressed_1 _state "d"))
            (progn
            (setf (JR.lexicalField this 'f_focused) (rem (JR.i32 (+ (JR.lexicalField this 'f_focused) 1)) (jm_size_0 (JR.lexicalField this 'f_cards)))))))
        (if (or (or (or (= _hit 2) (jm_justPressed_1 _state "Return")) (jm_justPressed_1 _state "Space")) (jm_justPressed_1 _state "NumpadReturn"))
            (progn
            (jm_confirm_2 this (jm_get_1 (JR.lexicalField this 'f_cards) (JR.lexicalField this 'f_focused)) _frame))))))

    
(unless (fboundp 'jm_process_3) (defgeneric jm_process_3 (this p1 p2 p3)))
(defmethod jm_process_3 ((this GDCharacterSelector) _data _layer _operation)
  (declare (ignorable this _data _layer _operation))
  (let (_frame _id _index _card _i)
  (declare (ignorable _frame _id _index _card _i))
    (block jreturn
        (setf _frame (jm_frameIndex_0 (slot-value _data 'f_state)))
        (if (or (equal "WasItemSelected" _operation) (equal "WasLockedItemChosen" _operation))
            (progn
            (jm_input_2 this (slot-value _data 'f_state) _layer)
            (return-from jreturn (if (equal "WasItemSelected" _operation) (= (JR.lexicalField this 'f_selectedFrame) _frame) (= (JR.lexicalField this 'f_lockedFrame) _frame)))))
        (setf _id (jm_text_1 _data (jm_p_1 _data 1)))
        (if (equal "AddItem" _operation)
            (progn
            (jm_add_2 this (slot-value _data 'f_state) (let ((*JR.enclosingInstance* this)) (GDCharacterSelector_Card.jnew_4 _id (jm_text_1 _data (jm_p_1 _data 2)) (jm_text_1 _data (jm_p_1 _data 3)) (jm_text_1 _data (jm_p_1 _data 4)))))
            (return-from jreturn t)))
        (setf _index (jm_find_1 this _id))
        (if (< _index 0)
            (progn
            (return-from jreturn nil)))
        (setf _card (jm_get_1 (JR.lexicalField this 'f_cards) _index))
        (let ((jswitch _operation))
            (cond
                ((or (equal jswitch "SetItemStats"))
                (progn
                    (setf _i 0)
                    (block jbreak (loop while (< _i (length (slot-value _card 'f_stats))) do
                        (block jcontinue
                    (setf (aref (slot-value _card 'f_stats) _i) (max 0 (min 100 (JR.i32 (JR.round (jm_n_1 _data (JR.i32 (+ _i 2)))))))))
                        (setf _i (JR.i32 (+ _i 1))))))
                nil)
                ((or (equal jswitch "LockItem"))
                (setf (slot-value _card 'f_locked) (or (JR.equalsIgnoreCase "yes" (jm_p_1 _data 2)) (JR.equalsIgnoreCase "true" (jm_p_1 _data 2))))
                (setf (slot-value _card 'f_price) (JR.i32 (jm_n_1 _data 3)))
                nil)
                ((or (equal jswitch "SelectItem"))
                (setf (JR.lexicalField this 'f_selected) _id)
                (setf (JR.lexicalField this 'f_focused) _index)
                nil)
                ((or (equal jswitch "FocusItem"))
                (setf (JR.lexicalField this 'f_focused) _index)
                nil)
                ((or (equal jswitch "ChooseItem"))
                (jm_confirm_2 this _card _frame)
                nil)
                ((or (equal jswitch "IsItemLocked"))
                (return-from jreturn (slot-value _card 'f_locked)))
                (t
                (return-from jreturn nil))))
        (return-from jreturn t))))

    
(unless (fboundp 'jm_selected_0) (defgeneric jm_selected_0 (this)))
(defmethod jm_selected_0 ((this GDCharacterSelector))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_selected)))))

    
(unless (fboundp 'jm_lockedChoice_0) (defgeneric jm_lockedChoice_0 (this)))
(defmethod jm_lockedChoice_0 ((this GDCharacterSelector))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_lockedChoice)))))

    
(unless (fboundp 'jm_focused_0) (defgeneric jm_focused_0 (this)))
(defmethod jm_focused_0 ((this GDCharacterSelector))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (if (jm_isEmpty_0 (JR.lexicalField this 'f_cards)) "" (slot-value (jm_get_1 (JR.lexicalField this 'f_cards) (JR.lexicalField this 'f_focused)) 'f_id))))))

    
(defun GDCharacterSelector.jm_button_6 (_g _bounds _index _x _y _label)
  (declare (ignorable _g _bounds _index _x _y _label))
  (let (_start _left _top _width _height)
  (declare (ignorable _start _left _top _width _height))
    (block jreturn
        (setf _start (JR.i32 (+ 2 (JR.i32 (* _index 4)))))
        (setf _left (JR.i32 (+ _x (aref _bounds _start))))
        (setf _top (JR.i32 (+ _y (aref _bounds (JR.i32 (+ _start 1))))))
        (setf _width (aref _bounds (JR.i32 (+ _start 2))))
        (setf _height (aref _bounds (JR.i32 (+ _start 3))))
        (GDSettingsDialog.jm_box_6 _g _left _top _width _height #x3967a0)
        (GDSettingsDialog.jm_center_4 _g _label (JR.i32 (+ _left (JR.idiv _width 2))) (JR.i32 (+ _top (JR.idiv _height 2)))))))

    
(unless (fboundp 'jm_paint_3) (defgeneric jm_paint_3 (this p1 p2 p3)))
(defmethod jm_paint_3 ((this GDCharacterSelector) _g _x _y)
  (declare (ignorable this _g _x _y))
  (let (_original _color _center _card _mid _top _width _height _image _size _imageWidth _imageHeight _largest _w _h _row _start _i _delta)
  (declare (ignorable _original _color _center _card _mid _top _width _height _image _size _imageWidth _imageHeight _largest _w _h _row _start _i _delta))
    (block jreturn
        (if (jm_isEmpty_0 (JR.lexicalField this 'f_cards))
            (progn
            (return-from jreturn)))
        (setf _original (jm_getFont_0 _g))
        (setf _color (jm_getColor_0 _g))
        (unwind-protect (progn
            (setf _center (JR.i32 (+ _x (JR.idiv (aref (JR.lexicalField this 'f_bounds) 0) 2))))
            (GDSettingsDialog.jm_box_6 _g _x _y (aref (JR.lexicalField this 'f_bounds) 0) (aref (JR.lexicalField this 'f_bounds) 1) #x14263e)
            (jm_setFont_1 _g (Font.jm_getFont_3 (Font.jstatic_FACE_SYSTEM) (Font.jstatic_STYLE_BOLD) 32))
            (GDSettingsDialog.jm_center_4 _g (aref (JR.lexicalField this 'f_labels) 0) _center (JR.i32 (+ _y 66)))
            (progn
                (setf _delta (JR.i32 (- 1)))
                (block jbreak (loop while (<= _delta 1) do
                    (block jcontinue
                (if (>= (abs _delta) (jm_size_0 (JR.lexicalField this 'f_cards)))
                    (progn
                    (return-from jcontinue)))
                (setf _card (jm_get_1 (JR.lexicalField this 'f_cards) (JR.floorMod (JR.i32 (+ (JR.lexicalField this 'f_focused) _delta)) (jm_size_0 (JR.lexicalField this 'f_cards)))))
                (setf _mid (JR.i32 (+ _center (JR.i32 (* _delta 258)))))
                (setf _top (JR.i32 (+ (JR.i32 (+ _y 128)) (JR.i32 (* 28 (abs _delta))))))
                (setf _width (if (= _delta 0) 268 190))
                (setf _height (if (= _delta 0) 362 304))
                (GDSettingsDialog.jm_box_6 _g (JR.i32 (- (JR.i32 (- _mid (JR.idiv _width 2))) 3)) (JR.i32 (- _top 3)) (JR.i32 (+ _width 6)) (JR.i32 (+ _height 6)) (if (= _delta 0) #xe9c064 #x344869))
                (GDSettingsDialog.jm_box_6 _g (JR.i32 (- _mid (JR.idiv _width 2))) _top _width _height #x223957)
                (if (> (length (slot-value _card 'f_images)) 0)
                    (progn
                    (setf _image (aref (slot-value _card 'f_images) (JR.i32 (rem (JR.ldiv (JR.currentTimeMillis) 120) (JR.i64 (length (slot-value _card 'f_images)))))))
                    (setf _size (if (= _delta 0) 128 92))
                    (setf _imageWidth (jm_getWidth_0 (jm_getSource_0 _image)))
                    (setf _imageHeight (jm_getHeight_0 (jm_getSource_0 _image)))
                    (setf _largest (max 1 (max _imageWidth _imageHeight)))
                    (setf _w (JR.idiv (JR.i32 (* _imageWidth _size)) _largest))
                    (setf _h (JR.idiv (JR.i32 (* _imageHeight _size)) _largest))
                    (jm_draw_6 _image _g (JR.i32 (- _mid (JR.idiv _w 2))) (JR.i32 (+ (JR.i32 (+ _top 20)) (JR.idiv (JR.i32 (- _size _h)) 2))) 0 _w _h)))
                (jm_setFont_1 _g (Font.jm_getFont_3 (Font.jstatic_FACE_SYSTEM) (Font.jstatic_STYLE_BOLD) 21))
                (GDSettingsDialog.jm_center_4 _g (slot-value _card 'f_name) _mid (JR.i32 (- (JR.i32 (+ _top _height)) 176)))
                (jm_setFont_1 _g (Font.jm_getFont_3 (Font.jstatic_FACE_SYSTEM) (Font.jstatic_STYLE_PLAIN) 15))
                (GDSettingsDialog.jm_center_4 _g (slot-value _card 'f_description) _mid (JR.i32 (- (JR.i32 (+ _top _height)) 148)))
                (progn
                    (setf _i 0)
                    (block jbreak (loop while (< _i (length (slot-value _card 'f_stats))) do
                        (block jcontinue
                    (setf _row (JR.i32 (+ (JR.i32 (- (JR.i32 (+ _top _height)) 112)) (JR.i32 (* 27 _i)))))
                    (setf _start (JR.i32 (+ (JR.i32 (- _mid (JR.idiv _width 2))) 82)))
                    (GDSettingsDialog.jm_center_4 _g (aref (JR.lexicalField this 'f_labels) (JR.i32 (+ _i 1))) (JR.i32 (+ (JR.i32 (- _mid (JR.idiv _width 2))) 44)) _row)
                    (GDSettingsDialog.jm_box_6 _g _start (JR.i32 (- _row 5)) (JR.i32 (- _width 100)) 10 #x14263e)
                    (GDSettingsDialog.jm_box_6 _g _start (JR.i32 (- _row 5)) (JR.idiv (JR.i32 (* (JR.i32 (- _width 100)) (aref (slot-value _card 'f_stats) _i))) 100) 10 #x50d6bc))
                        (setf _i (JR.i32 (+ _i 1))))))
                (if (or (slot-value _card 'f_locked) (equal (JR.lexicalField this 'f_selected) (slot-value _card 'f_id)))
                    (progn
                    (GDSettingsDialog.jm_center_4 _g (if (slot-value _card 'f_locked) (JR.concat (JR.concat (aref (JR.lexicalField this 'f_labels) 6) " ") (JR.str (slot-value _card 'f_price))) (aref (JR.lexicalField this 'f_labels) 5)) _mid (JR.i32 (- (JR.i32 (+ _top _height)) 24))))))
                    (setf _delta (JR.i32 (+ _delta 1))))))
            (jm_setFont_1 _g (Font.jm_getFont_3 (Font.jstatic_FACE_SYSTEM) (Font.jstatic_STYLE_BOLD) 23))
            (GDCharacterSelector.jm_button_6 _g (JR.lexicalField this 'f_bounds) 0 _x _y "<")
            (GDCharacterSelector.jm_button_6 _g (JR.lexicalField this 'f_bounds) 1 _x _y ">")
            (GDCharacterSelector.jm_button_6 _g (JR.lexicalField this 'f_bounds) 2 _x _y (if (slot-value (jm_get_1 (JR.lexicalField this 'f_cards) (JR.lexicalField this 'f_focused)) 'f_locked) (aref (JR.lexicalField this 'f_labels) 6) (aref (JR.lexicalField this 'f_labels) 4))))
            (progn
            (jm_setFont_1 _g _original)
            (jm_setColor_1 _g _color))))))


(JR.classPackage "GDCharacterSelector" "org.allbinary.game.canvas")

