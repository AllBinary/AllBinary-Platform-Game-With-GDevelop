;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Top-down controls integrated in seconds, retaining subpixel motion between frames. 
(defclass GDTopDownMotion (JObject)
  ((f_motions :initform nil)
   (f_bounds :initform nil)))

(defclass GDTopDownMotion_Motion (JObject)
  ((f_vx :initform 0.0d0)
   (f_vy :initform 0.0d0)
   (f_remainderX :initform 0.0d0)
   (f_remainderY :initform 0.0d0)
   (f_remainderAngle :initform 0.0d0)
   (f_movementAngle :initform 0.0d0)
   (f_speedSetting :initform 0.0d0)
   (f_decelerationSetting :initform 0.0d0)
   (f_defaultControls :initform 0)
   (f_controls :initform 0)
   (f_cellSize :initform 0)
   (f_offsetX :initform 0)
   (f_offsetY :initform 0)
   (f_brakingX :initform nil)
   (f_brakingY :initform nil)
   (f_pixelIsometric :initform nil)
   (f_navigationCollision :initform nil)
   (f_targetX :initform 0)
   (f_targetY :initform 0)
   (f_barriers :initform nil)))

(defun GDTopDownMotion_Motion.jnew_0 ()
  (let ((this (make-instance 'GDTopDownMotion_Motion)))
    (JR.rememberOuter this)
    (GDTopDownMotion_Motion.jinit_0 this)
    this))

(defun GDTopDownMotion_Motion.jinit_0 (this)
        
        
        
        
        
        
        (setf (slot-value this 'f_speedSetting) (coerce (JR.i32 (- 1)) 'double-float))
        (setf (slot-value this 'f_decelerationSetting) (coerce (JR.i32 (- 1)) 'double-float))
        (setf (slot-value this 'f_defaultControls) (JR.i32 (- 1)))
        
        
        
        
        
        
        
        
        
        
        (setf (slot-value this 'f_barriers) (ArrayList.jnew_0))
  this)


(defun GDTopDownMotion.jnew_0 ()
  (let ((this (make-instance 'GDTopDownMotion)))
    (GDTopDownMotion.jinit_0 this)
    this))

(defun GDTopDownMotion.jinit_0 (this)
    (setf (slot-value this 'f_motions) (WeakHashMap.jnew_0))
    (setf (slot-value this 'f_bounds) (HashMap.jnew_0))
  this)

    
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this GDTopDownMotion))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_motions))
        (jm_clear_0 (JR.lexicalField this 'f_bounds)))))

    
(unless (fboundp 'jm_grid_4) (defgeneric jm_grid_4 (this p1 p2 p3 p4)))
(defmethod jm_grid_4 ((this GDTopDownMotion) _layer _cellSize _offsetX _offsetY)
  (declare (ignorable this _layer _cellSize _offsetX _offsetY))
  (let (_motion)
  (declare (ignorable _motion))
    (block jreturn
        (setf _motion (jm_motion_1 this _layer))
        (setf (slot-value _motion 'f_cellSize) _cellSize)
        (setf (slot-value _motion 'f_offsetX) _offsetX)
        (setf (slot-value _motion 'f_offsetY) _offsetY))))

    
(unless (fboundp 'jm_usesGrid_1) (defgeneric jm_usesGrid_1 (this p1)))
(defmethod jm_usesGrid_1 ((this GDTopDownMotion) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (return-from jreturn (and (jm_containsKey_1 (JR.lexicalField this 'f_motions) _layer) (> (slot-value (jm_get_1 (JR.lexicalField this 'f_motions) _layer) 'f_cellSize) 0))))))

    
(unless (fboundp 'jm_velocity_2) (defgeneric jm_velocity_2 (this p1 p2)))
(defmethod jm_velocity_2 ((this GDTopDownMotion) _layer _horizontal)
  (declare (ignorable this _layer _horizontal))
  (let (_motion)
  (declare (ignorable _motion))
    (block jreturn
        (setf _motion (jm_motion_1 this _layer))
        (return-from jreturn (if _horizontal (slot-value _motion 'f_vx) (slot-value _motion 'f_vy))))))

    
(unless (fboundp 'jm_angle_1) (defgeneric jm_angle_1 (this p1)))
(defmethod jm_angle_1 ((this GDTopDownMotion) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value (jm_motion_1 this _layer) 'f_movementAngle)))))

    
(defun GDTopDownMotion.jm_stoppingCell_5 (_position _speed _deceleration _cellSize _offset)
  (declare (ignorable _position _speed _deceleration _cellSize _offset))
  (let (_distance _index)
  (declare (ignorable _distance _index))
    (block jreturn
        (setf _distance (if (> _deceleration 0.0d0) (/ (* _speed (abs _speed)) (* 2.0d0 _deceleration)) 0))
        (setf _index (/ (+ (coerce (JR.i32 (- _position _offset)) 'double-float) _distance) (coerce _cellSize 'double-float)))
        (return-from jreturn (JR.i32 (+ _offset (JR.i32 (* _cellSize (JR.i32 (if (< _speed 0.0d0) (ffloor _index) (fceiling _index)))))))))))

    
(defun GDTopDownMotion.jm_arrivalVelocity_4 (_distance _limit _deceleration _dt)
  (declare (ignorable _distance _limit _deceleration _dt))
  (let (_speed)
  (declare (ignorable _speed))
    (block jreturn
        (if (<= _dt 0.0d0)
            (progn
            (return-from jreturn 0.0d0)))
        (setf _speed (if (> _deceleration 0.0d0) (min _limit (sqrt (* (* 2.0d0 _deceleration) (abs _distance)))) _limit))
        (return-from jreturn (JR.copySign (min _speed (/ (abs _distance) _dt)) _distance)))))

    
(unless (fboundp 'jm_animateDirection_4) (defgeneric jm_animateDirection_4 (this p1 p2 p3 p4)))
(defmethod jm_animateDirection_4 ((this GDTopDownMotion) _layer _prefix _directions _offset)
  (declare (ignorable this _layer _prefix _directions _offset))
  (let (_body _degrees _heading _animation)
  (declare (ignorable _body _degrees _heading _animation))
    (block jreturn
        (setf _body (jm_motion_1 this _layer))
        (if (or (< _directions 1) (not (jm_moving_1 this _layer)))
            (progn
            (return-from jreturn)))
        (setf _degrees (- (JR.toDegrees (atan (slot-value _body 'f_vy) (slot-value _body 'f_vx))) _offset))
        (setf _heading (JR.floorMod (JR.i32 (JR.round (/ (* _degrees (coerce _directions 'double-float)) 360.0d0))) _directions))
        (setf _animation (jm_getAnimation_1 (slot-value _layer 'f_gdObject) (JR.concat _prefix (JR.str _heading))))
        (if (jm_setAnimation_1 (slot-value _layer 'f_gdObject) _animation)
            (progn
            (jm_resetAnimation_0 _layer))))))

    
(unless (fboundp 'jm_active_3) (defgeneric jm_active_3 (this p1 p2 p3)))
(defmethod jm_active_3 ((this GDTopDownMotion) _layer _state _behavior)
  (declare (ignorable this _layer _state _behavior))
  (let (_body)
  (declare (ignorable _body))
    (block jreturn
        (if (jm_enabled_2 _state _layer _behavior)
            (progn
            (return-from jreturn t)))
        (setf _body (jm_motion_1 this _layer))
        (setf (slot-value _body 'f_controls) 0)
        (setf (slot-value _body 'f_vx) 0)
        (setf (slot-value _body 'f_vy) 0)
        (setf (slot-value _body 'f_remainderX) 0)
        (setf (slot-value _body 'f_remainderY) 0)
        (setf (slot-value _body 'f_brakingX) nil)
        (setf (slot-value _body 'f_brakingY) nil)
        (jm_clear_0 (slot-value _body 'f_barriers))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_usePixelIsometry_1) (defgeneric jm_usePixelIsometry_1 (this p1)))
(defmethod jm_usePixelIsometry_1 ((this GDTopDownMotion) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (setf (slot-value (jm_motion_1 this _layer) 'f_pixelIsometric) t))))

    
(unless (fboundp 'jm_needsBounds_0) (defgeneric jm_needsBounds_0 (this)))
(defmethod jm_needsBounds_0 ((this GDTopDownMotion))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_isEmpty_0 (JR.lexicalField this 'f_bounds))))))

    
(unless (fboundp 'jm_registerBounds_5) (defgeneric jm_registerBounds_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_registerBounds_5 ((this GDTopDownMotion) _name _animation _originX _originY _polygons)
  (declare (ignorable this _name _animation _originX _originY _polygons))
  (let (_rectangles _left _right _top _bottom _i _points)
  (declare (ignorable _rectangles _left _right _top _bottom _i _points))
    (block jreturn
        (setf _rectangles (ArrayList.jnew_0))
        (let* ((jitems _polygons) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_points (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (< (length _points) 6)
                (progn
                (return-from jcontinue)))
            (setf _left (aref _points 0))
            (setf _right _left)
            (setf _top (aref _points 1))
            (setf _bottom _top)
            (progn
                (setf _i 2)
                (block jbreak (loop while (< _i (length _points)) do
                    (block jcontinue
                (setf _left (min _left (aref _points _i)))
                (setf _right (max _right (aref _points _i)))
                (setf _top (min _top (aref _points (JR.i32 (+ _i 1)))))
                (setf _bottom (max _bottom (aref _points (JR.i32 (+ _i 1))))))
                    (setf _i (JR.i32 (+ _i 2))))))
            (if (and (> _right _left) (> _bottom _top))
                (progn
                (jm_add_1 _rectangles (vector (JR.i32 (ffloor (- _left _originX))) (JR.i32 (ffloor (- _top _originY))) (JR.i32 (fceiling (- _right _originX))) (JR.i32 (fceiling (- _bottom _originY))))))))))))
        (jm_put_2 (JR.lexicalField this 'f_bounds) (JR.concat (JR.concat _name "/") (JR.str _animation)) (jm_toArray_1 _rectangles (JR.newArray nil 0))))))

    
(unless (fboundp 'jm_motion_1) (defgeneric jm_motion_1 (this p1)))
(defmethod jm_motion_1 ((this GDTopDownMotion) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_motions) _layer))
            (progn
            (jm_put_2 (JR.lexicalField this 'f_motions) _layer (let ((*JR.enclosingInstance* this)) (GDTopDownMotion_Motion.jnew_0)))))
        (return-from jreturn (jm_get_1 (JR.lexicalField this 'f_motions) _layer)))))

    
(unless (fboundp 'jm_movingAround_3) (defgeneric jm_movingAround_3 (this p1 p2 p3)))
(defmethod jm_movingAround_3 ((this GDTopDownMotion) _layer _center _tolerance)
  (declare (ignorable this _layer _center _tolerance))
  (let (_body _delta)
  (declare (ignorable _body _delta))
    (block jreturn
        (if (not (jm_moving_1 this _layer))
            (progn
            (return-from jreturn nil)))
        (setf _body (jm_motion_1 this _layer))
        (setf _delta (- (JR.toDegrees (atan (slot-value _body 'f_vy) (slot-value _body 'f_vx))) _center))
        (return-from jreturn (<= (abs (JR.IEEEremainder _delta 360.0d0)) _tolerance)))))

    
(unless (fboundp 'jm_moving_1) (defgeneric jm_moving_1 (this p1)))
(defmethod jm_moving_1 ((this GDTopDownMotion) _layer)
  (declare (ignorable this _layer))
  (let (_body)
  (declare (ignorable _body))
    (block jreturn
        (setf _body (jm_get_1 (JR.lexicalField this 'f_motions) _layer))
        (return-from jreturn (and (not (null _body)) (or (not (eq (slot-value _body 'f_vx) 0)) (not (eq (slot-value _body 'f_vy) 0))))))))

    
(unless (fboundp 'jm_remappedControls_7) (defgeneric jm_remappedControls_7 (this p1 p2 p3 p4 p5 p6 p7)))
(defmethod jm_remappedControls_7 ((this GDTopDownMotion) _layer _state _behavior _up _left _down _right)
  (declare (ignorable this _layer _state _behavior _up _left _down _right))
  (let ()
    (block jreturn
        (if (not (jm_enabled_2 _state _layer _behavior))
            (progn
            (return-from jreturn)))
        (if (and (not (= (length _up) 0)) (jm_held_1 _state _up))
            (progn
            (jm_control_2 this _layer "Up")))
        (if (and (not (= (length _left) 0)) (jm_held_1 _state _left))
            (progn
            (jm_control_2 this _layer "Left")))
        (if (and (not (= (length _down) 0)) (jm_held_1 _state _down))
            (progn
            (jm_control_2 this _layer "Down")))
        (if (and (not (= (length _right) 0)) (jm_held_1 _state _right))
            (progn
            (jm_control_2 this _layer "Right"))))))

    
(unless (fboundp 'jm_control_2) (defgeneric jm_control_2 (this p1 p2)))
(defmethod jm_control_2 ((this GDTopDownMotion) _layer _name)
  (declare (ignorable this _layer _name))
  (let (_body)
  (declare (ignorable _body))
    (block jreturn
        (setf _body (jm_motion_1 this _layer))
        (if (JR.equalsIgnoreCase "Left" _name)
            (progn
            (setf (slot-value _body 'f_controls) (logior (slot-value _body 'f_controls) 1))))
        (if (JR.equalsIgnoreCase "Right" _name)
            (progn
            (setf (slot-value _body 'f_controls) (logior (slot-value _body 'f_controls) 2))))
        (if (JR.equalsIgnoreCase "Up" _name)
            (progn
            (setf (slot-value _body 'f_controls) (logior (slot-value _body 'f_controls) 4))))
        (if (JR.equalsIgnoreCase "Down" _name)
            (progn
            (setf (slot-value _body 'f_controls) (logior (slot-value _body 'f_controls) 8)))))))

    
(unless (fboundp 'jm_useNavigationCollision_1) (defgeneric jm_useNavigationCollision_1 (this p1)))
(defmethod jm_useNavigationCollision_1 ((this GDTopDownMotion) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (setf (slot-value (jm_motion_1 this _layer) 'f_navigationCollision) t))))

    
(unless (fboundp 'jm_separate_2) (defgeneric jm_separate_2 (this p1 p2)))
(defmethod jm_separate_2 ((this GDTopDownMotion) _layer _obstacle)
  (declare (ignorable this _layer _obstacle))
  (let (_body)
  (declare (ignorable _body))
    (block jreturn
        (setf _body (jm_motion_1 this _layer))
        (if (not (jm_contains_1 (slot-value _body 'f_barriers) _obstacle))
            (progn
            (jm_add_1 (slot-value _body 'f_barriers) _obstacle)))
        (jm_pushOut_3 this _layer _obstacle _body))))

    
(unless (fboundp 'jm_pushOut_3) (defgeneric jm_pushOut_3 (this p1 p2 p3)))
(defmethod jm_pushOut_3 ((this GDTopDownMotion) _layer _obstacle _body)
  (declare (ignorable this _layer _obstacle _body))
  (let (_surfaces _i _key _rectangle)
  (declare (ignorable _surfaces _i _key _rectangle))
    (block jreturn
        (setf _surfaces (slot-value _obstacle 'f_tileSurfaces))
        (if (not (eq _surfaces (GDGameLayer.jstatic_NO_TILE_SURFACES)))
            (progn
            (progn
                (setf _i 0)
                (block jbreak (loop while (< _i (length _surfaces)) do
                    (block jcontinue
                (jm_separateRectangle_6 this _layer _body (JR.i32 (+ (jm_getXP_0 _obstacle) (aref _surfaces _i))) (JR.i32 (+ (jm_getYP_0 _obstacle) (aref _surfaces (JR.i32 (+ _i 1))))) (JR.i32 (+ (jm_getXP_0 _obstacle) (aref _surfaces (JR.i32 (+ _i 2))))) (JR.i32 (+ (jm_getYP_0 _obstacle) (aref _surfaces (JR.i32 (+ _i 3)))))))
                    (setf _i (JR.i32 (+ _i 4))))))
            (return-from jreturn)))
        (setf _key (JR.concat (JR.concat (slot-value (slot-value _obstacle 'f_gdObject) 'f_name) "/") (JR.str (slot-value (slot-value _obstacle 'f_gdObject) 'f_animation))))
        (if (jm_containsKey_1 (JR.lexicalField this 'f_bounds) _key)
            (progn
            (let* ((jitems (jm_get_1 (JR.lexicalField this 'f_bounds) _key)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_rectangle (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                    (block jcontinue
                (jm_separateRectangle_6 this _layer _body (JR.i32 (+ (jm_getXP_0 _obstacle) (aref _rectangle 0))) (JR.i32 (+ (jm_getYP_0 _obstacle) (aref _rectangle 1))) (JR.i32 (+ (jm_getXP_0 _obstacle) (aref _rectangle 2))) (JR.i32 (+ (jm_getYP_0 _obstacle) (aref _rectangle 3))))))))))
            (progn
            (jm_separateRectangle_6 this _layer _body (jm_getXP_0 _obstacle) (jm_getYP_0 _obstacle) (JR.i32 (+ (jm_getXP_0 _obstacle) (slot-value (slot-value _obstacle 'f_gdObject) 'f_width))) (JR.i32 (+ (jm_getYP_0 _obstacle) (slot-value (slot-value _obstacle 'f_gdObject) 'f_height)))))))))

    
(unless (fboundp 'jm_separateRectangle_6) (defgeneric jm_separateRectangle_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_separateRectangle_6 ((this GDTopDownMotion) _layer _body _minX _minY _maxX _maxY)
  (declare (ignorable this _layer _body _minX _minY _maxX _maxY))
  (let (_x _y _key _shapes _shape)
  (declare (ignorable _x _y _key _shapes _shape))
    (block jreturn
        (setf _x (jm_getXP_0 _layer))
        (setf _y (jm_getYP_0 _layer))
        (setf _key (JR.concat (JR.concat (slot-value (slot-value _layer 'f_gdObject) 'f_name) "/") (JR.str (slot-value (slot-value _layer 'f_gdObject) 'f_animation))))
        (setf _shapes (jm_get_1 (JR.lexicalField this 'f_bounds) _key))
        (if (not (null _shapes))
            (progn
            (let* ((jitems _shapes) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_shape (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                    (block jcontinue
                (jm_resolveOverlap_6 this _layer _body (JR.i32 (- (JR.i32 (+ (jm_getXP_0 _layer) (aref _shape 2))) _minX)) (JR.i32 (- (JR.i32 (- _maxX (jm_getXP_0 _layer))) (aref _shape 0))) (JR.i32 (- (JR.i32 (+ (jm_getYP_0 _layer) (aref _shape 3))) _minY)) (JR.i32 (- (JR.i32 (- _maxY (jm_getYP_0 _layer))) (aref _shape 1))))))))))
            (progn
            (jm_resolveOverlap_6 this _layer _body (JR.i32 (- (JR.i32 (+ _x (slot-value (slot-value _layer 'f_gdObject) 'f_width))) _minX)) (JR.i32 (- _maxX _x)) (JR.i32 (- (JR.i32 (+ _y (slot-value (slot-value _layer 'f_gdObject) 'f_height))) _minY)) (JR.i32 (- _maxY _y))))))))

    
(unless (fboundp 'jm_resolveOverlap_6) (defgeneric jm_resolveOverlap_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_resolveOverlap_6 ((this GDTopDownMotion) _layer _body _left _right _top _bottom)
  (declare (ignorable this _layer _body _left _right _top _bottom))
  (let (_x _y)
  (declare (ignorable _x _y))
    (block jreturn
        (setf _x (jm_getXP_0 _layer))
        (setf _y (jm_getYP_0 _layer))
        (if (or (or (or (<= _left 0) (<= _right 0)) (<= _top 0)) (<= _bottom 0))
            (progn
            (return-from jreturn)))
        (if (< (min _left _right) (min _top _bottom))
            (progn
            (jm_setPosition_3 _layer (JR.i32 (+ _x (if (< _left _right) (JR.i32 (- _left)) _right))) _y (jm_getZP_0 _layer))
            (setf (slot-value _body 'f_vx) 0)
            (setf (slot-value _body 'f_remainderX) 0))
            (progn
            (jm_setPosition_3 _layer _x (JR.i32 (+ _y (if (< _top _bottom) (JR.i32 (- _top)) _bottom))) (jm_getZP_0 _layer))
            (setf (slot-value _body 'f_vy) 0)
            (setf (slot-value _body 'f_remainderY) 0)))
        (jm_updateGDObject_1 _layer 0))))

    
(unless (fboundp 'jm_ignoreDefaultControls_2) (defgeneric jm_ignoreDefaultControls_2 (this p1 p2)))
(defmethod jm_ignoreDefaultControls_2 ((this GDTopDownMotion) _layer _ignore)
  (declare (ignorable this _layer _ignore))
  (let ()
    (block jreturn
        (setf (slot-value (jm_motion_1 this _layer) 'f_defaultControls) (if _ignore 0 1)))))

    
(unless (fboundp 'jm_setting_3) (defgeneric jm_setting_3 (this p1 p2 p3)))
(defmethod jm_setting_3 ((this GDTopDownMotion) _layer _speed _initial)
  (declare (ignorable this _layer _speed _initial))
  (let (_motion _setting)
  (declare (ignorable _motion _setting))
    (block jreturn
        (setf _motion (jm_motion_1 this _layer))
        (setf _setting (if _speed (slot-value _motion 'f_speedSetting) (slot-value _motion 'f_decelerationSetting)))
        (return-from jreturn (if (< _setting 0.0d0) _initial _setting)))))

    
(unless (fboundp 'jm_configure_3) (defgeneric jm_configure_3 (this p1 p2 p3)))
(defmethod jm_configure_3 ((this GDTopDownMotion) _layer _speed _value)
  (declare (ignorable this _layer _speed _value))
  (let ()
    (block jreturn
        (if _speed
            (progn
            (setf (slot-value (jm_motion_1 this _layer) 'f_speedSetting) (max 0 _value)))
            (progn
            (setf (slot-value (jm_motion_1 this _layer) 'f_decelerationSetting) (max 0 _value)))))))

    
(unless (fboundp 'jm_step_12) (defgeneric jm_step_12 (this p1 p2 p3 p4 p5 p6 p7 p8 p9 p10 p11 p12)))
(defmethod jm_step_12 ((this GDTopDownMotion) _layer _state _elapsed _initialControls _diagonals _defaultSpeed _acceleration _defaultDeceleration _rotate _turnRate _offset _movementOffset)
  (declare (ignorable this _layer _state _elapsed _initialControls _diagonals _defaultSpeed _acceleration _defaultDeceleration _rotate _turnRate _offset _movementOffset))
  (let (_body _speed _defaults _deceleration _dt _keys _x _y _grid _brakeX _brakeY _active _heading _goalX _goalY _difference _limit _projected _dx _dy _diff _change _nextX _nextY _barrier)
  (declare (ignorable _body _speed _defaults _deceleration _dt _keys _x _y _grid _brakeX _brakeY _active _heading _goalX _goalY _difference _limit _projected _dx _dy _diff _change _nextX _nextY _barrier))
    (block jreturn
        (setf _body (jm_motion_1 this _layer))
        (setf _speed (if (< (slot-value _body 'f_speedSetting) 0) _defaultSpeed (slot-value _body 'f_speedSetting)))
        (setf _defaults (if (< (slot-value _body 'f_defaultControls) 0) _initialControls (eq (slot-value _body 'f_defaultControls) 1)))
        (setf _deceleration (if (< (slot-value _body 'f_decelerationSetting) 0) _defaultDeceleration (slot-value _body 'f_decelerationSetting)))
        (setf _dt (* (max 0 _elapsed) 0.001d0))
        (setf _keys (slot-value _body 'f_controls))
        (setf (slot-value _body 'f_controls) 0)
        (setf _x (JR.i32 (- (if (or (/= (logand _keys 2) 0) (and _defaults (jm_held_1 _state "Right"))) 1 0) (if (or (/= (logand _keys 1) 0) (and _defaults (jm_held_1 _state "Left"))) 1 0))))
        (setf _y (if (and (not _diagonals) (/= _x 0)) 0 (JR.i32 (- (if (or (/= (logand _keys 8) 0) (and _defaults (jm_held_1 _state "Down"))) 1 0) (if (or (/= (logand _keys 4) 0) (and _defaults (jm_held_1 _state "Up"))) 1 0)))))
        (setf _grid (and (> (slot-value _body 'f_cellSize) 0) (= _movementOffset 0.0d0)))
        (setf _brakeX (and (and _grid (= _x 0)) (> (abs (slot-value _body 'f_vx)) 0.00001d0)))
        (setf _brakeY (and (and _grid (= _y 0)) (> (abs (slot-value _body 'f_vy)) 0.00001d0)))
        (if (and _brakeX (not (slot-value _body 'f_brakingX)))
            (progn
            (setf (slot-value _body 'f_targetX) (GDTopDownMotion.jm_stoppingCell_5 (jm_getXP_0 _layer) (slot-value _body 'f_vx) _deceleration (slot-value _body 'f_cellSize) (slot-value _body 'f_offsetX)))))
        (if (and _brakeY (not (slot-value _body 'f_brakingY)))
            (progn
            (setf (slot-value _body 'f_targetY) (GDTopDownMotion.jm_stoppingCell_5 (jm_getYP_0 _layer) (slot-value _body 'f_vy) _deceleration (slot-value _body 'f_cellSize) (slot-value _body 'f_offsetY)))))
        (setf (slot-value _body 'f_brakingX) _brakeX)
        (setf (slot-value _body 'f_brakingY) _brakeY)
        (setf _active (or (/= _x 0) (/= _y 0)))
        (setf _heading (+ (atan _y _x) (JR.toRadians _movementOffset)))
        (setf _goalX (if _active (* _speed (cos _heading)) 0))
        (setf _goalY (if _active (* _speed (sin _heading)) 0))
        (setf _difference (JR.hypot (- _goalX (slot-value _body 'f_vx)) (- _goalY (slot-value _body 'f_vy))))
        (setf _limit (* _dt (if _active _acceleration _deceleration)))
        (if (<= _difference _limit)
            (progn
            (setf (slot-value _body 'f_vx) _goalX)
            (setf (slot-value _body 'f_vy) _goalY))
            (progn
            (setf (slot-value _body 'f_vx) (JR.i32 (+ (slot-value _body 'f_vx) (/ (* (- _goalX (slot-value _body 'f_vx)) _limit) _difference))))
            (setf (slot-value _body 'f_vy) (JR.i32 (+ (slot-value _body 'f_vy) (/ (* (- _goalY (slot-value _body 'f_vy)) _limit) _difference))))))
        (if _brakeX
            (progn
            (setf (slot-value _body 'f_vx) (GDTopDownMotion.jm_arrivalVelocity_4 (JR.i32 (- (slot-value _body 'f_targetX) (jm_getXP_0 _layer))) _speed _deceleration _dt))
            (if (not _diagonals)
                (progn
                (setf (slot-value _body 'f_vy) 0)))))
        (if _brakeY
            (progn
            (setf (slot-value _body 'f_vy) (GDTopDownMotion.jm_arrivalVelocity_4 (JR.i32 (- (slot-value _body 'f_targetY) (jm_getYP_0 _layer))) _speed _deceleration _dt))
            (if (not _diagonals)
                (progn
                (setf (slot-value _body 'f_vx) 0)))))
        (if (not (jm_moving_1 this _layer))
            (progn
            (jm_clear_0 (slot-value _body 'f_barriers))
            (return-from jreturn)))
        (setf (slot-value _body 'f_movementAngle) (JR.toDegrees (atan (slot-value _body 'f_vy) (slot-value _body 'f_vx))))
        (if (slot-value _body 'f_pixelIsometric)
            (progn
            (setf _projected (* (sqrt 0.5d0) _dt))
            (setf (slot-value _body 'f_remainderX) (JR.i32 (+ (slot-value _body 'f_remainderX) (* (JR.i32 (- (slot-value _body 'f_vx) (slot-value _body 'f_vy))) _projected))))
            (setf (slot-value _body 'f_remainderY) (JR.i32 (+ (slot-value _body 'f_remainderY) (* (* (JR.i32 (+ (slot-value _body 'f_vx) (slot-value _body 'f_vy))) _projected) 0.5d0)))))
            (progn
            (setf (slot-value _body 'f_remainderX) (JR.i32 (+ (slot-value _body 'f_remainderX) (* (slot-value _body 'f_vx) _dt))))
            (setf (slot-value _body 'f_remainderY) (JR.i32 (+ (slot-value _body 'f_remainderY) (* (slot-value _body 'f_vy) _dt))))))
        (setf _dx (JR.i32 (slot-value _body 'f_remainderX)))
        (setf _dy (JR.i32 (slot-value _body 'f_remainderY)))
        (setf (slot-value _body 'f_remainderX) (JR.i32 (- (slot-value _body 'f_remainderX) _dx)))
        (setf (slot-value _body 'f_remainderY) (JR.i32 (- (slot-value _body 'f_remainderY) _dy)))
        (if _rotate
            (progn
            (setf _diff (JR.IEEEremainder (- (+ (JR.toDegrees (atan (slot-value _body 'f_vy) (slot-value _body 'f_vx))) _offset) (coerce (jm_Angle_0 (slot-value _layer 'f_gdObject)) 'double-float)) 360))
            (setf (slot-value _body 'f_remainderAngle) (JR.i32 (+ (slot-value _body 'f_remainderAngle) (max (* (- _turnRate) _dt) (min _diff (* _turnRate _dt))))))
            (setf _change (JR.i32 (slot-value _body 'f_remainderAngle)))
            (setf (slot-value _body 'f_remainderAngle) (JR.i32 (- (slot-value _body 'f_remainderAngle) _change)))
            (if (/= _change 0)
                (progn
                (jm_setAngle_2 (slot-value _layer 'f_gdObject) (JR.i16 (JR.i32 (+ (JR.i32 (jm_Angle_0 (slot-value _layer 'f_gdObject))) _change))) _layer)))))
        (if (and _brakeX (= (JR.i32 (+ (jm_getXP_0 _layer) _dx)) (slot-value _body 'f_targetX)))
            (progn
            (setf (slot-value _body 'f_vx) 0)
            (setf (slot-value _body 'f_remainderX) 0)))
        (if (and _brakeY (= (JR.i32 (+ (jm_getYP_0 _layer) _dy)) (slot-value _body 'f_targetY)))
            (progn
            (setf (slot-value _body 'f_vy) 0)
            (setf (slot-value _body 'f_remainderY) 0)))
        (setf _nextX (JR.i32 (+ (jm_getXP_0 _layer) _dx)))
        (setf _nextY (JR.i32 (+ (jm_getYP_0 _layer) _dy)))
        (if (and (slot-value _body 'f_navigationCollision) (not (jm_traversable_2 (slot-value _state 'f_navigation) _nextX _nextY)))
            (progn
            (if (jm_traversable_2 (slot-value _state 'f_navigation) _nextX (jm_getYP_0 _layer))
                (progn
                (setf _nextY (jm_getYP_0 _layer)))
                (if (jm_traversable_2 (slot-value _state 'f_navigation) (jm_getXP_0 _layer) _nextY)
                (progn
                (setf _nextX (jm_getXP_0 _layer)))
                (progn
                (setf _nextX (jm_getXP_0 _layer))
                (setf _nextY (jm_getYP_0 _layer)))))))
        (setf (slot-value _body 'f_navigationCollision) nil)
        (jm_setPosition_3 _layer _nextX _nextY (jm_getZP_0 _layer))
        (jm_updateGDObject_1 _layer _elapsed)
        (let* ((jitems (slot-value _body 'f_barriers)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_barrier (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (not (jm_isDestroyed_0 _barrier))
                (progn
                (jm_pushOut_3 this _layer _barrier _body))))))))
        (jm_clear_0 (slot-value _body 'f_barriers)))))


(JR.classPackage "GDTopDownMotion" "org.allbinary.game.canvas")

