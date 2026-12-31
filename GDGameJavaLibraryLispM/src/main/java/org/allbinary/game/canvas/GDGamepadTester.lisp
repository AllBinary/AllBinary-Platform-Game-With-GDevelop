;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Passive GamepadTester row. Only the local input adapter updates controller state. 
(defclass GDGamepadTester (JObject)
  ((f_state :initform nil)
   (f_controls :initform nil)
   (f_sceneWidth :initform 0)
   (f_sceneHeight :initform 0)
   (f_width :initform 0)
   (f_height :initform 0)
   (f_player :initform 0)))

(defclass GDGamepadTester_Control (JObject)
  ((f_name :initform nil)
   (f_frame :initform nil)
   (f_button :initform nil)
   (f_x :initform 0)
   (f_y :initform 0)
   (f_image :initform nil)))

        
(defun GDGamepadTester_Control.jnew_2 (_state _spec)
  (declare (ignorable _state _spec))
  (let ((this (make-instance 'GDGamepadTester_Control)))
    (JR.rememberOuter this)
    (GDGamepadTester_Control.jinit_2 this _state _spec)
    this))

(defun GDGamepadTester_Control.jinit_2 (this _state _spec)
  (declare (ignorable this _state _spec))
        
        
        
        
        
        
  (let ()
    (block jreturn
            (setf (JR.lexicalField this 'f_name) (aref _spec 0))
            (setf (JR.lexicalField this 'f_frame) (aref _spec 1))
            (setf (JR.lexicalField this 'f_image) (aref (jm_worldImage_1 _state (aref _spec 2)) 0))
            (setf (JR.lexicalField this 'f_x) (JR.i32 (Double.jm_parseDouble_1 (aref _spec 3))))
            (setf (JR.lexicalField this 'f_y) (JR.i32 (Double.jm_parseDouble_1 (aref _spec 4))))
            (if (JR.endsWith (JR.lexicalField this 'f_name) "_Button")
                (progn
                (setf (JR.lexicalField this 'f_button) (JR.substring (JR.lexicalField this 'f_name) 0 (JR.i32 (- (length (JR.lexicalField this 'f_name)) 7)))))
                (if (equal "LeftTrigger" (JR.lexicalField this 'f_name))
                (progn
                (setf (JR.lexicalField this 'f_button) "LT"))
                (if (equal "RightTrigger" (JR.lexicalField this 'f_name))
                (progn
                (setf (JR.lexicalField this 'f_button) "RT"))
                (progn
                (setf (JR.lexicalField this 'f_button) (JR.lexicalField this 'f_name))))))))
  this)


(defvar GDGamepadTester.jcell_NONE :jnone)
(defun GDGamepadTester.jstatic_NONE ()
  (when (eq GDGamepadTester.jcell_NONE :jnone) (setf GDGamepadTester.jcell_NONE (JR.newArray nil 0)))
  GDGamepadTester.jcell_NONE)
(defun (setf GDGamepadTester.jstatic_NONE) (value) (setf GDGamepadTester.jcell_NONE value))

(defvar GDGamepadTester.jcell_CELL :jnone)
(defun GDGamepadTester.jstatic_CELL ()
  (when (eq GDGamepadTester.jcell_CELL :jnone) (setf GDGamepadTester.jcell_CELL 100))
  GDGamepadTester.jcell_CELL)
(defun (setf GDGamepadTester.jstatic_CELL) (value) (setf GDGamepadTester.jcell_CELL value))

(defvar GDGamepadTester.jcell_MARKER :jnone)
(defun GDGamepadTester.jstatic_MARKER ()
  (when (eq GDGamepadTester.jcell_MARKER :jnone) (setf GDGamepadTester.jcell_MARKER 16))
  GDGamepadTester.jcell_MARKER)
(defun (setf GDGamepadTester.jstatic_MARKER) (value) (setf GDGamepadTester.jcell_MARKER value))

(defvar GDGamepadTester.jcell_TRAVEL :jnone)
(defun GDGamepadTester.jstatic_TRAVEL ()
  (when (eq GDGamepadTester.jcell_TRAVEL :jnone) (setf GDGamepadTester.jcell_TRAVEL 34))
  GDGamepadTester.jcell_TRAVEL)
(defun (setf GDGamepadTester.jstatic_TRAVEL) (value) (setf GDGamepadTester.jcell_TRAVEL value))

(defvar GDGamepadTester.jcell_WHITE :jnone)
(defun GDGamepadTester.jstatic_WHITE ()
  (when (eq GDGamepadTester.jcell_WHITE :jnone) (setf GDGamepadTester.jcell_WHITE #xffffff))
  GDGamepadTester.jcell_WHITE)
(defun (setf GDGamepadTester.jstatic_WHITE) (value) (setf GDGamepadTester.jcell_WHITE value))

    
(defun GDGamepadTester.jnew_7 (_state _player _specs _width _height _sceneWidth _sceneHeight)
  (declare (ignorable _state _player _specs _width _height _sceneWidth _sceneHeight))
  (let ((this (make-instance 'GDGamepadTester)))
    (GDGamepadTester.jinit_7 this _state _player _specs _width _height _sceneWidth _sceneHeight)
    this))

(defun GDGamepadTester.jinit_7 (this _state _player _specs _width _height _sceneWidth _sceneHeight)
  (declare (ignorable this _state _player _specs _width _height _sceneWidth _sceneHeight))
    
    (setf (slot-value this 'f_controls) (ArrayList.jnew_0))
    
    
    
    
    
  (let (_spec)
  (declare (ignorable _spec))
    (block jreturn
        (setf (JR.lexicalField this 'f_state) _state)
        (setf (JR.lexicalField this 'f_player) _player)
        (setf (JR.lexicalField this 'f_width) _width)
        (setf (JR.lexicalField this 'f_height) _height)
        (setf (JR.lexicalField this 'f_sceneWidth) _sceneWidth)
        (setf (JR.lexicalField this 'f_sceneHeight) _sceneHeight)
        (let* ((jitems _specs) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_spec (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (and (= (length _spec) 5) (not (jm_isEmpty_0 (aref _spec 2))))
                (progn
                (jm_add_1 (JR.lexicalField this 'f_controls) (let ((*JR.enclosingInstance* this)) (GDGamepadTester_Control.jnew_2 _state _spec))))))))))))
  this)

    
(unless (fboundp 'jm_connected_0) (defgeneric jm_connected_0 (this)))
(defmethod jm_connected_0 ((this GDGamepadTester))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (not (jm_isEmpty_0 (jm_gamepadType_1 (JR.lexicalField this 'f_state) (JR.lexicalField this 'f_player))))))))

    
(unless (fboundp 'jm_direction_0) (defgeneric jm_direction_0 (this)))
(defmethod jm_direction_0 ((this GDGamepadTester))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (jm_buttonHeld_2 (JR.lexicalField this 'f_state) (JR.lexicalField this 'f_player) "Right")
            (progn
            (return-from jreturn "Right")))
        (if (jm_buttonHeld_2 (JR.lexicalField this 'f_state) (JR.lexicalField this 'f_player) "Left")
            (progn
            (return-from jreturn "Left")))
        (if (jm_buttonHeld_2 (JR.lexicalField this 'f_state) (JR.lexicalField this 'f_player) "Down")
            (progn
            (return-from jreturn "Down")))
        (if (jm_buttonHeld_2 (JR.lexicalField this 'f_state) (JR.lexicalField this 'f_player) "Up")
            (progn
            (return-from jreturn "Up")))
        (return-from jreturn "Default"))))

    
(unless (fboundp 'jm_offset_2) (defgeneric jm_offset_2 (this p1 p2)))
(defmethod jm_offset_2 ((this GDGamepadTester) _right _vertical)
  (declare (ignorable this _right _vertical))
  (let ()
    (block jreturn
        (return-from jreturn (JR.round (* (coerce (GDGamepadTester.jstatic_TRAVEL) 'single-float) (jm_axisValue_3 (JR.lexicalField this 'f_state) (JR.lexicalField this 'f_player) (if _right "Right" "Left") (if _vertical "Vertical" "Horizontal"))))))))

    
(unless (fboundp 'jm_draw_7) (defgeneric jm_draw_7 (this p1 p2 p3 p4 p5 p6 p7)))
(defmethod jm_draw_7 ((this GDGamepadTester) _graphics _control _left _top _scale _alpha _direction)
  (declare (ignorable this _graphics _control _left _top _scale _alpha _direction))
  (let (_down _x _y _w _h _right _screenX _screenY _screenW _screenH)
  (declare (ignorable _down _x _y _w _h _right _screenX _screenY _screenW _screenH))
    (block jreturn
        (if (and (equal "Dpad" (slot-value _control 'f_name)) (not (equal _direction (slot-value _control 'f_frame))))
            (progn
            (return-from jreturn)))
        (setf _down (jm_buttonHeld_2 (JR.lexicalField this 'f_state) (JR.lexicalField this 'f_player) (slot-value _control 'f_button)))
        (setf _x (slot-value _control 'f_x))
        (setf _y (slot-value _control 'f_y))
        (setf _w (GDGamepadTester.jstatic_CELL))
        (setf _h (GDGamepadTester.jstatic_CELL))
        (if (equal "Cursor" (slot-value _control 'f_frame))
            (progn
            (setf _right (equal "RightStick" (slot-value _control 'f_name)))
            (setf _w (GDGamepadTester.jstatic_MARKER))
            (setf _h (GDGamepadTester.jstatic_MARKER))
            (setf _x (JR.i32 (+ _x (JR.i32 (+ (JR.idiv (JR.i32 (- (GDGamepadTester.jstatic_CELL) _w)) 2) (jm_offset_2 this _right nil))))))
            (setf _y (JR.i32 (+ _y (JR.i32 (+ (JR.idiv (JR.i32 (- (GDGamepadTester.jstatic_CELL) _h)) 2) (jm_offset_2 this _right t)))))))
            (if (equal "Bar" (slot-value _control 'f_frame))
            (progn
            (if (not _down)
                (progn
                (return-from jreturn)))
            (setf _x (JR.i32 (+ _x 14)))
            (setf _y (JR.i32 (+ _y 90)))
            (setf _w 72)
            (setf _h 6))))
        (setf _screenX (JR.i32 (+ _left (JR.i32 (JR.round (* (coerce _x 'double-float) _scale))))))
        (setf _screenY (JR.i32 (+ _top (JR.i32 (JR.round (* (coerce _y 'double-float) _scale))))))
        (setf _screenW (JR.i32 (JR.round (* (coerce _w 'double-float) _scale))))
        (setf _screenH (JR.i32 (JR.round (* (coerce _h 'double-float) _scale))))
        (if (and _down (not (equal "Bar" (slot-value _control 'f_frame))))
            (progn
            (jm_setColor_1 _graphics (JR.i32 #xfff7bd53))
            (jm_fillRect_4 _graphics _screenX _screenY _screenW _screenH)))
        (if (and (and (= _alpha 255) (= _screenW (jm_getWidth_0 (jm_getSource_0 (slot-value _control 'f_image))))) (= _screenH (jm_getHeight_0 (jm_getSource_0 (slot-value _control 'f_image)))))
            (progn
            (jm_drawImage_4 _graphics (jm_getSource_0 (slot-value _control 'f_image)) _screenX _screenY (logior (Graphics.jstatic_LEFT) (Graphics.jstatic_TOP))))
            (progn
            (jm_draw_7 (slot-value _control 'f_image) _graphics _screenX _screenY 0 _screenW _screenH (logior (JR.i32 (ash _alpha (logand 24 31))) (GDGamepadTester.jstatic_WHITE))))))))

    
(unless (fboundp 'jm_paint_4) (defgeneric jm_paint_4 (this p1 p2 p3 p4)))
(defmethod jm_paint_4 ((this GDGamepadTester) _graphics _layer _x _y)
  (declare (ignorable this _graphics _layer _x _y))
  (let (_alpha _availableWidth _availableHeight _scale _left _top _oldColor _oldFont _online _direction _control _center)
  (declare (ignorable _alpha _availableWidth _availableHeight _scale _left _top _oldColor _oldFont _online _direction _control _center))
    (block jreturn
        (setf _alpha (JR.i32 (slot-value (slot-value _layer 'f_gdObject) 'f_opacity)))
        (if (<= _alpha 0)
            (progn
            (return-from jreturn)))
        (setf _availableWidth (jm_getClipWidth_0 _graphics))
        (setf _availableHeight (jm_getClipHeight_0 _graphics))
        (setf _scale (if (and (and (and (> (JR.lexicalField this 'f_sceneWidth) 0) (> (JR.lexicalField this 'f_sceneHeight) 0)) (> _availableWidth 0)) (> _availableHeight 0)) (min 1.0d0 (min (/ (coerce _availableWidth 'double-float) (coerce (JR.lexicalField this 'f_sceneWidth) 'double-float)) (/ (coerce _availableHeight 'double-float) (coerce (JR.lexicalField this 'f_sceneHeight) 'double-float)))) 1))
        (setf _left (JR.i32 (JR.round (* (coerce _x 'double-float) _scale))))
        (setf _top (JR.i32 (JR.round (* (coerce _y 'double-float) _scale))))
        (setf _oldColor (jm_getColor_0 _graphics))
        (setf _oldFont (jm_getFont_0 _graphics))
        (unwind-protect (progn
            (setf _online (jm_connected_0 this))
            (jm_setColor_1 _graphics (if _online (JR.i32 #xff404040) (JR.i32 #xff292929)))
            (jm_fillRect_4 _graphics _left _top (JR.i32 (JR.round (* (coerce (JR.lexicalField this 'f_width) 'double-float) _scale))) (JR.i32 (JR.round (* (coerce (JR.lexicalField this 'f_height) 'double-float) _scale))))
            (setf _direction (jm_direction_0 this))
            (let* ((jitems (JR.lexicalField this 'f_controls)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_control (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                    (block jcontinue
                (jm_draw_7 this _graphics _control _left _top _scale _alpha _direction))))))
            (setf _center (JR.i32 (+ _left (JR.i32 (JR.round (* 65.0d0 _scale))))))
            (jm_setColor_1 _graphics (if _online (JR.i32 #xffe4e4e4) (JR.i32 #xff989898)))
            (jm_setFont_1 _graphics (Font.jm_getFont_3 (Font.jstatic_FACE_SYSTEM) (Font.jstatic_STYLE_BOLD) (max 12 (JR.i32 (* 46.0d0 _scale)))))
            (jm_drawString_4 _graphics (JR.concat "P" (JR.str (JR.lexicalField this 'f_player))) _center (JR.i32 (+ _top (JR.i32 (* 53.0d0 _scale)))) (logior (Graphics.jstatic_HCENTER) (Graphics.jstatic_TOP)))
            (jm_setFont_1 _graphics (Font.jm_getFont_3 (Font.jstatic_FACE_SYSTEM) (Font.jstatic_STYLE_PLAIN) (max 9 (JR.i32 (* 16.0d0 _scale)))))
            (jm_drawString_4 _graphics (if _online "Connected" "Disconnected") _center (JR.i32 (+ _top (JR.i32 (* 123.0d0 _scale)))) (logior (Graphics.jstatic_HCENTER) (Graphics.jstatic_TOP))))
            (progn
            (jm_setFont_1 _graphics _oldFont)
            (jm_setColor_1 _graphics _oldColor))))))


(JR.classPackage "GDGamepadTester" "org.allbinary.game.canvas")

