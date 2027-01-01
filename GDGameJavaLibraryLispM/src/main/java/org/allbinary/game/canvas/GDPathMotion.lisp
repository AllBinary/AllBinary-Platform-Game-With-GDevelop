;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Cell paths with rectangular obstacle costs, in layer coordinates. 
(defclass GDPathMotion (JObject)
  ((f_provider :initform nil)
   (f_obstacles :initform nil)
   (f_speedLimits :initform nil)
   (f_grids :initform nil)
   (f_routes :initform nil)
   (f_navigationCells :initform nil)
   (f_originX :initform 0)
   (f_originY :initform 0)
   (f_columns :initform 0)
   (f_rows :initform 0)
   (f_cellWidth :initform 0)
   (f_cellHeight :initform 0)
   (f_navigationObstacles :initform nil)))

; Optional mesh providers work in grid units and return XYZ triples with both endpoints. 
(defclass GDPathMotion_Navigation (JObject)
  ())

(defun GDPathMotion_Navigation.jnew_0 ()
  (let ((this (make-instance 'GDPathMotion_Navigation)))
    (JR.rememberOuter this)
    (GDPathMotion_Navigation.jinit_0 this)
    this))

(defun GDPathMotion_Navigation.jinit_0 (this)
  this)

        
(unless (fboundp 'jm_findPath_4) (defgeneric jm_findPath_4 (this p1 p2 p3 p4)))
(defmethod jm_findPath_4 ((this GDPathMotion_Navigation) _startX _startY _endX _endY)
  (declare (ignorable this _startX _startY _endX _endY))
  (error (JR.newException "AbstractMethodError" "findPath")))


(defclass GDPathMotion_NavigationFactory (JObject)
  ())

(defun GDPathMotion_NavigationFactory.jnew_0 ()
  (let ((this (make-instance 'GDPathMotion_NavigationFactory)))
    (JR.rememberOuter this)
    (GDPathMotion_NavigationFactory.jinit_0 this)
    this))

(defun GDPathMotion_NavigationFactory.jinit_0 (this)
  this)

        
(unless (fboundp 'jm_bake_3) (defgeneric jm_bake_3 (this p1 p2 p3)))
(defmethod jm_bake_3 ((this GDPathMotion_NavigationFactory) _cells _columns _rows)
  (declare (ignorable this _cells _columns _rows))
  (error (JR.newException "AbstractMethodError" "bake")))


; No mesh provider: the cells are searched here. 
(defclass GDPathMotion_GridNavigation (JObject)
  ())

(JR.registerInterfaces (quote GDPathMotion_GridNavigation) (quote (GDPathMotion_Navigation )))

(defun GDPathMotion_GridNavigation.jnew_0 ()
  (let ((this (make-instance 'GDPathMotion_GridNavigation)))
    (JR.rememberOuter this)
    (GDPathMotion_GridNavigation.jinit_0 this)
    this))

(defun GDPathMotion_GridNavigation.jinit_0 (this)
  this)

        
(unless (fboundp 'jm_findPath_4) (defgeneric jm_findPath_4 (this p1 p2 p3 p4)))
(defmethod jm_findPath_4 ((this GDPathMotion_GridNavigation) _startX _startY _endX _endY)
  (declare (ignorable this _startX _startY _endX _endY))
  (let ()
    (block jreturn
            (return-from jreturn (JR.tagArray "F" (JR.newArray 0.0f0 0))))))
(JR.inheritStatics "GDPathMotion_GridNavigation" "GDPathMotion_Navigation")


(defclass GDPathMotion_GridNavigationFactory (JObject)
  ())

(JR.registerInterfaces (quote GDPathMotion_GridNavigationFactory) (quote (GDPathMotion_NavigationFactory )))

(defun GDPathMotion_GridNavigationFactory.jnew_0 ()
  (let ((this (make-instance 'GDPathMotion_GridNavigationFactory)))
    (JR.rememberOuter this)
    (GDPathMotion_GridNavigationFactory.jinit_0 this)
    this))

(defun GDPathMotion_GridNavigationFactory.jinit_0 (this)
  this)

        
(unless (fboundp 'jm_bake_3) (defgeneric jm_bake_3 (this p1 p2 p3)))
(defmethod jm_bake_3 ((this GDPathMotion_GridNavigationFactory) _cells _columns _rows)
  (declare (ignorable this _cells _columns _rows))
  (let ()
    (block jreturn
            (return-from jreturn (GDPathMotion.jstatic_GRID)))))
(JR.inheritStatics "GDPathMotion_GridNavigationFactory" "GDPathMotion_NavigationFactory")


(defclass GDPathMotion_Obstacle (JObject)
  ((f_objects :initform nil)
   (f_cost :initform 0.0d0)))

        
(defun GDPathMotion_Obstacle.jnew_2 (_objects _cost)
  (declare (ignorable _objects _cost))
  (let ((this (make-instance 'GDPathMotion_Obstacle)))
    (JR.rememberOuter this)
    (GDPathMotion_Obstacle.jinit_2 this _objects _cost)
    this))

(defun GDPathMotion_Obstacle.jinit_2 (this _objects _cost)
  (declare (ignorable this _objects _cost))
        
        
  (let ()
    (block jreturn
            (setf (JR.lexicalField this 'f_objects) _objects)
            (setf (JR.lexicalField this 'f_cost) _cost)))
  this)


(defclass GDPathMotion_Node (JObject)
  ((f_id :initform 0)
   (f_score :initform 0.0d0)))

(JR.registerInterfaces (quote GDPathMotion_Node) (quote (Comparable )))

        
(defun GDPathMotion_Node.jnew_2 (_id _score)
  (declare (ignorable _id _score))
  (let ((this (make-instance 'GDPathMotion_Node)))
    (JR.rememberOuter this)
    (GDPathMotion_Node.jinit_2 this _id _score)
    this))

(defun GDPathMotion_Node.jinit_2 (this _id _score)
  (declare (ignorable this _id _score))
        
        
  (let ()
    (block jreturn
            (setf (JR.lexicalField this 'f_id) _id)
            (setf (JR.lexicalField this 'f_score) _score)))
  this)

        
(unless (fboundp 'jm_compareTo_1) (defgeneric jm_compareTo_1 (this p1)))
(defmethod jm_compareTo_1 ((this GDPathMotion_Node) _other)
  (declare (ignorable this _other))
  (let ()
    (block jreturn
            (return-from jreturn (Double.jm_compare_2 (JR.lexicalField this 'f_score) (slot-value _other 'f_score))))))
(JR.inheritStatics "GDPathMotion_Node" "Comparable")


(defclass GDPathMotion_Route (JObject)
  ((f_points :initform nil)
   (f_x :initform 0.0d0)
   (f_y :initform 0.0d0)
   (f_speed :initform 0.0d0)
   (f_angle :initform 0.0d0)
   (f_heading :initform 0.0d0)
   (f_targetX :initform 0)
   (f_targetY :initform 0)
   (f_next :initform 0)
   (f_pending :initform nil)
   (f_failedRefresh :initform nil)))

        
(defun GDPathMotion_Route.jnew_3 (_anyType _x _y)
  (declare (ignorable _anyType _x _y))
  (let ((this (make-instance 'GDPathMotion_Route)))
    (JR.rememberOuter this)
    (GDPathMotion_Route.jinit_3 this _anyType _x _y)
    this))

(defun GDPathMotion_Route.jinit_3 (this _anyType _x _y)
  (declare (ignorable this _anyType _x _y))
        (setf (slot-value this 'f_points) (ArrayList.jnew_0))
        
        
        
        
        
        
        
        
        (setf (slot-value this 'f_pending) t)
        
  (let ()
    (block jreturn
            (setf (JR.lexicalField this 'f_x) (coerce (jm_X_0 _anyType) 'double-float))
            (setf (JR.lexicalField this 'f_y) (coerce (jm_Y_0 _anyType) 'double-float))
            (setf (JR.lexicalField this 'f_angle) (coerce (jm_Angle_0 _anyType) 'double-float))
            (setf (JR.lexicalField this 'f_targetX) _x)
            (setf (JR.lexicalField this 'f_targetY) _y)))
  this)


(defvar GDPathMotion.jcell_GRID :jnone)
(defun GDPathMotion.jstatic_GRID ()
  (when (eq GDPathMotion.jcell_GRID :jnone) (setf GDPathMotion.jcell_GRID (GDPathMotion_GridNavigation.jnew_0)))
  GDPathMotion.jcell_GRID)
(defun (setf GDPathMotion.jstatic_GRID) (value) (setf GDPathMotion.jcell_GRID value))

(defvar GDPathMotion.jcell_factory :jnone)
(defun GDPathMotion.jstatic_factory ()
  (when (eq GDPathMotion.jcell_factory :jnone) (setf GDPathMotion.jcell_factory (GDPathMotion_GridNavigationFactory.jnew_0)))
  GDPathMotion.jcell_factory)
(defun (setf GDPathMotion.jstatic_factory) (value) (setf GDPathMotion.jcell_factory value))

(defvar GDPathMotion.jcell_EMPTY :jnone)
(defun GDPathMotion.jstatic_EMPTY ()
  (when (eq GDPathMotion.jcell_EMPTY :jnone) (setf GDPathMotion.jcell_EMPTY (GDPathMotion.jnew_0)))
  GDPathMotion.jcell_EMPTY)
(defun (setf GDPathMotion.jstatic_EMPTY) (value) (setf GDPathMotion.jcell_EMPTY value))

(defun GDPathMotion.jnew_0 ()
  (let ((this (make-instance 'GDPathMotion)))
    (GDPathMotion.jinit_0 this)
    this))

(defun GDPathMotion.jinit_0 (this)
    (setf (slot-value this 'f_provider) (GDPathMotion.jstatic_GRID))
    (setf (slot-value this 'f_obstacles) (ArrayList.jnew_0))
    (setf (slot-value this 'f_speedLimits) (WeakHashMap.jnew_0))
    (setf (slot-value this 'f_grids) (WeakHashMap.jnew_0))
    (setf (slot-value this 'f_routes) (WeakHashMap.jnew_0))
    (setf (slot-value this 'f_navigationCells) "")
    
    
    
    
    
    
    (setf (slot-value this 'f_navigationObstacles) "")
  this)

    
(defun GDPathMotion.jm_registerNavigation_1 (_factory)
  (declare (ignorable _factory))
  (let ()
    (block jreturn
        (setf (GDPathMotion.jstatic_factory) _factory))))

    
(unless (fboundp 'jm_movingAround_3) (defgeneric jm_movingAround_3 (this p1 p2 p3)))
(defmethod jm_movingAround_3 ((this GDPathMotion) _layer _angle _tolerance)
  (declare (ignorable this _layer _angle _tolerance))
  (let (_route)
  (declare (ignorable _route))
    (block jreturn
        (setf _route (jm_get_1 (JR.lexicalField this 'f_routes) _layer))
        (return-from jreturn (and (and (not (null _route)) (> (slot-value _route 'f_speed) 0)) (<= (abs (JR.IEEEremainder (- (slot-value _route 'f_heading) _angle) 360)) _tolerance))))))

    
(unless (fboundp 'jm_speed_1) (defgeneric jm_speed_1 (this p1)))
(defmethod jm_speed_1 ((this GDPathMotion) _layer)
  (declare (ignorable this _layer))
  (let (_route)
  (declare (ignorable _route))
    (block jreturn
        (setf _route (jm_get_1 (JR.lexicalField this 'f_routes) _layer))
        (return-from jreturn (if (null _route) 0.0d0 (slot-value _route 'f_speed))))))

    
(unless (fboundp 'jm_found_1) (defgeneric jm_found_1 (this p1)))
(defmethod jm_found_1 ((this GDPathMotion) _layer)
  (declare (ignorable this _layer))
  (let (_route)
  (declare (ignorable _route))
    (block jreturn
        (setf _route (jm_get_1 (JR.lexicalField this 'f_routes) _layer))
        (return-from jreturn (and (and (and (not (null _route)) (not (slot-value _route 'f_pending))) (not (slot-value _route 'f_failedRefresh))) (not (jm_isEmpty_0 (slot-value _route 'f_points))))))))

    
(unless (fboundp 'jm_paint_4) (defgeneric jm_paint_4 (this p1 p2 p3 p4)))
(defmethod jm_paint_4 ((this GDPathMotion) _layer _graphics _x _y)
  (declare (ignorable this _layer _graphics _x _y))
  (let (_route _previous _startX _startY _node _nextX _nextY _index)
  (declare (ignorable _route _previous _startX _startY _node _nextX _nextY _index))
    (block jreturn
        (setf _route (jm_get_1 (JR.lexicalField this 'f_routes) _layer))
        (if (or (null _route) (slot-value _route 'f_pending))
            (progn
            (return-from jreturn)))
        (setf _previous (jm_getColor_0 _graphics))
        (jm_setColor_1 _graphics #x4a4a4a)
        (setf _startX (JR.i32 (+ _x (JR.idiv (slot-value (slot-value _layer 'f_gdObject) 'f_width) 2))))
        (setf _startY (JR.i32 (+ _y (JR.idiv (slot-value (slot-value _layer 'f_gdObject) 'f_height) 2))))
        (progn
            (setf _index (slot-value _route 'f_next))
            (block jbreak (loop while (< _index (jm_size_0 (slot-value _route 'f_points))) do
                (block jcontinue
            (setf _node (jm_get_1 (slot-value _route 'f_points) _index))
            (setf _nextX (JR.i32 (+ (JR.i32 (- (JR.i32 (+ _x (aref _node 0))) (jm_X_0 (slot-value _layer 'f_gdObject)))) (JR.idiv (slot-value (slot-value _layer 'f_gdObject) 'f_width) 2))))
            (setf _nextY (JR.i32 (+ (JR.i32 (- (JR.i32 (+ _y (aref _node 1))) (jm_Y_0 (slot-value _layer 'f_gdObject)))) (JR.idiv (slot-value (slot-value _layer 'f_gdObject) 'f_height) 2))))
            (jm_drawLine_4 _graphics _startX _startY _nextX _nextY)
            (jm_drawLine_4 _graphics _startX (JR.i32 (+ _startY 1)) _nextX (JR.i32 (+ _nextY 1)))
            (setf _startX _nextX)
            (setf _startY _nextY))
                (setf _index (JR.i32 (+ _index 1))))))
        (jm_setColor_1 _graphics _previous))))

    
(unless (fboundp 'jm_limit_1) (defgeneric jm_limit_1 (this p1)))
(defmethod jm_limit_1 ((this GDPathMotion) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getOrDefault_2 (JR.lexicalField this 'f_speedLimits) _layer 0.0d0)))))

    
(unless (fboundp 'jm_setSpeedLimit_2) (defgeneric jm_setSpeedLimit_2 (this p1 p2)))
(defmethod jm_setSpeedLimit_2 ((this GDPathMotion) _layer _limit)
  (declare (ignorable this _layer _limit))
  (let ()
    (block jreturn
        (jm_put_2 (JR.lexicalField this 'f_speedLimits) _layer (max 0 _limit)))))

    
(unless (fboundp 'jm_containsObstacle_1) (defgeneric jm_containsObstacle_1 (this p1)))
(defmethod jm_containsObstacle_1 ((this GDPathMotion) _obstacle)
  (declare (ignorable this _obstacle))
  (let ()
    (block jreturn
        (return-from jreturn (and (not (= (length (JR.lexicalField this 'f_navigationCells)) 0)) (JR.contains (JR.lexicalField this 'f_navigationObstacles) (JR.concat (JR.concat "|" (slot-value (slot-value _obstacle 'f_gdObject) 'f_name)) "|")))))))

    
(unless (fboundp 'jm_traversable_2) (defgeneric jm_traversable_2 (this p1 p2)))
(defmethod jm_traversable_2 ((this GDPathMotion) _x _y)
  (declare (ignorable this _x _y))
  (let ()
    (block jreturn
        (return-from jreturn (> (jm_cost_4 this _x _y 0 0) 0.0d0)))))

    
(unless (fboundp 'jm_setNavigation_8) (defgeneric jm_setNavigation_8 (this p1 p2 p3 p4 p5 p6 p7 p8)))
(defmethod jm_setNavigation_8 ((this GDPathMotion) _cells _x _y _width _height _cellWidth _cellHeight _obstacles)
  (declare (ignorable this _cells _x _y _width _height _cellWidth _cellHeight _obstacles))
  (let ()
    (block jreturn
        (if (and (and (and (and (and (and (and (= (JR.lexicalField this 'f_columns) _width) (= (JR.lexicalField this 'f_rows) _height)) (= (JR.lexicalField this 'f_originX) _x)) (= (JR.lexicalField this 'f_originY) _y)) (= (JR.lexicalField this 'f_cellWidth) _cellWidth)) (= (JR.lexicalField this 'f_cellHeight) _cellHeight)) (equal (JR.lexicalField this 'f_navigationCells) _cells)) (equal (JR.lexicalField this 'f_navigationObstacles) _obstacles))
            (progn
            (return-from jreturn)))
        (if (or (or (/= (length _cells) (JR.i32 (* _width _height))) (< _cellWidth 1)) (< _cellHeight 1))
            (progn
            (JR.throw (JR.newException "IllegalArgumentException" "Invalid scene navigation dimensions"))))
        (setf (JR.lexicalField this 'f_provider) (jm_bake_3 (GDPathMotion.jstatic_factory) _cells _width _height))
        (setf (JR.lexicalField this 'f_navigationCells) _cells)
        (setf (JR.lexicalField this 'f_navigationObstacles) _obstacles)
        (setf (JR.lexicalField this 'f_originX) _x)
        (setf (JR.lexicalField this 'f_originY) _y)
        (setf (JR.lexicalField this 'f_columns) _width)
        (setf (JR.lexicalField this 'f_rows) _height)
        (setf (JR.lexicalField this 'f_cellWidth) _cellWidth)
        (setf (JR.lexicalField this 'f_cellHeight) _cellHeight))))

    
(unless (fboundp 'jm_distanceSquared_1) (defgeneric jm_distanceSquared_1 (this p1)))
(defmethod jm_distanceSquared_1 ((this GDPathMotion) _layer)
  (declare (ignorable this _layer))
  (let (_route _dx _dy)
  (declare (ignorable _route _dx _dy))
    (block jreturn
        (setf _route (jm_get_1 (JR.lexicalField this 'f_routes) _layer))
        (if (null _route)
            (progn
            (return-from jreturn 0)))
        (setf _dx (JR.i32 (- (jm_X_0 (slot-value _layer 'f_gdObject)) (slot-value _route 'f_targetX))))
        (setf _dy (JR.i32 (- (jm_Y_0 (slot-value _layer 'f_gdObject)) (slot-value _route 'f_targetY))))
        (return-from jreturn (JR.i32 (+ (* _dx _dx) (* _dy _dy)))))))

    
(unless (fboundp 'jm_moving_1) (defgeneric jm_moving_1 (this p1)))
(defmethod jm_moving_1 ((this GDPathMotion) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (return-from jreturn (and (jm_found_1 this _layer) (> (jm_speed_1 this _layer) 0.0d0))))))

    
(unless (fboundp 'jm_reached_1) (defgeneric jm_reached_1 (this p1)))
(defmethod jm_reached_1 ((this GDPathMotion) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (return-from jreturn (not (jm_containsKey_1 (JR.lexicalField this 'f_routes) _layer))))))

    
(unless (fboundp 'jm_stepNavigation_12) (defgeneric jm_stepNavigation_12 (this p1 p2 p3 p4 p5 p6 p7 p8 p9 p10 p11 p12)))
(defmethod jm_stepNavigation_12 ((this GDPathMotion) _layer _state _behavior _elapsed _speed _acceleration _rotate _rotation _offset _prefix _directions _directionOffset)
  (declare (ignorable this _layer _state _behavior _elapsed _speed _acceleration _rotate _rotation _offset _prefix _directions _directionOffset))
  (let (_width _height _route _angle _direction _animation)
  (declare (ignorable _width _height _route _angle _direction _animation))
    (block jreturn
        (if (not (jm_enabled_2 _state _layer _behavior))
            (progn
            (jm_remove_1 (JR.lexicalField this 'f_routes) _layer)
            (return-from jreturn)))
        (setf _width (max 1 (JR.lexicalField this 'f_cellWidth)))
        (setf _height (max 1 (JR.lexicalField this 'f_cellHeight)))
        (jm_step_13 this _layer _elapsed _width _height t _speed _acceleration _rotate _rotation _offset 0 (JR.lexicalField this 'f_originX) (JR.lexicalField this 'f_originY))
        (if (or (or (not (jm_moving_1 this _layer)) (<= _directions 0)) (= (length _prefix) 0))
            (progn
            (return-from jreturn)))
        (setf _route (jm_get_1 (JR.lexicalField this 'f_routes) _layer))
        (setf _angle (- (slot-value _route 'f_heading) _directionOffset))
        (setf _direction (JR.floorMod (JR.i32 (JR.round (/ (* _angle (coerce _directions 'double-float)) 360.0d0))) _directions))
        (setf _animation (jm_getAnimation_1 (slot-value _layer 'f_gdObject) (JR.concat _prefix (JR.str _direction))))
        (if (jm_setAnimation_1 (slot-value _layer 'f_gdObject) _animation)
            (progn
            (jm_resetAnimation_0 _layer))))))

    
(unless (fboundp 'jm_clear_0) (defgeneric jm_clear_0 (this)))
(defmethod jm_clear_0 ((this GDPathMotion))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_provider) (GDPathMotion.jstatic_GRID))
        (setf (JR.lexicalField this 'f_navigationCells) "")
        (jm_clear_0 (JR.lexicalField this 'f_obstacles))
        (jm_clear_0 (JR.lexicalField this 'f_speedLimits))
        (jm_clear_0 (JR.lexicalField this 'f_grids))
        (jm_clear_0 (JR.lexicalField this 'f_routes)))))

    
(unless (fboundp 'jm_beginFrame_0) (defgeneric jm_beginFrame_0 (this)))
(defmethod jm_beginFrame_0 ((this GDPathMotion))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_obstacles)))))

    
(unless (fboundp 'jm_obstacles_3) (defgeneric jm_obstacles_3 (this p1 p2 p3)))
(defmethod jm_obstacles_3 ((this GDPathMotion) _objects _blocked _cost)
  (declare (ignorable this _objects _blocked _cost))
  (let ()
    (block jreturn
        (jm_add_1 (JR.lexicalField this 'f_obstacles) (let ((*JR.enclosingInstance* this)) (GDPathMotion_Obstacle.jnew_2 _objects (if _blocked (JR.i32 (- 1)) (max 1 _cost))))))))

    
(unless (fboundp 'jm_destination_3) (defgeneric jm_destination_3 (this p1 p2 p3)))
(defmethod jm_destination_3 ((this GDPathMotion) _layer _x _y)
  (declare (ignorable this _layer _x _y))
  (let (_previous _route _grid)
  (declare (ignorable _previous _route _grid))
    (block jreturn
        (setf _previous (jm_get_1 (JR.lexicalField this 'f_routes) _layer))
        (if (and (and (not (null _previous)) (eq (slot-value _previous 'f_targetX) _x)) (eq (slot-value _previous 'f_targetY) _y))
            (progn
            (setf (slot-value _previous 'f_failedRefresh) nil)
            (return-from jreturn)))
        (setf _route (let ((*JR.enclosingInstance* this)) (GDPathMotion_Route.jnew_3 (slot-value _layer 'f_gdObject) _x _y)))
        (if (and (and (not (null _previous)) (eq (JR.round (slot-value _previous 'f_x)) (jm_X_0 (slot-value _layer 'f_gdObject)))) (eq (JR.round (slot-value _previous 'f_y)) (jm_Y_0 (slot-value _layer 'f_gdObject))))
            (progn
            (setf (slot-value _route 'f_x) (slot-value _previous 'f_x))
            (setf (slot-value _route 'f_y) (slot-value _previous 'f_y))
            (setf (slot-value _route 'f_speed) (slot-value _previous 'f_speed))
            (setf (slot-value _route 'f_angle) (slot-value _previous 'f_angle))
            (setf (slot-value _route 'f_heading) (slot-value _previous 'f_heading))))
        (jm_put_2 (JR.lexicalField this 'f_routes) _layer _route)
        (setf _grid (jm_get_1 (JR.lexicalField this 'f_grids) _layer))
        (if (not (null _grid))
            (progn
            (jm_plan_8 this _route _layer (aref _grid 0) (aref _grid 1) (/= (aref _grid 2) 0) (aref _grid 3) (aref _grid 4) (aref _grid 5))
            (if (and (and (and (and (jm_isEmpty_0 (slot-value _route 'f_points)) (not (null _previous))) (< (slot-value _previous 'f_next) (jm_size_0 (slot-value _previous 'f_points)))) (eq (JR.round (slot-value _previous 'f_x)) (jm_X_0 (slot-value _layer 'f_gdObject)))) (eq (JR.round (slot-value _previous 'f_y)) (jm_Y_0 (slot-value _layer 'f_gdObject))))
                (progn
                (setf (slot-value _previous 'f_failedRefresh) t)
                (jm_put_2 (JR.lexicalField this 'f_routes) _layer _previous))))))))

    
(unless (fboundp 'jm_cellCost_6) (defgeneric jm_cellCost_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_cellCost_6 ((this GDPathMotion) _costs _index _x _y _borderX _borderY)
  (declare (ignorable this _costs _index _x _y _borderX _borderY))
  (let ()
    (block jreturn
        (if (= (aref _costs _index) 0.0d0)
            (progn
            (setf (aref _costs _index) (jm_cost_4 this _x _y _borderX _borderY))))
        (return-from jreturn (aref _costs _index)))))

    
(unless (fboundp 'jm_cost_4) (defgeneric jm_cost_4 (this p1 p2 p3 p4)))
(defmethod jm_cost_4 ((this GDPathMotion) _x _y _borderX _borderY)
  (declare (ignorable this _x _y _borderX _borderY))
  (let (_col _row _rate _obstacle _obj _i _set)
  (declare (ignorable _col _row _rate _obstacle _obj _i _set))
    (block jreturn
        (if (not (= (length (JR.lexicalField this 'f_navigationCells)) 0))
            (progn
            (setf _col (JR.floorDiv (JR.i32 (- _x (JR.lexicalField this 'f_originX))) (JR.lexicalField this 'f_cellWidth)))
            (setf _row (JR.floorDiv (JR.i32 (- _y (JR.lexicalField this 'f_originY))) (JR.lexicalField this 'f_cellHeight)))
            (if (or (or (or (< _col 0) (< _row 0)) (>= _col (JR.lexicalField this 'f_columns))) (>= _row (JR.lexicalField this 'f_rows)))
                (progn
                (return-from jreturn (coerce (JR.i32 (- 1)) 'double-float))))
            (return-from jreturn (coerce (if (= (JR.charAt (JR.lexicalField this 'f_navigationCells) (JR.i32 (+ (JR.i32 (* _row (JR.lexicalField this 'f_columns))) _col))) (char-code #\1)) (JR.i32 (- 1)) 1) 'double-float))))
        (setf _rate 1.0d0)
        (let* ((jitems (JR.lexicalField this 'f_obstacles)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_set (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (progn
                (setf _i 0)
                (block jbreak (loop while (< _i (jm_size_0 (slot-value _set 'f_objects))) do
                    (block jcontinue
                (setf _obstacle (jm_get_1 (slot-value _set 'f_objects) _i))
                (if (jm_isDestroyed_0 _obstacle)
                    (progn
                    (return-from jcontinue)))
                (setf _obj (slot-value _obstacle 'f_gdObject))
                (if (and (and (and (>= _x (JR.i32 (- (jm_X_0 _obj) _borderX))) (< _x (JR.i32 (+ (JR.i32 (+ (jm_X_0 _obj) (slot-value _obj 'f_width))) _borderX)))) (>= _y (JR.i32 (- (jm_Y_0 _obj) _borderY)))) (< _y (JR.i32 (+ (JR.i32 (+ (jm_Y_0 _obj) (slot-value _obj 'f_height))) _borderY))))
                    (progn
                    (if (< (slot-value _set 'f_cost) 0)
                        (progn
                        (return-from jreturn (coerce (JR.i32 (- 1)) 'double-float))))
                    (setf _rate (max _rate (slot-value _set 'f_cost))))))
                    (setf _i (JR.i32 (+ _i 1)))))))))))
        (return-from jreturn _rate))))

    
(unless (fboundp 'jm_plan_8) (defgeneric jm_plan_8 (this p1 p2 p3 p4 p5 p6 p7 p8)))
(defmethod jm_plan_8 ((this GDPathMotion) _route _layer _width _height _diagonal _border _offsetX _offsetY)
  (declare (ignorable this _route _layer _width _height _diagonal _border _offsetX _offsetY))
  (let (_obj _halfWidth _halfHeight _borderX _borderY _sx _sy _tx _ty _left _top _cols _rows _size _start _end _distances _costs _parent _visited _queue _id _x _y _next _px _py _cost _d _dx _dy _v)
  (declare (ignorable _obj _halfWidth _halfHeight _borderX _borderY _sx _sy _tx _ty _left _top _cols _rows _size _start _end _distances _costs _parent _visited _queue _id _x _y _next _px _py _cost _d _dx _dy _v))
    (block jreturn
        (setf (slot-value _route 'f_pending) nil)
        (setf _obj (slot-value _layer 'f_gdObject))
        (if (not (eq (JR.lexicalField this 'f_provider) (GDPathMotion.jstatic_GRID)))
            (progn
            (jm_findRoute_5 this (jm_X_0 _obj) (jm_Y_0 _obj) (slot-value _route 'f_targetX) (slot-value _route 'f_targetY) (slot-value _route 'f_points))
            (return-from jreturn)))
        (setf _halfWidth (if (or (jm_hasPathOrigin_0 _layer) (not (= (length (JR.lexicalField this 'f_navigationCells)) 0))) 0 (JR.idiv (slot-value _obj 'f_width) 2)))
        (setf _halfHeight (if (or (jm_hasPathOrigin_0 _layer) (not (= (length (JR.lexicalField this 'f_navigationCells)) 0))) 0 (JR.idiv (slot-value _obj 'f_height) 2)))
        (setf _borderX (JR.i32 (+ _halfWidth _border)))
        (setf _borderY (JR.i32 (+ _halfHeight _border)))
        (setf _sx (JR.floorDiv (JR.i32 (- (JR.i32 (+ (jm_X_0 _obj) _halfWidth)) _offsetX)) _width))
        (setf _sy (JR.floorDiv (JR.i32 (- (JR.i32 (+ (jm_Y_0 _obj) _halfHeight)) _offsetY)) _height))
        (setf _tx (JR.floorDiv (JR.i32 (- (JR.i32 (+ (slot-value _route 'f_targetX) _halfWidth)) _offsetX)) _width))
        (setf _ty (JR.floorDiv (JR.i32 (- (JR.i32 (+ (slot-value _route 'f_targetY) _halfHeight)) _offsetY)) _height))
        (if (and (or (/= _sx _tx) (/= _sy _ty)) (< (jm_cost_4 this (JR.i32 (+ (JR.i32 (+ _offsetX (JR.i32 (* _tx _width)))) (JR.idiv _width 2))) (JR.i32 (+ (JR.i32 (+ _offsetY (JR.i32 (* _ty _height)))) (JR.idiv _height 2))) _borderX _borderY) 0.0d0))
            (progn
            (return-from jreturn)))
        (setf _left (JR.i32 (- (min _sx _tx) 32)))
        (setf _top (JR.i32 (- (min _sy _ty) 32)))
        (setf _cols (JR.i32 (+ (abs (JR.i32 (- _tx _sx))) 65)))
        (setf _rows (JR.i32 (+ (abs (JR.i32 (- _ty _sy))) 65)))
        (if (or (or (< _cols 1) (< _rows 1)) (> (JR.i64 (* (JR.i64 _cols) (JR.i64 _rows))) 1000000))
            (progn
            (return-from jreturn)))
        (setf _size (JR.i32 (* _cols _rows)))
        (setf _start (JR.i32 (- (JR.i32 (+ (JR.i32 (* (JR.i32 (- _sy _top)) _cols)) _sx)) _left)))
        (setf _end (JR.i32 (- (JR.i32 (+ (JR.i32 (* (JR.i32 (- _ty _top)) _cols)) _tx)) _left)))
        (setf _distances (JR.tagArray "D" (JR.newArray 0.0d0 _size)))
        (setf _costs (JR.tagArray "D" (JR.newArray 0.0d0 _size)))
        (setf _parent (JR.tagArray "I" (JR.newArray 0 _size)))
        (setf _visited (JR.tagArray "Z" (JR.newArray nil _size)))
        (setf _queue (PriorityQueue.jnew_0))
        (jm_add_1 _queue (let ((*JR.enclosingInstance* this)) (GDPathMotion_Node.jnew_2 _start 0)))
        (block jbreak (loop while (not (jm_isEmpty_0 _queue)) do
                (block jcontinue
            (setf _id (slot-value (jm_remove_0 _queue) 'f_id))
            (if (aref _visited _id)
                (progn
                (return-from jcontinue)))
            (setf (aref _visited _id) t)
            (if (= _id _end)
                (progn
                (return-from jbreak)))
            (setf _x (rem _id _cols))
            (setf _y (JR.idiv _id _cols))
            (progn
                (setf _dy (JR.i32 (- 1)))
                (block jbreak (loop while (<= _dy 1) do
                    (block jcontinue
                (progn
                    (setf _dx (JR.i32 (- 1)))
                    (block jbreak (loop while (<= _dx 1) do
                        (block jcontinue
                    (if (or (or (or (or (and (not _diagonal) (/= (JR.i32 (* _dx _dy)) 0)) (< (JR.i32 (+ _x _dx)) 0)) (>= (JR.i32 (+ _x _dx)) _cols)) (< (JR.i32 (+ _y _dy)) 0)) (>= (JR.i32 (+ _y _dy)) _rows))
                        (progn
                        (return-from jcontinue)))
                    (setf _next (JR.i32 (+ (JR.i32 (+ _id _dx)) (JR.i32 (* _dy _cols)))))
                    (if (aref _visited _next)
                        (progn
                        (return-from jcontinue)))
                    (setf _px (JR.i32 (+ (JR.i32 (+ _offsetX (JR.i32 (* (JR.i32 (+ (JR.i32 (+ _x _dx)) _left)) _width)))) (JR.idiv _width 2))))
                    (setf _py (JR.i32 (+ (JR.i32 (+ _offsetY (JR.i32 (* (JR.i32 (+ (JR.i32 (+ _y _dy)) _top)) _height)))) (JR.idiv _height 2))))
                    (setf _cost (jm_cellCost_6 this _costs _next _px _py _borderX _borderY))
                    (if (or (< _cost 0.0d0) (and (/= (JR.i32 (* _dx _dy)) 0) (or (< (jm_cellCost_6 this _costs (JR.i32 (- _next _dx)) (JR.i32 (- _px (JR.i32 (* _dx _width)))) _py _borderX _borderY) 0.0d0) (< (jm_cellCost_6 this _costs (JR.i32 (- _next (JR.i32 (* _dy _cols)))) _px (JR.i32 (- _py (JR.i32 (* _dy _height)))) _borderX _borderY) 0.0d0))))
                        (progn
                        (return-from jcontinue)))
                    (setf _d (+ (aref _distances _id) (* (JR.hypot (JR.i32 (* _dx _width)) (JR.i32 (* _dy _height))) _cost)))
                    (if (and (/= (aref _distances _next) 0.0d0) (<= (aref _distances _next) _d))
                        (progn
                        (return-from jcontinue)))
                    (setf (aref _distances _next) _d)
                    (setf (aref _parent _next) _id)
                    (jm_add_1 _queue (let ((*JR.enclosingInstance* this)) (GDPathMotion_Node.jnew_2 _next (+ _d (JR.hypot (JR.i32 (* (JR.i32 (- (JR.i32 (- (JR.i32 (- _tx _x)) _dx)) _left)) _width)) (JR.i32 (* (JR.i32 (- (JR.i32 (- (JR.i32 (- _ty _y)) _dy)) _top)) _height))))))))
                        (setf _dx (JR.i32 (+ _dx 1)))))))
                    (setf _dy (JR.i32 (+ _dy 1)))))))))
        (if (not (aref _visited _end))
            (progn
            (return-from jreturn)))
        (jm_add_1 (slot-value _route 'f_points) (vector (slot-value _route 'f_targetX) (slot-value _route 'f_targetY)))
        (if (/= _end _start)
            (progn
            (progn
                (setf _v (aref _parent _end))
                (block jbreak (loop while (/= _v _start) do
                    (block jcontinue
                (jm_add_1 (slot-value _route 'f_points) (vector (JR.i32 (- (JR.i32 (+ (JR.i32 (+ _offsetX (JR.i32 (* (JR.i32 (+ (rem _v _cols) _left)) _width)))) (JR.idiv _width 2))) _halfWidth)) (JR.i32 (- (JR.i32 (+ (JR.i32 (+ _offsetY (JR.i32 (* (JR.i32 (+ (JR.idiv _v _cols) _top)) _height)))) (JR.idiv _height 2))) _halfHeight)))))
                    (setf _v (aref _parent _v)))))))
        (Collections.jm_reverse_1 (slot-value _route 'f_points)))))

    
(unless (fboundp 'jm_findRoute_5) (defgeneric jm_findRoute_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_findRoute_5 ((this GDPathMotion) _x _y _tx _ty _points)
  (declare (ignorable this _x _y _tx _ty _points))
  (let (_path _i)
  (declare (ignorable _path _i))
    (block jreturn
        (if (or (not (jm_traversable_2 this _x _y)) (not (jm_traversable_2 this _tx _ty)))
            (progn
            (return-from jreturn)))
        (setf _path (jm_findPath_4 (JR.lexicalField this 'f_provider) (+ (JR.floorDiv (JR.i32 (- _x (JR.lexicalField this 'f_originX))) (JR.lexicalField this 'f_cellWidth)) 0.5f0) (+ (JR.floorDiv (JR.i32 (- _y (JR.lexicalField this 'f_originY))) (JR.lexicalField this 'f_cellHeight)) 0.5f0) (+ (JR.floorDiv (JR.i32 (- _tx (JR.lexicalField this 'f_originX))) (JR.lexicalField this 'f_cellWidth)) 0.5f0) (+ (JR.floorDiv (JR.i32 (- _ty (JR.lexicalField this 'f_originY))) (JR.lexicalField this 'f_cellHeight)) 0.5f0)))
        (if (= (length _path) 0)
            (progn
            (return-from jreturn)))
        (progn
            (setf _i 3)
            (block jbreak (loop while (< _i (JR.i32 (- (length _path) 3))) do
                (block jcontinue
            (jm_add_1 _points (vector (JR.i32 (+ (JR.lexicalField this 'f_originX) (JR.round (* (aref _path _i) (coerce (JR.lexicalField this 'f_cellWidth) 'single-float))))) (JR.i32 (+ (JR.lexicalField this 'f_originY) (JR.round (* (aref _path (JR.i32 (+ _i 1))) (coerce (JR.lexicalField this 'f_cellHeight) 'single-float))))))))
                (setf _i (JR.i32 (+ _i 3))))))
        (jm_add_1 _points (vector _tx _ty)))))

    
(unless (fboundp 'jm_step_13) (defgeneric jm_step_13 (this p1 p2 p3 p4 p5 p6 p7 p8 p9 p10 p11 p12 p13)))
(defmethod jm_step_13 ((this GDPathMotion) _layer _milliseconds _cellWidth _cellHeight _diagonal _speed _acceleration _rotate _rotationSpeed _offset _border _offsetX _offsetY)
  (declare (ignorable this _layer _milliseconds _cellWidth _cellHeight _diagonal _speed _acceleration _rotate _rotationSpeed _offset _border _offsetX _offsetY))
  (let (_route _obj _seconds _limitSpeed _remaining _point _dx _dy _distance _turn _limit)
  (declare (ignorable _route _obj _seconds _limitSpeed _remaining _point _dx _dy _distance _turn _limit))
    (block jreturn
        (setf _route (jm_get_1 (JR.lexicalField this 'f_routes) _layer))
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_grids) _layer))
            (progn
            (jm_put_2 (JR.lexicalField this 'f_grids) _layer (vector (max 1 _cellWidth) (max 1 _cellHeight) (if _diagonal 1 0) _border _offsetX _offsetY))))
        (if (or (null _route) (<= _milliseconds 0))
            (progn
            (return-from jreturn)))
        (setf _obj (slot-value _layer 'f_gdObject))
        (if (slot-value _route 'f_pending)
            (progn
            (jm_plan_8 this _route _layer (max 1 _cellWidth) (max 1 _cellHeight) _diagonal _border _offsetX _offsetY)))
        (setf _seconds (* (coerce _milliseconds 'double-float) 0.001d0))
        (setf _limitSpeed (jm_getOrDefault_2 (JR.lexicalField this 'f_speedLimits) _layer _speed))
        (setf (slot-value _route 'f_speed) (if (> _acceleration 0.0d0) (min _limitSpeed (+ (slot-value _route 'f_speed) (* _acceleration _seconds))) _limitSpeed))
        (setf _remaining (* (slot-value _route 'f_speed) _seconds))
        (block jbreak (loop while (and (< (slot-value _route 'f_next) (jm_size_0 (slot-value _route 'f_points))) (> _remaining 0.0d0)) do
                (block jcontinue
            (setf _point (jm_get_1 (slot-value _route 'f_points) (slot-value _route 'f_next)))
            (setf _dx (JR.i32 (- (aref _point 0) (slot-value _route 'f_x))))
            (setf _dy (JR.i32 (- (aref _point 1) (slot-value _route 'f_y))))
            (setf _distance (JR.hypot _dx _dy))
            (if (> _distance 0.0d0)
                (progn
                (setf (slot-value _route 'f_heading) (JR.toDegrees (atan _dy _dx)))))
            (if (and _rotate (> _distance 0.0d0))
                (progn
                (setf _turn (JR.IEEEremainder (JR.i32 (- (+ (slot-value _route 'f_heading) _offset) (slot-value _route 'f_angle))) 360))
                (setf _limit (* _rotationSpeed _seconds))
                (setf (slot-value _route 'f_angle) (JR.i32 (+ (slot-value _route 'f_angle) (max (- _limit) (min _turn _limit)))))
                (jm_setAngle_2 _obj (JR.i16 (JR.round (slot-value _route 'f_angle))) _layer)))
            (if (<= _distance _remaining)
                (progn
                (setf (slot-value _route 'f_x) (aref _point 0))
                (setf (slot-value _route 'f_y) (aref _point 1))
                (setf _remaining (- _remaining _distance))
                (setf (slot-value _route 'f_next) (JR.i32 (+ (slot-value _route 'f_next) 1))))
                (progn
                (setf (slot-value _route 'f_x) (JR.i32 (+ (slot-value _route 'f_x) (/ (* _dx _remaining) _distance))))
                (setf (slot-value _route 'f_y) (JR.i32 (+ (slot-value _route 'f_y) (/ (* _dy _remaining) _distance))))
                (return-from jbreak))))))
        (if (not (jm_isEmpty_0 (slot-value _route 'f_points)))
            (progn
            (jm_setX_1 _obj (JR.i32 (JR.round (slot-value _route 'f_x))))
            (jm_setY_1 _obj (JR.i32 (JR.round (slot-value _route 'f_y))))
            (jm_updatePosition_0 _layer)))
        (if (>= (slot-value _route 'f_next) (jm_size_0 (slot-value _route 'f_points)))
            (progn
            (jm_remove_1 (JR.lexicalField this 'f_routes) _layer))))))


(JR.classPackage "GDPathMotion" "org.allbinary.game.canvas")

