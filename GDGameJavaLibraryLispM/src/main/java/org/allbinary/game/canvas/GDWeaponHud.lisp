;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Local weapon HUD. The firing behavior remains the source of ammunition counts. 
(defclass GDWeaponHud (JObject)
  ((f_slots :initform nil)
   (f_hotkeys :initform nil)
   (f_width :initform 0)
   (f_height :initform 0)
   (f_bounds :initform nil)
   (f_selected :initform 0)
   (f_changedFrame :initform 0)
   (f_lastInput :initform 0)
   (f_flashUntil :initform 0)
   (f_flashColor :initform 0)
   (f_remaining :initform 0.0d0)
   (f_duration :initform 0.0d0)))

(defclass GDWeaponHud_Slot (JObject)
  ((f_name :initform nil)
   (f_magazine :initform 0)
   (f_capacity :initform 0)
   (f_reserve :initform 0)
   (f_locked :initform nil)))

(defun GDWeaponHud_Slot.jnew_0 ()
  (let ((this (make-instance 'GDWeaponHud_Slot)))
    (JR.rememberOuter this)
    (GDWeaponHud_Slot.jinit_0 this)
    this))

(defun GDWeaponHud_Slot.jinit_0 (this)
        (setf (slot-value this 'f_name) "")
        
        
        
        
  this)


(defvar GDWeaponHud.jcell_EMPTY :jnone)
(defun GDWeaponHud.jstatic_EMPTY ()
  (when (eq GDWeaponHud.jcell_EMPTY :jnone) (setf GDWeaponHud.jcell_EMPTY (GDWeaponHud.jnew_3 0 0 nil)))
  GDWeaponHud.jcell_EMPTY)
(defun (setf GDWeaponHud.jstatic_EMPTY) (value) (setf GDWeaponHud.jcell_EMPTY value))

(defvar GDWeaponHud.jcell_PANEL :jnone)
(defun GDWeaponHud.jstatic_PANEL ()
  (when (eq GDWeaponHud.jcell_PANEL :jnone) (setf GDWeaponHud.jcell_PANEL #x142231))
  GDWeaponHud.jcell_PANEL)
(defun (setf GDWeaponHud.jstatic_PANEL) (value) (setf GDWeaponHud.jcell_PANEL value))

(defvar GDWeaponHud.jcell_TEXT :jnone)
(defun GDWeaponHud.jstatic_TEXT ()
  (when (eq GDWeaponHud.jcell_TEXT :jnone) (setf GDWeaponHud.jcell_TEXT #xf3f6ff))
  GDWeaponHud.jcell_TEXT)
(defun (setf GDWeaponHud.jstatic_TEXT) (value) (setf GDWeaponHud.jcell_TEXT value))

(defvar GDWeaponHud.jcell_ACTIVE :jnone)
(defun GDWeaponHud.jstatic_ACTIVE ()
  (when (eq GDWeaponHud.jcell_ACTIVE :jnone) (setf GDWeaponHud.jcell_ACTIVE #x52dcff))
  GDWeaponHud.jcell_ACTIVE)
(defun (setf GDWeaponHud.jstatic_ACTIVE) (value) (setf GDWeaponHud.jcell_ACTIVE value))

(defvar GDWeaponHud.jcell_LOW :jnone)
(defun GDWeaponHud.jstatic_LOW ()
  (when (eq GDWeaponHud.jcell_LOW :jnone) (setf GDWeaponHud.jcell_LOW #xff9455))
  GDWeaponHud.jcell_LOW)
(defun (setf GDWeaponHud.jstatic_LOW) (value) (setf GDWeaponHud.jcell_LOW value))

(defvar GDWeaponHud.jcell_DISABLED :jnone)
(defun GDWeaponHud.jstatic_DISABLED ()
  (when (eq GDWeaponHud.jcell_DISABLED :jnone) (setf GDWeaponHud.jcell_DISABLED #x405063))
  GDWeaponHud.jcell_DISABLED)
(defun (setf GDWeaponHud.jstatic_DISABLED) (value) (setf GDWeaponHud.jcell_DISABLED value))

(defvar GDWeaponHud.jcell_FLASH_MILLIS :jnone)
(defun GDWeaponHud.jstatic_FLASH_MILLIS ()
  (when (eq GDWeaponHud.jcell_FLASH_MILLIS :jnone) (setf GDWeaponHud.jcell_FLASH_MILLIS 120))
  GDWeaponHud.jcell_FLASH_MILLIS)
(defun (setf GDWeaponHud.jstatic_FLASH_MILLIS) (value) (setf GDWeaponHud.jcell_FLASH_MILLIS value))

    
(defun GDWeaponHud.jnew_3 (_width _height _hotkeys)
  (declare (ignorable _width _height _hotkeys))
  (let ((this (make-instance 'GDWeaponHud)))
    (GDWeaponHud.jinit_3 this _width _height _hotkeys)
    this))

(defun GDWeaponHud.jinit_3 (this _width _height _hotkeys)
  (declare (ignorable this _width _height _hotkeys))
    (setf (slot-value this 'f_slots) (ArrayList.jnew_0))
    
    
    
    (setf (slot-value this 'f_bounds) (JR.tagArray "I" (JR.newArray 0 2)))
    
    (setf (slot-value this 'f_changedFrame) (JR.i64 (JR.i32 (- 1))))
    (setf (slot-value this 'f_lastInput) (JR.i64 (JR.i32 (- 1))))
    
    
    
    
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_width) _width)
        (setf (JR.lexicalField this 'f_height) _height)
        (setf (JR.lexicalField this 'f_hotkeys) _hotkeys)))
  this)

    
(unless (fboundp 'jm_setSlot_6) (defgeneric jm_setSlot_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_setSlot_6 ((this GDWeaponHud) _index _name _magazine _capacity _reserve _locked)
  (declare (ignorable this _index _name _magazine _capacity _reserve _locked))
  (let (_slot _step _at _i)
  (declare (ignorable _slot _step _at _i))
    (block jreturn
        (if (or (< _index 1) (> _index 64))
            (progn
            (return-from jreturn)))
        (block jbreak (loop while (< (jm_size_0 (JR.lexicalField this 'f_slots)) _index) do
                (block jcontinue
            (jm_add_1 (JR.lexicalField this 'f_slots) (let ((*JR.enclosingInstance* this)) (GDWeaponHud_Slot.jnew_0))))))
        (setf _slot (jm_get_1 (JR.lexicalField this 'f_slots) (JR.i32 (- _index 1))))
        (setf (slot-value _slot 'f_name) _name)
        (setf (slot-value _slot 'f_locked) _locked)
        (GDWeaponHud.jm_ammo_4 _slot _magazine _capacity _reserve)
        (if (and (= (JR.lexicalField this 'f_selected) 0) (not _locked))
            (progn
            (setf (JR.lexicalField this 'f_selected) _index)))
        (setf (JR.lexicalField this 'f_bounds) (JR.tagArray "I" (JR.newArray 0 (JR.i32 (+ 2 (JR.i32 (* (jm_size_0 (JR.lexicalField this 'f_slots)) 4)))))))
        (setf _step (JR.idiv (JR.lexicalField this 'f_width) (jm_size_0 (JR.lexicalField this 'f_slots))))
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (jm_size_0 (JR.lexicalField this 'f_slots))) do
                (block jcontinue
            (setf _at (JR.i32 (+ 2 (JR.i32 (* 4 _i)))))
            (setf (aref (JR.lexicalField this 'f_bounds) _at) (JR.i32 (* _step _i)))
            (setf (aref (JR.lexicalField this 'f_bounds) (JR.i32 (+ _at 1))) (JR.idiv (JR.i32 (* (JR.lexicalField this 'f_height) 2)) 3))
            (setf (aref (JR.lexicalField this 'f_bounds) (JR.i32 (+ _at 2))) (JR.i32 (- _step 2)))
            (setf (aref (JR.lexicalField this 'f_bounds) (JR.i32 (+ _at 3))) (JR.idiv (JR.lexicalField this 'f_height) 3)))
                (setf _i (JR.i32 (+ _i 1)))))))))

    
(defun GDWeaponHud.jm_ammo_4 (_slot _magazine _capacity _reserve)
  (declare (ignorable _slot _magazine _capacity _reserve))
  (let ()
    (block jreturn
        (setf (slot-value _slot 'f_capacity) (max 1 _capacity))
        (setf (slot-value _slot 'f_magazine) (min (slot-value _slot 'f_capacity) _magazine))
        (setf (slot-value _slot 'f_reserve) _reserve))))

    
(unless (fboundp 'jm_select_2) (defgeneric jm_select_2 (this p1 p2)))
(defmethod jm_select_2 ((this GDWeaponHud) _index _frame)
  (declare (ignorable this _index _frame))
  (let ()
    (block jreturn
        (if (or (or (or (< _index 1) (> _index (jm_size_0 (JR.lexicalField this 'f_slots)))) (= (JR.lexicalField this 'f_selected) _index)) (slot-value (jm_get_1 (JR.lexicalField this 'f_slots) (JR.i32 (- _index 1))) 'f_locked))
            (progn
            (return-from jreturn)))
        (setf (JR.lexicalField this 'f_selected) _index)
        (setf (JR.lexicalField this 'f_changedFrame) _frame))))

    
(unless (fboundp 'jm_selected_0) (defgeneric jm_selected_0 (this)))
(defmethod jm_selected_0 ((this GDWeaponHud))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_selected)))))

    
(unless (fboundp 'jm_changed_2) (defgeneric jm_changed_2 (this p1 p2)))
(defmethod jm_changed_2 ((this GDWeaponHud) _state _layer)
  (declare (ignorable this _state _layer))
  (let (_frame _hit _i)
  (declare (ignorable _frame _hit _i))
    (block jreturn
        (setf _frame (jm_frameIndex_0 _state))
        (if (and (/= (JR.lexicalField this 'f_lastInput) _frame) (jm_layerVisible_1 _state (slot-value (slot-value _layer 'f_gdObject) 'f_gdLayerName)))
            (progn
            (setf (JR.lexicalField this 'f_lastInput) _frame)
            (setf _hit (jm_titleHit_2 _state _layer (JR.lexicalField this 'f_bounds)))
            (if (>= _hit 0)
                (progn
                (jm_select_2 this (JR.i32 (+ _hit 1)) _frame))
                (if (JR.lexicalField this 'f_hotkeys)
                (progn
                (if (and (jm_justPressed_1 _state "q") (not (jm_isEmpty_0 (JR.lexicalField this 'f_slots))))
                    (progn
                    (jm_select_2 this (JR.i32 (+ (rem (JR.lexicalField this 'f_selected) (jm_size_0 (JR.lexicalField this 'f_slots))) 1)) _frame)))
                (progn
                    (setf _i 1)
                    (block jbreak (loop while (<= _i (jm_size_0 (JR.lexicalField this 'f_slots))) do
                        (block jcontinue
                    (if (jm_justPressed_1 _state (JR.concat "Num" (JR.str _i)))
                        (progn
                        (jm_select_2 this _i _frame))))
                        (setf _i (JR.i32 (+ _i 1)))))))))))
        (return-from jreturn (= (JR.lexicalField this 'f_changedFrame) _frame)))))

    
(unless (fboundp 'jm_ammo_3) (defgeneric jm_ammo_3 (this p1 p2 p3)))
(defmethod jm_ammo_3 ((this GDWeaponHud) _magazine _capacity _reserve)
  (declare (ignorable this _magazine _capacity _reserve))
  (let ()
    (block jreturn
        (if (> (JR.lexicalField this 'f_selected) 0)
            (progn
            (GDWeaponHud.jm_ammo_4 (jm_get_1 (JR.lexicalField this 'f_slots) (JR.i32 (- (JR.lexicalField this 'f_selected) 1))) _magazine _capacity _reserve))))))

    
(unless (fboundp 'jm_reload_2) (defgeneric jm_reload_2 (this p1 p2)))
(defmethod jm_reload_2 ((this GDWeaponHud) _remaining _duration)
  (declare (ignorable this _remaining _duration))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_remaining) (max 0 _remaining))
        (setf (JR.lexicalField this 'f_duration) (max 0 _duration)))))

    
(unless (fboundp 'jm_flash_2) (defgeneric jm_flash_2 (this p1 p2)))
(defmethod jm_flash_2 ((this GDWeaponHud) _now _empty)
  (declare (ignorable this _now _empty))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_flashUntil) (JR.i64 (+ _now (JR.i64 (GDWeaponHud.jstatic_FLASH_MILLIS)))))
        (setf (JR.lexicalField this 'f_flashColor) (if _empty (GDWeaponHud.jstatic_LOW) (GDWeaponHud.jstatic_TEXT))))))

    
(unless (fboundp 'jm_paint_4) (defgeneric jm_paint_4 (this p1 p2 p3 p4)))
(defmethod jm_paint_4 ((this GDWeaponHud) _graphics _x _y _now)
  (declare (ignorable this _graphics _x _y _now))
  (let (_slot _color _accent _label _fill _at _left _top _w _h _i)
  (declare (ignorable _slot _color _accent _label _fill _at _left _top _w _h _i))
    (block jreturn
        (if (= (JR.lexicalField this 'f_selected) 0)
            (progn
            (return-from jreturn)))
        (setf _slot (jm_get_1 (JR.lexicalField this 'f_slots) (JR.i32 (- (JR.lexicalField this 'f_selected) 1))))
        (setf _color (jm_getColor_0 _graphics))
        (setf _accent (if (< _now (JR.lexicalField this 'f_flashUntil)) (JR.lexicalField this 'f_flashColor) (if (and (>= (slot-value _slot 'f_magazine) 0) (<= (JR.i32 (* (slot-value _slot 'f_magazine) 4)) (slot-value _slot 'f_capacity))) (GDWeaponHud.jstatic_LOW) (GDWeaponHud.jstatic_ACTIVE))))
        (GDSettingsDialog.jm_box_6 _graphics _x _y (JR.lexicalField this 'f_width) (JR.lexicalField this 'f_height) (GDWeaponHud.jstatic_PANEL))
        (setf _label (if (< (slot-value _slot 'f_magazine) 0) "Unlimited" (JR.concat (JR.concat (JR.str (slot-value _slot 'f_magazine)) " / ") (JR.str (if (< (slot-value _slot 'f_reserve) 0) "Unlimited" (slot-value _slot 'f_reserve))))))
        (GDSettingsDialog.jm_text_5 _graphics (slot-value _slot 'f_name) (JR.i32 (+ _x 8)) (JR.i32 (+ _y (JR.idiv (JR.lexicalField this 'f_height) 6))) (GDWeaponHud.jstatic_TEXT))
        (GDSettingsDialog.jm_text_5 _graphics _label (JR.i32 (+ _x 8)) (JR.i32 (+ _y (JR.idiv (JR.i32 (* (JR.lexicalField this 'f_height) 2)) 5))) _accent)
        (setf _fill (if (and (> (JR.lexicalField this 'f_remaining) 0.0d0) (> (JR.lexicalField this 'f_duration) 0.0d0)) (max 0 (- 1.0d0 (/ (JR.lexicalField this 'f_remaining) (JR.lexicalField this 'f_duration)))) (if (< (slot-value _slot 'f_magazine) 0) 1 (/ (coerce (slot-value _slot 'f_magazine) 'double-float) (slot-value _slot 'f_capacity)))))
        (jm_setColor_1 _graphics (logior (JR.i32 #xff000000) _accent))
        (jm_fillRect_4 _graphics (JR.i32 (+ _x 8)) (JR.i32 (+ _y (JR.idiv (JR.i32 (* (JR.lexicalField this 'f_height) 11)) 20))) (JR.i32 (* (coerce (JR.i32 (- (JR.lexicalField this 'f_width) 16)) 'double-float) _fill)) 4)
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (jm_size_0 (JR.lexicalField this 'f_slots))) do
                (block jcontinue
            (setf _at (JR.i32 (+ 2 (JR.i32 (* 4 _i)))))
            (setf _left (JR.i32 (+ _x (aref (JR.lexicalField this 'f_bounds) _at))))
            (setf _top (JR.i32 (+ _y (aref (JR.lexicalField this 'f_bounds) (JR.i32 (+ _at 1))))))
            (setf _w (aref (JR.lexicalField this 'f_bounds) (JR.i32 (+ _at 2))))
            (setf _h (aref (JR.lexicalField this 'f_bounds) (JR.i32 (+ _at 3))))
            (GDSettingsDialog.jm_box_6 _graphics _left _top _w _h (if (= (JR.lexicalField this 'f_selected) (JR.i32 (+ _i 1))) _accent (GDWeaponHud.jstatic_DISABLED)))
            (GDSettingsDialog.jm_text_5 _graphics (if (slot-value (jm_get_1 (JR.lexicalField this 'f_slots) _i) 'f_locked) "-" (JR.str (JR.i32 (+ _i 1)))) (JR.i32 (- (JR.i32 (+ _left (JR.idiv _w 2))) 4)) (JR.i32 (+ _top (JR.idiv _h 2))) (if (= (JR.lexicalField this 'f_selected) (JR.i32 (+ _i 1))) (GDWeaponHud.jstatic_PANEL) (GDWeaponHud.jstatic_TEXT))))
                (setf _i (JR.i32 (+ _i 1))))))
        (jm_setColor_1 _graphics _color))))


(JR.classPackage "GDWeaponHud" "org.allbinary.game.canvas")

