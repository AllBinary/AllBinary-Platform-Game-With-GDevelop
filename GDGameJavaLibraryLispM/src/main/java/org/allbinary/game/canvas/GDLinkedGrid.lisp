;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; LinkTools searches expand from the targets through the caller's eligible objects. 
(defclass GDLinkedGrid (JObject)
  ())

(defclass GDLinkedGrid_Node (JObject)
  ((f_layer :initform nil)
   (f_cost :initform 0.0d0)
   (f_depth :initform 0)))

        
(defun GDLinkedGrid_Node.jnew_3 (_layer _cost _depth)
  (declare (ignorable _layer _cost _depth))
  (let ((this (make-instance 'GDLinkedGrid_Node)))
    (JR.rememberOuter this)
    (GDLinkedGrid_Node.jinit_3 this _layer _cost _depth)
    this))

(defun GDLinkedGrid_Node.jinit_3 (this _layer _cost _depth)
  (declare (ignorable this _layer _cost _depth))
        
        
        
  (let ()
    (block jreturn
            (setf (JR.lexicalField this 'f_layer) _layer)
            (setf (JR.lexicalField this 'f_cost) _cost)
            (setf (JR.lexicalField this 'f_depth) _depth)))
  this)


(defclass GDLinkedGrid_Motion (JObject)
  ((f_path :initform nil)
   (f_next :initform 0)
   (f_x :initform 0.0d0)
   (f_y :initform 0.0d0)
   (f_speed :initform 0.0d0)
   (f_atNode :initform nil)))

(defun GDLinkedGrid_Motion.jnew_0 ()
  (let ((this (make-instance 'GDLinkedGrid_Motion)))
    (JR.rememberOuter this)
    (GDLinkedGrid_Motion.jinit_0 this)
    this))

(defun GDLinkedGrid_Motion.jinit_0 (this)
        (setf (slot-value this 'f_path) (ArrayList.jnew_0))
        
        
        
        
        
  this)

        
(unless (fboundp 'jm_moving_0) (defgeneric jm_moving_0 (this)))
(defmethod jm_moving_0 ((this GDLinkedGrid_Motion))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (return-from jreturn (< (JR.lexicalField this 'f_next) (jm_size_0 (JR.lexicalField this 'f_path)))))))

        
(unless (fboundp 'jm_arrived_0) (defgeneric jm_arrived_0 (this)))
(defmethod jm_arrived_0 ((this GDLinkedGrid_Motion))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (return-from jreturn (and (JR.lexicalField this 'f_atNode) (not (jm_moving_0 this)))))))

        
(unless (fboundp 'jm_route_5) (defgeneric jm_route_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_route_5 ((this GDLinkedGrid_Motion) _data _actor _terrain _destinations _costClass)
  (declare (ignorable this _data _actor _terrain _destinations _costClass))
  (let (_toward _available _cell _open _destination _field _current _linked _adjacent _weight _i _step)
  (declare (ignorable _toward _available _cell _open _destination _field _current _linked _adjacent _weight _i _step))
    (block jreturn
            (jm_clear_0 (JR.lexicalField this 'f_path))
            (setf (JR.lexicalField this 'f_next) 0)
            (setf (JR.lexicalField this 'f_atNode) nil)
            (setf (JR.lexicalField this 'f_speed) 0.0d0)
            (setf (JR.lexicalField this 'f_x) (coerce (jm_X_0 (slot-value _actor 'f_gdObject)) 'double-float))
            (setf (JR.lexicalField this 'f_y) (coerce (jm_Y_0 (slot-value _actor 'f_gdObject)) 'double-float))
            (setf _toward (IdentityHashMap.jnew_0))
            (setf _available (IdentityHashMap.jnew_0))
            (let* ((jitems _terrain) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_cell (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                    (block jcontinue
                (if (not (jm_isDestroyed_0 _cell))
                    (progn
                    (jm_put_2 _available _cell t))))))))
            (setf _open (ArrayList.jnew_0))
            (let* ((jitems _destinations) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_destination (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                    (block jcontinue
                (if (not (jm_isDestroyed_0 _destination))
                    (progn
                    (jm_add_1 _open (let ((*JR.enclosingInstance* this)) (GDLinkedGrid_Node.jnew_3 _destination 0 0)))
                    (jm_remove_1 _available _destination))))))))
            (setf _field (JR.concat "linktools_Cost." _costClass))
            (block jbreak (loop while (and (not (jm_isEmpty_0 _open)) (not (jm_containsKey_1 _toward _actor))) do
                    (block jcontinue
                (setf _current (jm_remove_1 _open (JR.i32 (- (jm_size_0 _open) 1))))
                (setf _linked (slot-value (slot-value _current 'f_layer) 'f_linkedGDGameLayerList))
                (progn
                    (setf _i 0)
                    (block jbreak (loop while (< _i (jm_size_0 _linked)) do
                        (block jcontinue
                    (setf _adjacent (jm_get_1 _linked _i))
                    (if (eq _adjacent _actor)
                        (progn
                        (jm_put_2 _toward _actor (slot-value _current 'f_layer))
                        (return-from jbreak)))
                    (if (null (jm_remove_1 _available _adjacent))
                        (progn
                        (return-from jcontinue)))
                    (if (and (not (= (length _costClass) 0)) (not (jm_has_2 (slot-value _data 'f_variables) (slot-value _adjacent 'f_gdObject) _field)))
                        (progn
                        (return-from jcontinue)))
                    (setf _weight (if (= (length _costClass) 0) 1 (jm_numericVariable_2 _data (slot-value _adjacent 'f_gdObject) _field)))
                    (jm_put_2 _toward _adjacent (slot-value _current 'f_layer))
                    (GDLinkedGrid.jm_enqueue_2 _open (let ((*JR.enclosingInstance* this)) (GDLinkedGrid_Node.jnew_3 _adjacent (+ (slot-value _current 'f_cost) _weight) (JR.i32 (+ (slot-value _current 'f_depth) 1))))))
                        (setf _i (JR.i32 (+ _i 1)))))))))
            (setf _step _actor)
            (block jbreak (loop while (jm_containsKey_1 _toward _step) do
                    (block jcontinue
                (setf _destination (jm_get_1 _toward _step))
                (if (or (/= (jm_X_0 (slot-value _destination 'f_gdObject)) (jm_X_0 (slot-value _step 'f_gdObject))) (/= (jm_Y_0 (slot-value _destination 'f_gdObject)) (jm_Y_0 (slot-value _step 'f_gdObject))))
                    (progn
                    (jm_add_1 (JR.lexicalField this 'f_path) (vector (jm_X_0 (slot-value _destination 'f_gdObject)) (jm_Y_0 (slot-value _destination 'f_gdObject))))))
                (setf _step _destination))))
            (return-from jreturn (jm_moving_0 this)))))

        
(unless (fboundp 'jm_step_7) (defgeneric jm_step_7 (this p1 p2 p3 p4 p5 p6 p7)))
(defmethod jm_step_7 ((this GDLinkedGrid_Motion) _actor _millis _acceleration _maximum _rotate _rotationSpeed _offset)
  (declare (ignorable this _actor _millis _acceleration _maximum _rotate _rotationSpeed _offset))
  (let (_dt _target _dx _dy _remaining _travel _heading _angle _turn _maxTurn)
  (declare (ignorable _dt _target _dx _dy _remaining _travel _heading _angle _turn _maxTurn))
    (block jreturn
            (if (not (jm_moving_0 this))
                (progn
                (return-from jreturn)))
            (setf _dt (/ (coerce _millis 'double-float) 1000.0d0))
            (setf (JR.lexicalField this 'f_speed) (min _maximum (+ (JR.lexicalField this 'f_speed) (* _acceleration _dt))))
            (setf _target (jm_get_1 (JR.lexicalField this 'f_path) (JR.lexicalField this 'f_next)))
            (setf _dx (- (coerce (aref _target 0) 'double-float) (JR.lexicalField this 'f_x)))
            (setf _dy (- (coerce (aref _target 1) 'double-float) (JR.lexicalField this 'f_y)))
            (setf _remaining (JR.hypot _dx _dy))
            (setf _travel (* (JR.lexicalField this 'f_speed) _dt))
            (setf (JR.lexicalField this 'f_atNode) (<= _remaining _travel))
            (if (JR.lexicalField this 'f_atNode)
                (progn
                (setf (JR.lexicalField this 'f_x) (coerce (aref _target 0) 'double-float))
                (setf (JR.lexicalField this 'f_y) (coerce (aref _target 1) 'double-float))
                (setf (JR.lexicalField this 'f_next) (JR.i32 (+ (JR.lexicalField this 'f_next) 1)))
                (if (not (jm_moving_0 this))
                    (progn
                    (setf (JR.lexicalField this 'f_speed) 0.0d0))))
                (progn
                (setf (JR.lexicalField this 'f_x) (+ (JR.lexicalField this 'f_x) (/ (* _dx _travel) _remaining)))
                (setf (JR.lexicalField this 'f_y) (+ (JR.lexicalField this 'f_y) (/ (* _dy _travel) _remaining)))))
            (if _rotate
                (progn
                (setf _heading (+ (JR.toDegrees (atan _dy _dx)) _offset))
                (setf _angle (coerce (jm_Angle_0 (slot-value _actor 'f_gdObject)) 'double-float))
                (setf _turn (JR.IEEEremainder (- _heading _angle) 360))
                (setf _maxTurn (* _rotationSpeed _dt))
                (jm_setAngle_2 (slot-value _actor 'f_gdObject) (JR.i16 (JR.round (+ _angle (max (- _maxTurn) (min _maxTurn _turn))))) _actor)))
            (jm_setPosition_3 _actor (JR.i32 (JR.round (JR.lexicalField this 'f_x))) (JR.i32 (JR.round (JR.lexicalField this 'f_y))) (jm_getZP_0 _actor))
            (jm_updateGDObject_1 _actor 0))))


(defvar GDLinkedGrid.jcell_DISTANCE :jnone)
(defun GDLinkedGrid.jstatic_DISTANCE ()
  (when (eq GDLinkedGrid.jcell_DISTANCE :jnone) (setf GDLinkedGrid.jcell_DISTANCE "__linkTools.weightSum"))
  GDLinkedGrid.jcell_DISTANCE)
(defun (setf GDLinkedGrid.jstatic_DISTANCE) (value) (setf GDLinkedGrid.jcell_DISTANCE value))

    
(defun GDLinkedGrid.jnew_0 ()
  (let ((this (make-instance 'GDLinkedGrid)))
    (GDLinkedGrid.jinit_0 this)
    this))

(defun GDLinkedGrid.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn nil))
  this)

    
(defun GDLinkedGrid.jm_enqueue_2 (_open _node)
  (declare (ignorable _open _node))
  (let (_left _right _middle _current)
  (declare (ignorable _left _right _middle _current))
    (block jreturn
        (setf _left 0)
        (setf _right (jm_size_0 _open))
        (block jbreak (loop while (< _left _right) do
                (block jcontinue
            (setf _middle (JR.idiv (JR.i32 (+ _left _right)) 2))
            (setf _current (jm_get_1 _open _middle))
            (if (or (< (slot-value _current 'f_cost) (slot-value _node 'f_cost)) (and (eq (slot-value _current 'f_cost) (slot-value _node 'f_cost)) (< (slot-value _current 'f_depth) (slot-value _node 'f_depth))))
                (progn
                (setf _right _middle))
                (progn
                (setf _left (JR.i32 (+ _middle 1))))))))
        (jm_add_2 _open _left _node))))

    
(defun GDLinkedGrid.jm_pathAction_2 (_data _operation)
  (declare (ignorable _data _operation))
  (let (_terrain _destinations _result _actor _motion)
  (declare (ignorable _terrain _destinations _result _actor _motion))
    (block jreturn
        (jm_collect_2 _data (jm_p_1 _data 0) (slot-value _data 'f_selection))
        (setf _terrain (ArrayList.jnew_0))
        (setf _destinations (ArrayList.jnew_0))
        (if (equal _operation "MoveTo")
            (progn
            (jm_collect_2 _data (jm_p_1 _data 2) _terrain)
            (jm_collect_2 _data (jm_p_1 _data 3) _destinations)))
        (setf _result nil)
        (progn
            (setf (slot-value _data 'f_selected) 0)
            (block jbreak (loop while (< (slot-value _data 'f_selected) (jm_size_0 (slot-value _data 'f_selection))) do
                (block jcontinue
            (setf _actor (jm_get_1 (slot-value _data 'f_selection) (slot-value _data 'f_selected)))
            (if (jm_isDestroyed_0 _actor)
                (progn
                (return-from jcontinue)))
            (if (equal _operation "MoveTo")
                (progn
                (setf _motion (GDLinkedGrid_Motion.jnew_0))
                (if (jm_route_5 _motion _data _actor _terrain _destinations (jm_text_1 _data (jm_p_1 _data 4)))
                    (progn
                    (jm_put_2 (slot-value (slot-value _data 'f_state) 'f_linkMotion) _actor _motion)
                    (setf _result t))
                    (progn
                    (jm_remove_1 (slot-value (slot-value _data 'f_state) 'f_linkMotion) _actor)))
                (return-from jcontinue)))
            (setf _motion (jm_get_1 (slot-value (slot-value _data 'f_state) 'f_linkMotion) _actor))
            (if (null _motion)
                (progn
                (return-from jcontinue)))
            (if (equal _operation "ForgetPath")
                (progn
                (jm_remove_1 (slot-value (slot-value _data 'f_state) 'f_linkMotion) _actor)
                (setf _result t))
                (if (or (or (and (equal _operation "HasReachedNode") (slot-value _motion 'f_atNode)) (and (equal _operation "HasReachedDestination") (jm_arrived_0 _motion))) (and (equal _operation "IsMoving") (jm_moving_0 _motion)))
                (progn
                (setf _result t)))))
                (setf (slot-value _data 'f_selected) (JR.i32 (+ (slot-value _data 'f_selected) 1))))))
        (return-from jreturn _result))))

    
(defun GDLinkedGrid.jm_reach_3 (_data _node _weighted)
  (declare (ignorable _data _node _weighted))
  (let (_matches _candidates _layer _available _targets _initial _limit _costClass _maxDepth _skipFirst _path _open _start _target _found _current _links _next _terrain _cost _sum _i)
  (declare (ignorable _matches _candidates _layer _available _targets _initial _limit _costClass _maxDepth _skipFirst _path _open _start _target _found _current _links _next _terrain _cost _sum _i))
    (block jreturn
        (setf _matches (jm_picks_1 (slot-value _data 'f_state) _node))
        (jm_reset_0 _matches)
        (setf _candidates (ArrayList.jnew_0))
        (jm_collectScene_2 _data (jm_p_1 _data 1) _candidates)
        (let* ((jitems _candidates) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_layer (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (jm_consider_1 _matches _layer))))))
        (jm_collect_2 _data (jm_p_1 _data 1) _candidates)
        (setf _available (IdentityHashMap.jnew_0))
        (let* ((jitems _candidates) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_layer (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (not (jm_isDestroyed_0 _layer))
                (progn
                (jm_put_2 _available _layer t))))))))
        (setf _targets (ArrayList.jnew_0))
        (jm_collect_2 _data (jm_p_1 _data 2) _targets)
        (if (or (jm_isEmpty_0 _targets) (jm_isEmpty_0 _available))
            (progn
            (return-from jreturn nil)))
        (setf _initial (if _weighted (jm_text_1 _data (jm_p_1 _data 3)) ""))
        (setf _limit (jm_n_1 _data (if _weighted 4 3)))
        (setf _costClass (jm_text_1 _data (jm_p_1 _data (if _weighted 5 4))))
        (setf _maxDepth (if _weighted (jm_n_1 _data 6) (Integer.jstatic_MAX_VALUE)))
        (setf _skipFirst (and _weighted (or (JR.equalsIgnoreCase "yes" (jm_p_1 _data 7)) (JR.equalsIgnoreCase "true" (jm_p_1 _data 7)))))
        (setf _path (JR.concat "linktools_Cost." _costClass))
        (setf _open (ArrayList.jnew_0))
        (let* ((jitems _targets) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_target (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (jm_isDestroyed_0 _target)
                (progn
                (return-from jcontinue)))
            (setf _start (if (= (length _initial) 0) 0 (jm_numericVariable_2 _data (slot-value _target 'f_gdObject) _initial)))
            (jm_set_3 (slot-value _data 'f_variables) (slot-value _target 'f_gdObject) (GDLinkedGrid.jstatic_DISTANCE) _start)
            (GDLinkedGrid.jm_enqueue_2 _open (GDLinkedGrid_Node.jnew_3 _target _start 0)))))))
        (setf _found nil)
        (block jbreak (loop while (not (jm_isEmpty_0 _open)) do
                (block jcontinue
            (setf _current (jm_remove_1 _open (JR.i32 (- (jm_size_0 _open) 1))))
            (if (>= (slot-value _current 'f_depth) _maxDepth)
                (progn
                (return-from jcontinue)))
            (setf _links (slot-value (slot-value _current 'f_layer) 'f_linkedGDGameLayerList))
            (progn
                (setf _i 0)
                (block jbreak (loop while (< _i (jm_size_0 _links)) do
                    (block jcontinue
                (setf _next (jm_get_1 _links _i))
                (if (not (jm_containsKey_1 _available _next))
                    (progn
                    (return-from jcontinue)))
                (if (and (not (= (length _costClass) 0)) (not (jm_has_2 (slot-value _data 'f_variables) (slot-value _next 'f_gdObject) _path)))
                    (progn
                    (return-from jcontinue)))
                (setf _terrain (if (= (length _costClass) 0) 1 (jm_numericVariable_2 _data (slot-value _next 'f_gdObject) _path)))
                (setf _cost (if (or (= _terrain 0.0d0) _weighted) _terrain 1))
                (if (> (+ (slot-value _current 'f_cost) _cost) _limit)
                    (progn
                    (return-from jcontinue)))
                (setf _sum (if (and _skipFirst (eq (slot-value _current 'f_depth) 0)) (slot-value _current 'f_cost) (+ (slot-value _current 'f_cost) _cost)))
                (jm_remove_1 _available _next)
                (jm_include_1 _matches _next)
                (setf _found t)
                (jm_set_3 (slot-value _data 'f_variables) (slot-value _next 'f_gdObject) (GDLinkedGrid.jstatic_DISTANCE) _sum)
                (GDLinkedGrid.jm_enqueue_2 _open (GDLinkedGrid_Node.jnew_3 _next _sum (JR.i32 (+ (slot-value _current 'f_depth) 1)))))
                    (setf _i (JR.i32 (+ _i 1)))))))))
        (return-from jreturn _found))))

    
(defun GDLinkedGrid.jm_snap_1 (_data)
  (declare (ignorable _data))
  (let (_width _height _offsetX _offsetY _x _y _col _row _dx _dy _layer)
  (declare (ignorable _width _height _offsetX _offsetY _x _y _col _row _dx _dy _layer))
    (block jreturn
        (setf _width (jm_n_1 _data 2))
        (setf _height (jm_n_1 _data 3))
        (if (not (and (> _width 0.0d0) (> _height 0.0d0)))
            (progn
            (return-from jreturn nil)))
        (setf _offsetX (jm_n_1 _data 4))
        (setf _offsetY (jm_n_1 _data 5))
        (jm_collect_2 _data (jm_p_1 _data 1) (slot-value _data 'f_selection))
        (let* ((jitems (slot-value _data 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_layer (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (jm_isDestroyed_0 _layer)
                (progn
                (return-from jcontinue)))
            (setf _x (/ (- (coerce (jm_X_0 (slot-value _layer 'f_gdObject)) 'double-float) _offsetX) _width))
            (setf _y (/ (- (coerce (jm_Y_0 (slot-value _layer 'f_gdObject)) 'double-float) _offsetY) _height))
            (setf _col (JR.round (* 2.0d0 _x)))
            (setf _row (JR.round (* 2.0d0 _y)))
            (if (/= (rem (JR.i64 (+ _col _row)) 2) 0)
                (progn
                (setf _dx (- _x (* (coerce _col 'double-float) 0.5d0)))
                (setf _dy (- _y (* (coerce _row 'double-float) 0.5d0)))
                (if (> (abs _dx) (abs _dy))
                    (progn
                    (setf _col (JR.i64 (+ _col (JR.i64 (if (> _dx 0.0d0) 1 (JR.i32 (- 1))))))))
                    (progn
                    (setf _row (JR.i64 (+ _row (JR.i64 (if (> _dy 0.0d0) 1 (JR.i32 (- 1)))))))))))
            (jm_setPosition_3 _layer (JR.i32 (JR.round (+ _offsetX (* (* (coerce _col 'double-float) 0.5d0) _width)))) (JR.i32 (JR.round (+ _offsetY (* (* (coerce _row 'double-float) 0.5d0) _height)))) (jm_getZP_0 _layer))
            (jm_updateGDObject_1 _layer 0))))))
        (return-from jreturn t))))

    
(defun GDLinkedGrid.jm_linkIsometric_1 (_data)
  (declare (ignorable _data))
  (let (_width _height _diagonal _neighbors _x _y _neighbor _source)
  (declare (ignorable _width _height _diagonal _neighbors _x _y _neighbor _source))
    (block jreturn
        (setf _width (jm_n_1 _data 3))
        (setf _height (jm_n_1 _data 4))
        (if (not (and (> _width 0.0d0) (> _height 0.0d0)))
            (progn
            (return-from jreturn nil)))
        (setf _diagonal (or (JR.equalsIgnoreCase "yes" (jm_p_1 _data 5)) (JR.equalsIgnoreCase "true" (jm_p_1 _data 5))))
        (setf _neighbors (ArrayList.jnew_0))
        (jm_collect_2 _data (jm_p_1 _data 1) (slot-value _data 'f_selection))
        (jm_collect_2 _data (jm_p_1 _data 2) _neighbors)
        (let* ((jitems (slot-value _data 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_source (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (jm_isDestroyed_0 _source)
                (progn
                (return-from jcontinue)))
            (let* ((jitems _neighbors) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_neighbor (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                    (block jcontinue
                (if (or (eq _source _neighbor) (jm_isDestroyed_0 _neighbor))
                    (progn
                    (return-from jcontinue)))
                (setf _x (abs (JR.i32 (- (jm_X_0 (slot-value _source 'f_gdObject)) (jm_X_0 (slot-value _neighbor 'f_gdObject))))))
                (setf _y (abs (JR.i32 (- (jm_Y_0 (slot-value _source 'f_gdObject)) (jm_Y_0 (slot-value _neighbor 'f_gdObject))))))
                (if (or (GDLinkedGrid.jm_inCell_4 (- _x (* _width 0.5d0)) (- _y (* _height 0.5d0)) _width _height) (and _diagonal (or (GDLinkedGrid.jm_inCell_4 (- _x _width) _y _width _height) (GDLinkedGrid.jm_inCell_4 _x (- _y _height) _width _height))))
                    (progn
                    (GDInstruction.jm_link_2 _source _neighbor)))))))))))))
        (return-from jreturn t))))

    
(defun GDLinkedGrid.jm_inCell_4 (_x _y _width _height)
  (declare (ignorable _x _y _width _height))
  (let ()
    (block jreturn
        (return-from jreturn (< (JR.i32 (+ (/ (abs _x) _width) (/ (abs _y) _height))) 0.5d0)))))


(JR.classPackage "GDLinkedGrid" "org.allbinary.game.canvas")

