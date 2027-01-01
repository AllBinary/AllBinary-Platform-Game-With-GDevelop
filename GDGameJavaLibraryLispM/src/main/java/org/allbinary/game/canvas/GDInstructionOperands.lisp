;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Resolve operands against the selected instance and the generated scene and game globals. 
(defclass GDInstructionOperands (JObject)
  ((f_scene :initform nil)
   (f_game :initform nil)
   (f_state :initform nil)
   (f_variables :initform nil)
   (f_util :initform nil)
   (f_arguments :initform nil)
   (f_selection :initform nil)
   (f_other :initform nil)
   (f_context :initform nil)
   (f_selected :initform 0)
   (f_nearestNode :initform 0)
   (f_instanceFilters :initform nil)
   (f_pointerSource :initform nil)
   (f_pointerSelection :initform nil)
   (f_countLayers :initform nil)
   (f_positionFilters :initform nil)
   (f_pointOffsetX :initform 0)
   (f_pointOffsetY :initform 0)))

(defclass GDInstructionOperands_PositionFilter (JObject)
  ((f_target :initform nil)
   (f_horizontal :initform nil)
   (f_op :initform nil)
   (f_threshold :initform nil)
   (f_inverted :initform nil)))

        
(defun GDInstructionOperands_PositionFilter.jnew_5 (_target _horizontal _op _threshold _inverted)
  (declare (ignorable _target _horizontal _op _threshold _inverted))
  (let ((this (make-instance 'GDInstructionOperands_PositionFilter)))
    (JR.rememberOuter this)
    (GDInstructionOperands_PositionFilter.jinit_5 this _target _horizontal _op _threshold _inverted)
    this))

(defun GDInstructionOperands_PositionFilter.jinit_5 (this _target _horizontal _op _threshold _inverted)
  (declare (ignorable this _target _horizontal _op _threshold _inverted))
        
        
        
        
        
  (let ()
    (block jreturn
            (setf (JR.lexicalField this 'f_target) _target)
            (setf (JR.lexicalField this 'f_horizontal) _horizontal)
            (setf (JR.lexicalField this 'f_op) _op)
            (setf (JR.lexicalField this 'f_threshold) _threshold)
            (setf (JR.lexicalField this 'f_inverted) _inverted)))
  this)


(defvar GDInstructionOperands.jcell_RANKS_PER_SUIT :jnone)
(defun GDInstructionOperands.jstatic_RANKS_PER_SUIT ()
  (when (eq GDInstructionOperands.jcell_RANKS_PER_SUIT :jnone) (setf GDInstructionOperands.jcell_RANKS_PER_SUIT 13))
  GDInstructionOperands.jcell_RANKS_PER_SUIT)
(defun (setf GDInstructionOperands.jstatic_RANKS_PER_SUIT) (value) (setf GDInstructionOperands.jcell_RANKS_PER_SUIT value))

(defvar GDInstructionOperands.jcell_SUITS :jnone)
(defun GDInstructionOperands.jstatic_SUITS ()
  (when (eq GDInstructionOperands.jcell_SUITS :jnone) (setf GDInstructionOperands.jcell_SUITS 4))
  GDInstructionOperands.jcell_SUITS)
(defun (setf GDInstructionOperands.jstatic_SUITS) (value) (setf GDInstructionOperands.jcell_SUITS value))

(defvar GDInstructionOperands.jcell_GRID_NEIGHBORS :jnone)
(defun GDInstructionOperands.jstatic_GRID_NEIGHBORS ()
  (when (eq GDInstructionOperands.jcell_GRID_NEIGHBORS :jnone) (setf GDInstructionOperands.jcell_GRID_NEIGHBORS "__Minesweeper.Neighbors"))
  GDInstructionOperands.jcell_GRID_NEIGHBORS)
(defun (setf GDInstructionOperands.jstatic_GRID_NEIGHBORS) (value) (setf GDInstructionOperands.jcell_GRID_NEIGHBORS value))

(defvar GDInstructionOperands.jcell_NO_FILTERS :jnone)
(defun GDInstructionOperands.jstatic_NO_FILTERS ()
  (when (eq GDInstructionOperands.jcell_NO_FILTERS :jnone) (setf GDInstructionOperands.jcell_NO_FILTERS (JR.tagArray "I" (JR.newArray 0 0))))
  GDInstructionOperands.jcell_NO_FILTERS)
(defun (setf GDInstructionOperands.jstatic_NO_FILTERS) (value) (setf GDInstructionOperands.jcell_NO_FILTERS value))

    
(defun GDInstructionOperands.jm_cardColor_1 (_id)
  (declare (ignorable _id))
  (let ()
    (block jreturn
        (return-from jreturn (if (<= _id (coerce (JR.i32 (- (JR.i32 (* 2 (GDInstructionOperands.jstatic_RANKS_PER_SUIT))) 1)) 'double-float)) "Red" "Black")))))

    
(unless (fboundp 'jm_cardId_2) (defgeneric jm_cardId_2 (this p1 p2)))
(defmethod jm_cardId_2 ((this GDInstructionOperands) _layer _behavior)
  (declare (ignorable this _layer _behavior))
  (let (_path)
  (declare (ignorable _path))
    (block jreturn
        (setf _path (JR.concat (JR.concat "__behavior." _behavior) ".CardId"))
        (if (not (jm_has_2 (JR.lexicalField this 'f_variables) (slot-value _layer 'f_gdObject) _path))
            (progn
            (return-from jreturn 0.0d0)))
        (return-from jreturn (jm_numericVariable_2 this (slot-value _layer 'f_gdObject) _path)))))

    
(unless (fboundp 'jm_setCardId_3) (defgeneric jm_setCardId_3 (this p1 p2 p3)))
(defmethod jm_setCardId_3 ((this GDInstructionOperands) _layer _behavior _id)
  (declare (ignorable this _layer _behavior _id))
  (let ()
    (block jreturn
        (jm_set_3 (JR.lexicalField this 'f_variables) (slot-value _layer 'f_gdObject) (JR.concat (JR.concat "__behavior." _behavior) ".CardId") _id))))

    
(defun GDInstructionOperands.jm_cardNumber_2 (_id _member)
  (declare (ignorable _id _member))
  (let ()
    (block jreturn
        (if (equal "Value" _member)
            (progn
            (return-from jreturn (rem _id (coerce (GDInstructionOperands.jstatic_RANKS_PER_SUIT) 'double-float)))))
        (if (equal "SuiteId" _member)
            (progn
            (return-from jreturn (ffloor (/ _id (coerce (GDInstructionOperands.jstatic_RANKS_PER_SUIT) 'double-float))))))
        (if (equal "Id" _member)
            (progn
            (return-from jreturn _id)))
        (JR.throw (JR.newException "IllegalArgumentException" (JR.concat "Unknown card property " _member))))))

    
(unless (fboundp 'jm_checkCard_4) (defgeneric jm_checkCard_4 (this p1 p2 p3 p4)))
(defmethod jm_checkCard_4 ((this GDInstructionOperands) _layer _type _behavior _expression)
  (declare (ignorable this _layer _type _behavior _expression))
  (let (_id)
  (declare (ignorable _id))
    (block jreturn
        (setf _id (jm_cardId_2 this _layer _behavior))
        (if (JR.endsWith _type "::CheckColor")
            (progn
            (return-from jreturn (jm_equals_1 (GDInstructionOperands.jm_cardColor_1 _id) (jm_text_1 this _expression)))))
        (return-from jreturn (eq (GDInstructionOperands.jm_cardNumber_2 _id (JR.substring _type (JR.i32 (+ (JR.lastIndexOf _type "::Check") 7)))) (jm_number_1 this _expression))))))

    
(unless (fboundp 'jm_sourceLayer_1) (defgeneric jm_sourceLayer_1 (this p1)))
(defmethod jm_sourceLayer_1 ((this GDInstructionOperands) _candidates)
  (declare (ignorable this _candidates))
  (let (_candidate _nearest)
  (declare (ignorable _candidate _nearest))
    (block jreturn
        (if (JR.lexicalField this 'f_pointerSource)
            (progn
            (let* ((jitems _candidates) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_candidate (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                    (block jcontinue
                (if (jm_overPointer_3 (JR.lexicalField this 'f_state) _candidate (jm_MouseX_0 (JR.lexicalField this 'f_util)) (jm_MouseY_0 (JR.lexicalField this 'f_util)))
                    (progn
                    (return-from jreturn _candidate))))))))))
        (if (and (>= (JR.lexicalField this 'f_nearestNode) 0) (jm_containsKey_1 (slot-value (JR.lexicalField this 'f_state) 'f_nearestByNode) (JR.lexicalField this 'f_nearestNode)))
            (progn
            (setf _nearest (jm_get_1 (slot-value (JR.lexicalField this 'f_state) 'f_nearestByNode) (JR.lexicalField this 'f_nearestNode)))
            (if (jm_contains_1 _candidates _nearest)
                (progn
                (return-from jreturn _nearest)))))
        (if (and (< (JR.lexicalField this 'f_selected) (jm_size_0 (JR.lexicalField this 'f_selection))) (jm_contains_1 _candidates (jm_get_1 (JR.lexicalField this 'f_selection) (JR.lexicalField this 'f_selected))))
            (progn
            (return-from jreturn (jm_get_1 (JR.lexicalField this 'f_selection) (JR.lexicalField this 'f_selected)))))
        (let* ((jitems (JR.lexicalField this 'f_context)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_candidate (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (and (not (null _candidate)) (jm_contains_1 _candidates _candidate))
                (progn
                (return-from jreturn _candidate))))))))
        (return-from jreturn (jm_get_1 _candidates 0)))))

    
(unless (fboundp 'jm_addPositionFilter_5) (defgeneric jm_addPositionFilter_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_addPositionFilter_5 ((this GDInstructionOperands) _target _horizontal _op _threshold _inverted)
  (declare (ignorable this _target _horizontal _op _threshold _inverted))
  (let ()
    (block jreturn
        (jm_add_1 (JR.lexicalField this 'f_positionFilters) (let ((*JR.enclosingInstance* this)) (GDInstructionOperands_PositionFilter.jnew_5 _target _horizontal _op _threshold _inverted))))))

    
(unless (fboundp 'jm_pickedCount_2) (defgeneric jm_pickedCount_2 (this p1 p2)))
(defmethod jm_pickedCount_2 ((this GDInstructionOperands) _target _candidates)
  (declare (ignorable this _target _candidates))
  (let (_count _picked _position _filter _candidate)
  (declare (ignorable _count _picked _position _filter _candidate))
    (block jreturn
        (if (jm_isEmpty_0 (JR.lexicalField this 'f_positionFilters))
            (progn
            (return-from jreturn (jm_size_0 _candidates))))
        (setf _count 0)
        (let* ((jitems _candidates) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_candidate (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (setf _picked t)
            (let* ((jitems (JR.lexicalField this 'f_positionFilters)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_filter (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                    (block jcontinue
                (if (jm_equals_1 (slot-value _filter 'f_target) _target)
                    (progn
                    (setf _position (coerce (if (slot-value _filter 'f_horizontal) (jm_X_0 (slot-value _candidate 'f_gdObject)) (jm_Y_0 (slot-value _candidate 'f_gdObject))) 'double-float))
                    (if (eq (slot-value _filter 'f_inverted) (GDInstructionOperands.jm_compare_3 _position (slot-value _filter 'f_op) (jm_number_1 this (slot-value _filter 'f_threshold))))
                        (progn
                        (setf _picked nil)
                        (return-from jbreak))))))))))
            (if _picked
                (progn
                (setf _count (JR.i32 (+ _count 1))))))))))
        (return-from jreturn _count))))

    
(unless (fboundp 'jm_countInstances_2) (defgeneric jm_countInstances_2 (this p1 p2)))
(defmethod jm_countInstances_2 ((this GDInstructionOperands) _target _picked)
  (declare (ignorable this _target _picked))
  (let ()
    (block jreturn
        (if _picked
            (progn
            (jm_collect_2 this _target (JR.lexicalField this 'f_countLayers)))
            (progn
            (jm_collectScene_2 this _target (JR.lexicalField this 'f_countLayers))))
        (return-from jreturn (if _picked (jm_pickedCount_2 this _target (JR.lexicalField this 'f_countLayers)) (jm_size_0 (JR.lexicalField this 'f_countLayers)))))))

    
(defun GDInstructionOperands.jnew_2 (_scene _game)
  (declare (ignorable _scene _game))
  (let ((this (make-instance 'GDInstructionOperands)))
    (GDInstructionOperands.jinit_2 this _scene _game)
    this))

(defun GDInstructionOperands.jinit_2 (this _scene _game)
  (declare (ignorable this _scene _game))
    
    
    
    
    (setf (slot-value this 'f_util) (GDUtil.jm_getInstance_0))
    (setf (slot-value this 'f_arguments) (HashMap.jnew_0))
    (setf (slot-value this 'f_selection) (ArrayList.jnew_0))
    (setf (slot-value this 'f_other) (ArrayList.jnew_0))
    (setf (slot-value this 'f_context) (JR.newArray nil 0))
    
    (setf (slot-value this 'f_nearestNode) (JR.i32 (- 1)))
    (setf (slot-value this 'f_instanceFilters) (GDInstructionOperands.jstatic_NO_FILTERS))
    
    (setf (slot-value this 'f_pointerSelection) "")
    (setf (slot-value this 'f_countLayers) (ArrayList.jnew_0))
    (setf (slot-value this 'f_positionFilters) (ArrayList.jnew_0))
    
    
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_scene) _scene)
        (setf (JR.lexicalField this 'f_game) _game)
        (setf (JR.lexicalField this 'f_state) (slot-value _scene 'f_instructions))
        (setf (JR.lexicalField this 'f_variables) (slot-value (JR.lexicalField this 'f_state) 'f_variables))))
  this)

    
(unless (fboundp 'jm_collect_2) (defgeneric jm_collect_2 (this p1 p2)))
(defmethod jm_collect_2 ((this GDInstructionOperands) _name _list)
  (declare (ignorable this _name _list))
  (let (_n _node)
  (declare (ignorable _n _node))
    (block jreturn
        (jm_collectScene_2 this _name _list)
        (if (and (not (= (length (JR.lexicalField this 'f_pointerSelection)) 0)) (equal (JR.lexicalField this 'f_pointerSelection) _name))
            (progn
            (progn
                (setf _n (JR.i32 (- (jm_size_0 _list) 1)))
                (block jbreak (loop while (>= _n 0) do
                    (block jcontinue
                (if (not (jm_overPointer_3 (JR.lexicalField this 'f_state) (jm_get_1 _list _n) (jm_MouseX_0 (JR.lexicalField this 'f_util)) (jm_MouseY_0 (JR.lexicalField this 'f_util))))
                    (progn
                    (jm_remove_1 _list _n))))
                    (setf _n (JR.i32 (- _n 1))))))))
        (let* ((jitems (JR.lexicalField this 'f_instanceFilters)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_node (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (jm_restrict_1 (jm_picks_1 (JR.lexicalField this 'f_state) _node) _list)))))))))

    
(unless (fboundp 'jm_copyGridFields_3) (defgeneric jm_copyGridFields_3 (this p1 p2 p3)))
(defmethod jm_copyGridFields_3 ((this GDInstructionOperands) _source _target _fields)
  (declare (ignorable this _source _target _fields))
  (let (_path _value _field)
  (declare (ignorable _path _value _field))
    (block jreturn
        (if (or (or (or (null _source) (null _target)) (jm_isDestroyed_0 _source)) (jm_isDestroyed_0 _target))
            (progn
            (return-from jreturn nil)))
        (let* ((jitems _fields) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_field (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (not (jm_equals_1 (slot-value (slot-value _source 'f_gdObject) 'f_name) (aref _field 0)))
                (progn
                (return-from jcontinue)))
            (setf _path (aref _field 1))
            (setf _value (if (jm_has_2 (JR.lexicalField this 'f_variables) (slot-value _source 'f_gdObject) _path) (jm_get_2 (JR.lexicalField this 'f_variables) (slot-value _source 'f_gdObject) _path) (aref _field 2)))
            (jm_set_3 (JR.lexicalField this 'f_variables) (slot-value _target 'f_gdObject) _path _value))))))
        (return-from jreturn t))))

    
(unless (fboundp 'jm_collectScene_2) (defgeneric jm_collectScene_2 (this p1 p2)))
(defmethod jm_collectScene_2 ((this GDInstructionOperands) _name _list)
  (declare (ignorable this _name _list))
  (let (_picked)
  (declare (ignorable _picked))
    (block jreturn
        (jm_clear_0 _list)
        (if (jm_containsKey_1 (slot-value (JR.lexicalField this 'f_state) 'f_releasedGroups) _name)
            (progn
            (setf _picked (jm_get_1 (slot-value (JR.lexicalField this 'f_state) 'f_releasedGroups) _name))
            (if (not (jm_isDestroyed_0 _picked))
                (progn
                (jm_add_1 _list _picked)))
            (return-from jreturn)))
        (jm_collect_3 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_scene) _name _list)
        (if (jm_isEmpty_0 _list)
            (progn
            (jm_collect_3 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_game) _name _list))))))

    
(unless (fboundp 'jm_owner_1) (defgeneric jm_owner_1 (this p1)))
(defmethod jm_owner_1 ((this GDInstructionOperands) _path)
  (declare (ignorable this _path))
  (let (_dot _bracket _end _root)
  (declare (ignorable _dot _bracket _end _root))
    (block jreturn
        (setf _dot (JR.indexOf _path (char-code #\.)))
        (setf _bracket (JR.indexOf _path (char-code #\[)))
        (setf _end (if (< _bracket 0) _dot (if (< _dot 0) _bracket (min _dot _bracket))))
        (setf _root (if (< _end 0) _path (JR.substring _path 0 _end)))
        (if (and (not (jm_has_2 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_scene) _root)) (jm_has_2 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_game) _root))
            (progn
            (return-from jreturn (JR.lexicalField this 'f_game))))
        (return-from jreturn (JR.lexicalField this 'f_scene)))))

    
(defun GDInstructionOperands.jm_unquote_1 (_value)
  (declare (ignorable _value))
  (let (_literal _text _ch _escaped _i)
  (declare (ignorable _literal _text _ch _escaped _i))
    (block jreturn
        (if (and (and (>= (length _value) 2) (JR.startsWith _value (JR.unescape "\\\""))) (JR.endsWith _value (JR.unescape "\\\"")))
            (progn
            (setf _literal (JR.substring _value 1 (JR.i32 (- (length _value) 1))))
            (if (< (JR.indexOf _literal 92) 0)
                (progn
                (return-from jreturn _literal)))
            (setf _text (StringBuilder.jnew_0))
            (progn
                (setf _i 0)
                (block jbreak (loop while (< _i (length _literal)) do
                    (block jcontinue
                (setf _ch (JR.charAt _literal _i))
                (if (and (= _ch 92) (< (JR.i32 (+ _i 1)) (length _literal)))
                    (progn
                    (setf _escaped (JR.charAt _literal (setf _i (JR.i32 (+ _i 1)))))
                    (if (and (/= _escaped 92) (/= _escaped (char-code #\")))
                        (progn
                        (jm_append_1 _text (code-char (logand #xffff 92)))))
                    (jm_append_1 _text (code-char (logand #xffff _escaped))))
                    (progn
                    (jm_append_1 _text (code-char (logand #xffff _ch))))))
                    (setf _i (JR.i32 (+ _i 1))))))
            (return-from jreturn (jm_toString_0 _text))))
        (return-from jreturn _value))))

    
(defun GDInstructionOperands.jm_compare_3 (_left _op _right)
  (declare (ignorable _left _op _right))
  (let ()
    (block jreturn
        (let ((jswitch _op))
            (cond
                ((or (equal jswitch "=") (equal jswitch "=="))
                (return-from jreturn (= _left _right)))
                ((or (equal jswitch "!=") (equal jswitch "<>"))
                (return-from jreturn (/= _left _right)))
                ((or (equal jswitch "<"))
                (return-from jreturn (< _left _right)))
                ((or (equal jswitch "<="))
                (return-from jreturn (<= _left _right)))
                ((or (equal jswitch ">"))
                (return-from jreturn (> _left _right)))
                ((or (equal jswitch ">="))
                (return-from jreturn (>= _left _right)))
                (t
                (JR.throw (JR.newException "IllegalArgumentException" (JR.concat "Comparison " _op)))))))))

    
(unless (fboundp 'jm_expressionProperty_2) (defgeneric jm_expressionProperty_2 (this p1 p2)))
(defmethod jm_expressionProperty_2 ((this GDInstructionOperands) _anyType _name)
  (declare (ignorable this _anyType _name))
  (let ()
    (block jreturn
        (return-from jreturn (GDInstructionOperands.jm_property_2 _anyType _name)))))

    
(defun GDInstructionOperands.jm_halfExtent_2 (_anyType _horizontal)
  (declare (ignorable _anyType _horizontal))
  (let (_width _height _angle _radians)
  (declare (ignorable _width _height _angle _radians))
    (block jreturn
        (setf _width (coerce (if _horizontal (slot-value _anyType 'f_width) (slot-value _anyType 'f_height)) 'double-float))
        (setf _height (coerce (if _horizontal (slot-value _anyType 'f_height) (slot-value _anyType 'f_width)) 'double-float))
        (setf _angle (rem (JR.i32 (jm_Angle_0 _anyType)) 180))
        (if (= _angle 0)
            (progn
            (return-from jreturn (* _width 0.5d0))))
        (if (eq (abs _angle) 90)
            (progn
            (return-from jreturn (* _height 0.5d0))))
        (setf _radians (JR.toRadians _angle))
        (return-from jreturn (* (JR.i32 (+ (* (abs (cos _radians)) _width) (* (abs (sin _radians)) _height))) 0.5d0)))))

    
(defun GDInstructionOperands.jm_edgeCoordinate_2 (_layer _side)
  (declare (ignorable _layer _side))
  (let (_horizontal)
  (declare (ignorable _horizontal))
    (block jreturn
        (setf _horizontal (or (equal "BoundingBoxLeft" _side) (equal "BoundingBoxRight" _side)))
        (return-from jreturn (JR.i32 (- (GDInstructionOperands.jm_property_2 (slot-value _layer 'f_gdObject) _side) (if _horizontal (jm_spriteOriginX_0 _layer) (jm_spriteOriginY_0 _layer))))))))

    
(defun GDInstructionOperands.jm_movingCenter_2 (_layer _horizontal)
  (declare (ignorable _layer _horizontal))
  (let (_origin)
  (declare (ignorable _origin))
    (block jreturn
        (setf _origin (if _horizontal (jm_spriteOriginX_0 _layer) (jm_spriteOriginY_0 _layer)))
        (if (= _origin 0)
            (progn
            (return-from jreturn (GDInstructionOperands.jm_property_2 (slot-value _layer 'f_gdObject) (if _horizontal "BoundingBoxCenterX" "BoundingBoxCenterY")))))
        (return-from jreturn (JR.i32 (- (if _horizontal (JR.i32 (+ (jm_X_0 (slot-value _layer 'f_gdObject)) (* (slot-value (slot-value _layer 'f_gdObject) 'f_width) 0.5d0))) (JR.i32 (+ (jm_Y_0 (slot-value _layer 'f_gdObject)) (* (slot-value (slot-value _layer 'f_gdObject) 'f_height) 0.5d0)))) _origin))))))

    
(defun GDInstructionOperands.jm_distanceToClosestEdge_2 (_center _moving)
  (declare (ignorable _center _moving))
  (let (_x _y _left _right _top _bottom)
  (declare (ignorable _x _y _left _right _top _bottom))
    (block jreturn
        (setf _x (GDInstructionOperands.jm_movingCenter_2 _moving t))
        (setf _y (GDInstructionOperands.jm_movingCenter_2 _moving nil))
        (setf _left (GDInstructionOperands.jm_edgeCoordinate_2 _center "BoundingBoxLeft"))
        (setf _right (GDInstructionOperands.jm_edgeCoordinate_2 _center "BoundingBoxRight"))
        (setf _top (GDInstructionOperands.jm_edgeCoordinate_2 _center "BoundingBoxTop"))
        (setf _bottom (GDInstructionOperands.jm_edgeCoordinate_2 _center "BoundingBoxBottom"))
        (if (and (and (and (>= _x _left) (<= _x _right)) (>= _y _top)) (<= _y _bottom))
            (progn
            (return-from jreturn (min (min (- _x _left) (- _right _x)) (min (- _y _top) (- _bottom _y))))))
        (return-from jreturn (JR.hypot (- _x (max _left (min _right _x))) (- _y (max _top (min _bottom _y))))))))

    
(unless (fboundp 'jm_rectangleObjects_1) (defgeneric jm_rectangleObjects_1 (this p1)))
(defmethod jm_rectangleObjects_1 ((this GDInstructionOperands) _name)
  (declare (ignorable this _name))
  (let ()
    (block jreturn
        (if (typep (jm_get_1 (JR.lexicalField this 'f_arguments) _name) 'GDGameLayer)
            (progn
            (jm_clear_0 (JR.lexicalField this 'f_other))
            (jm_add_1 (JR.lexicalField this 'f_other) (jm_get_1 (JR.lexicalField this 'f_arguments) _name)))
            (progn
            (jm_collect_2 this _name (JR.lexicalField this 'f_other)))))))

    
(defun GDInstructionOperands.jm_property_2 (_anyType _name)
  (declare (ignorable _anyType _name))
  (let ()
    (block jreturn
        (let ((jswitch _name))
            (cond
                ((or (equal jswitch "Opacity"))
                (return-from jreturn (coerce (slot-value _anyType 'f_opacity) 'double-float)))
                ((or (equal jswitch "CurrentTime"))
                (return-from jreturn (jm_time_0 (slot-value _anyType 'f_video))))
                ((or (equal jswitch "Duration"))
                (return-from jreturn (jm_duration_0 (slot-value _anyType 'f_video))))
                ((or (equal jswitch "Volume"))
                (return-from jreturn (jm_volume_0 (slot-value _anyType 'f_video))))
                ((or (equal jswitch "PlaybackSpeed"))
                (return-from jreturn 1.0d0))
                ((or (equal jswitch "Width"))
                (return-from jreturn (coerce (slot-value _anyType 'f_width) 'double-float)))
                ((or (equal jswitch "Height"))
                (return-from jreturn (coerce (slot-value _anyType 'f_height) 'double-float)))
                ((or (equal jswitch "X"))
                (return-from jreturn (coerce (jm_X_0 _anyType) 'double-float)))
                ((or (equal jswitch "Y"))
                (return-from jreturn (coerce (jm_Y_0 _anyType) 'double-float)))
                ((or (equal jswitch "BoundingBoxLeft"))
                (return-from jreturn (- (+ (coerce (jm_X_0 _anyType) 'double-float) (* (coerce (slot-value _anyType 'f_width) 'double-float) 0.5d0)) (GDInstructionOperands.jm_halfExtent_2 _anyType t))))
                ((or (equal jswitch "BoundingBoxTop"))
                (return-from jreturn (- (+ (coerce (jm_Y_0 _anyType) 'double-float) (* (coerce (slot-value _anyType 'f_height) 'double-float) 0.5d0)) (GDInstructionOperands.jm_halfExtent_2 _anyType nil))))
                ((or (equal jswitch "CenterX") (equal jswitch "BoundingBoxCenterX"))
                (return-from jreturn (+ (coerce (jm_X_0 _anyType) 'double-float) (* (coerce (slot-value _anyType 'f_width) 'double-float) (- 0.5d0 (slot-value _anyType 'f_maskAnchorX))))))
                ((or (equal jswitch "CenterY") (equal jswitch "BoundingBoxCenterY"))
                (return-from jreturn (+ (coerce (jm_Y_0 _anyType) 'double-float) (* (coerce (slot-value _anyType 'f_height) 'double-float) (- 0.5d0 (slot-value _anyType 'f_maskAnchorY))))))
                ((or (equal jswitch "BoundingBoxRight"))
                (return-from jreturn (+ (+ (coerce (jm_X_0 _anyType) 'double-float) (* (coerce (slot-value _anyType 'f_width) 'double-float) 0.5d0)) (GDInstructionOperands.jm_halfExtent_2 _anyType t))))
                ((or (equal jswitch "BoundingBoxBottom"))
                (return-from jreturn (+ (+ (coerce (jm_Y_0 _anyType) 'double-float) (* (coerce (slot-value _anyType 'f_height) 'double-float) 0.5d0)) (GDInstructionOperands.jm_halfExtent_2 _anyType nil))))
                ((or (equal jswitch "Animation"))
                (return-from jreturn (coerce (slot-value _anyType 'f_animation) 'double-float)))
                ((or (equal jswitch "AnimationSpeedScale"))
                (return-from jreturn (coerce (slot-value _anyType 'f_timeScale) 'double-float)))
                ((or (equal jswitch "SpineObject::Animation") (equal jswitch "SpineObject::SpineObject::Animation"))
                (return-from jreturn (coerce (slot-value _anyType 'f_animationMixingDuration) 'double-float)))
                ((or (equal jswitch "ZOrder"))
                (return-from jreturn (coerce (JR.i32 (- (slot-value _anyType 'f_zOrder) (slot-value _anyType 'f_placementDepthBase))) 'double-float)))
                ((or (equal jswitch "Direction"))
                (return-from jreturn (coerce (jm_directionOrAngle_0 _anyType) 'double-float)))
                ((or (equal jswitch "ScaleX"))
                (return-from jreturn (coerce (slot-value _anyType 'f_scaleX) 'double-float)))
                ((or (equal jswitch "ScaleY"))
                (return-from jreturn (coerce (slot-value _anyType 'f_scaleY) 'double-float)))
                ((or (equal jswitch "Angle"))
                (return-from jreturn (coerce (jm_Angle_0 _anyType) 'double-float)))
                (t
                (JR.throw (JR.newException "IllegalArgumentException" (JR.concat "Object property " _name)))))))))

    
(defun GDInstructionOperands.jm_operator_2 (_expression _operators)
  (declare (ignorable _expression _operators))
  (let (_depth _last _quoted _ch _previous _i)
  (declare (ignorable _depth _last _quoted _ch _previous _i))
    (block jreturn
        (setf _depth 0)
        (setf _last (JR.i32 (- 1)))
        (setf _quoted nil)
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (length _expression)) do
                (block jcontinue
            (setf _ch (JR.charAt _expression _i))
            (if (and _quoted (= _ch 92))
                (progn
                (setf _i (JR.i32 (+ _i 1)))
                (return-from jcontinue)))
            (if (= _ch (char-code #\"))
                (progn
                (setf _quoted (not _quoted))))
            (if _quoted
                (progn
                (return-from jcontinue)))
            (if (or (= _ch (char-code #\()) (= _ch (char-code #\[)))
                (progn
                (setf _depth (JR.i32 (+ _depth 1)))))
            (if (or (= _ch (char-code #\))) (= _ch (char-code #\])))
                (progn
                (setf _depth (JR.i32 (- _depth 1)))))
            (if (< _depth 0)
                (progn
                (JR.throw (JR.newException "IllegalArgumentException" (JR.concat "Unbalanced expression " _expression)))))
            (if (and (= _depth 0) (>= (JR.indexOf _operators _ch) 0))
                (progn
                (setf _previous (JR.i32 (- _i 1)))
                (block jbreak (loop while (and (>= _previous 0) (Character.jm_isWhitespace_1 (JR.charAt _expression _previous))) do
                        (block jcontinue
                    (setf _previous (JR.i32 (- _previous 1))))))
                (if (or (< _previous 0) (>= (JR.indexOf "+-*/(" (JR.charAt _expression _previous)) 0))
                    (progn
                    (return-from jcontinue)))
                (if (and (and (and (> _previous 0) (>= (JR.indexOf "eE" (JR.charAt _expression _previous)) 0)) (Character.jm_isDigit_1 (JR.charAt _expression (JR.i32 (- _previous 1))))) (or (= _ch (char-code #\+)) (= _ch (char-code #\-))))
                    (progn
                    (return-from jcontinue)))
                (setf _last _i))))
                (setf _i (JR.i32 (+ _i 1))))))
        (if (or (/= _depth 0) _quoted)
            (progn
            (JR.throw (JR.newException "IllegalArgumentException" (JR.concat "Unbalanced expression " _expression)))))
        (return-from jreturn _last))))

    
(defun GDInstructionOperands.jm_term_1 (_value)
  (declare (ignorable _value))
  (let (_term)
  (declare (ignorable _term))
    (block jreturn
        (setf _term (JR.trim _value))
        (if (JR.startsWith _term "this.gdUtil.")
            (progn
            (return-from jreturn (JR.substring _term (length "this.gdUtil.")))))
        (if (JR.startsWith _term "gdUtil.")
            (progn
            (return-from jreturn (JR.substring _term (length "gdUtil.")))))
        (return-from jreturn _term))))

    
(defun GDInstructionOperands.jm_path_1 (_value)
  (declare (ignorable _value))
  (let (_name)
  (declare (ignorable _name))
    (block jreturn
        (setf _name (JR.trim _value))
        (if (JR.startsWith _name "this.globals.")
            (progn
            (return-from jreturn (JR.substring _name (length "this.globals.")))))
        (if (JR.startsWith _name "this.gameGlobals.")
            (progn
            (return-from jreturn (JR.substring _name (length "this.gameGlobals.")))))
        (if (JR.startsWith _name "globals.")
            (progn
            (return-from jreturn (JR.substring _name (length "globals.")))))
        (if (JR.startsWith _name "gameGlobals.")
            (progn
            (return-from jreturn (JR.substring _name (length "gameGlobals.")))))
        (if (JR.startsWith _name "this.")
            (progn
            (return-from jreturn (JR.substring _name (length "this.")))))
        (return-from jreturn _name))))

    
(unless (fboundp 'jm_scope_1) (defgeneric jm_scope_1 (this p1)))
(defmethod jm_scope_1 ((this GDInstructionOperands) _expression)
  (declare (ignorable this _expression))
  (let ()
    (block jreturn
        (if (or (JR.startsWith _expression "this.gameGlobals.") (JR.startsWith _expression "gameGlobals."))
            (progn
            (return-from jreturn (JR.lexicalField this 'f_game))))
        (if (or (JR.startsWith _expression "this.") (JR.startsWith _expression "globals."))
            (progn
            (return-from jreturn (JR.lexicalField this 'f_scene))))
        (return-from jreturn (jm_owner_1 this _expression)))))

    
(defun GDInstructionOperands.jm_stringValue_1 (_value)
  (declare (ignorable _value))
  (let (_number)
  (declare (ignorable _number))
    (block jreturn
        (if (numberp _value)
            (progn
            (setf _number _value)
            (if (= (jm_doubleValue_0 _number) (coerce (jm_longValue_0 _number) 'double-float))
                (progn
                (return-from jreturn (JR.str (jm_longValue_0 _number)))))))
        (return-from jreturn (JR.str _value)))))

    
(unless (fboundp 'jm_variableText_2) (defgeneric jm_variableText_2 (this p1 p2)))
(defmethod jm_variableText_2 ((this GDInstructionOperands) _owner _path)
  (declare (ignorable this _owner _path))
  (let (_open _base _array _index)
  (declare (ignorable _open _base _array _index))
    (block jreturn
        (setf _open (JR.indexOf _path (char-code #\[)))
        (if (and (and (> _open 0) (JR.endsWith _path "]")) (not (JR.contains _path "][")))
            (progn
            (setf _base (JR.substring _path 0 _open))
            (if (jm_has_2 (JR.lexicalField this 'f_variables) _owner _base)
                (progn
                (setf _array (jm_get_2 (JR.lexicalField this 'f_variables) _owner _base))
                (if (jm_isArray_0 (JR.className _array))
                    (progn
                    (setf _index (JR.i32 (jm_number_1 this (JR.substring _path (JR.i32 (+ _open 1)) (JR.i32 (- (length _path) 1))))))
                    (if (or (< _index 0) (>= _index (Array.jm_getLength_1 _array)))
                        (progn
                        (return-from jreturn "")))
                    (return-from jreturn (GDInstructionOperands.jm_stringValue_1 (Array.jm_get_2 _array _index)))))))))
        (if (not (jm_has_2 (JR.lexicalField this 'f_variables) _owner _path))
            (progn
            (return-from jreturn "")))
        (return-from jreturn (GDInstructionOperands.jm_stringValue_1 (jm_get_2 (JR.lexicalField this 'f_variables) _owner _path))))))

    
(defun GDInstructionOperands.jm_channel_4 (_hue _saturation _lightness _offset)
  (declare (ignorable _hue _saturation _lightness _offset))
  (let (_k _amplitude _factor)
  (declare (ignorable _k _amplitude _factor))
    (block jreturn
        (setf _k (rem (+ (coerce _offset 'double-float) (/ _hue 30.0d0)) 12.0d0))
        (setf _amplitude (* _saturation (min _lightness (- 1.0d0 _lightness))))
        (setf _factor (max (JR.i32 (- 1)) (min 1 (min (- _k 3.0d0) (- 9.0d0 _k)))))
        (return-from jreturn (JR.i32 (JR.round (* 255.0d0 (- _lightness (* _amplitude _factor)))))))))

    
(unless (fboundp 'jm_rgbMean_1) (defgeneric jm_rgbMean_1 (this p1)))
(defmethod jm_rgbMean_1 ((this GDInstructionOperands) _arguments)
  (declare (ignorable this _arguments))
  (let (_last _first _low _high _ratio _color _a _b _shift)
  (declare (ignorable _last _first _low _high _ratio _color _a _b _shift))
    (block jreturn
        (setf _last (GDInstructionOperands.jm_operator_2 _arguments ","))
        (setf _first (GDInstructionOperands.jm_operator_2 (JR.substring _arguments 0 _last) ","))
        (setf _low (GDRichText.jm_rgb_1 (jm_text_1 this (JR.substring _arguments 0 _first))))
        (setf _high (GDRichText.jm_rgb_1 (jm_text_1 this (JR.substring _arguments (JR.i32 (+ _first 1)) _last))))
        (setf _ratio (jm_number_1 this (JR.substring _arguments (JR.i32 (+ _last 1)))))
        (setf _color (StringBuilder.jnew_0))
        (progn
            (setf _shift 16)
            (block jbreak (loop while (>= _shift 0) do
                (block jcontinue
            (if (< _shift 16)
                (progn
                (jm_append_1 _color (code-char (logand #xffff (char-code #\;))))))
            (setf _a (logand (JR.urshift _low _shift) 255))
            (setf _b (logand (JR.urshift _high _shift) 255))
            (jm_append_1 _color (max 0 (min 255 (JR.i32 (JR.round (+ (coerce _a 'double-float) (* _ratio (coerce (JR.i32 (- _b _a)) 'double-float)))))))))
                (setf _shift (JR.i32 (- _shift 8))))))
        (return-from jreturn (jm_toString_0 _color)))))

    
(unless (fboundp 'jm_hslToRgb_1) (defgeneric jm_hslToRgb_1 (this p1)))
(defmethod jm_hslToRgb_1 ((this GDInstructionOperands) _arguments)
  (declare (ignorable this _arguments))
  (let (_last _first _hue _saturation _lightness)
  (declare (ignorable _last _first _hue _saturation _lightness))
    (block jreturn
        (setf _last (GDInstructionOperands.jm_operator_2 _arguments ","))
        (if (<= _last 0)
            (progn
            (JR.throw (JR.newException "IllegalArgumentException" "Expected HSL components"))))
        (setf _first (GDInstructionOperands.jm_operator_2 (JR.substring _arguments 0 _last) ","))
        (if (or (<= _first 0) (>= (GDInstructionOperands.jm_operator_2 (JR.substring _arguments 0 _first) ",") 0))
            (progn
            (JR.throw (JR.newException "IllegalArgumentException" "Expected three HSL components"))))
        (setf _hue (rem (+ (rem (jm_number_1 this (JR.substring _arguments 0 _first)) 360.0d0) 360.0d0) 360.0d0))
        (setf _saturation (JR.idiv (max 0 (min 100 (jm_number_1 this (JR.substring _arguments (JR.i32 (+ _first 1)) _last)))) 100))
        (setf _lightness (JR.idiv (max 0 (min 100 (jm_number_1 this (JR.substring _arguments (JR.i32 (+ _last 1)))))) 100))
        (return-from jreturn (JR.concat (JR.concat (JR.concat (JR.concat (JR.str (GDInstructionOperands.jm_channel_4 _hue _saturation _lightness 0)) ";") (JR.str (GDInstructionOperands.jm_channel_4 _hue _saturation _lightness 8))) ";") (JR.str (GDInstructionOperands.jm_channel_4 _hue _saturation _lightness 4)))))))

    
(unless (fboundp 'jm_cameraLayer_1) (defgeneric jm_cameraLayer_1 (this p1)))
(defmethod jm_cameraLayer_1 ((this GDInstructionOperands) _arguments)
  (declare (ignorable this _arguments))
  (let (_comma)
  (declare (ignorable _comma))
    (block jreturn
        (setf _comma (GDInstructionOperands.jm_operator_2 _arguments ","))
        (return-from jreturn (jm_text_1 this (if (< _comma 0) _arguments (JR.substring _arguments 0 _comma)))))))

    
(unless (fboundp 'jm_structurePath_1) (defgeneric jm_structurePath_1 (this p1)))
(defmethod jm_structurePath_1 ((this GDInstructionOperands) _raw)
  (declare (ignorable this _raw))
  (let (_path _result _start _open _end _identifier _base _arrayOwner)
  (declare (ignorable _path _result _start _open _end _identifier _base _arrayOwner))
    (block jreturn
        (setf _path (GDInstructionOperands.jm_path_1 _raw))
        (setf _result (StringBuilder.jnew_0))
        (setf _start 0)
        (setf _open (JR.indexOf _path (char-code #\[)))
        (block jbreak (loop while (>= _open 0) do
                (block jcontinue
            (setf _end (JR.indexOf _path (char-code #\]) _open))
            (if (= _end (JR.i32 (- 1)))
                (progn
                (return-from jreturn _path)))
            (setf _identifier (JR.substring _path (JR.i32 (+ _open 1)) _end))
            (setf _base (JR.substring _path 0 _open))
            (setf _arrayOwner (jm_owner_1 this _base))
            (if (and (and (= _start 0) (jm_has_2 (JR.lexicalField this 'f_variables) _arrayOwner _base)) (jm_isArray_0 (JR.className (jm_get_2 (JR.lexicalField this 'f_variables) _arrayOwner _base))))
                (progn
                (jm_append_1 (jm_append_1 (jm_append_1 _result _base) (char-code #\.)) (JR.i32 (jm_number_1 this _identifier))))
                (if (and (> (JR.indexOf _identifier (char-code #\.)) 0) (not (JR.startsWith _identifier (JR.unescape "\\\""))))
                (progn
                (jm_append_1 (jm_append_1 (jm_append_3 _result _path _start _open) (char-code #\.)) (jm_text_1 this _identifier)))
                (if (jm_containsKey_1 (JR.lexicalField this 'f_arguments) _identifier)
                (progn
                (jm_append_1 (jm_append_1 (jm_append_3 _result _path _start _open) (char-code #\.)) (jm_get_1 (JR.lexicalField this 'f_arguments) _identifier)))
                (if (or (JR.startsWith _identifier (JR.unescape "\\\"")) (JR.endsWith _identifier ")"))
                (progn
                (jm_append_1 (jm_append_1 (jm_append_3 _result _path _start _open) (char-code #\.)) (jm_text_1 this _identifier)))
                (progn
                (jm_append_1 (jm_append_1 (jm_append_3 _result _path _start _open) (char-code #\.)) _identifier))))))
            (setf _start (JR.i32 (+ _end 1)))
            (setf _open (JR.indexOf _path (char-code #\[) _start)))))
        (return-from jreturn (JR.toString (jm_append_1 _result (JR.substring _path _start)))))))

    
(unless (fboundp 'jm_objectText_2) (defgeneric jm_objectText_2 (this p1 p2)))
(defmethod jm_objectText_2 ((this GDInstructionOperands) _name _field)
  (declare (ignorable this _name _field))
  (let (_owner)
  (declare (ignorable _owner))
    (block jreturn
        (jm_collect_2 this _name (JR.lexicalField this 'f_other))
        (if (jm_isEmpty_0 (JR.lexicalField this 'f_other))
            (progn
            (return-from jreturn "")))
        (setf _owner (slot-value (jm_sourceLayer_1 this (JR.lexicalField this 'f_other)) 'f_gdObject))
        (return-from jreturn (if (jm_has_2 (JR.lexicalField this 'f_variables) _owner _field) (jm_variableText_2 this _owner _field) "")))))

    
(unless (fboundp 'jm_choose_1) (defgeneric jm_choose_1 (this p1)))
(defmethod jm_choose_1 ((this GDInstructionOperands) _argument)
  (declare (ignorable this _argument))
  (let (_choices)
  (declare (ignorable _choices))
    (block jreturn
        (setf _choices (JR.split (jm_text_1 this _argument) "," (JR.i32 (- 1))))
        (return-from jreturn (aref _choices (jm_Random_1 (JR.lexicalField this 'f_util) (JR.i32 (- (length _choices) 1))))))))

    
(defun GDInstructionOperands.jm_parseChoice_1 (_raw)
  (declare (ignorable _raw))
  (let (_value _index _start _digits _exp _after)
  (declare (ignorable _value _index _start _digits _exp _after))
    (block jreturn
        (setf _value (JR.trim _raw))
        (setf _index (if (or (JR.startsWith _value "+") (JR.startsWith _value "-")) 1 0))
        (setf _start _index)
        (block jbreak (loop while (and (and (< _index (length _value)) (>= (JR.charAt _value _index) (char-code #\0))) (<= (JR.charAt _value _index) (char-code #\9))) do
                (block jcontinue
            (setf _index (JR.i32 (+ _index 1))))))
        (setf _digits (JR.i32 (- _index _start)))
        (if (and (< _index (length _value)) (= (JR.charAt _value _index) (char-code #\.)))
            (progn
            (setf _index (JR.i32 (+ _index 1)))
            (block jbreak (loop while (and (and (< _index (length _value)) (>= (JR.charAt _value _index) (char-code #\0))) (<= (JR.charAt _value _index) (char-code #\9))) do
                    (block jcontinue
                (setf _index (JR.i32 (+ _index 1)))
                (setf _digits (JR.i32 (+ _digits 1))))))))
        (if (= _digits 0)
            (progn
            (return-from jreturn (Double.jstatic_NaN))))
        (if (and (< _index (length _value)) (or (= (JR.charAt _value _index) (char-code #\E)) (= (JR.charAt _value _index) (char-code #\e))))
            (progn
            (setf _exp (prog1 _index (setf _index (JR.i32 (+ _index 1)))))
            (if (and (< _index (length _value)) (or (= (JR.charAt _value _index) (char-code #\-)) (= (JR.charAt _value _index) (char-code #\+))))
                (progn
                (setf _index (JR.i32 (+ _index 1)))))
            (setf _after _index)
            (block jbreak (loop while (and (and (< _index (length _value)) (>= (JR.charAt _value _index) (char-code #\0))) (<= (JR.charAt _value _index) (char-code #\9))) do
                    (block jcontinue
                (setf _index (JR.i32 (+ _index 1))))))
            (if (= _index _after)
                (progn
                (setf _index _exp)))))
        (return-from jreturn (Double.jm_parseDouble_1 (JR.substring _value 0 _index))))))

    
(unless (fboundp 'jm_digits_2) (defgeneric jm_digits_2 (this p1 p2)))
(defmethod jm_digits_2 ((this GDInstructionOperands) _value _size)
  (declare (ignorable this _value _size))
  (let (_text)
  (declare (ignorable _text))
    (block jreturn
        (setf _text (JR.str _value))
        (return-from jreturn (if (< (length _text) _size) (JR.concat (JR.substring "000" 0 (JR.i32 (- _size (length _text)))) _text) _text)))))

    
(unless (fboundp 'jm_text_1) (defgeneric jm_text_1 (this p1)))
(defmethod jm_text_1 ((this GDInstructionOperands) _value)
  (declare (ignorable this _value))
  (let (_expression _plus _objectName _open _function _arg _operation _box _owner _shop _globalTextPath _comma _source _values _last _first _whole _find _replacement _found _end _split _original _begin _length _layoutComma _seconds _partial _millis _clock _anyType _animated _name _separator _data _property _arrayStart _bracket _close _index _field _childPath _childOwner _scope)
  (declare (ignorable _expression _plus _objectName _open _function _arg _operation _box _owner _shop _globalTextPath _comma _source _values _last _first _whole _find _replacement _found _end _split _original _begin _length _layoutComma _seconds _partial _millis _clock _anyType _animated _name _separator _data _property _arrayStart _bracket _close _index _field _childPath _childOwner _scope))
    (block jreturn
        (setf _expression (GDInstructionOperands.jm_term_1 _value))
        (if (or (= (length _expression) 0) (equal _expression "EMPTY_STRING"))
            (progn
            (return-from jreturn "")))
        (setf _plus (GDInstructionOperands.jm_operator_2 _expression "+"))
        (if (> _plus 0)
            (progn
            (return-from jreturn (JR.i32 (+ (jm_text_1 this (JR.substring _expression 0 _plus)) (jm_text_1 this (JR.substring _expression (JR.i32 (+ _plus 1)))))))))
        (if (JR.startsWith _expression (JR.unescape "\\\""))
            (progn
            (return-from jreturn (GDInstructionOperands.jm_unquote_1 _expression))))
        (if (JR.endsWith _expression ".ClickedButtonId()")
            (progn
            (setf _objectName (GDInstructionOperands.jm_path_1 (JR.substring _expression 0 (JR.indexOf _expression ".ClickedButtonId()"))))
            (return-from jreturn (jm_getOrDefault_2 (slot-value (JR.lexicalField this 'f_state) 'f_titleClicks) _objectName ""))))
        (setf _open (JR.indexOf _expression (char-code #\()))
        (if (and (>= _open 0) (JR.endsWith _expression ")"))
            (progn
            (setf _function (JR.substring _expression 0 _open))
            (setf _arg (JR.trim (JR.substring _expression (JR.i32 (+ _open 1)) (JR.i32 (- (length _expression) 1)))))
            (if (JR.startsWith _function "DialogueTree::")
                (progn
                (setf _operation (GDInstructionOperands.jm_term_1 (JR.substring _function (length "DialogueTree::"))))
                (if (equal "Option" _operation)
                    (progn
                    (return-from jreturn (jm_option_1 (slot-value (JR.lexicalField this 'f_state) 'f_dialogue) (JR.i32 (jm_number_1 this _arg))))))
                (if (equal "OptionsCount" _operation)
                    (progn
                    (return-from jreturn (JR.str (jm_optionCount_0 (slot-value (JR.lexicalField this 'f_state) 'f_dialogue))))))
                (return-from jreturn (jm_expression_2 (slot-value (JR.lexicalField this 'f_state) 'f_dialogue) _operation (GDInstructionOperands.jm_unquote_1 _arg)))))
            (if (or (or (or (JR.endsWith _function ".PickedChoice") (JR.endsWith _function ".FocusedChoice")) (JR.endsWith _function ".Speaker")) (JR.endsWith _function ".Portrait"))
                (progn
                (jm_collect_2 this (JR.substring _function 0 (JR.indexOf _function (char-code #\.))) (JR.lexicalField this 'f_other))
                (if (not (jm_isEmpty_0 (JR.lexicalField this 'f_other)))
                    (progn
                    (setf _box (slot-value (jm_sourceLayer_1 this (JR.lexicalField this 'f_other)) 'f_dialogueBox))
                    (if (not (eq _box (GDDialogueBox.jstatic_EMPTY)))
                        (progn
                        (if (JR.endsWith _function ".PickedChoice")
                            (progn
                            (return-from jreturn (jm_picked_1 _box (jm_frameIndex_0 (JR.lexicalField this 'f_state))))))
                        (if (JR.endsWith _function ".FocusedChoice")
                            (progn
                            (return-from jreturn (jm_focusedChoice_0 _box))))
                        (if (JR.endsWith _function ".Speaker")
                            (progn
                            (return-from jreturn (jm_speaker_0 _box))))
                        (return-from jreturn (jm_portrait_0 _box))))))))
            (if (or (or (JR.endsWith _function ".SelectedItem") (JR.endsWith _function ".LockedItemChoice")) (JR.endsWith _function ".FocusedItem"))
                (progn
                (jm_collect_2 this (JR.substring _function 0 (JR.indexOf _function (char-code #\.))) (JR.lexicalField this 'f_other))
                (if (jm_isEmpty_0 (JR.lexicalField this 'f_other))
                    (progn
                    (return-from jreturn "")))
                (setf _owner (jm_sourceLayer_1 this (JR.lexicalField this 'f_other)))
                (if (not (eq (slot-value _owner 'f_characterSelector) (GDCharacterSelector.jstatic_EMPTY)))
                    (progn
                    (if (JR.endsWith _function ".LockedItemChoice")
                        (progn
                        (return-from jreturn (jm_lockedChoice_0 (slot-value _owner 'f_characterSelector)))))
                    (if (JR.endsWith _function ".FocusedItem")
                        (progn
                        (return-from jreturn (jm_focused_0 (slot-value _owner 'f_characterSelector)))))
                    (return-from jreturn (jm_selected_0 (slot-value _owner 'f_characterSelector)))))
                (return-from jreturn (jm_variableText_2 this (slot-value _owner 'f_gdObject) "SelectedItemId"))))
            (if (or (or (JR.endsWith _function ".ItemIcon") (JR.endsWith _function ".EquippedItem")) (JR.endsWith _function ".FailureReason"))
                (progn
                (jm_collect_2 this (JR.substring _function 0 (JR.indexOf _function (char-code #\.))) (JR.lexicalField this 'f_other))
                (if (jm_isEmpty_0 (JR.lexicalField this 'f_other))
                    (progn
                    (return-from jreturn "")))
                (setf _shop (slot-value (jm_get_1 (JR.lexicalField this 'f_other) 0) 'f_shop))
                (if (JR.endsWith _function ".FailureReason")
                    (progn
                    (return-from jreturn (jm_failure_0 _shop))))
                (return-from jreturn (if (JR.endsWith _function ".ItemIcon") (jm_image_1 _shop (jm_text_1 this _arg)) (jm_equipped_1 _shop (jm_text_1 this _arg))))))
            (if (or (equal _function "SettingsDialog::ChoiceValue") (equal _function "SettingsDialog::this.gdUtil.ChoiceValue"))
                (progn
                (return-from jreturn (jm_label_1 (slot-value (JR.lexicalField this 'f_state) 'f_dialogs) (jm_text_1 this _arg)))))
            (if (and (JR.contains _function ".Swipe::") (JR.endsWith _function "Average4Direction"))
                (progn
                (return-from jreturn (jm_average_1 (slot-value (JR.lexicalField this 'f_state) 'f_objectSwipe) nil))))
            (if (and (JR.contains _function ".Swipe::") (JR.endsWith _function "Average8Direction"))
                (progn
                (return-from jreturn (jm_average_1 (slot-value (JR.lexicalField this 'f_state) 'f_objectSwipe) t))))
            (let ((jswitch _function))
                (cond
                    ((or (equal jswitch ""))
                    (return-from jreturn (jm_text_1 this _arg)))
                    ((or (equal jswitch "FileSystem.DesktopPath") (equal jswitch "FileSystem::DesktopPath") (equal jswitch "FileSystem::this.gdUtil.DesktopPath"))
                    (return-from jreturn (jm_desktopPath_0 (GDDirectories.jm_getInstance_0))))
                    ((or (equal jswitch "FileSystem.DocumentsPath") (equal jswitch "FileSystem::DocumentsPath") (equal jswitch "FileSystem::this.gdUtil.DocumentsPath"))
                    (return-from jreturn (jm_documentsPath_0 (GDDirectories.jm_getInstance_0))))
                    ((or (equal jswitch "FileSystem.PathDelimiter") (equal jswitch "FileSystem::PathDelimiter") (equal jswitch "FileSystem::this.gdUtil.PathDelimiter"))
                    (return-from jreturn (JR.charString (FileSystem.jm_PathDelimiter_0))))
                    ((or (equal jswitch "FileSystem.UserHomePath") (equal jswitch "FileSystem::UserHomePath") (equal jswitch "FileSystem::this.gdUtil.UserHomePath"))
                    (return-from jreturn (FileSystem.jm_UserHomePath_0)))
                    ((or (equal jswitch "FileSystem.DirectoryName") (equal jswitch "FileSystem::DirectoryName") (equal jswitch "FileSystem::this.gdUtil.DirectoryName"))
                    (return-from jreturn (FileSystem.jm_DirectoryName_1 (jm_text_1 this _arg))))
                    ((or (equal jswitch "FileSystem.ExtensionName") (equal jswitch "FileSystem::ExtensionName") (equal jswitch "FileSystem::this.gdUtil.ExtensionName"))
                    (return-from jreturn (FileSystem.jm_ExtensionName_1 (jm_text_1 this _arg))))
                    ((or (equal jswitch "LastPressedKey"))
                    (return-from jreturn (jm_lastPressedKey_0 (JR.lexicalField this 'f_state))))
                    ((or (equal jswitch "Toolbar::SelectedTool") (equal jswitch "Toolbar::this.gdUtil.SelectedTool"))
                    (return-from jreturn (slot-value (JR.lexicalField this 'f_state) 'f_selectedTool)))
                    ((or (equal jswitch "NewLine"))
                    (return-from jreturn (JR.unescape "\\n")))
                    ((or (equal jswitch "GetArgumentAsString"))
                    (return-from jreturn (GDInstructionOperands.jm_stringValue_1 (jm_getOrDefault_2 (JR.lexicalField this 'f_arguments) (GDInstructionOperands.jm_unquote_1 _arg) ""))))
                    ((or (equal jswitch "VariableString"))
                    (return-from jreturn (jm_variableText_2 this (jm_scope_1 this _arg) (if (JR.contains _arg "[") (jm_structurePath_1 this _arg) (GDInstructionOperands.jm_path_1 _arg)))))
                    ((or (equal jswitch "GlobalVariableString"))
                    (setf _globalTextPath (if (or (JR.contains _arg "][") (JR.contains _arg ".")) (jm_structurePath_1 this _arg) (GDInstructionOperands.jm_path_1 _arg)))
                    (if (jm_containsKey_1 (slot-value (JR.lexicalField this 'f_game) 'f_implicitStructureStrings) _globalTextPath)
                        (progn
                        (return-from jreturn (jm_get_1 (slot-value (JR.lexicalField this 'f_game) 'f_implicitStructureStrings) _globalTextPath))))
                    (return-from jreturn (jm_variableText_2 this (JR.lexicalField this 'f_game) _globalTextPath)))
                    ((or (equal jswitch "Choose::RandomString") (equal jswitch "Choose::this.gdUtil.RandomString"))
                    (return-from jreturn (jm_choose_1 this _arg)))
                    ((or (equal jswitch "ArrayTools::Join") (equal jswitch "ArrayTools::this.gdUtil.Join"))
                    (setf _comma (GDInstructionOperands.jm_operator_2 _arg ","))
                    (setf _source (JR.trim (JR.substring _arg 0 _comma)))
                    (setf _values (jm_get_2 (JR.lexicalField this 'f_variables) (jm_scope_1 this _source) (GDInstructionOperands.jm_path_1 _source)))
                    (if (not (vectorp _values))
                        (progn
                        (return-from jreturn "")))
                    (return-from jreturn (String.jm_join_2 (jm_text_1 this (JR.substring _arg (JR.i32 (+ _comma 1)))) _values)))
                    ((or (equal jswitch "StrReplaceAll") (equal jswitch "StrReplaceOne"))
                    (setf _last (GDInstructionOperands.jm_operator_2 _arg ","))
                    (setf _first (GDInstructionOperands.jm_operator_2 (JR.substring _arg 0 _last) ","))
                    (setf _whole (jm_text_1 this (JR.substring _arg 0 _first)))
                    (setf _find (jm_text_1 this (JR.substring _arg (JR.i32 (+ _first 1)) _last)))
                    (setf _replacement (jm_text_1 this (JR.substring _arg (JR.i32 (+ _last 1)))))
                    (if (equal _function "StrReplaceAll")
                        (progn
                        (return-from jreturn (JR.replace _whole _find _replacement))))
                    (setf _found (JR.indexOf _whole _find))
                    (return-from jreturn (if (< _found 0) _whole (JR.concat (JR.concat (JR.substring _whole 0 _found) _replacement) (JR.substring _whole (JR.i32 (+ _found (length _find))))))))
                    ((or (equal jswitch "SubStr"))
                    (setf _end (GDInstructionOperands.jm_operator_2 _arg ","))
                    (setf _split (GDInstructionOperands.jm_operator_2 (JR.substring _arg 0 _end) ","))
                    (setf _original (jm_text_1 this (JR.substring _arg 0 _split)))
                    (setf _begin (min (length _original) (max 0 (JR.i32 (jm_number_1 this (JR.substring _arg (JR.i32 (+ _split 1)) _end))))))
                    (setf _length (max 0 (JR.i32 (jm_number_1 this (JR.substring _arg (JR.i32 (+ _end 1)))))))
                    (return-from jreturn (JR.substring _original _begin (JR.i32 (+ _begin (min _length (JR.i32 (- (length _original) _begin))))))))
                    ((or (equal jswitch "VoiceRecognition::RetrieveStatus") (equal jswitch "VoiceRecognition::this.gdUtil.RetrieveStatus"))
                    (return-from jreturn (jm_status_0 (slot-value (JR.lexicalField this 'f_state) 'f_voiceRecognition))))
                    ((or (equal jswitch "VoiceRecognition::RetrieveError") (equal jswitch "VoiceRecognition::this.gdUtil.RetrieveError"))
                    (return-from jreturn (jm_error_0 (slot-value (JR.lexicalField this 'f_state) 'f_voiceRecognition))))
                    ((or (equal jswitch "VoiceRecognition::RetrievetResultText") (equal jswitch "VoiceRecognition::this.gdUtil.RetrievetResultText"))
                    (return-from jreturn (jm_result_0 (slot-value (JR.lexicalField this 'f_state) 'f_voiceRecognition))))
                    ((or (equal jswitch "Gamepads::this.gdUtil.GamepadType"))
                    (return-from jreturn (jm_gamepadType_1 (JR.lexicalField this 'f_state) (JR.i32 (jm_number_1 this _arg)))))
                    ((or (equal jswitch "Gamepads::this.gdUtil.LastButtonString"))
                    (setf _layoutComma (GDInstructionOperands.jm_operator_2 _arg ","))
                    (return-from jreturn (jm_lastGamepadButton_2 (JR.lexicalField this 'f_state) (JR.i32 (jm_number_1 this (JR.substring _arg 0 _layoutComma))) (jm_text_1 this (JR.substring _arg (JR.i32 (+ _layoutComma 1)))))))
                    ((or (equal jswitch "CommonUtils::this.gdUtil.ToLocaleString"))
                    (return-from jreturn (jm_format_1 (NumberFormat.jm_getNumberInstance_0) (jm_number_1 this _arg))))
                    ((or (equal jswitch "TimeFormatter::ClipTime") (equal jswitch "TimeFormatter::this.gdUtil.ClipTime"))
                    (progn
                        (setf _seconds (max 0 (JR.round (jm_number_1 this _arg))))
                        (setf _partial (JR.concat (JR.concat (JR.str (jm_digits_2 this (rem (JR.ldiv _seconds 60) 60) 2)) ":") (JR.str (jm_digits_2 this (rem _seconds 60) 2))))
                        (return-from jreturn (if (< _seconds 3600) _partial (JR.concat (JR.concat (JR.str (jm_digits_2 this (JR.ldiv _seconds 3600) 2)) ":") _partial)))))
                    ((or (equal jswitch "TimeFormatter::this.gdUtil.SecondsToHHMMSS000"))
                    (setf _millis (JR.floorMod (JR.d2l (* (jm_number_1 this _arg) 1000.0d0)) 86400000))
                    (setf _clock (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat (JR.str (jm_digits_2 this (JR.ldiv _millis 3600000) 2)) ":") (JR.str (jm_digits_2 this (rem (JR.ldiv _millis 60000) 60) 2))) ":") (JR.str (jm_digits_2 this (rem (JR.ldiv _millis 1000) 60) 2))) ".") (JR.str (jm_digits_2 this (rem _millis 1000) 3))))
                    (return-from jreturn (if (< _millis 3600000) (JR.substring _clock 3) _clock)))
                    ((or (equal jswitch "PlayerAuthentication::this.gdUtil.Username"))
                    (return-from jreturn ""))
                    ((or (equal jswitch "SwipeGesture::Layer") (equal jswitch "SwipeGesture::this.gdUtil.Layer"))
                    (return-from jreturn (slot-value (slot-value (JR.lexicalField this 'f_state) 'f_swipe) 'f_layer)))
                    ((or (equal jswitch "LargeNumberToString") (equal jswitch "ToString"))
                    (return-from jreturn (GDInstructionOperands.jm_stringValue_1 (jm_number_1 this _arg))))
                    ((or (equal jswitch "PlayingCard::Color") (equal jswitch "PlayingCard::this.gdUtil.Color"))
                    (return-from jreturn (GDInstructionOperands.jm_cardColor_1 (jm_number_1 this _arg))))
                    ((or (equal jswitch "ColorConversion::HslToRgb") (equal jswitch "ColorConversion::this.gdUtil.HslToRgb"))
                    (return-from jreturn (jm_hslToRgb_1 this _arg)))
                    ((or (equal jswitch "ColorConversion::RgbMean") (equal jswitch "ColorConversion::this.gdUtil.RgbMean"))
                    (return-from jreturn (jm_rgbMean_1 this _arg)))
                    (t
                    (if (and (JR.endsWith _function ".VariableString") (< (JR.lexicalField this 'f_selected) (jm_size_0 (JR.lexicalField this 'f_selection))))
                        (progn
                        (setf _anyType (slot-value (jm_get_1 (JR.lexicalField this 'f_selection) (JR.lexicalField this 'f_selected)) 'f_gdObject))
                        (if (equal _function (JR.concat (JR.str (slot-value _anyType 'f_name)) ".VariableString"))
                            (progn
                            (return-from jreturn (jm_variableText_2 this _anyType (GDInstructionOperands.jm_path_1 _arg)))))))
                    (if (JR.endsWith _function ".AnimationName")
                        (progn
                        (jm_collect_2 this (JR.substring _function 0 (JR.i32 (- (length _function) (length ".AnimationName")))) (JR.lexicalField this 'f_other))
                        (if (jm_isEmpty_0 (JR.lexicalField this 'f_other))
                            (progn
                            (return-from jreturn "")))
                        (setf _anyType (slot-value (jm_sourceLayer_1 this (JR.lexicalField this 'f_other)) 'f_gdObject))
                        (return-from jreturn (jm_getAnimationFromIndex_1 _anyType (slot-value _anyType 'f_animation)))))
                    (if (JR.endsWith _function ".ObjectName")
                        (progn
                        (jm_collect_2 this (JR.substring _function 0 (JR.i32 (- (length _function) (length ".ObjectName")))) (JR.lexicalField this 'f_other))
                        (return-from jreturn (if (jm_isEmpty_0 (JR.lexicalField this 'f_other)) "" (slot-value (slot-value (jm_get_1 (JR.lexicalField this 'f_other) 0) 'f_gdObject) 'f_name)))))
                    (if (JR.endsWith _function ".String")
                        (progn
                        (jm_collect_2 this (JR.substring _function 0 (JR.i32 (- (length _function) (length ".String")))) (JR.lexicalField this 'f_other))
                        (return-from jreturn (if (jm_isEmpty_0 (JR.lexicalField this 'f_other)) "" (jm_Text_0 (jm_get_1 (JR.lexicalField this 'f_other) 0))))))
                    (if (JR.endsWith _function "GDGameLayer.Text")
                        (progn
                        (jm_collect_2 this (JR.substring _function 0 (JR.i32 (- (length _function) (length "GDGameLayer.Text")))) (JR.lexicalField this 'f_other))
                        (return-from jreturn (if (jm_isEmpty_0 (JR.lexicalField this 'f_other)) "" (jm_Text_0 (jm_sourceLayer_1 this (JR.lexicalField this 'f_other)))))))
                    (if (JR.endsWith _function ".VariableString")
                        (progn
                        (return-from jreturn (jm_objectText_2 this (JR.substring _function 0 (JR.indexOf _function (char-code #\.))) _arg))))
                    (if (or (JR.endsWith _function ".Animation::Name") (JR.endsWith _function ".Animation::this.gdUtil.Name"))
                        (progn
                        (jm_collect_2 this (JR.substring _function 0 (JR.indexOf _function (char-code #\.))) (JR.lexicalField this 'f_other))
                        (if (jm_isEmpty_0 (JR.lexicalField this 'f_other))
                            (progn
                            (return-from jreturn "")))
                        (setf _animated (slot-value (jm_sourceLayer_1 this (JR.lexicalField this 'f_other)) 'f_gdObject))
                        (return-from jreturn (jm_getAnimationFromIndex_1 _animated (slot-value _animated 'f_animation)))))
                    (if (JR.endsWith _function ".AnimationName")
                        (progn
                        (jm_collect_2 this (JR.substring _function 0 (JR.i32 (- (length _function) (length ".AnimationName")))) (JR.lexicalField this 'f_other))
                        (if (jm_isEmpty_0 (JR.lexicalField this 'f_other))
                            (progn
                            (return-from jreturn "")))
                        (setf _anyType (slot-value (jm_sourceLayer_1 this (JR.lexicalField this 'f_other)) 'f_gdObject))
                        (return-from jreturn (jm_getAnimationFromIndex_1 _anyType (slot-value _anyType 'f_animation)))))
                    (if (JR.endsWith _function ".ObjectName")
                        (progn
                        (if (not (jm_isEmpty_0 (slot-value (JR.lexicalField this 'f_state) 'f_clickedObject)))
                            (progn
                            (return-from jreturn (slot-value (JR.lexicalField this 'f_state) 'f_clickedObject))))
                        (jm_collect_2 this (JR.substring _function 0 (JR.i32 (- (length _function) 11))) (JR.lexicalField this 'f_other))
                        (return-from jreturn (if (jm_isEmpty_0 (JR.lexicalField this 'f_other)) "" (slot-value (slot-value (jm_get_1 (JR.lexicalField this 'f_other) 0) 'f_gdObject) 'f_name)))))
                    (if (JR.endsWith _function ".Layer")
                        (progn
                        (setf _name (JR.substring _function 0 (JR.i32 (- (length _function) 6))))
                        (if (typep (jm_get_1 (JR.lexicalField this 'f_arguments) _name) 'GDGameLayer)
                            (progn
                            (return-from jreturn (slot-value (slot-value (jm_get_1 (JR.lexicalField this 'f_arguments) _name) 'f_gdObject) 'f_gdLayerName))))
                        (if (and (< (JR.lexicalField this 'f_selected) (jm_size_0 (JR.lexicalField this 'f_selection))) (equal _name (slot-value (slot-value (jm_get_1 (JR.lexicalField this 'f_selection) (JR.lexicalField this 'f_selected)) 'f_gdObject) 'f_name)))
                            (progn
                            (return-from jreturn (slot-value (slot-value (jm_get_1 (JR.lexicalField this 'f_selection) (JR.lexicalField this 'f_selected)) 'f_gdObject) 'f_gdLayerName))))
                        (jm_collect_2 this _name (JR.lexicalField this 'f_other))
                        (return-from jreturn (if (jm_isEmpty_0 (JR.lexicalField this 'f_other)) "" (slot-value (slot-value (jm_get_1 (JR.lexicalField this 'f_other) 0) 'f_gdObject) 'f_gdLayerName)))))
                    (return-from jreturn (GDInstructionOperands.jm_stringValue_1 (jm_number_1 this _expression))))))))
        (if (jm_containsKey_1 (slot-value (JR.lexicalField this 'f_state) 'f_eventNumbers) _expression)
            (progn
            (return-from jreturn (GDInstructionOperands.jm_stringValue_1 (jm_get_1 (slot-value (JR.lexicalField this 'f_state) 'f_eventNumbers) _expression)))))
        (if (jm_containsKey_1 (JR.lexicalField this 'f_arguments) _expression)
            (progn
            (return-from jreturn (GDInstructionOperands.jm_stringValue_1 (jm_get_1 (JR.lexicalField this 'f_arguments) _expression)))))
        (setf _name (GDInstructionOperands.jm_path_1 _expression))
        (setf _separator (JR.indexOf _expression (char-code #\.)))
        (if (and (and (and (> _separator 0) (not (JR.startsWith _expression "this."))) (not (JR.startsWith _expression "globals."))) (not (JR.startsWith _expression "gameGlobals.")))
            (progn
            (jm_collect_2 this (JR.substring _expression 0 _separator) (JR.lexicalField this 'f_other))
            (if (not (jm_isEmpty_0 (JR.lexicalField this 'f_other)))
                (progn
                (setf _data (slot-value (jm_sourceLayer_1 this (JR.lexicalField this 'f_other)) 'f_gdObject))
                (setf _property (JR.substring _expression (JR.i32 (+ _separator 1))))
                (setf _arrayStart (JR.indexOf _property (char-code #\[)))
                (if (and (and (> _arrayStart 0) (JR.endsWith _property "]")) (jm_has_2 (JR.lexicalField this 'f_variables) _data (JR.substring _property 0 _arrayStart)))
                    (progn
                    (return-from jreturn (jm_variableText_2 this _data _property))))
                (if (jm_has_2 (JR.lexicalField this 'f_variables) _data _property)
                    (progn
                    (return-from jreturn (jm_variableText_2 this _data _property))))))))
        (setf _bracket (JR.indexOf _name (char-code #\[)))
        (if (and (and (> _bracket 0) (JR.endsWith _name "]")) (jm_has_2 (JR.lexicalField this 'f_variables) (jm_owner_1 this _name) (JR.substring _name 0 _bracket)))
            (progn
            (return-from jreturn (jm_variableText_2 this (jm_owner_1 this _name) _name))))
        (setf _close (JR.indexOf _name "]." (JR.i32 (+ _bracket 1))))
        (if (and (> _bracket 0) (> _close _bracket))
            (progn
            (setf _index (JR.i32 (jm_number_1 this (JR.substring _name (JR.i32 (+ _bracket 1)) _close))))
            (setf _field (JR.concat (JR.concat (JR.substring _name 0 (JR.i32 (+ _bracket 1))) (JR.str _index)) (JR.substring _name _close)))
            (if (jm_containsKey_1 (slot-value (JR.lexicalField this 'f_state) 'f_structureStrings) _field)
                (progn
                (return-from jreturn (jm_get_1 (slot-value (JR.lexicalField this 'f_state) 'f_structureStrings) _field))))
            (setf _childPath (jm_structurePath_1 this _field))
            (setf _childOwner (jm_scope_1 this _expression))
            (if (jm_has_2 (JR.lexicalField this 'f_variables) _childOwner _childPath)
                (progn
                (return-from jreturn (jm_variableText_2 this _childOwner _childPath))))))
        (setf _scope (jm_scope_1 this _expression))
        (if (jm_has_2 (JR.lexicalField this 'f_variables) _scope _name)
            (progn
            (return-from jreturn (jm_variableText_2 this _scope _name))))
        (setf _field (JR.indexOf _expression (char-code #\.)))
        (if (and (> _field 0) (Character.jm_isJavaIdentifierStart_1 (JR.charAt _expression 0)))
            (progn
            (return-from jreturn (jm_objectText_2 this (JR.substring _expression 0 _field) (JR.substring _expression (JR.concat _field (JR.str 1)))))))
        (return-from jreturn _expression))))

    
(unless (fboundp 'jm_numericVariable_2) (defgeneric jm_numericVariable_2 (this p1 p2)))
(defmethod jm_numericVariable_2 ((this GDInstructionOperands) _scope _path)
  (declare (ignorable this _scope _path))
  (let (_value _literal)
  (declare (ignorable _value _literal))
    (block jreturn
        (if (and (eq _scope (JR.lexicalField this 'f_scene)) (jm_containsKey_1 (slot-value (JR.lexicalField this 'f_state) 'f_sliderNumbers) _path))
            (progn
            (return-from jreturn (jm_get_1 (slot-value (JR.lexicalField this 'f_state) 'f_sliderNumbers) _path))))
        (if (not (jm_has_2 (JR.lexicalField this 'f_variables) _scope _path))
            (progn
            (return-from jreturn 0.0d0)))
        (setf _value (jm_get_2 (JR.lexicalField this 'f_variables) _scope _path))
        (if (numberp _value)
            (progn
            (return-from jreturn (jm_doubleValue_0 _value))))
        (if (typep _value 'boolean)
            (progn
            (return-from jreturn (coerce (if (jm_equals_1 t _value) 1 0) 'double-float))))
        (setf _literal (JR.trim (JR.toString _value)))
        (if (= (length _literal) 0)
            (progn
            (return-from jreturn 0.0d0)))
        (return-from jreturn (Double.jm_parseDouble_1 _literal)))))

    
(unless (fboundp 'jm_behaviorValue_3) (defgeneric jm_behaviorValue_3 (this p1 p2 p3)))
(defmethod jm_behaviorValue_3 ((this GDInstructionOperands) _layer _function _argument)
  (declare (ignorable this _layer _function _argument))
  (let (_method _path _field)
  (declare (ignorable _method _path _field))
    (block jreturn
        (setf _method (JR.replace _function "::this.gdUtil." "::"))
        (if (JR.contains _method ".PlayingCard::")
            (progn
            (return-from jreturn (GDInstructionOperands.jm_cardNumber_2 (jm_cardId_2 this _layer "PlayingCard") (JR.substring _method (JR.i32 (+ (JR.lastIndexOf _method "::") 2)))))))
        (if (JR.endsWith _method "::AimingAngle")
            (progn
            (return-from jreturn (jm_angle_0 (jm_turret_1 (slot-value _layer 'f_gdObject) (JR.substring _method (JR.i32 (+ (JR.indexOf _method (char-code #\.)) 1)) (JR.indexOf _method "::")))))))
        (if (or (JR.endsWith _method ".PathPainter::IntersectionX") (JR.endsWith _method ".PathPainter::IntersectionY"))
            (progn
            (if (jm_containsKey_1 (slot-value (JR.lexicalField this 'f_state) 'f_fieldPaths) _layer)
                (progn
                (setf _path (jm_get_1 (slot-value (JR.lexicalField this 'f_state) 'f_fieldPaths) _layer))
                (return-from jreturn (if (JR.endsWith _method "IntersectionX") (slot-value _path 'f_hitX) (slot-value _path 'f_hitY)))))
            (setf _field (JR.concat "__behavior.PathPainter.MarchingSquare" (JR.substring _method (JR.i32 (+ (JR.indexOf _method "::") 2)))))
            (if (jm_has_2 (JR.lexicalField this 'f_variables) (slot-value _layer 'f_gdObject) _field)
                (progn
                (return-from jreturn (jm_numericVariable_2 this (slot-value _layer 'f_gdObject) _field))))))
        (JR.throw (JR.newException "IllegalArgumentException" (JR.concat "Unknown behavior expression " _function))))))

    
(unless (fboundp 'jm_groupCenter_2) (defgeneric jm_groupCenter_2 (this p1 p2)))
(defmethod jm_groupCenter_2 ((this GDInstructionOperands) _group _horizontal)
  (declare (ignorable this _group _horizontal))
  (let (_layers _min _max _layer)
  (declare (ignorable _layers _min _max _layer))
    (block jreturn
        (setf _layers (ArrayList.jnew_0))
        (jm_collect_2 this (JR.trim _group) _layers)
        (setf _min (Double.jstatic_POSITIVE_INFINITY))
        (setf _max (Double.jstatic_NEGATIVE_INFINITY))
        (let* ((jitems _layers) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_layer (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (jm_isDestroyed_0 _layer)
                (progn
                (return-from jcontinue)))
            (setf _min (min _min (GDInstructionOperands.jm_property_2 (slot-value _layer 'f_gdObject) (if _horizontal "BoundingBoxLeft" "BoundingBoxTop"))))
            (setf _max (max _max (GDInstructionOperands.jm_property_2 (slot-value _layer 'f_gdObject) (if _horizontal "BoundingBoxRight" "BoundingBoxBottom")))))))))
        (return-from jreturn (if (<= _min _max) (* (+ _min _max) 0.5d0) 0)))))

    
(unless (fboundp 'jm_betweenPositions_2) (defgeneric jm_betweenPositions_2 (this p1 p2)))
(defmethod jm_betweenPositions_2 ((this GDInstructionOperands) _coordinates _distance)
  (declare (ignorable this _coordinates _distance))
  (let (_third _second _first _x1 _y1 _x2 _y2)
  (declare (ignorable _third _second _first _x1 _y1 _x2 _y2))
    (block jreturn
        (setf _third (GDInstructionOperands.jm_operator_2 _coordinates ","))
        (setf _second (GDInstructionOperands.jm_operator_2 (JR.substring _coordinates 0 _third) ","))
        (setf _first (GDInstructionOperands.jm_operator_2 (JR.substring _coordinates 0 _second) ","))
        (setf _x1 (jm_number_1 this (JR.substring _coordinates 0 _first)))
        (setf _y1 (jm_number_1 this (JR.substring _coordinates (JR.i32 (+ _first 1)) _second)))
        (setf _x2 (jm_number_1 this (JR.substring _coordinates (JR.i32 (+ _second 1)) _third)))
        (setf _y2 (jm_number_1 this (JR.substring _coordinates (JR.i32 (+ _third 1)))))
        (if _distance
            (progn
            (return-from jreturn (JR.hypot (- _x2 _x1) (- _y2 _y1)))))
        (return-from jreturn (JR.toDegrees (atan (- _y2 _y1) (- _x2 _x1)))))))

    
(unless (fboundp 'jm_number_1) (defgeneric jm_number_1 (this p1)))
(defmethod jm_number_1 ((this GDInstructionOperands) _value)
  (declare (ignorable this _value))
  (let (_expression _split _left _right _open _function _arg _separator _stickComma _lastComma _firstComma _searched _axes _horizontal _min _max _item _argument _centerX _mouseLayerX _centerY _mouseLayerY _divider _lhs _rhs _weight _boundary _from _last _first _idExpression _touchSeparator _touchId _moduloComma _divisor _powerComma _pixelComma _px _py _roundSeparator _precision _edgeSeparator _center _splitAt _radians _distance _stepSeparator _limitSeparator _noiseSeparator _noiseSecondComma _noiseFirstComma _generator _numbers _end _start _index _floatComma _comma _angleSeparator _axis _volumeChannel _music _sourceName _items _sought _at _inventoryName _itemName _dot _name _method _layer _behaviorSeparator _stat _behavior _property _setting _measurement _jumpSeparator _fieldMethod _normalSeparator _pointComma _angleSeparatorForPoint _distanceComma _target _point _coordinate _scale _offset _dimension _arrayStart _arrayEnd _arrayName _key _valueText _owner _path _bracket _fieldName _array _bracketStart _container _parent _field _values _nested _row _col _rows _entry)
  (declare (ignorable _expression _split _left _right _open _function _arg _separator _stickComma _lastComma _firstComma _searched _axes _horizontal _min _max _item _argument _centerX _mouseLayerX _centerY _mouseLayerY _divider _lhs _rhs _weight _boundary _from _last _first _idExpression _touchSeparator _touchId _moduloComma _divisor _powerComma _pixelComma _px _py _roundSeparator _precision _edgeSeparator _center _splitAt _radians _distance _stepSeparator _limitSeparator _noiseSeparator _noiseSecondComma _noiseFirstComma _generator _numbers _end _start _index _floatComma _comma _angleSeparator _axis _volumeChannel _music _sourceName _items _sought _at _inventoryName _itemName _dot _name _method _layer _behaviorSeparator _stat _behavior _property _setting _measurement _jumpSeparator _fieldMethod _normalSeparator _pointComma _angleSeparatorForPoint _distanceComma _target _point _coordinate _scale _offset _dimension _arrayStart _arrayEnd _arrayName _key _valueText _owner _path _bracket _fieldName _array _bracketStart _container _parent _field _values _nested _row _col _rows _entry))
    (block jreturn
        (setf _expression (GDInstructionOperands.jm_term_1 _value))
        (if (= (length _expression) 0)
            (progn
            (return-from jreturn 0.0d0)))
        (if (or (equal _expression "gameTickTimeDelayHelper.startTime") (equal _expression "this.gameTickTimeDelayHelper.startTime"))
            (progn
            (return-from jreturn (coerce (slot-value (slot-value (JR.lexicalField this 'f_util) 'f_globalsGameTickTimeDelayHelper) 'f_startTime) 'double-float))))
        (handler-case (progn
            (return-from jreturn (Double.jm_parseDouble_1 _expression))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (NumberFormatException ))) (let ((_notLiteral (JR.caught jcaught))) (declare (ignorable _notLiteral))
            nil)) (t (error jcaught)))))
        (setf _split (GDInstructionOperands.jm_operator_2 _expression "+-"))
        (if (< _split 0)
            (progn
            (setf _split (GDInstructionOperands.jm_operator_2 _expression "*/"))))
        (if (> _split 0)
            (progn
            (setf _left (jm_number_1 this (JR.substring _expression 0 _split)))
            (setf _right (jm_number_1 this (JR.substring _expression (JR.i32 (+ _split 1)))))
            (let ((jswitch (JR.charAt _expression _split)))
                (cond
                    ((or (equal jswitch (char-code #\+)))
                    (return-from jreturn (+ _left _right)))
                    ((or (equal jswitch (char-code #\-)))
                    (return-from jreturn (- _left _right)))
                    ((or (equal jswitch (char-code #\*)))
                    (return-from jreturn (* _left _right)))
                    (t
                    (return-from jreturn (/ _left _right)))))))
        (if (JR.startsWith _expression "-")
            (progn
            (return-from jreturn (- (jm_number_1 this (JR.substring _expression 1))))))
        (setf _open (JR.indexOf _expression (char-code #\()))
        (if (and (>= _open 0) (JR.endsWith _expression ")"))
            (progn
            (setf _function (JR.substring _expression 0 _open))
            (setf _arg (JR.substring _expression (JR.i32 (+ _open 1)) (JR.i32 (- (length _expression) 1))))
            (if (JR.contains _function ".Swipe::")
                (progn
                (return-from jreturn (jm_measure_1 (slot-value (JR.lexicalField this 'f_state) 'f_objectSwipe) _function))))
            (if (JR.startsWith _function "SwipeGesture::")
                (progn
                (return-from jreturn (jm_value_2 (slot-value (JR.lexicalField this 'f_state) 'f_swipe) _function (jm_sceneTime_0 (JR.lexicalField this 'f_state))))))
            (let ((jswitch _function))
                (cond
                    ((or (equal jswitch "Gamepads::GamepadCount") (equal jswitch "Gamepads::this.gdUtil.GamepadCount"))
                    (return-from jreturn (coerce (jm_gamepadCount_0 (JR.lexicalField this 'f_state)) 'double-float)))
                    ((or (equal jswitch "SpriteMultitouchJoystick::StickAngle") (equal jswitch "SpriteMultitouchJoystick::this.gdUtil.StickAngle") (equal jswitch "SpriteMultitouchJoystick::StickForce") (equal jswitch "SpriteMultitouchJoystick::this.gdUtil.StickForce"))
                    (progn
                        (setf _separator (GDInstructionOperands.jm_operator_2 _arg ","))
                        (if (< _separator 0)
                            (progn
                            (return-from jreturn 0.0d0)))
                        (return-from jreturn (jm_touchStick_3 (JR.lexicalField this 'f_state) (JR.i32 (jm_number_1 this (JR.substring _arg 0 _separator))) (jm_text_1 this (JR.substring _arg (JR.i32 (+ _separator 1)))) (JR.endsWith _function "StickAngle")))))
                    ((or (equal jswitch "Gamepads::StickAngle") (equal jswitch "Gamepads::this.gdUtil.StickAngle") (equal jswitch "Gamepads::StickForce") (equal jswitch "Gamepads::this.gdUtil.StickForce"))
                    (progn
                        (setf _stickComma (GDInstructionOperands.jm_operator_2 _arg ","))
                        (return-from jreturn (jm_stick_3 (JR.lexicalField this 'f_state) (JR.i32 (jm_number_1 this (JR.substring _arg 0 _stickComma))) (jm_text_1 this (JR.substring _arg (JR.i32 (+ _stickComma 1)))) (JR.endsWith _function "StickAngle")))))
                    ((or (equal jswitch "Gamepads::LastButtonID") (equal jswitch "Gamepads::this.gdUtil.LastButtonID"))
                    (return-from jreturn (coerce (jm_lastButtonId_1 (JR.lexicalField this 'f_state) (JR.i32 (jm_number_1 this _arg))) 'double-float)))
                    ((or (equal jswitch "Gamepads::AxisValue") (equal jswitch "Gamepads::this.gdUtil.AxisValue"))
                    (progn
                        (setf _lastComma (GDInstructionOperands.jm_operator_2 _arg ","))
                        (setf _firstComma (GDInstructionOperands.jm_operator_2 (JR.substring _arg 0 _lastComma) ","))
                        (return-from jreturn (coerce (jm_axisValue_3 (JR.lexicalField this 'f_state) (JR.i32 (jm_number_1 this (JR.substring _arg 0 _firstComma))) (jm_text_1 this (JR.substring _arg (JR.i32 (+ _firstComma 1)) _lastComma)) (jm_text_1 this (JR.substring _arg (JR.i32 (+ _lastComma 1))))) 'double-float))))
                    ((or (equal jswitch "SettingsDialog::NumberValue") (equal jswitch "SettingsDialog::this.gdUtil.NumberValue"))
                    (return-from jreturn (jm_number_1 (slot-value (JR.lexicalField this 'f_state) 'f_dialogs) (jm_text_1 this _arg))))
                    ((or (equal jswitch "StrFind"))
                    (progn
                        (setf _separator (GDInstructionOperands.jm_operator_2 _arg ","))
                        (if (< _separator 0)
                            (progn
                            (return-from jreturn (coerce (JR.i32 (- 1)) 'double-float))))
                        (setf _searched (jm_text_1 this (JR.substring _arg 0 _separator)))
                        (return-from jreturn (coerce (JR.indexOf _searched (jm_text_1 this (JR.substring _arg (JR.i32 (+ _separator 1))))) 'double-float))))
                    ((or (equal jswitch "StrLength"))
                    (return-from jreturn (coerce (length (jm_text_1 this _arg)) 'double-float)))
                    ((or (equal jswitch "DistanceBetweenPositions"))
                    (return-from jreturn (jm_betweenPositions_2 this _arg t)))
                    ((or (equal jswitch "DeviceSensors::OrientationAlpha") (equal jswitch "DeviceSensors::this.gdUtil.OrientationAlpha"))
                    (return-from jreturn (jm_orientationAlpha_0 (JR.lexicalField this 'f_state))))
                    ((or (equal jswitch "DeviceSensors::OrientationBeta") (equal jswitch "DeviceSensors::this.gdUtil.OrientationBeta"))
                    (return-from jreturn (jm_orientationBeta_0 (JR.lexicalField this 'f_state))))
                    ((or (equal jswitch "DeviceSensors::OrientationGamma") (equal jswitch "DeviceSensors::this.gdUtil.OrientationGamma"))
                    (return-from jreturn (jm_orientationGamma_0 (JR.lexicalField this 'f_state))))
                    ((or (equal jswitch "SaveState::TimeSinceLastSave") (equal jswitch "SaveState::this.gdUtil.TimeSinceLastSave"))
                    (return-from jreturn (jm_elapsed_2 (slot-value (JR.lexicalField this 'f_state) 'f_saves) t (jm_sceneTime_0 (JR.lexicalField this 'f_state)))))
                    ((or (equal jswitch "SaveState::TimeSinceLastLoad") (equal jswitch "SaveState::this.gdUtil.TimeSinceLastLoad"))
                    (return-from jreturn (jm_elapsed_2 (slot-value (JR.lexicalField this 'f_state) 'f_saves) nil (jm_sceneTime_0 (JR.lexicalField this 'f_state)))))
                    ((or (equal jswitch "ToRad"))
                    (return-from jreturn (JR.toRadians (jm_number_1 this _arg))))
                    ((or (equal jswitch "ToDeg"))
                    (return-from jreturn (JR.toDegrees (jm_number_1 this _arg))))
                    ((or (equal jswitch "cos"))
                    (return-from jreturn (cos (jm_number_1 this _arg))))
                    ((or (equal jswitch "sign"))
                    (return-from jreturn (signum (jm_number_1 this _arg))))
                    ((or (equal jswitch "sin"))
                    (return-from jreturn (sin (jm_number_1 this _arg))))
                    ((or (equal jswitch "atan2"))
                    (setf _axes (GDInstructionOperands.jm_operator_2 _arg ","))
                    (return-from jreturn (atan (jm_number_1 this (JR.substring _arg 0 _axes)) (jm_number_1 this (JR.substring _arg (JR.i32 (+ _axes 1)))))))
                    ((or (equal jswitch "AngleBetweenPositions"))
                    (return-from jreturn (jm_betweenPositions_2 this _arg nil)))
                    ((or (equal jswitch "FindCenterOfObjects::CenterOfObjectsX") (equal jswitch "FindCenterOfObjects::this.gdUtil.CenterOfObjectsX") (equal jswitch "FindCenterOfObjects::CenterOfObjectsY") (equal jswitch "FindCenterOfObjects::this.gdUtil.CenterOfObjectsY"))
                    (progn
                        (jm_collect_2 this (GDInstructionOperands.jm_path_1 _arg) (JR.lexicalField this 'f_other))
                        (setf _horizontal (JR.endsWith _function "X"))
                        (setf _min (Integer.jstatic_MAX_VALUE))
                        (setf _max (Integer.jstatic_MIN_VALUE))
                        (let* ((jitems (JR.lexicalField this 'f_other)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_item (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                                (block jcontinue
                            (if (not (jm_isDestroyed_0 _item))
                                (progn
                                (setf _min (min _min (if _horizontal (jm_getXP_0 _item) (jm_getYP_0 _item))))
                                (setf _max (max _max (if _horizontal (jm_getX2_0 _item) (jm_getY2_0 _item)))))))))))
                        (if (< _max _min)
                            (progn
                            (return-from jreturn (coerce (if _horizontal (JR.i32 (+ (jm_cameraLeft_1 (JR.lexicalField this 'f_state) "") (JR.idiv (jm_SceneWindowWidth_0 (JR.lexicalField this 'f_util)) 2))) (JR.i32 (+ (jm_cameraTop_1 (JR.lexicalField this 'f_state) "") (JR.idiv (jm_SceneWindowHeight_0 (JR.lexicalField this 'f_util)) 2)))) 'double-float))))
                        (return-from jreturn (/ (+ (coerce _max 'double-float) (coerce _min 'double-float)) 2.0d0))))
                    ((or (equal jswitch "DungeonGenerator::RoomID") (equal jswitch "DungeonGenerator::this.gdUtil.RoomID") (equal jswitch "DungeonGenerator::NeighborCount") (equal jswitch "DungeonGenerator::this.gdUtil.NeighborCount"))
                    (jm_collect_2 this (GDInstructionOperands.jm_path_1 _arg) (JR.lexicalField this 'f_other))
                    (return-from jreturn (if (jm_isEmpty_0 (JR.lexicalField this 'f_other)) 0 (jm_numericVariable_2 this (slot-value (jm_sourceLayer_1 this (JR.lexicalField this 'f_other)) 'f_gdObject) (if (JR.endsWith _function "RoomID") "__DungeonGenerator.RoomID" "__DungeonGenerator.Neighbors")))))
                    ((or (equal jswitch "MinesweeperFunctions::NeighborCount") (equal jswitch "MinesweeperFunctions::this.gdUtil.NeighborCount"))
                    (jm_collect_2 this (GDInstructionOperands.jm_path_1 _arg) (JR.lexicalField this 'f_other))
                    (return-from jreturn (if (jm_isEmpty_0 (JR.lexicalField this 'f_other)) 0 (jm_numericVariable_2 this (slot-value (jm_sourceLayer_1 this (JR.lexicalField this 'f_other)) 'f_gdObject) (GDInstructionOperands.jstatic_GRID_NEIGHBORS)))))
                    ((or (equal jswitch "Count"))
                    (return-from jreturn (coerce (jm_countInstances_2 this (GDInstructionOperands.jm_path_1 _arg) t) 'double-float)))
                    ((or (equal jswitch "") (equal jswitch "Variable") (equal jswitch "VariableNumber"))
                    (if (or (or (or (JR.contains _arg "][") (JR.contains _arg "].")) (JR.contains _arg ".VariableString(")) (JR.contains _arg (JR.unescape "[\\\"")))
                        (progn
                        (return-from jreturn (jm_numericVariable_2 this (jm_scope_1 this _arg) (jm_structurePath_1 this _arg)))))
                    (return-from jreturn (jm_number_1 this _arg)))
                    ((or (equal jswitch "GlobalVariable"))
                    (return-from jreturn (jm_numericVariable_2 this (JR.lexicalField this 'f_game) (GDInstructionOperands.jm_path_1 _arg))))
                    ((or (equal jswitch "GetArgumentAsNumber"))
                    (progn
                        (setf _argument (JR.trim (JR.toString (jm_getOrDefault_2 (JR.lexicalField this 'f_arguments) (GDInstructionOperands.jm_unquote_1 _arg) 0))))
                        (return-from jreturn (if (= (length _argument) 0) 0.0d0 (Double.jm_parseDouble_1 _argument)))))
                    ((or (equal jswitch "SceneWindowWidth") (equal jswitch "CameraWidth"))
                    (return-from jreturn (coerce (jm_SceneWindowWidth_0 (JR.lexicalField this 'f_util)) 'double-float)))
                    ((or (equal jswitch "ScreenHeight") (equal jswitch "SceneWindowHeight") (equal jswitch "CameraHeight"))
                    (return-from jreturn (coerce (jm_SceneWindowHeight_0 (JR.lexicalField this 'f_util)) 'double-float)))
                    ((or (equal jswitch "MouseX") (equal jswitch "CursorX"))
                    (setf _centerX (/ (coerce (jm_SceneWindowWidth_0 (JR.lexicalField this 'f_util)) 'double-float) 2.0d0))
                    (setf _mouseLayerX (jm_cameraLayer_1 this _arg))
                    (return-from jreturn (+ (+ (coerce (jm_projectedOrigin_2 (JR.lexicalField this 'f_state) _mouseLayerX t) 'double-float) _centerX) (/ (- (coerce (jm_MouseX_0 (JR.lexicalField this 'f_util)) 'double-float) _centerX) (jm_cameraZoom_1 (JR.lexicalField this 'f_state) _mouseLayerX)))))
                    ((or (equal jswitch "MouseY") (equal jswitch "CursorY"))
                    (setf _centerY (/ (coerce (jm_SceneWindowHeight_0 (JR.lexicalField this 'f_util)) 'double-float) 2.0d0))
                    (setf _mouseLayerY (jm_cameraLayer_1 this _arg))
                    (return-from jreturn (+ (+ (coerce (jm_projectedOrigin_2 (JR.lexicalField this 'f_state) _mouseLayerY nil) 'double-float) _centerY) (/ (- (coerce (jm_MouseY_0 (JR.lexicalField this 'f_util)) 'double-float) _centerY) (jm_cameraZoom_1 (JR.lexicalField this 'f_state) _mouseLayerY)))))
                    ((or (equal jswitch "min") (equal jswitch "max"))
                    (setf _divider (GDInstructionOperands.jm_operator_2 _arg ","))
                    (setf _lhs (jm_number_1 this (JR.substring _arg 0 _divider)))
                    (setf _rhs (jm_number_1 this (JR.substring _arg (JR.i32 (+ _divider 1)))))
                    (return-from jreturn (if (equal "min" _function) (min _lhs _rhs) (max _lhs _rhs))))
                    ((or (equal jswitch "lerp"))
                    (setf _weight (GDInstructionOperands.jm_operator_2 _arg ","))
                    (setf _boundary (GDInstructionOperands.jm_operator_2 (JR.substring _arg 0 _weight) ","))
                    (setf _from (jm_number_1 this (JR.substring _arg 0 _boundary)))
                    (return-from jreturn (+ _from (* (- (jm_number_1 this (JR.substring _arg (JR.i32 (+ _boundary 1)) _weight)) _from) (jm_number_1 this (JR.substring _arg (JR.i32 (+ _weight 1))))))))
                    ((or (equal jswitch "clamp"))
                    (setf _last (GDInstructionOperands.jm_operator_2 _arg ","))
                    (setf _first (GDInstructionOperands.jm_operator_2 (JR.substring _arg 0 _last) ","))
                    (return-from jreturn (max (jm_number_1 this (JR.substring _arg (JR.i32 (+ _first 1)) _last)) (min (jm_number_1 this (JR.substring _arg (JR.i32 (+ _last 1)))) (jm_number_1 this (JR.substring _arg 0 _first))))))
                    ((or (equal jswitch "PinchGesture::CurrentCenterX") (equal jswitch "PinchGesture::this.gdUtil.CurrentCenterX"))
                    (return-from jreturn (jm_pinchCenter_2 (JR.lexicalField this 'f_state) t (jm_text_1 this _arg))))
                    ((or (equal jswitch "PinchGesture::CurrentCenterY") (equal jswitch "PinchGesture::this.gdUtil.CurrentCenterY"))
                    (return-from jreturn (jm_pinchCenter_2 (JR.lexicalField this 'f_state) nil (jm_text_1 this _arg))))
                    ((or (equal jswitch "StartedTouchOrMouseCount") (equal jswitch "StartedTouchCount"))
                    (return-from jreturn (coerce (jm_startedTouches_0 (JR.lexicalField this 'f_state)) 'double-float)))
                    ((or (equal jswitch "StartedTouchOrMouseId") (equal jswitch "StartedTouchId"))
                    (return-from jreturn (coerce (jm_startedId_1 (JR.lexicalField this 'f_state) (JR.i32 (jm_number_1 this _arg))) 'double-float)))
                    ((or (equal jswitch "TouchX") (equal jswitch "TouchY"))
                    (setf _idExpression _arg)
                    (setf _touchSeparator (GDInstructionOperands.jm_operator_2 _idExpression ","))
                    (block jbreak (loop while (>= _touchSeparator 0) do
                            (block jcontinue
                        (setf _idExpression (JR.substring _idExpression 0 _touchSeparator))
                        (setf _touchSeparator (GDInstructionOperands.jm_operator_2 _idExpression ",")))))
                    (setf _touchId (JR.i32 (jm_number_1 this _idExpression)))
                    (return-from jreturn (coerce (jm_touchCoordinate_2 (JR.lexicalField this 'f_state) _touchId (equal "TouchX" _function)) 'double-float)))
                    ((or (equal jswitch "ToNumber"))
                    (handler-case (progn
                        (return-from jreturn (Double.jm_parseDouble_1 (jm_text_1 this _arg)))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (NumberFormatException ))) (let ((_invalid (JR.caught jcaught))) (declare (ignorable _invalid))
                        (return-from jreturn 0.0d0))) (t (error jcaught))))))
                    ((or (equal jswitch "sqrt"))
                    (return-from jreturn (sqrt (jm_number_1 this _arg))))
                    ((or (equal jswitch "mod"))
                    (setf _moduloComma (GDInstructionOperands.jm_operator_2 _arg ","))
                    (setf _divisor (jm_number_1 this (JR.substring _arg (JR.i32 (+ _moduloComma 1)))))
                    (return-from jreturn (if (= _divisor 0.0d0) 0 (rem (jm_number_1 this (JR.substring _arg 0 _moduloComma)) _divisor))))
                    ((or (equal jswitch "pow"))
                    (setf _powerComma (GDInstructionOperands.jm_operator_2 _arg ","))
                    (return-from jreturn (JR.pow (jm_number_1 this (JR.substring _arg 0 _powerComma)) (jm_number_1 this (JR.substring _arg (JR.i32 (+ _powerComma 1)))))))
                    ((or (equal jswitch "floor"))
                    (return-from jreturn (ffloor (jm_number_1 this _arg))))
                    ((or (equal jswitch "ReadPixels::this.gdUtil.ReadPixelRed") (equal jswitch "ReadPixels::this.gdUtil.ReadPixelGreen") (equal jswitch "ReadPixels::this.gdUtil.ReadPixelBlue") (equal jswitch "ReadPixels::this.gdUtil.ReadPixelAlpha") (equal jswitch "ReadPixels::ReadPixelRed") (equal jswitch "ReadPixels::ReadPixelGreen") (equal jswitch "ReadPixels::ReadPixelBlue") (equal jswitch "ReadPixels::ReadPixelAlpha"))
                    (setf _pixelComma (GDInstructionOperands.jm_operator_2 _arg ","))
                    (setf _px (JR.i32 (jm_number_1 this (JR.substring _arg 0 _pixelComma))))
                    (setf _py (JR.i32 (jm_number_1 this (JR.substring _arg (JR.i32 (+ _pixelComma 1))))))
                    (return-from jreturn (jm_channel_3 (JR.lexicalField this 'f_state) _function _px _py)))
                    ((or (equal jswitch "roundTo"))
                    (setf _roundSeparator (GDInstructionOperands.jm_operator_2 _arg ","))
                    (setf _precision (JR.pow 10 (jm_number_1 this (JR.substring _arg (JR.i32 (+ _roundSeparator 1))))))
                    (return-from jreturn (/ (ffloor (+ (* (jm_number_1 this (JR.substring _arg 0 _roundSeparator)) _precision) 0.5d0)) _precision)))
                    ((or (equal jswitch "round"))
                    (return-from jreturn (ffloor (+ (jm_number_1 this _arg) 0.5d0))))
                    ((or (equal jswitch "ceil"))
                    (return-from jreturn (fceiling (jm_number_1 this _arg))))
                    ((or (equal jswitch "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsX") (equal jswitch "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsY") (equal jswitch "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsX") (equal jswitch "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsY"))
                    (return-from jreturn (jm_groupCenter_2 this _arg (JR.endsWith _function "X"))))
                    ((or (equal jswitch "PlayingCard::Value") (equal jswitch "PlayingCard::this.gdUtil.Value") (equal jswitch "PlayingCard::SuiteId") (equal jswitch "PlayingCard::this.gdUtil.SuiteId"))
                    (return-from jreturn (GDInstructionOperands.jm_cardNumber_2 (jm_number_1 this _arg) (JR.replace (JR.substring _function (JR.i32 (+ (JR.lastIndexOf _function "::") 2))) "this.gdUtil." ""))))
                    ((or (equal jswitch "PlayingCard::Count") (equal jswitch "PlayingCard::this.gdUtil.Count"))
                    (return-from jreturn (coerce (JR.i32 (* (GDInstructionOperands.jstatic_RANKS_PER_SUIT) (GDInstructionOperands.jstatic_SUITS))) 'double-float)))
                    ((or (equal jswitch "RectangleMovement::DistanceToClosestEdge") (equal jswitch "RectangleMovement::this.gdUtil.DistanceToClosestEdge"))
                    (progn
                        (setf _edgeSeparator (GDInstructionOperands.jm_operator_2 _arg ","))
                        (if (< _edgeSeparator 0)
                            (progn
                            (return-from jreturn 0.0d0)))
                        (jm_rectangleObjects_1 this (JR.trim (JR.substring _arg 0 _edgeSeparator)))
                        (if (jm_isEmpty_0 (JR.lexicalField this 'f_other))
                            (progn
                            (return-from jreturn 0.0d0)))
                        (setf _center (jm_sourceLayer_1 this (JR.lexicalField this 'f_other)))
                        (jm_rectangleObjects_1 this (JR.trim (JR.substring _arg (JR.i32 (+ _edgeSeparator 1)))))
                        (if (jm_isEmpty_0 (JR.lexicalField this 'f_other))
                            (progn
                            (return-from jreturn 0.0d0)))
                        (return-from jreturn (GDInstructionOperands.jm_distanceToClosestEdge_2 _center (jm_sourceLayer_1 this (JR.lexicalField this 'f_other))))))
                    ((or (equal jswitch "PlayingCard::MaxValue") (equal jswitch "PlayingCard::this.gdUtil.MaxValue"))
                    (return-from jreturn (coerce (JR.i32 (- (GDInstructionOperands.jstatic_RANKS_PER_SUIT) 1)) 'double-float)))
                    ((or (equal jswitch "CurvedMovement::PathEndX") (equal jswitch "CurvedMovement::PathEndY") (equal jswitch "CurvedMovement::this.gdUtil.PathEndX") (equal jswitch "CurvedMovement::this.gdUtil.PathEndY"))
                    (return-from jreturn (jm_endpoint_2 (slot-value (JR.lexicalField this 'f_state) 'f_curves) (jm_text_1 this _arg) (JR.endsWith _function "X"))))
                    ((or (equal jswitch "XFromAngleAndDistance") (equal jswitch "YFromAngleAndDistance"))
                    (progn
                        (setf _splitAt (GDInstructionOperands.jm_operator_2 _arg ","))
                        (if (< _splitAt 0)
                            (progn
                            (JR.throw (JR.newException "IllegalArgumentException" "Expected angle and distance"))))
                        (setf _radians (JR.toRadians (jm_number_1 this (JR.substring _arg 0 _splitAt))))
                        (setf _distance (jm_number_1 this (JR.substring _arg (JR.i32 (+ _splitAt 1)))))
                        (return-from jreturn (* _distance (if (JR.startsWith _function "X") (cos _radians) (sin _radians))))))
                    ((or (equal jswitch "Choose::RandomNumber") (equal jswitch "Choose::this.gdUtil.RandomNumber"))
                    (return-from jreturn (GDInstructionOperands.jm_parseChoice_1 (jm_choose_1 this _arg))))
                    ((or (equal jswitch "RandomWithStep"))
                    (setf _stepSeparator (GDInstructionOperands.jm_operator_2 _arg ","))
                    (setf _limitSeparator (GDInstructionOperands.jm_operator_2 (JR.substring _arg 0 _stepSeparator) ","))
                    (return-from jreturn (jm_RandomWithStep_3 (JR.lexicalField this 'f_util) (JR.i32 (jm_number_1 this (JR.substring _arg 0 _limitSeparator))) (JR.i32 (jm_number_1 this (JR.substring _arg (JR.i32 (+ _limitSeparator 1)) _stepSeparator))) (JR.i32 (jm_number_1 this (JR.substring _arg (JR.i32 (+ _stepSeparator 1))))))))
                    ((or (equal jswitch "Noise::Seed") (equal jswitch "Noise::this.gdUtil.Seed"))
                    (return-from jreturn (coerce (jm_seed_0 (slot-value (JR.lexicalField this 'f_state) 'f_noise)) 'double-float)))
                    ((or (equal jswitch "Noise::Simplex2") (equal jswitch "Noise::this.gdUtil.Simplex2"))
                    (progn
                        (setf _noiseSeparator (GDInstructionOperands.jm_operator_2 _arg ","))
                        (return-from jreturn (jm_noise2d_3 (JR.lexicalField this 'f_state) "" (jm_number_1 this (JR.substring _arg 0 _noiseSeparator)) (jm_number_1 this (JR.substring _arg (JR.i32 (+ _noiseSeparator 1))))))))
                    ((or (equal jswitch "Noise::Noise2d") (equal jswitch "Noise::this.gdUtil.Noise2d"))
                    (progn
                        (setf _noiseSecondComma (GDInstructionOperands.jm_operator_2 _arg ","))
                        (setf _noiseFirstComma (GDInstructionOperands.jm_operator_2 (JR.substring _arg 0 _noiseSecondComma) ","))
                        (setf _generator (jm_text_1 this (JR.substring _arg 0 _noiseFirstComma)))
                        (return-from jreturn (jm_noise2d_3 (JR.lexicalField this 'f_state) _generator (jm_number_1 this (JR.substring _arg (JR.i32 (+ _noiseFirstComma 1)) _noiseSecondComma)) (jm_number_1 this (JR.substring _arg (JR.i32 (+ _noiseSecondComma 1))))))))
                    ((or (equal jswitch "ExtendedMath::Map") (equal jswitch "ExtendedMath::this.gdUtil.Map"))
                    (progn
                        (setf _numbers (JR.tagArray "D" (JR.newArray 0.0d0 5)))
                        (setf _end (length _arg))
                        (progn
                            (setf _index 4)
                            (block jbreak (loop while (>= _index 0) do
                                (block jcontinue
                            (setf _start (GDInstructionOperands.jm_operator_2 (JR.substring _arg 0 _end) ","))
                            (setf (aref _numbers _index) (jm_number_1 this (JR.substring _arg (JR.i32 (+ _start 1)) _end)))
                            (setf _end _start))
                                (setf _index (JR.i32 (- _index 1))))))
                        (if (= (aref _numbers 2) (aref _numbers 1))
                            (progn
                            (return-from jreturn (aref _numbers 3))))
                        (return-from jreturn (+ (aref _numbers 3) (/ (* (- (aref _numbers 0) (aref _numbers 1)) (- (aref _numbers 4) (aref _numbers 3))) (- (aref _numbers 2) (aref _numbers 1)))))))
                    ((or (equal jswitch "RandomFloat"))
                    (return-from jreturn (coerce (jm_RandomFloat_1 (JR.lexicalField this 'f_util) (jm_number_1 this _arg)) 'double-float)))
                    ((or (equal jswitch "RandomFloatInRange"))
                    (setf _floatComma (GDInstructionOperands.jm_operator_2 _arg ","))
                    (return-from jreturn (coerce (jm_RandomFloatInRange_2 (JR.lexicalField this 'f_util) (jm_number_1 this (JR.substring _arg 0 _floatComma)) (jm_number_1 this (JR.substring _arg (JR.i32 (+ _floatComma 1))))) 'double-float)))
                    ((or (equal jswitch "RandomInRange"))
                    (setf _comma (GDInstructionOperands.jm_operator_2 _arg ","))
                    (return-from jreturn (coerce (jm_RandomInRange_2 (JR.lexicalField this 'f_util) (JR.i32 (jm_number_1 this (JR.substring _arg 0 _comma))) (JR.i32 (jm_number_1 this (JR.substring _arg (JR.i32 (+ _comma 1)))))) 'double-float)))
                    ((or (equal jswitch "Random"))
                    (return-from jreturn (jm_Random_1 (JR.lexicalField this 'f_util) (JR.i32 (jm_number_1 this _arg)))))
                    ((or (equal jswitch "DialogueTree::OptionsCount") (equal jswitch "DialogueTree::this.gdUtil.OptionsCount"))
                    (return-from jreturn (coerce (jm_optionCount_0 (slot-value (JR.lexicalField this 'f_state) 'f_dialogue)) 'double-float)))
                    ((or (equal jswitch "AngleDifference"))
                    (setf _angleSeparator (GDInstructionOperands.jm_operator_2 _arg ","))
                    (return-from jreturn (JR.IEEEremainder (- (jm_number_1 this (JR.substring _arg 0 _angleSeparator)) (jm_number_1 this (JR.substring _arg (JR.i32 (+ _angleSeparator 1))))) 360.0d0)))
                    ((or (equal jswitch "exp"))
                    (return-from jreturn (exp (jm_number_1 this _arg))))
                    ((or (equal jswitch "abs"))
                    (return-from jreturn (abs (jm_number_1 this _arg))))
                    ((or (equal jswitch "MousePointerLock::MovementX") (equal jswitch "MousePointerLock::this.gdUtil.MovementX") (equal jswitch "MousePointerLock::MovementY") (equal jswitch "MousePointerLock::this.gdUtil.MovementY"))
                    (jm_hover_2 (slot-value (JR.lexicalField this 'f_state) 'f_relativePointer) (jm_MouseX_0 (JR.lexicalField this 'f_util)) (jm_MouseY_0 (JR.lexicalField this 'f_util)))
                    (return-from jreturn (if (JR.endsWith _function "MovementX") (slot-value (slot-value (JR.lexicalField this 'f_state) 'f_relativePointer) 'f_dx) (slot-value (slot-value (JR.lexicalField this 'f_state) 'f_relativePointer) 'f_dy))))
                    ((or (equal jswitch "MousePointerLock::TouchSpeedFactor") (equal jswitch "MousePointerLock::this.gdUtil.TouchSpeedFactor"))
                    (return-from jreturn (slot-value (slot-value (JR.lexicalField this 'f_state) 'f_relativePointer) 'f_touchSpeed)))
                    ((or (equal jswitch "MousePointerLock::TouchX") (equal jswitch "MousePointerLock::this.gdUtil.TouchX") (equal jswitch "MousePointerLock::TouchY") (equal jswitch "MousePointerLock::this.gdUtil.TouchY"))
                    (return-from jreturn (coerce (jm_touchCoordinate_2 (JR.lexicalField this 'f_state) (JR.i32 (jm_number_1 this _arg)) (JR.endsWith _function "TouchX")) 'double-float)))
                    ((or (equal jswitch "WithThreeJS::this.gdUtil.CameraAngle"))
                    (setf _axis (jm_text_1 this _arg))
                    (if (equal "X" _axis)
                        (progn
                        (return-from jreturn (JR.i32 (- (JR.IEEEremainder (slot-value (JR.lexicalField this 'f_state) 'f_cameraPitch) 360))))))
                    (if (equal "Y" _axis)
                        (progn
                        (return-from jreturn (JR.IEEEremainder (slot-value (JR.lexicalField this 'f_state) 'f_cameraYaw) 360))))
                    (JR.throw (JR.newException "UnsupportedOperationException" (JR.concat "Camera axis " _axis))))
                    ((or (equal jswitch "TimerElapsedTime"))
                    (return-from jreturn (jm_timerSeconds_1 (JR.lexicalField this 'f_state) (jm_text_1 this _arg))))
                    ((or (equal jswitch "Raycaster3D::IntersectionX") (equal jswitch "Raycaster3D::this.gdUtil.IntersectionX"))
                    (return-from jreturn (slot-value (JR.lexicalField this 'f_state) 'f_intersectionX)))
                    ((or (equal jswitch "Raycaster3D::IntersectionY") (equal jswitch "Raycaster3D::this.gdUtil.IntersectionY"))
                    (return-from jreturn (slot-value (JR.lexicalField this 'f_state) 'f_intersectionY)))
                    ((or (equal jswitch "ColorConversion::Hue") (equal jswitch "ColorConversion::this.gdUtil.Hue"))
                    (return-from jreturn (JR.i32 (* (slot-value (let ((*JR.enclosingInstance* this)) (GDRecolorizer_Hsl.jnew_1 (GDInstruction.jm_tintColor_1 (jm_text_1 this _arg)))) 'f_hue) 360))))
                    ((or (equal jswitch "ColorConversion::Saturation") (equal jswitch "ColorConversion::this.gdUtil.Saturation"))
                    (return-from jreturn (JR.i32 (* (slot-value (let ((*JR.enclosingInstance* this)) (GDRecolorizer_Hsl.jnew_1 (GDInstruction.jm_tintColor_1 (jm_text_1 this _arg)))) 'f_saturation) 100))))
                    ((or (equal jswitch "ColorConversion::Lightness") (equal jswitch "ColorConversion::this.gdUtil.Lightness"))
                    (return-from jreturn (JR.i32 (* (slot-value (let ((*JR.enclosingInstance* this)) (GDRecolorizer_Hsl.jnew_1 (GDInstruction.jm_tintColor_1 (jm_text_1 this _arg)))) 'f_lightness) 100))))
                    ((or (equal jswitch "LinkTools::CostSum") (equal jswitch "LinkTools::this.gdUtil.CostSum"))
                    (jm_collect_2 this (JR.trim _arg) (JR.lexicalField this 'f_other))
                    (if (jm_isEmpty_0 (JR.lexicalField this 'f_other))
                        (progn
                        (return-from jreturn 0.0d0)))
                    (return-from jreturn (jm_numericVariable_2 this (slot-value (jm_sourceLayer_1 this (JR.lexicalField this 'f_other)) 'f_gdObject) (GDLinkedGrid.jstatic_DISTANCE))))
                    ((or (equal jswitch "FPS::FPS") (equal jswitch "FPS::PreciseFPS"))
                    (return-from jreturn (jm_frameRate_0 (JR.lexicalField this 'f_state))))
                    ((or (equal jswitch "TimeDelta"))
                    (return-from jreturn (jm_TimeDelta_0 (JR.lexicalField this 'f_util))))
                    ((or (equal jswitch "SoundChannelVolume") (equal jswitch "MusicChannelVolume"))
                    (progn
                        (setf _volumeChannel (jm_get_1 (if (equal "SoundChannelVolume" _function) (slot-value (JR.lexicalField this 'f_game) 'f_soundChannels) (slot-value (JR.lexicalField this 'f_game) 'f_musicChannels)) (JR.i32 (jm_number_1 this _arg))))
                        (return-from jreturn (if (null _volumeChannel) 0 (+ (slot-value _volumeChannel 'f_volume) (slot-value _volumeChannel 'f_volumeFraction))))))
                    ((or (equal jswitch "MusicChannelPlayingOffset"))
                    (setf _music (jm_get_1 (slot-value (JR.lexicalField this 'f_game) 'f_musicChannels) (JR.i32 (jm_number_1 this _arg))))
                    (return-from jreturn (if (null _music) 0 (/ (coerce (jm_getMediaTime_0 (slot-value _music 'f_player)) 'double-float) 1000000.0d0))))
                    ((or (equal jswitch "TimeFromStart"))
                    (return-from jreturn (* (coerce (jm_sceneTime_0 (JR.lexicalField this 'f_state)) 'double-float) 0.001d0)))
                    ((or (equal jswitch "TimeScale"))
                    (return-from jreturn (slot-value (JR.lexicalField this 'f_state) 'f_timeScale)))
                    ((or (equal jswitch "LayerTimeScale"))
                    (return-from jreturn (jm_getOrDefault_2 (slot-value (JR.lexicalField this 'f_state) 'f_layerTimeScale) (jm_text_1 this _arg) 1.0d0)))
                    ((or (equal jswitch "Time"))
                    (return-from jreturn (coerce (jm_Time_1 (JR.lexicalField this 'f_util) (jm_text_1 this _arg)) 'double-float)))
                    ((or (equal jswitch "CameraZoom"))
                    (return-from jreturn (jm_cameraZoom_1 (JR.lexicalField this 'f_state) (jm_cameraLayer_1 this _arg))))
                    ((or (equal jswitch "CameraX") (equal jswitch "CameraCenterX"))
                    (return-from jreturn (+ (coerce (jm_cameraLeft_1 (JR.lexicalField this 'f_state) (jm_cameraLayer_1 this _arg)) 'double-float) (/ (coerce (jm_SceneWindowWidth_0 (JR.lexicalField this 'f_util)) 'double-float) 2.0d0))))
                    ((or (equal jswitch "CameraY") (equal jswitch "CameraCenterY"))
                    (return-from jreturn (+ (coerce (jm_cameraTop_1 (JR.lexicalField this 'f_state) (jm_cameraLayer_1 this _arg)) 'double-float) (/ (coerce (jm_SceneWindowHeight_0 (JR.lexicalField this 'f_util)) 'double-float) 2.0d0))))
                    ((or (equal jswitch "CameraRotation") (equal jswitch "VueRotation") (equal jswitch "CameraAngle"))
                    (return-from jreturn (jm_getOrDefault_2 (slot-value (JR.lexicalField this 'f_state) 'f_cameraAngles) (jm_cameraLayer_1 this _arg) 0.0d0)))
                    ((or (equal jswitch "CameraBorderLeft"))
                    (return-from jreturn (coerce (jm_cameraLeft_1 (JR.lexicalField this 'f_state) (jm_cameraLayer_1 this _arg)) 'double-float)))
                    ((or (equal jswitch "CameraBorderTop"))
                    (return-from jreturn (coerce (jm_cameraTop_1 (JR.lexicalField this 'f_state) (jm_cameraLayer_1 this _arg)) 'double-float)))
                    ((or (equal jswitch "CameraBorderRight"))
                    (return-from jreturn (coerce (JR.i32 (+ (jm_cameraLeft_1 (JR.lexicalField this 'f_state) (jm_cameraLayer_1 this _arg)) (jm_SceneWindowWidth_0 (JR.lexicalField this 'f_util)))) 'double-float)))
                    ((or (equal jswitch "CameraBorderBottom"))
                    (return-from jreturn (coerce (JR.i32 (+ (jm_cameraTop_1 (JR.lexicalField this 'f_state) (jm_cameraLayer_1 this _arg)) (jm_SceneWindowHeight_0 (JR.lexicalField this 'f_util)))) 'double-float)))
                    ((or (equal jswitch "ArrayTools::IndexOf") (equal jswitch "ArrayTools::this.gdUtil.IndexOf"))
                    (setf _splitAt (GDInstructionOperands.jm_operator_2 _arg ","))
                    (if (< _splitAt 0)
                        (progn
                        (return-from jreturn (coerce (JR.i32 (- 1)) 'double-float))))
                    (setf _sourceName (GDInstructionOperands.jm_path_1 (JR.trim (JR.substring _arg 0 _splitAt))))
                    (setf _items (jm_get_2 (JR.lexicalField this 'f_variables) (jm_scope_1 this _sourceName) _sourceName))
                    (if (not (jm_isArray_0 (JR.className _items)))
                        (progn
                        (return-from jreturn (coerce (JR.i32 (- 1)) 'double-float))))
                    (setf _sought (jm_number_1 this (JR.substring _arg (JR.i32 (+ _splitAt 1)))))
                    (progn
                        (setf _at 0)
                        (block jbreak (loop while (< _at (Array.jm_getLength_1 _items)) do
                            (block jcontinue
                        (setf _item (Array.jm_get_2 _items _at))
                        (if (and (numberp _item) (= (jm_doubleValue_0 _item) _sought))
                            (progn
                            (return-from jreturn (coerce _at 'double-float)))))
                            (setf _at (JR.i32 (+ _at 1))))))
                    (return-from jreturn (coerce (JR.i32 (- 1)) 'double-float)))
                    ((or (equal jswitch "Inventory::Count") (equal jswitch "Inventories::ItemCount") (equal jswitch "Inventories::this.gdUtil.ItemCount") (equal jswitch "Inventories::ItemCapacity") (equal jswitch "Inventories::this.gdUtil.ItemCapacity"))
                    (setf _separator (GDInstructionOperands.jm_operator_2 _arg ","))
                    (if (< _separator 0)
                        (progn
                        (return-from jreturn 0.0d0)))
                    (setf _inventoryName (jm_text_1 this (JR.substring _arg 0 _separator)))
                    (setf _itemName (jm_text_1 this (JR.substring _arg (JR.i32 (+ _separator 1)))))
                    (if (= (length _itemName) 0)
                        (progn
                        (return-from jreturn 0.0d0)))
                    (return-from jreturn (jm_numericVariable_2 this (JR.lexicalField this 'f_scene) (JR.concat (JR.concat (JR.concat (JR.concat "Inventories." _inventoryName) ".") _itemName) (JR.str (if (JR.endsWith _function "ItemCapacity") ".Capacity" ".Count"))))))
                    ((or (equal jswitch "SceneInstancesCount"))
                    (return-from jreturn (coerce (jm_countInstances_2 this (GDInstructionOperands.jm_path_1 _arg) nil) 'double-float)))
                    ((or (equal jswitch "PickedInstancesCount"))
                    (return-from jreturn (coerce (jm_countInstances_2 this (GDInstructionOperands.jm_path_1 _arg) t) 'double-float)))
                    ((or (equal jswitch "VariableChildCount"))
                    (return-from jreturn (coerce (jm_count_2 (JR.lexicalField this 'f_variables) (jm_scope_1 this _arg) (if (JR.contains _arg "][") (jm_structurePath_1 this _arg) (GDInstructionOperands.jm_path_1 _arg))) 'double-float)))
                    ((or (equal jswitch "GlobalVariableChildCount"))
                    (return-from jreturn (coerce (jm_count_2 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_game) (GDInstructionOperands.jm_path_1 _arg)) 'double-float)))
                    (t
                    (setf _dot (JR.indexOf _function (char-code #\.)))
                    (if (> _dot 0)
                        (progn
                        (setf _name (JR.substring _function 0 _dot))
                        (setf _method (JR.substring _function (JR.i32 (+ _dot 1))))
                        (setf _layer nil)
                        (if (and (< (JR.lexicalField this 'f_selected) (jm_size_0 (JR.lexicalField this 'f_selection))) (equal _name (slot-value (slot-value (jm_get_1 (JR.lexicalField this 'f_selection) (JR.lexicalField this 'f_selected)) 'f_gdObject) 'f_name)))
                            (progn
                            (setf _layer (jm_get_1 (JR.lexicalField this 'f_selection) (JR.lexicalField this 'f_selected))))
                            (progn
                            (jm_collect_2 this _name (JR.lexicalField this 'f_other))
                            (if (jm_isEmpty_0 (JR.lexicalField this 'f_other))
                                (progn
                                (return-from jreturn 0.0d0)))
                            (setf _layer (jm_sourceLayer_1 this (JR.lexicalField this 'f_other)))))
                        (setf _behaviorSeparator (JR.indexOf _method "::"))
                        (if (not (eq (slot-value _layer 'f_dialogueBox) (GDDialogueBox.jstatic_EMPTY)))
                            (progn
                            (if (equal _method "LineCount")
                                (progn
                                (return-from jreturn (coerce (jm_lineCount_0 (slot-value _layer 'f_dialogueBox)) 'double-float))))
                            (if (equal _method "CurrentLineIndex")
                                (progn
                                (return-from jreturn (coerce (jm_lineIndex_0 (slot-value _layer 'f_dialogueBox)) 'double-float))))))
                        (if (and (not (eq (slot-value _layer 'f_weaponHud) (GDWeaponHud.jstatic_EMPTY))) (equal _method "ActiveSlot"))
                            (progn
                            (return-from jreturn (jm_selected_0 (slot-value _layer 'f_weaponHud)))))
                        (if (JR.startsWith _method "FireBullet::")
                            (progn
                            (setf _stat (GDInstructionOperands.jm_term_1 (JR.substring _method (length "FireBullet::"))))
                            (if (equal _stat "ReloadTimeLeft")
                                (progn
                                (return-from jreturn (max 0 (- (jm_numericVariable_2 this (slot-value _layer 'f_gdObject) "__behavior.FireBullet.ReloadDuration") (jm_readObjectTimer_2 (JR.lexicalField this 'f_state) _layer "__FireBullet.ReloadingTimer"))))))
                            (if (or (or (or (equal _stat "ShotsPerReload") (equal _stat "ShotsBeforeNextReload")) (equal _stat "AmmoQuantity")) (equal _stat "ReloadDuration"))
                                (progn
                                (return-from jreturn (jm_numericVariable_2 this (slot-value _layer 'f_gdObject) (JR.concat "__behavior.FireBullet." _stat)))))))
                        (if (not (eq (slot-value _layer 'f_upgradePicker) (GDUpgradePicker.jstatic_EMPTY)))
                            (progn
                            (if (or (equal _method "RerollCount") (equal _method "this.gdUtil.RerollCount"))
                                (progn
                                (return-from jreturn (coerce (slot-value (slot-value _layer 'f_upgradePicker) 'f_rerolls) 'double-float))))
                            (if (or (equal _method "CardCount") (equal _method "this.gdUtil.CardCount"))
                                (progn
                                (return-from jreturn (coerce (jm_count_0 (slot-value _layer 'f_upgradePicker)) 'double-float))))))
                        (if (JR.startsWith _method "PlayingCard::")
                            (progn
                            (return-from jreturn (jm_behaviorValue_3 this _layer _function _arg))))
                        (if (and (and (> _behaviorSeparator 0) (JR.endsWith _method "Id")) (= (length _arg) 0))
                            (progn
                            (setf _behavior (JR.substring _method 0 (JR.i32 (+ _behaviorSeparator 2))))
                            (setf _property (GDInstructionOperands.jm_term_1 (JR.substring _method (JR.i32 (+ _behaviorSeparator 2)))))
                            (return-from jreturn (jm_numericVariable_2 this (slot-value _layer 'f_gdObject) (JR.concat _behavior _property)))))
                        (if (or (equal _method "TweenBehavior::Progress") (equal _method "TweenBehavior::this.gdUtil.Progress"))
                            (progn
                            (return-from jreturn (jm_progress_3 (slot-value (JR.lexicalField this 'f_state) 'f_tweens) _layer (jm_text_1 this _arg) (jm_sceneTime_0 (JR.lexicalField this 'f_state))))))
                        (if (or (or (equal "JoystickAngle" _method) (equal "JoystickForce" _method)) (equal "StickAngle" _method))
                            (progn
                            (return-from jreturn (jm_joystick_2 (JR.lexicalField this 'f_state) _layer (not (equal "JoystickForce" _method))))))
                        (if (and (equal "StickForce" _method) (typep (slot-value _layer 'f_gdObject) 'SoftJoystickInterface))
                            (progn
                            (return-from jreturn (jm_joystick_2 (JR.lexicalField this 'f_state) _layer nil))))
                        (if (or (equal _method "PlatformerObject::MaxSpeed") (equal _method "PlatformerObject::this.gdUtil.MaxSpeed"))
                            (progn
                            (return-from jreturn (jm_maximumSpeed_1 (slot-value (JR.lexicalField this 'f_state) 'f_platforms) _layer))))
                        (if (JR.startsWith _method "PlatformerObject::")
                            (progn
                            (setf _setting (JR.replace (JR.substring _method (JR.i32 (+ _behaviorSeparator 2))) "this.gdUtil." ""))
                            (let ((jswitch _setting))
                                (cond
                                    ((or (equal jswitch "Gravity"))
                                    (return-from jreturn (jm_gravity_1 (slot-value (JR.lexicalField this 'f_state) 'f_platforms) _layer)))
                                    ((or (equal jswitch "MaxFallingSpeed"))
                                    (return-from jreturn (jm_maxFall_1 (slot-value (JR.lexicalField this 'f_state) 'f_platforms) _layer)))
                                    ((or (equal jswitch "JumpSustainTime"))
                                    (return-from jreturn (jm_sustain_1 (slot-value (JR.lexicalField this 'f_state) 'f_platforms) _layer)))
                                    ((or (equal jswitch "JumpSpeed"))
                                    (return-from jreturn (jm_jumpSpeed_1 (slot-value (JR.lexicalField this 'f_state) 'f_platforms) _layer)))))))
                        (if (JR.startsWith _method "PlatformerEvaluator::")
                            (progn
                            (setf _measurement (JR.replace (JR.substring _method (JR.i32 (+ _behaviorSeparator 2))) "this.gdUtil." ""))
                            (setf _jumpSeparator (GDInstructionOperands.jm_operator_2 _arg ","))
                            (if (or (equal _measurement "JumpPeakY") (equal _measurement "JumpPeakTime"))
                                (progn
                                (return-from jreturn (jm_evaluateJump_4 (slot-value (JR.lexicalField this 'f_state) 'f_platforms) _layer _measurement 0 (jm_number_1 this _arg)))))
                            (if (and (>= _jumpSeparator 0) (or (or (equal _measurement "JumpY") (equal _measurement "JumpUpTime")) (equal _measurement "JumpDownTime")))
                                (progn
                                (return-from jreturn (jm_evaluateJump_4 (slot-value (JR.lexicalField this 'f_state) 'f_platforms) _layer _measurement (jm_number_1 this (JR.substring _arg 0 _jumpSeparator)) (jm_number_1 this (JR.substring _arg (JR.i32 (+ _jumpSeparator 1))))))))))
                        (if (or (JR.endsWith _method "::CurrentSpeed") (JR.endsWith _method "::this.gdUtil.CurrentSpeed"))
                            (progn
                            (return-from jreturn (jm_horizontalSpeed_1 (slot-value (JR.lexicalField this 'f_state) 'f_platforms) _layer))))
                        (if (or (JR.startsWith _method "Physics2::") (JR.startsWith _method "Physics2Behavior::"))
                            (progn
                            (setf _property (JR.replace (JR.substring _method (JR.i32 (+ (JR.indexOf _method "::") 2))) "this.gdUtil." ""))
                            (if (equal _property "TimeScale")
                                (progn
                                (return-from jreturn (jm_timeScale_0 (jm_physics_0 (JR.lexicalField this 'f_state))))))
                            (if (and (JR.contains _property "Joint") (not (equal _property "JointReactionForce")))
                                (progn
                                (return-from jreturn (jm_jointValue_2 (jm_physics_0 (JR.lexicalField this 'f_state)) _property (JR.i32 (jm_number_1 this _arg))))))
                            (if (equal _property "Mass")
                                (progn
                                (return-from jreturn (jm_mass_1 (jm_physics_0 (JR.lexicalField this 'f_state)) _layer))))
                            (if (equal _property "MassCenterX")
                                (progn
                                (return-from jreturn (jm_massCenter_2 (jm_physics_0 (JR.lexicalField this 'f_state)) _layer t))))
                            (if (equal _property "MassCenterY")
                                (progn
                                (return-from jreturn (jm_massCenter_2 (jm_physics_0 (JR.lexicalField this 'f_state)) _layer nil))))
                            (if (equal _property "LinearVelocityAngle")
                                (progn
                                (if (not (jm_ready_0 (jm_physics_0 (JR.lexicalField this 'f_state))))
                                    (progn
                                    (return-from jreturn 0.0d0)))
                                (return-from jreturn (JR.toDegrees (atan (jm_velocity_2 (jm_physics_0 (JR.lexicalField this 'f_state)) _layer nil) (jm_velocity_2 (jm_physics_0 (JR.lexicalField this 'f_state)) _layer t))))))
                            (if (or (equal _property "LinearVelocity") (equal _property "LinearVelocityLength"))
                                (progn
                                (if (not (jm_ready_0 (jm_physics_0 (JR.lexicalField this 'f_state))))
                                    (progn
                                    (return-from jreturn 0.0d0)))
                                (return-from jreturn (JR.hypot (jm_velocity_2 (jm_physics_0 (JR.lexicalField this 'f_state)) _layer t) (jm_velocity_2 (jm_physics_0 (JR.lexicalField this 'f_state)) _layer nil)))))
                            (if (or (equal _property "LinearVelocityX") (equal _property "LinearVelocityY"))
                                (progn
                                (if (jm_ready_0 (jm_physics_0 (JR.lexicalField this 'f_state)))
                                    (progn
                                    (return-from jreturn (jm_velocity_2 (jm_physics_0 (JR.lexicalField this 'f_state)) _layer (JR.endsWith _property "X")))))))))
                        (if (or (JR.endsWith _method "::JointReactionForce") (JR.endsWith _method "::this.gdUtil.JointReactionForce"))
                            (progn
                            (return-from jreturn (jm_reactionForce_1 (jm_physics_0 (JR.lexicalField this 'f_state)) (JR.i32 (jm_number_1 this _arg))))))
                        (if (JR.startsWith _method "RectangleMovement::")
                            (progn
                            (return-from jreturn (jm_value_1 (slot-value _layer 'f_rectanglePath) (JR.replace (JR.substring _method (JR.i32 (+ (JR.lastIndexOf _method (char-code #\:)) 1))) "this.gdUtil." "")))))
                        (if (and (JR.startsWith _method "SpeedPathMovement::") (JR.endsWith _method "MovementAngle"))
                            (progn
                            (return-from jreturn (jm_angle_1 (slot-value (JR.lexicalField this 'f_state) 'f_curves) _layer))))
                        (if (and (JR.startsWith _method "SpeedPathMovement::") (JR.endsWith _method "Speed"))
                            (progn
                            (return-from jreturn (jm_speed_1 (slot-value (JR.lexicalField this 'f_state) 'f_curves) _layer))))
                        (if (or (equal "TopDownMovement::Angle" _method) (equal "TopDownMovement::this.gdUtil.Angle" _method))
                            (progn
                            (return-from jreturn (jm_angle_1 (slot-value (JR.lexicalField this 'f_state) 'f_topDown) _layer))))
                        (if (or (equal _method "Territory::Completion") (equal _method "Territory::this.gdUtil.Completion"))
                            (progn
                            (return-from jreturn (coerce (jm_completion_0 (slot-value _layer 'f_field)) 'double-float))))
                        (if (JR.startsWith _method "MarchingSquaresBehavior::")
                            (progn
                            (setf _fieldMethod (GDInstructionOperands.jm_term_1 (JR.substring _method (JR.i32 (+ (JR.indexOf _method "::") 2)))))
                            (if (equal "CellWidth" _fieldMethod)
                                (progn
                                (return-from jreturn (jm_cellWidth_0 (slot-value _layer 'f_field)))))
                            (if (equal "CellHeight" _fieldMethod)
                                (progn
                                (return-from jreturn (jm_cellHeight_0 (slot-value _layer 'f_field)))))
                            (if (equal "ContourThreshold" _fieldMethod)
                                (progn
                                (return-from jreturn (jm_threshold_0 (slot-value _layer 'f_field)))))
                            (if (equal "DimensionX" _fieldMethod)
                                (progn
                                (return-from jreturn (coerce (jm_columns_0 (slot-value _layer 'f_field)) 'double-float))))
                            (if (equal "DimensionY" _fieldMethod)
                                (progn
                                (return-from jreturn (coerce (jm_rows_0 (slot-value _layer 'f_field)) 'double-float))))
                            (if (or (equal "AreaLeft" _fieldMethod) (equal "AreaTop" _fieldMethod))
                                (progn
                                (return-from jreturn 0.0d0)))
                            (if (equal "AreaRight" _fieldMethod)
                                (progn
                                (return-from jreturn (coerce (jm_width_0 (slot-value _layer 'f_field)) 'double-float))))
                            (if (equal "AreaBottom" _fieldMethod)
                                (progn
                                (return-from jreturn (coerce (jm_height_0 (slot-value _layer 'f_field)) 'double-float))))
                            (if (or (or (equal "NormalX" _fieldMethod) (equal "NormalY" _fieldMethod)) (equal "NormalZ" _fieldMethod))
                                (progn
                                (setf _normalSeparator (GDInstructionOperands.jm_operator_2 _arg ","))
                                (return-from jreturn (jm_normal_3 (slot-value _layer 'f_field) (jm_number_1 this (JR.substring _arg 0 _normalSeparator)) (jm_number_1 this (JR.substring _arg (JR.i32 (+ _normalSeparator 1)))) (JR.i32 (- (JR.charAt _fieldMethod 6) (char-code #\X)))))))
                            (if (equal "FieldValue" _fieldMethod)
                                (progn
                                (setf _pointComma (GDInstructionOperands.jm_operator_2 _arg ","))
                                (return-from jreturn (jm_valueAt_2 (slot-value _layer 'f_field) (jm_number_1 this (JR.substring _arg 0 _pointComma)) (jm_number_1 this (JR.substring _arg (JR.i32 (+ _pointComma 1))))))))))
                        (if (and (and (JR.contains _method "::") (not (JR.startsWith _method "DraggableSliderControl::"))) (not (JR.startsWith _method "Physics2::this.gdUtil.LinearVelocity")))
                            (progn
                            (return-from jreturn (jm_behaviorValue_3 this _layer _function _arg))))
                        (if (or (equal _method "Charges") (equal _method "this.gdUtil.Charges"))
                            (progn
                            (return-from jreturn (coerce (jm_charges_1 (slot-value _layer 'f_abilities) (jm_text_1 this _arg)) 'double-float))))
                        (if (equal _method "ForceLength")
                            (progn
                            (return-from jreturn (jm_speed_1 (slot-value (JR.lexicalField this 'f_state) 'f_eventForces) _layer))))
                        (if (or (equal _method "ForceX") (equal _method "ForceY"))
                            (progn
                            (return-from jreturn (jm_component_3 (slot-value (JR.lexicalField this 'f_state) 'f_eventForces) _layer (equal _method "ForceX") (jm_frameIndex_0 (JR.lexicalField this 'f_state))))))
                        (if (equal _method "ForceAngle")
                            (progn
                            (return-from jreturn (jm_angle_1 (slot-value (JR.lexicalField this 'f_state) 'f_eventForces) _layer))))
                        (if (equal _method "ObjectTimerElapsedTime")
                            (progn
                            (return-from jreturn (jm_readObjectTimer_2 (JR.lexicalField this 'f_state) _layer (jm_text_1 this _arg)))))
                        (if (equal _method "AngleToObject")
                            (progn
                            (jm_collect_2 this (JR.trim _arg) (JR.lexicalField this 'f_other))
                            (if (jm_isEmpty_0 (JR.lexicalField this 'f_other))
                                (progn
                                (return-from jreturn 0.0d0)))
                            (setf _center (slot-value (jm_sourceLayer_1 this (JR.lexicalField this 'f_other)) 'f_gdObject))
                            (return-from jreturn (JR.toDegrees (atan (JR.i32 (- (jm_CenterY_0 _center) (jm_CenterY_0 (slot-value _layer 'f_gdObject)))) (JR.i32 (- (jm_CenterX_0 _center) (jm_CenterX_0 (slot-value _layer 'f_gdObject)))))))))
                        (if (equal _method "AngleToPosition")
                            (progn
                            (setf _angleSeparatorForPoint (GDInstructionOperands.jm_operator_2 _arg ","))
                            (return-from jreturn (JR.toDegrees (atan (- (jm_number_1 this (JR.substring _arg (JR.i32 (+ _angleSeparatorForPoint 1)))) (coerce (jm_CenterY_0 (slot-value _layer 'f_gdObject)) 'double-float)) (- (jm_number_1 this (JR.substring _arg 0 _angleSeparatorForPoint)) (coerce (jm_CenterX_0 (slot-value _layer 'f_gdObject)) 'double-float)))))))
                        (if (equal _method "VariableChildCount")
                            (progn
                            (return-from jreturn (coerce (jm_count_2 (JR.lexicalField this 'f_variables) (slot-value _layer 'f_gdObject) (GDInstructionOperands.jm_path_1 _arg)) 'double-float))))
                        (if (equal _method "Sprite")
                            (progn
                            (return-from jreturn (jm_getFrame_0 (jm_getIndexedAnimationInterface_0 _layer)))))
                        (if (equal _method "XOffset")
                            (progn
                            (return-from jreturn (slot-value _layer 'f_textureOffsetX))))
                        (if (equal _method "YOffset")
                            (progn
                            (return-from jreturn (slot-value _layer 'f_textureOffsetY))))
                        (if (equal _method "ClaimedReward")
                            (progn
                            (return-from jreturn (jm_numericVariable_2 this (slot-value _layer 'f_gdObject) "ClaimedAmount"))))
                        (if (equal _method "ActiveSlot")
                            (progn
                            (return-from jreturn (jm_numericVariable_2 this (slot-value _layer 'f_gdObject) "ActiveSlotNum"))))
                        (if (equal _method "Variable")
                            (progn
                            (return-from jreturn (jm_numericVariable_2 this (slot-value _layer 'f_gdObject) _arg))))
                        (if (equal "Physics2::this.gdUtil.LinearVelocityX" _method)
                            (progn
                            (return-from jreturn (coerce (jm_isMovingX_0 _layer) 'double-float))))
                        (if (equal "Physics2::this.gdUtil.LinearVelocityY" _method)
                            (progn
                            (return-from jreturn (coerce (jm_isMovingY_0 _layer) 'double-float))))
                        (if (equal "DistanceToPosition" _method)
                            (progn
                            (setf _distanceComma (GDInstructionOperands.jm_operator_2 _arg ","))
                            (return-from jreturn (JR.hypot (- (jm_number_1 this (JR.substring _arg 0 _distanceComma)) (coerce (jm_CenterX_0 (slot-value _layer 'f_gdObject)) 'double-float)) (- (jm_number_1 this (JR.substring _arg (JR.i32 (+ _distanceComma 1)))) (coerce (jm_CenterY_0 (slot-value _layer 'f_gdObject)) 'double-float))))))
                        (if (equal "Distance" _method)
                            (progn
                            (jm_collect_2 this _arg (JR.lexicalField this 'f_other))
                            (if (jm_isEmpty_0 (JR.lexicalField this 'f_other))
                                (progn
                                (return-from jreturn 0.0d0)))
                            (setf _target (slot-value (jm_get_1 (JR.lexicalField this 'f_other) 0) 'f_gdObject))
                            (return-from jreturn (JR.hypot (JR.i32 (- (jm_CenterX_0 _target) (jm_CenterX_0 (slot-value _layer 'f_gdObject)))) (JR.i32 (- (jm_CenterY_0 _target) (jm_CenterY_0 (slot-value _layer 'f_gdObject))))))))
                        (if (equal "ChosenLevel" _method)
                            (progn
                            (return-from jreturn (coerce (slot-value (slot-value _layer 'f_selector) 'f_chosen) 'double-float))))
                        (if (equal "ItemLevel" _method)
                            (progn
                            (return-from jreturn (coerce (jm_level_1 (slot-value _layer 'f_shop) (jm_text_1 this _arg)) 'double-float))))
                        (if (equal "Money" _method)
                            (progn
                            (return-from jreturn (coerce (jm_money_1 (slot-value _layer 'f_shop) (jm_text_1 this _arg)) 'double-float))))
                        (if (or (equal "Scale::Value" _method) (equal "Scale::this.gdUtil.Value" _method))
                            (progn
                            (return-from jreturn (slot-value (slot-value _layer 'f_gdObject) 'f_scaleX))))
                        (if (or (equal "Value" _method) (equal "this.gdUtil.Value" _method))
                            (progn
                            (return-from jreturn (jm_get_1 (slot-value (JR.lexicalField this 'f_state) 'f_panelControls) _layer))))
                        (if (or (equal "DraggableSliderControl::this.gdUtil.Value" _method) (equal "DraggableSliderControl::Value" _method))
                            (progn
                            (return-from jreturn (jm_getOrDefault_2 (slot-value (JR.lexicalField this 'f_state) 'f_sliderValues) _layer 0.0d0))))
                        (if (and (and (or (equal "PointX" _method) (equal "PointY" _method)) (jm_hasPhysics_0 (JR.lexicalField this 'f_state))) (jm_hasAnchor_2 (jm_physics_0 (JR.lexicalField this 'f_state)) _layer (GDInstructionOperands.jm_path_1 (GDInstructionOperands.jm_unquote_1 _arg))))
                            (progn
                            (return-from jreturn (jm_anchorValue_3 (jm_physics_0 (JR.lexicalField this 'f_state)) _layer (GDInstructionOperands.jm_path_1 (GDInstructionOperands.jm_unquote_1 _arg)) (equal "PointX" _method)))))
                        (if (or (equal "PointX" _method) (equal "PointY" _method))
                            (progn
                            (setf _horizontal (equal "PointX" _method))
                            (setf _point (GDInstructionOperands.jm_path_1 (GDInstructionOperands.jm_unquote_1 _arg)))
                            (if (and (jm_hasOffsetOrigin_2 (JR.lexicalField this 'f_state) (slot-value _layer 'f_gdObject) _point) (not (jm_usesLayerBounds_1 (slot-value (JR.lexicalField this 'f_state) 'f_platforms) _layer)))
                                (progn
                                (return-from jreturn (coerce (jm_spriteWorldPoint_3 (JR.lexicalField this 'f_state) (slot-value _layer 'f_gdObject) _point _horizontal) 'double-float))))
                            (setf _coordinate (jm_pointOffset_4 (JR.lexicalField this 'f_state) _layer _point (if _horizontal 0 1) (if _horizontal (JR.lexicalField this 'f_pointOffsetX) (JR.lexicalField this 'f_pointOffsetY))))
                            (setf _scale (if _horizontal (slot-value (slot-value _layer 'f_gdObject) 'f_scaleX) (slot-value (slot-value _layer 'f_gdObject) 'f_scaleY)))
                            (setf _offset (JR.round (JR.i32 (* (abs _scale) _coordinate))))
                            (setf _dimension (if _horizontal (slot-value (slot-value _layer 'f_gdObject) 'f_width) (slot-value (slot-value _layer 'f_gdObject) 'f_height)))
                            (return-from jreturn (coerce (JR.i32 (+ (if _horizontal (jm_getXP_0 _layer) (jm_getYP_0 _layer)) (if (< _scale 0.0f0) (JR.i32 (- _dimension _offset)) _offset))) 'double-float))))
                        (return-from jreturn (jm_expressionProperty_2 this (slot-value _layer 'f_gdObject) _method)))))))
            (JR.throw (JR.newException "IllegalArgumentException" (JR.concat "Unsupported numeric expression " _expression)))))
        (if (jm_containsKey_1 (JR.lexicalField this 'f_arguments) _expression)
            (progn
            (return-from jreturn (Double.jm_parseDouble_1 (JR.toString (jm_get_1 (JR.lexicalField this 'f_arguments) _expression))))))
        (if (jm_containsKey_1 (slot-value (JR.lexicalField this 'f_state) 'f_eventNumbers) _expression)
            (progn
            (return-from jreturn (jm_get_1 (slot-value (JR.lexicalField this 'f_state) 'f_eventNumbers) _expression))))
        (setf _arrayStart (JR.indexOf _expression (char-code #\[)))
        (setf _arrayEnd (JR.indexOf _expression "]." (JR.i32 (+ _arrayStart 1))))
        (if (and (and (> _arrayStart 0) (> _arrayEnd _arrayStart)) (not (jm_isEmpty_0 (slot-value (JR.lexicalField this 'f_state) 'f_structureStrings))))
            (progn
            (setf _arrayName (GDInstructionOperands.jm_path_1 (JR.substring _expression 0 _arrayStart)))
            (setf _item (JR.i32 (jm_number_1 this (JR.substring _expression (JR.i32 (+ _arrayStart 1)) _arrayEnd))))
            (setf _key (JR.concat (JR.concat (JR.concat _arrayName (JR.charString (char-code #\[))) (JR.str _item)) (JR.substring _expression _arrayEnd)))
            (if (jm_containsKey_1 (slot-value (JR.lexicalField this 'f_state) 'f_structureStrings) _key)
                (progn
                (setf _valueText (jm_get_1 (slot-value (JR.lexicalField this 'f_state) 'f_structureStrings) _key))
                (return-from jreturn (if (= (length _valueText) 0) 0 (Double.jm_parseDouble_1 _valueText)))))))
        (setf _dot (JR.indexOf _expression (char-code #\.)))
        (if (and (> _dot 0) (not (JR.startsWith _expression "this.")))
            (progn
            (jm_collect_2 this (JR.substring _expression 0 _dot) (JR.lexicalField this 'f_other))
            (if (not (jm_isEmpty_0 (JR.lexicalField this 'f_other)))
                (progn
                (setf _owner (slot-value (jm_sourceLayer_1 this (JR.lexicalField this 'f_other)) 'f_gdObject))
                (setf _path (JR.substring _expression (JR.i32 (+ _dot 1))))
                (setf _bracket (JR.indexOf _path (char-code #\[)))
                (if (and (> _bracket 0) (JR.endsWith _path "]"))
                    (progn
                    (setf _fieldName (JR.substring _path 0 _bracket))
                    (if (not (jm_has_2 (JR.lexicalField this 'f_variables) _owner _fieldName))
                        (progn
                        (return-from jreturn 0.0d0)))
                    (setf _array (jm_get_2 (JR.lexicalField this 'f_variables) _owner _fieldName))
                    (setf _index (JR.i32 (jm_number_1 this (JR.substring _path (JR.i32 (+ _bracket 1)) (JR.i32 (- (length _path) 1))))))
                    (if (or (or (not (jm_isArray_0 (JR.className _array))) (< _index 0)) (>= _index (Array.jm_getLength_1 _array)))
                        (progn
                        (return-from jreturn 0.0d0)))
                    (return-from jreturn (Double.jm_parseDouble_1 (JR.toString (Array.jm_get_2 _array _index))))))
                (return-from jreturn (jm_numericVariable_2 this _owner _path))))))
        (setf _bracketStart (JR.indexOf _expression (char-code #\[)))
        (if (and (> _bracketStart 0) (JR.endsWith _expression "]"))
            (progn
            (setf _container (JR.substring _expression 0 _bracketStart))
            (setf _parent (jm_scope_1 this _container))
            (setf _field (GDInstructionOperands.jm_path_1 _container))
            (if (not (jm_has_2 (JR.lexicalField this 'f_variables) _parent _field))
                (progn
                (return-from jreturn 0.0d0)))
            (setf _values (jm_get_2 (JR.lexicalField this 'f_variables) _parent _field))
            (if (and (not (jm_isArray_0 (JR.className _values))) (JR.contains (JR.substring _expression _bracketStart) "."))
                (progn
                (return-from jreturn (jm_numericVariable_2 this _parent (jm_structurePath_1 this _expression)))))
            (setf _nested (JR.indexOf _expression "][" (JR.i32 (+ _bracketStart 1))))
            (if (and (> _nested 0) (vectorp _values))
                (progn
                (setf _row (JR.i32 (jm_number_1 this (JR.substring _expression (JR.i32 (+ _bracketStart 1)) _nested))))
                (setf _col (JR.i32 (jm_number_1 this (JR.substring _expression (JR.i32 (+ _nested 2)) (JR.i32 (- (length _expression) 1))))))
                (setf _rows _values)
                (if (or (or (or (< _row 0) (>= _row (length _rows))) (< _col 0)) (>= _col (length (aref _rows _row))))
                    (progn
                    (return-from jreturn 0.0d0)))
                (return-from jreturn (Double.jm_parseDouble_1 (aref (aref _rows _row) _col)))))
            (setf _index (JR.i32 (jm_number_1 this (JR.substring _expression (JR.i32 (+ _bracketStart 1)) (JR.i32 (- (length _expression) 1))))))
            (if (or (or (not (jm_isArray_0 (JR.className _values))) (< _index 0)) (>= _index (Array.jm_getLength_1 _values)))
                (progn
                (return-from jreturn 0.0d0)))
            (setf _entry (Array.jm_get_2 _values _index))
            (if (null _entry)
                (progn
                (return-from jreturn 0.0d0)))
            (if (numberp _entry)
                (progn
                (return-from jreturn (jm_doubleValue_0 _entry))))
            (return-from jreturn (Double.jm_parseDouble_1 (JR.toString _entry)))))
        (return-from jreturn (jm_numericVariable_2 this (jm_scope_1 this _expression) (GDInstructionOperands.jm_path_1 _expression))))))


(JR.classPackage "GDInstructionOperands" "org.allbinary.game.canvas")

