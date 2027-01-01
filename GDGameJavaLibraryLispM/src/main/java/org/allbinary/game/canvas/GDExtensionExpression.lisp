;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Event-based extension wrapper with a fresh parameter and object scope on every invocation. 
(defclass GDExtensionExpression (GDNode)
  ((f_game :initform nil)
   (f_registry :initform nil)
   (f_names :initform nil)
   (f_result :initform nil)))

(defclass GDExtensionExpression_Frame (GDInstructionOperands)
  ((f_groups :initform nil)
   (f_factories :initform nil)
   (f_iterationCount :initform 0)
   (f_result :initform 0.0d0)
   (f_returned :initform nil)
   (f_hasReturn :initform nil)
   (f_receiverDeleted :initform nil)
   (f_registry :initform nil)
   (f_extension :initform nil)
   (f_behaviorType :initform nil)
   (f_opacity :initform 0)
   (f_outlineOpacity :initform 0)
   (f_outlineWidth :initform 0)
   (f_fillColor :initform nil)
   (f_outlineColor :initform nil)))

        
(unless (fboundp 'jm_canContinue_0) (defgeneric jm_canContinue_0 (this)))
(defmethod jm_canContinue_0 ((this GDExtensionExpression_Frame))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (if (> (setf (JR.lexicalField this 'f_iterationCount) (JR.i32 (+ (JR.lexicalField this 'f_iterationCount) 1))) 1000000)
                (progn
                (JR.throw (JR.newException "IllegalStateException" "Extension loop did not finish"))))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_repetitions_1) (defgeneric jm_repetitions_1 (this p1)))
(defmethod jm_repetitions_1 ((this GDExtensionExpression_Frame) _expression)
  (declare (ignorable this _expression))
  (let ()
    (block jreturn
            (return-from jreturn (max 0 (JR.i32 (jm_number_1 this _expression)))))))

        
(unless (fboundp 'jm_indexedPath_1) (defgeneric jm_indexedPath_1 (this p1)))
(defmethod jm_indexedPath_1 ((this GDExtensionExpression_Frame) _path)
  (declare (ignorable this _path))
  (let (_start _result _end _key)
  (declare (ignorable _start _result _end _key))
    (block jreturn
            (setf _start (JR.indexOf _path (char-code #\[)))
            (if (< _start 0)
                (progn
                (return-from jreturn _path)))
            (setf _result (StringBuilder.jnew_1 (JR.substring _path 0 _start)))
            (block jbreak (loop while (>= _start 0) do
                    (block jcontinue
                (setf _end (JR.indexOf _path (char-code #\]) (JR.i32 (+ _start 1))))
                (if (< _end 0)
                    (progn
                    (JR.throw (JR.newException "IllegalArgumentException" _path))))
                (setf _key (JR.substring _path (JR.i32 (+ _start 1)) _end))
                (if (JR.contains _key "GetArgumentAsString(")
                    (progn
                    (jm_append_1 (jm_append_1 _result (code-char (logand #xffff (char-code #\.)))) (jm_text_1 this _key)))
                    (if (stringp (jm_get_1 (JR.lexicalField this 'f_arguments) _key))
                    (progn
                    (jm_append_1 (jm_append_1 _result (code-char (logand #xffff (char-code #\.)))) (jm_get_1 (JR.lexicalField this 'f_arguments) _key)))
                    (progn
                    (jm_append_1 (jm_append_1 _result (code-char (logand #xffff (char-code #\.)))) (JR.i32 (jm_number_1 this _key))))))
                (setf _start (JR.indexOf _path (char-code #\[) (JR.i32 (+ _end 1))))
                (jm_append_3 _result _path (JR.i32 (+ _end 1)) (if (< _start 0) (length _path) _start)))))
            (return-from jreturn (jm_toString_0 _result)))))

        
(defun GDExtensionExpression_Frame.jnew_3 (_scene _game _registry)
  (declare (ignorable _scene _game _registry))
  (let ((this (make-instance 'GDExtensionExpression_Frame)))
    (JR.rememberOuter this)
    (GDExtensionExpression_Frame.jinit_3 this _scene _game _registry)
    this))

(defun GDExtensionExpression_Frame.jinit_3 (this _scene _game _registry)
  (declare (ignorable this _scene _game _registry))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDInstructionOperands" 2 this _scene _game)
        (setf (slot-value this 'f_groups) (HashMap.jnew_0))
        (setf (slot-value this 'f_factories) (HashMap.jnew_0))
        
        
        (setf (slot-value this 'f_returned) 0)
        
        
        
        (setf (slot-value this 'f_extension) "")
        (setf (slot-value this 'f_behaviorType) "")
        (setf (slot-value this 'f_opacity) 255)
        (setf (slot-value this 'f_outlineOpacity) 255)
        
        (setf (slot-value this 'f_fillColor) "255;255;255")
        (setf (slot-value this 'f_outlineColor) "0;0;0") nil)
            (setf (JR.lexicalField this 'f_registry) _registry)))
  this)

        
(unless (fboundp 'jm_bind_2) (defgeneric jm_bind_2 (this p1 p2)))
(defmethod jm_bind_2 ((this GDExtensionExpression_Frame) _name _value)
  (declare (ignorable this _name _value))
  (let (_layers _factory _layer _group _i)
  (declare (ignorable _layers _factory _layer _group _i))
    (block jreturn
            (setf _layers (ArrayList.jnew_0))
            (if (typep _value 'GDExtensionObjectList)
                (progn
                (setf _factory _value)
                (jm_put_2 (JR.lexicalField this 'f_factories) _name _factory)
                (jm_bind_2 this _name (slot-value _factory 'f_instances))
                (return-from jreturn)))
            (if (typep _value 'BasicArrayList)
                (progn
                (setf _group _value)
                (progn
                    (setf _i 0)
                    (block jbreak (loop while (< _i (jm_size_0 _group)) do
                        (block jcontinue
                    (jm_add_1 _layers (jm_get_1 _group _i)))
                        (setf _i (JR.i32 (+ _i 1)))))))
                (if (vectorp _value)
                (progn
                (let* ((jitems _value) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_layer (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                        (block jcontinue
                    (if (not (null _layer))
                        (progn
                        (jm_add_1 _layers _layer)))))))))
                (if (typep _value 'GDGameLayer)
                (progn
                (jm_add_1 _layers _value))
                (progn
                (jm_put_2 (JR.lexicalField this 'f_arguments) _name _value)
                (return-from jreturn)))))
            (jm_put_2 (JR.lexicalField this 'f_groups) _name _layers)
            (if (not (jm_isEmpty_0 _layers))
                (progn
                (jm_select_2 this _name (jm_get_1 _layers 0)))))))

        
(unless (fboundp 'jm_layers_1) (defgeneric jm_layers_1 (this p1)))
(defmethod jm_layers_1 ((this GDExtensionExpression_Frame) _name)
  (declare (ignorable this _name))
  (let ()
    (block jreturn
            (if (not (jm_containsKey_1 (JR.lexicalField this 'f_groups) _name))
                (progn
                (JR.throw (JR.newException "IllegalArgumentException" (JR.concat "No object argument " _name)))))
            (return-from jreturn (jm_get_1 (JR.lexicalField this 'f_groups) _name)))))

        
(unless (fboundp 'jm_snapshot_1) (defgeneric jm_snapshot_1 (this p1)))
(defmethod jm_snapshot_1 ((this GDExtensionExpression_Frame) _name)
  (declare (ignorable this _name))
  (let ()
    (block jreturn
            (return-from jreturn (ArrayList.jnew_1 (jm_layers_1 this _name))))))

        
(unless (fboundp 'jm_select_2) (defgeneric jm_select_2 (this p1 p2)))
(defmethod jm_select_2 ((this GDExtensionExpression_Frame) _name _layer)
  (declare (ignorable this _name _layer))
  (let ()
    (block jreturn
            (jm_put_2 (JR.lexicalField this 'f_arguments) _name _layer))))

        
(unless (fboundp 'jm_collect_2) (defgeneric jm_collect_2 (this p1 p2)))
(defmethod jm_collect_2 ((this GDExtensionExpression_Frame) _name _list)
  (declare (ignorable this _name _list))
  (let ()
    (block jreturn
            (if (jm_containsKey_1 (JR.lexicalField this 'f_groups) _name)
                (progn
                (jm_clear_0 _list)
                (if (typep (jm_get_1 (JR.lexicalField this 'f_arguments) _name) 'GDGameLayer)
                    (progn
                    (jm_add_1 _list (jm_get_1 (JR.lexicalField this 'f_arguments) _name)))))
                (progn
                (JR.superCall (quote GDInstructionOperands) (function jm_collect_2) this _name _list))))))

        
(unless (fboundp 'jm_countInstances_2) (defgeneric jm_countInstances_2 (this p1 p2)))
(defmethod jm_countInstances_2 ((this GDExtensionExpression_Frame) _name _picked)
  (declare (ignorable this _name _picked))
  (let ()
    (block jreturn
            (if (jm_containsKey_1 (JR.lexicalField this 'f_groups) _name)
                (progn
                (return-from jreturn (jm_size_0 (jm_get_1 (JR.lexicalField this 'f_groups) _name)))))
            (return-from jreturn (JR.superCall (quote GDInstructionOperands) (function jm_countInstances_2) this _name _picked)))))

        
(unless (fboundp 'jm_childKeys_1) (defgeneric jm_childKeys_1 (this p1)))
(defmethod jm_childKeys_1 ((this GDExtensionExpression_Frame) _source)
  (declare (ignorable this _source))
  (let (_keys _container _i _key)
  (declare (ignorable _keys _container _i _key))
    (block jreturn
            (setf _keys (ArrayList.jnew_0))
            (setf _container (jm_get_2 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_scene) _source))
            (if (typep _container 'Map)
                (progn
                (let* ((jitems (jm_keySet_0 _container)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_key (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                        (block jcontinue
                    (jm_add_1 _keys (JR.str _key))))))))
                (if (jm_isArray_0 (JR.className _container))
                (progn
                (progn
                    (setf _i 0)
                    (block jbreak (loop while (< _i (Array.jm_getLength_1 _container)) do
                        (block jcontinue
                    (jm_add_1 _keys (JR.str _i)))
                        (setf _i (JR.i32 (+ _i 1)))))))))
            (return-from jreturn _keys))))

        
(unless (fboundp 'jm_bindChild_4) (defgeneric jm_bindChild_4 (this p1 p2 p3 p4)))
(defmethod jm_bindChild_4 ((this GDExtensionExpression_Frame) _source _key _keyName _valueName)
  (declare (ignorable this _source _key _keyName _valueName))
  (let (_container _child)
  (declare (ignorable _container _child))
    (block jreturn
            (setf _container (jm_get_2 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_scene) _source))
            (setf _child (if (typep _container 'Map) (jm_get_1 _container _key) (Array.jm_get_2 _container (Integer.jm_parseInt_1 _key))))
            (if (not (= (length _keyName) 0))
                (progn
                (jm_put_2 (JR.lexicalField this 'f_arguments) _keyName _key)))
            (if (not (= (length _valueName) 0))
                (progn
                (jm_put_2 (JR.lexicalField this 'f_arguments) _valueName _child))))))

        
(unless (fboundp 'jm_animateClones_0) (defgeneric jm_animateClones_0 (this)))
(defmethod jm_animateClones_0 ((this GDExtensionExpression_Frame))
  (declare (ignorable this))
  (let (_source _shadows)
  (declare (ignorable _source _shadows))
    (block jreturn
            (setf _source (jm_target_1 this "Object"))
            (if (jm_isDestroyed_0 _source)
                (progn
                (return-from jreturn)))
            (setf _shadows (jm_get_1 (slot-value (JR.lexicalField this 'f_state) 'f_shadows) _source))
            (if (null _shadows)
                (progn
                (setf _shadows (GDShadowClones.jnew_1 _source))
                (jm_put_2 (slot-value (JR.lexicalField this 'f_state) 'f_shadows) _source _shadows)))
            (jm_animate_14 _shadows (JR.lexicalField this 'f_state) (jm_get_1 (JR.lexicalField this 'f_factories) "Clone") (JR.i32 (jm_number_1 this "ClonesCount")) (JR.i32 (jm_number_1 this "FramesGap")) (jm_number_1 this "OpacityStart") (jm_number_1 this "OpacityEnd") (jm_number_1 this "ScaleEnd") (jm_equals_1 t (jm_behaviorField_1 this "MatchScaleX")) (jm_equals_1 t (jm_behaviorField_1 this "MatchScaleY")) (jm_equals_1 t (jm_behaviorField_1 this "MatchAngle")) (jm_equals_1 t (jm_behaviorField_1 this "MatchAnimation")) (jm_equals_1 t (jm_behaviorField_1 this "MatchAnimationFrame")) (jm_equals_1 t (jm_behaviorField_1 this "MatchHorizontalFlip")) (jm_equals_1 t (jm_behaviorField_1 this "MatchVerticalFlip"))))))

        
(unless (fboundp 'jm_snapPointyGrid_0) (defgeneric jm_snapPointyGrid_0 (this)))
(defmethod jm_snapPointyGrid_0 ((this GDExtensionExpression_Frame))
  (declare (ignorable this))
  (let (_width _height _offsetX _offsetY _z _x _y _column _row _diagonal _dx _dy _dz _px _py _layer)
  (declare (ignorable _width _height _offsetX _offsetY _z _x _y _column _row _diagonal _dx _dy _dz _px _py _layer))
    (block jreturn
            (setf _width (jm_number_1 this "CellWidth"))
            (setf _height (jm_number_1 this "CellHeight"))
            (if (or (<= _width 0.0d0) (<= _height 0.0d0))
                (progn
                (return-from jreturn)))
            (setf _offsetX (jm_number_1 this "OffsetX"))
            (setf _offsetY (jm_number_1 this "OffsetY"))
            (let* ((jitems (jm_layers_1 this "Object")) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_layer (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                    (block jcontinue
                (setf _z (/ (* (- (coerce (jm_Y_0 (slot-value _layer 'f_gdObject)) 'double-float) _offsetY) 4.0d0) (* 3.0d0 _height)))
                (setf _x (- (/ (- (coerce (jm_X_0 (slot-value _layer 'f_gdObject)) 'double-float) _offsetX) _width) (* 0.5d0 _z)))
                (setf _y (- (- _x) _z))
                (setf _column (ffloor (+ _x 0.5d0)))
                (setf _row (ffloor (+ _z 0.5d0)))
                (setf _diagonal (ffloor (+ _y 0.5d0)))
                (setf _dx (abs (- _column _x)))
                (setf _dy (abs (- _diagonal _y)))
                (setf _dz (abs (- _row _z)))
                (if (and (> _dx _dy) (> _dx _dz))
                    (progn
                    (setf _column (- (- _diagonal) _row)))
                    (if (<= _dy _dz)
                    (progn
                    (setf _row (- (- _column) _diagonal)))))
                (setf _px (JR.i32 (JR.round (+ (* (+ _column (* _row 0.5d0)) _width) _offsetX))))
                (setf _py (JR.i32 (JR.round (+ (* (* _row 0.75d0) _height) _offsetY))))
                (jm_setPosition_3 _layer _px _py (jm_getZP_0 _layer))
                (jm_updateGDObject_1 _layer 0)))))))))

        
(unless (fboundp 'jm_setNoiseFrequency_0) (defgeneric jm_setNoiseFrequency_0 (this)))
(defmethod jm_setNoiseFrequency_0 ((this GDExtensionExpression_Frame))
  (declare (ignorable this))
  (let (_name)
  (declare (ignorable _name))
    (block jreturn
            (setf _name (JR.concat (JR.concat (JR.lexicalField this 'f_extension) "/") (JR.str (jm_get_1 (JR.lexicalField this 'f_arguments) "Name"))))
            (jm_put_2 (slot-value (JR.lexicalField this 'f_state) 'f_noiseFrequencies) _name (Double.jm_parseDouble_1 (JR.str (jm_get_1 (JR.lexicalField this 'f_arguments) "Frequency")))))))

        
(unless (fboundp 'jm_readNoiseFrequency_0) (defgeneric jm_readNoiseFrequency_0 (this)))
(defmethod jm_readNoiseFrequency_0 ((this GDExtensionExpression_Frame))
  (declare (ignorable this))
  (let (_name)
  (declare (ignorable _name))
    (block jreturn
            (setf _name (JR.concat (JR.concat (JR.lexicalField this 'f_extension) "/") (JR.str (jm_get_1 (JR.lexicalField this 'f_arguments) "Name"))))
            (setf (JR.lexicalField this 'f_result) (jm_getOrDefault_2 (slot-value (JR.lexicalField this 'f_state) 'f_noiseFrequencies) _name 0.0d0)))))

        
(unless (fboundp 'jm_assign_3) (defgeneric jm_assign_3 (this p1 p2 p3)))
(defmethod jm_assign_3 ((this GDExtensionExpression_Frame) _path _op _source)
  (declare (ignorable this _path _op _source))
  (let ()
    (block jreturn
            (jm_assign_4 this (JR.lexicalField this 'f_scene) (jm_indexedPath_1 this _path) _op _source))))

        
(unless (fboundp 'jm_assign_4) (defgeneric jm_assign_4 (this p1 p2 p3 p4)))
(defmethod jm_assign_4 ((this GDExtensionExpression_Frame) _owner _path _op _source)
  (declare (ignorable this _owner _path _op _source))
  (let (_right _left)
  (declare (ignorable _right _left))
    (block jreturn
            (setf _right (jm_number_1 this _source))
            (if (equal "=" _op)
                (progn
                (jm_set_3 (JR.lexicalField this 'f_variables) _owner _path _right)
                (return-from jreturn)))
            (setf _left (if (jm_has_2 (JR.lexicalField this 'f_variables) _owner _path) (jm_doubleValue_0 (jm_get_2 (JR.lexicalField this 'f_variables) _owner _path)) 0))
            (let ((jswitch _op))
                (cond
                    ((or (equal jswitch "+"))
                    (jm_set_3 (JR.lexicalField this 'f_variables) _owner _path (+ _left _right))
                    nil)
                    ((or (equal jswitch "-"))
                    (jm_set_3 (JR.lexicalField this 'f_variables) _owner _path (- _left _right))
                    nil)
                    ((or (equal jswitch "*"))
                    (jm_set_3 (JR.lexicalField this 'f_variables) _owner _path (* _left _right))
                    nil)
                    ((or (equal jswitch "/"))
                    (jm_set_3 (JR.lexicalField this 'f_variables) _owner _path (/ _left _right))
                    nil)
                    (t
                    (JR.throw (JR.newException "IllegalArgumentException" (JR.concat "Assignment " _op)))))))))

        
(unless (fboundp 'jm_firstStep_1) (defgeneric jm_firstStep_1 (this p1)))
(defmethod jm_firstStep_1 ((this GDExtensionExpression_Frame) _event)
  (declare (ignorable this _event))
  (let (_layer _key)
  (declare (ignorable _layer _key))
    (block jreturn
            (setf _layer (jm_target_1 this "Object"))
            (setf _key (jm_propertyPath_2 this (JR.str (jm_get_1 (JR.lexicalField this 'f_arguments) "Behavior")) (JR.concat "firstStep" _event)))
            (if (jm_has_2 (JR.lexicalField this 'f_variables) (slot-value _layer 'f_gdObject) _key)
                (progn
                (return-from jreturn nil)))
            (jm_set_3 (JR.lexicalField this 'f_variables) (slot-value _layer 'f_gdObject) _key t)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_timerSeconds_1) (defgeneric jm_timerSeconds_1 (this p1)))
(defmethod jm_timerSeconds_1 ((this GDExtensionExpression_Frame) _params)
  (declare (ignorable this _params))
  (let ()
    (block jreturn
            (return-from jreturn (jm_objectSeconds_2 (JR.lexicalField this 'f_state) (jm_target_1 this (aref _params 0)) (jm_text_1 this (aref _params 1)))))))

        
(unless (fboundp 'jm_dispatch_2) (defgeneric jm_dispatch_2 (this p1 p2)))
(defmethod jm_dispatch_2 ((this GDExtensionExpression_Frame) _type _parameters)
  (declare (ignorable this _type _parameters))
  (let (_function _callerSlot _start _args _token _dot _i _action _getterName _operator _operand _target _value _getter _previous)
  (declare (ignorable _function _callerSlot _start _args _token _dot _i _action _getterName _operator _operand _target _value _getter _previous))
    (block jreturn
            (setf _function (jm_extensionNode_2 (JR.lexicalField this 'f_game) (JR.concat (JR.replace _type "::" "__") "GDNode") (JR.lexicalField this 'f_registry)))
            (setf _callerSlot (and (and (and (typep _function 'GDExtensionExpression) (= (JR.indexOf _type "::") (JR.lastIndexOf _type "::"))) (> (length _parameters) (length (slot-value _function 'f_names)))) (typep (jm_get_1 (JR.lexicalField this 'f_arguments) (aref _parameters 0)) 'GDGameLayer)))
            (setf _start (if (and (> (length _parameters) 0) (or (jm_isEmpty_0 (aref _parameters 0)) _callerSlot)) 1 0))
            (setf _args (JR.newArray nil (JR.i32 (+ (length _parameters) 1))))
            (progn
                (setf _i _start)
                (block jbreak (loop while (< _i (length _parameters)) do
                    (block jcontinue
                (setf _token (aref _parameters _i))
                (setf _dot (JR.indexOf _token (char-code #\.)))
                (if (jm_containsKey_1 (JR.lexicalField this 'f_factories) _token)
                    (progn
                    (setf (aref _args (JR.i32 (+ (JR.i32 (- _i _start)) 1))) (jm_get_1 (JR.lexicalField this 'f_factories) _token)))
                    (if (and (> _dot 0) (typep (jm_get_1 (JR.lexicalField this 'f_arguments) (JR.substring _token 0 _dot)) 'Map))
                    (progn
                    (setf (aref _args (JR.i32 (+ (JR.i32 (- _i _start)) 1))) (jm_get_2 (JR.lexicalField this 'f_variables) (jm_get_1 (JR.lexicalField this 'f_arguments) (JR.substring _token 0 _dot)) (JR.substring _token (JR.i32 (+ _dot 1))))))
                    (if (jm_containsKey_1 (JR.lexicalField this 'f_arguments) _token)
                    (progn
                    (setf (aref _args (JR.i32 (+ (JR.i32 (- _i _start)) 1))) (jm_get_1 (JR.lexicalField this 'f_arguments) _token)))
                    (if (and (and (typep _function 'GDExtensionExpression) (jm_numericParameter_1 _function (JR.i32 (+ (JR.i32 (- _i _start)) 1)))) (not (= (length _token) 0)))
                    (progn
                    (setf (aref _args (JR.i32 (+ (JR.i32 (- _i _start)) 1))) (jm_number_1 this _token)))
                    (if (JR.contains _token "::")
                    (progn
                    (setf (aref _args (JR.i32 (+ (JR.i32 (- _i _start)) 1))) (jm_property_1 this (JR.replace _token "::this.gdUtil." "::"))))
                    (progn
                    (setf (aref _args (JR.i32 (+ (JR.i32 (- _i _start)) 1))) (jm_text_1 this _token)))))))))
                    (setf _i (JR.i32 (+ _i 1))))))
            (if (typep _function 'GDExtensionExpression)
                (progn
                (setf _action _function)
                (setf _getterName (jm_operatorGetter_0 _action))
                (if (and (and (not (= (length _getterName) 0)) (> (length _args) 2)) (>= (length _parameters) (JR.i32 (+ _start 2))))
                    (progn
                    (setf _operator (aref _parameters _start))
                    (setf _operand (jm_number_1 this (aref _parameters (JR.i32 (+ _start 1)))))
                    (setf _target (JR.i32 (- (length (slot-value _action 'f_names)) 1)))
                    (JR.arraycopy _args 3 _args 1 (JR.i32 (- _target 1)))
                    (setf _value _operand)
                    (if (not (equal "=" _operator))
                        (progn
                        (setf _getter (jm_extensionNode_2 (JR.lexicalField this 'f_game) _getterName (JR.lexicalField this 'f_registry)))
                        (jm_processExtensionParams_4 _getter _args (JR.tagArray "I" (JR.newArray 0 (length _args))) (JR.tagArray "J" (JR.newArray 0 (length _args))) (JR.tagArray "F" (JR.newArray 0.0f0 (length _args))))
                        (setf _previous (jm_doubleValue_0 (jm_getReturnValue_0 _getter)))
                        (let ((jswitch _operator))
                            (cond
                                ((or (equal jswitch "+"))
                                (setf _value (+ _previous _operand))
                                nil)
                                ((or (equal jswitch "-"))
                                (setf _value (- _previous _operand))
                                nil)
                                ((or (equal jswitch "*"))
                                (setf _value (* _previous _operand))
                                nil)
                                ((or (equal jswitch "/"))
                                (setf _value (/ _previous _operand))
                                nil)
                                (t
                                (JR.throw (JR.newException "IllegalArgumentException" (JR.concat "Unsupported operator " _operator))))))))
                    (setf (aref _args _target) _value)))))
            (jm_processExtensionParams_4 _function _args (JR.tagArray "I" (JR.newArray 0 (length _args))) (JR.tagArray "J" (JR.newArray 0 (length _args))) (JR.tagArray "F" (JR.newArray 0.0f0 (length _args))))
            (return-from jreturn (jm_getReturnValue_0 _function)))))

        
(unless (fboundp 'jm_condition_3) (defgeneric jm_condition_3 (this p1 p2 p3)))
(defmethod jm_condition_3 ((this GDExtensionExpression_Frame) _type _inverted _parameters)
  (declare (ignorable this _type _inverted _parameters))
  (let (_button _layer _path _current _numericText _number _source _argument _dx _dy _flag _position _coordinate _property _name _value _left _instruction)
  (declare (ignorable _button _layer _path _current _numericText _number _source _argument _dx _dy _flag _position _coordinate _property _name _value _left _instruction))
    (block jreturn
            (if (JR.lexicalField this 'f_receiverDeleted)
                (progn
                (return-from jreturn nil)))
            (if (JR.startsWith _type "PlayingCard::PlayingCard::Check")
                (progn
                (return-from jreturn (not (eq _inverted (jm_checkCard_4 this (jm_target_1 this (aref _parameters 0)) _type (JR.str (jm_getOrDefault_2 (JR.lexicalField this 'f_arguments) (aref _parameters 1) (aref _parameters 1))) (aref _parameters 2)))))))
            (if (equal "GlobalVolume" _type)
                (progn
                (return-from jreturn (not (eq _inverted (GDInstructionOperands.jm_compare_3 (jm_masterVolume_0 (JR.lexicalField this 'f_game)) (aref _parameters 1) (jm_number_1 this (aref _parameters 2))))))))
            (if (or (equal "SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked" _type) (equal "SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked" _type))
                (progn
                (return-from jreturn (not (eq _inverted (jm_justSwitched_2 (JR.lexicalField this 'f_state) (jm_target_1 this (aref _parameters 0)) (JR.endsWith _type "BeenChecked")))))))
            (if (equal "SpriteToggleSwitch::SpriteToggleSwitch::IsHovered" _type)
                (progn
                (setf _button (jm_target_1 this (aref _parameters 0)))
                (return-from jreturn (not (eq _inverted (and (jm_isVisible_0 _button) (jm_hovered_3 (JR.lexicalField this 'f_state) _button (jm_MouseX_0 (JR.lexicalField this 'f_util)) (jm_MouseY_0 (JR.lexicalField this 'f_util)))))))))
            (if (equal "ObjectTimer" _type)
                (progn
                (return-from jreturn (not (eq _inverted (> (jm_timerSeconds_1 this _parameters) (jm_number_1 this (aref _parameters 2))))))))
            (if (equal "CompareObjectTimer" _type)
                (progn
                (return-from jreturn (not (eq _inverted (GDInstructionOperands.jm_compare_3 (jm_timerSeconds_1 this _parameters) (aref _parameters 2) (jm_number_1 this (aref _parameters 3))))))))
            (let ((jswitch _type))
                (cond
                    ((or (equal jswitch "VarGlobal"))
                    (return-from jreturn (not (eq _inverted (GDInstructionOperands.jm_compare_3 (jm_numericVariable_2 this (JR.lexicalField this 'f_game) (jm_indexedPath_1 this (aref _parameters 0))) (aref _parameters 1) (jm_number_1 this (aref _parameters 2)))))))
                    ((or (equal jswitch "NumberVariable") (equal jswitch "BuiltinCommonInstructions::CompareNumbers"))
                    (return-from jreturn (not (eq _inverted (GDInstructionOperands.jm_compare_3 (jm_number_1 this (aref _parameters 0)) (aref _parameters 1) (jm_number_1 this (aref _parameters 2)))))))
                    ((or (equal jswitch "BehaviorActivated"))
                    (return-from jreturn (not (eq _inverted (jm_enabled_2 (JR.lexicalField this 'f_state) (jm_target_1 this (aref _parameters 0)) (JR.str (jm_getOrDefault_2 (JR.lexicalField this 'f_arguments) (aref _parameters 1) (aref _parameters 1))))))))
                    ((or (equal jswitch "Speed") (equal jswitch "Vitesse"))
                    (return-from jreturn (not (eq _inverted (GDInstructionOperands.jm_compare_3 (jm_speed_1 (slot-value (JR.lexicalField this 'f_state) 'f_eventForces) (jm_target_1 this (aref _parameters 0))) (aref _parameters 1) (jm_number_1 this (aref _parameters 2)))))))
                    ((or (equal jswitch "MouseButtonPressed"))
                    (return-from jreturn (not (eq _inverted (jm_pointerDown_0 (JR.lexicalField this 'f_state))))))
                    ((or (equal jswitch "IsCursorOnObject"))
                    (return-from jreturn (not (eq _inverted (jm_hovered_3 (JR.lexicalField this 'f_state) (jm_target_1 this (aref _parameters 0)) (jm_MouseX_0 (JR.lexicalField this 'f_util)) (jm_MouseY_0 (JR.lexicalField this 'f_util)))))))
                    ((or (equal jswitch "CompareObjectText") (equal jswitch "TextObject::String"))
                    (return-from jreturn (not (eq _inverted (GDInstructionOperands.jm_compare_3 (jm_compareTo_1 (jm_Text_0 (jm_target_1 this (aref _parameters 0))) (jm_text_1 this (aref _parameters 2))) (aref _parameters 1) 0)))))
                    ((or (equal jswitch "VarObjet"))
                    (setf _layer (jm_target_1 this (aref _parameters 0)))
                    (setf _path (jm_indexedPath_1 this (aref _parameters 1)))
                    (setf _current (if (jm_has_2 (JR.lexicalField this 'f_variables) (slot-value _layer 'f_gdObject) _path) (jm_get_2 (JR.lexicalField this 'f_variables) (slot-value _layer 'f_gdObject) _path) 0))
                    (setf _numericText (jm_trim_0 (JR.str _current)))
                    (setf _number (if (= (length _numericText) 0) 0 (Double.jm_parseDouble_1 _numericText)))
                    (return-from jreturn (not (eq _inverted (GDInstructionOperands.jm_compare_3 _number (aref _parameters 2) (jm_number_1 this (aref _parameters 3)))))))
                    ((or (equal jswitch "VariableChildExists2"))
                    (if (jm_containsKey_1 (JR.lexicalField this 'f_arguments) (aref _parameters 0))
                        (progn
                        (return-from jreturn (not (eq _inverted (jm_has_2 (JR.lexicalField this 'f_variables) (jm_get_1 (JR.lexicalField this 'f_arguments) (aref _parameters 0)) (jm_text_1 this (aref _parameters 1))))))))
                    nil)
                    ((or (equal jswitch "BooleanVariable"))
                    (if (jm_contains_1 (aref _parameters 0) "[")
                        (progn
                        (return-from jreturn (not (eq _inverted (eq (jm_equals_1 t (jm_get_2 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_scene) (jm_indexedPath_1 this (aref _parameters 0)))) (jm_truth_1 this (aref _parameters 1))))))))
                    (if (jm_containsKey_1 (JR.lexicalField this 'f_arguments) (aref _parameters 0))
                        (progn
                        (return-from jreturn (not (eq _inverted (eq (jm_truth_1 this (JR.str (jm_get_1 (JR.lexicalField this 'f_arguments) (aref _parameters 0)))) (jm_truth_1 this (aref _parameters 1))))))))
                    (if (jm_hasBehaviorField_1 this (aref _parameters 0))
                        (progn
                        (return-from jreturn (not (eq _inverted (eq (jm_equals_1 t (jm_behaviorField_1 this (aref _parameters 0))) (jm_truth_1 this (aref _parameters 1))))))))
                    nil)
                    ((or (equal jswitch "StringVariable"))
                    (if (or (jm_containsKey_1 (JR.lexicalField this 'f_arguments) (aref _parameters 0)) (jm_hasBehaviorField_1 this (aref _parameters 0)))
                        (progn
                        (setf _source (if (jm_containsKey_1 (JR.lexicalField this 'f_arguments) (aref _parameters 0)) (jm_get_1 (JR.lexicalField this 'f_arguments) (aref _parameters 0)) (jm_behaviorField_1 this (aref _parameters 0))))
                        (return-from jreturn (not (eq _inverted (GDInstructionOperands.jm_compare_3 (jm_compareTo_1 (JR.str _source) (jm_text_1 this (aref _parameters 2))) (aref _parameters 1) 0))))))
                    nil)
                    ((or (equal jswitch "CompareArgumentAsString"))
                    (setf _argument (JR.str (jm_getOrDefault_2 (JR.lexicalField this 'f_arguments) (jm_text_1 this (aref _parameters 0)) "")))
                    (return-from jreturn (not (eq _inverted (GDInstructionOperands.jm_compare_3 (JR.compareTo _argument (jm_text_1 this (aref _parameters 2))) (aref _parameters 1) 0)))))
                    ((or (equal jswitch "TiledSpriteObject::Opacity"))
                    (return-from jreturn (not (eq _inverted (GDInstructionOperands.jm_compare_3 (slot-value (slot-value (jm_target_1 this (aref _parameters 0)) 'f_gdObject) 'f_opacity) (aref _parameters 1) (jm_number_1 this (aref _parameters 2)))))))
                    ((or (equal jswitch "SceneVariableAsBoolean"))
                    (return-from jreturn (not (eq _inverted (eq (jm_equals_1 t (jm_get_2 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_scene) (aref _parameters 0))) (jm_truth_1 this (aref _parameters 1)))))))
                    ((or (equal jswitch "DepartScene"))
                    (return-from jreturn (not (eq _inverted (slot-value (JR.lexicalField this 'f_state) 'f_sceneStarted)))))
                    ((or (equal jswitch "KeyFromTextPressed"))
                    (return-from jreturn (not (eq _inverted (jm_held_1 (JR.lexicalField this 'f_state) (jm_text_1 this (aref _parameters 1)))))))
                    ((or (equal jswitch "KeyFromTextReleased"))
                    (return-from jreturn (not (eq _inverted (jm_justReleased_1 (JR.lexicalField this 'f_state) (jm_text_1 this (aref _parameters 1)))))))
                    ((or (equal jswitch "CollisionNP"))
                    (return-from jreturn (not (eq _inverted (jm_collides_2 this (aref _parameters 0) (aref _parameters 1))))))
                    ((or (equal jswitch "FlippableCapability::FlippableBehavior::FlippedY") (equal jswitch "FlippedY"))
                    (return-from jreturn (not (eq _inverted (< (slot-value (slot-value (jm_target_1 this (aref _parameters 0)) 'f_gdObject) 'f_scaleY) 0)))))
                    ((or (equal jswitch "FlippableCapability::FlippableBehavior::FlippedX") (equal jswitch "FlippedX"))
                    (return-from jreturn (not (eq _inverted (< (slot-value (slot-value (jm_target_1 this (aref _parameters 0)) 'f_gdObject) 'f_scaleX) 0)))))
                    ((or (equal jswitch "Distance"))
                    (setf _dx (- (jm_number_1 this (JR.concat (aref _parameters 0) ".CenterX()")) (jm_number_1 this (JR.concat (aref _parameters 1) ".CenterX()"))))
                    (setf _dy (- (jm_number_1 this (JR.concat (aref _parameters 0) ".CenterY()")) (jm_number_1 this (JR.concat (aref _parameters 1) ".CenterY()"))))
                    (return-from jreturn (not (eq _inverted (<= (JR.hypot _dx _dy) (jm_number_1 this (aref _parameters 2)))))))
                    ((or (equal jswitch "ObjectVariableAsBoolean"))
                    (setf _flag (jm_get_2 (JR.lexicalField this 'f_variables) (slot-value (jm_target_1 this (aref _parameters 0)) 'f_gdObject) (aref _parameters 1)))
                    (return-from jreturn (not (eq _inverted (eq (jm_equals_1 t _flag) (jm_truth_1 this (aref _parameters 2)))))))
                    ((or (equal jswitch "PosX") (equal jswitch "PosY"))
                    (setf _position (jm_number_1 this (JR.concat (JR.concat (JR.concat (aref _parameters 0) ".") (JR.substring _type 3)) "()")))
                    (return-from jreturn (not (eq _inverted (GDInstructionOperands.jm_compare_3 _position (aref _parameters 1) (jm_number_1 this (aref _parameters 2)))))))
                    ((or (equal jswitch "BoundingBoxCenterX") (equal jswitch "BoundingBoxLeft") (equal jswitch "BoundingBoxRight") (equal jswitch "BoundingBoxCenterY") (equal jswitch "BoundingBoxTop") (equal jswitch "BoundingBoxBottom"))
                    (return-from jreturn (not (eq _inverted (GDInstructionOperands.jm_compare_3 (GDInstructionOperands.jm_property_2 (slot-value (jm_target_1 this (aref _parameters 0)) 'f_gdObject) _type) (aref _parameters 1) (jm_number_1 this (aref _parameters 2)))))))
                    ((or (equal jswitch "PickedInstancesCount"))
                    (return-from jreturn (not (eq _inverted (GDInstructionOperands.jm_compare_3 (jm_size_0 (jm_layers_1 this (aref _parameters 0))) (aref _parameters 1) (jm_number_1 this (aref _parameters 2)))))))
                    ((or (equal jswitch "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle"))
                    (return-from jreturn (not (eq _inverted (jm_moving_1 (slot-value (slot-value (JR.lexicalField this 'f_scene) 'f_instructions) 'f_platforms) (jm_target_1 this (aref _parameters 0)))))))
                    ((or (equal jswitch "PlatformBehavior::CanJump"))
                    (return-from jreturn (not (eq _inverted (jm_canJump_1 (slot-value (JR.lexicalField this 'f_state) 'f_platforms) (jm_target_1 this (aref _parameters 0)))))))
                    ((or (equal jswitch "PlatformBehavior::IsJumping"))
                    (return-from jreturn (not (eq _inverted (jm_jumping_1 (slot-value (JR.lexicalField this 'f_state) 'f_platforms) (jm_target_1 this (aref _parameters 0)))))))
                    ((or (equal jswitch "GetArgumentAsBoolean"))
                    (return-from jreturn (not (eq _inverted (jm_truth_1 this (JR.str (jm_get_1 (JR.lexicalField this 'f_arguments) (GDInstructionOperands.jm_unquote_1 (aref _parameters 0)))))))))
                    (t
                    nil)))
            (if (equal _type "LayerVisible")
                (progn
                (setf _layer (jm_target_1 this "Object"))
                (return-from jreturn (not (eq _inverted (and (jm_isVisible_0 _layer) (jm_equals_1 (slot-value (slot-value _layer 'f_gdObject) 'f_gdLayerName) (jm_text_1 this (aref _parameters 1)))))))))
            (if (equal _type "Visible")
                (progn
                (return-from jreturn (not (eq _inverted (jm_isVisible_0 (jm_target_1 this (aref _parameters 0))))))))
            (if (or (equal _type "SourisX") (equal _type "SourisY"))
                (progn
                (setf _layer (jm_text_1 this (aref _parameters 3)))
                (setf _coordinate (coerce (if (equal _type "SourisX") (JR.i32 (+ (jm_MouseX_0 (JR.lexicalField this 'f_util)) (jm_cameraLeft_1 (JR.lexicalField this 'f_state) _layer))) (JR.i32 (+ (jm_MouseY_0 (JR.lexicalField this 'f_util)) (jm_cameraTop_1 (JR.lexicalField this 'f_state) _layer)))) 'double-float))
                (return-from jreturn (not (eq _inverted (GDInstructionOperands.jm_compare_3 _coordinate (aref _parameters 1) (jm_number_1 this (aref _parameters 2))))))))
            (if (equal _type "SourisBouton")
                (progn
                (return-from jreturn (not (eq _inverted (slot-value (JR.lexicalField this 'f_state) 'f_touchStarted))))))
            (if (equal _type "Egal")
                (progn
                (return-from jreturn (not (eq _inverted (GDInstructionOperands.jm_compare_3 (jm_number_1 this (aref _parameters 0)) (aref _parameters 1) (jm_number_1 this (aref _parameters 2))))))))
            (setf _property (JR.lastIndexOf _type "::Property"))
            (if (> _property 0)
                (progn
                (setf _name (jm_propertyPath_2 this (JR.str (jm_get_1 (JR.lexicalField this 'f_arguments) (aref _parameters 1))) (JR.substring _type (JR.i32 (+ _property 10)))))
                (setf _value (jm_get_2 (JR.lexicalField this 'f_variables) (slot-value (jm_target_1 this (aref _parameters 0)) 'f_gdObject) _name))
                (if (= (length _parameters) 2)
                    (progn
                    (return-from jreturn (not (eq _inverted (jm_equals_1 t _value))))))
                (if (stringp _value)
                    (progn
                    (return-from jreturn (not (eq _inverted (GDInstructionOperands.jm_compare_3 (JR.compareTo _value (jm_text_1 this (aref _parameters 3))) (aref _parameters 2) 0))))))
                (return-from jreturn (not (eq _inverted (GDInstructionOperands.jm_compare_3 (jm_doubleValue_0 _value) (aref _parameters 2) (jm_number_1 this (aref _parameters 3))))))))
            (if (JR.startsWith _type (JR.concat (JR.lexicalField this 'f_extension) "::"))
                (progn
                (return-from jreturn (not (eq _inverted (jm_equals_1 t (jm_dispatch_2 this _type _parameters)))))))
            (if (equal "VarScene" _type)
                (progn
                (if (jm_endsWith_1 (aref _parameters 0) "]")
                    (progn
                    (return-from jreturn (not (eq _inverted (GDInstructionOperands.jm_compare_3 (jm_number_1 this (aref _parameters 0)) (aref _parameters 1) (jm_number_1 this (aref _parameters 2))))))))
                (setf _path (jm_indexedPath_1 this (aref _parameters 0)))
                (setf _left (if (jm_has_2 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_scene) _path) (jm_get_2 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_scene) _path) 0))
                (return-from jreturn (not (eq _inverted (GDInstructionOperands.jm_compare_3 (jm_doubleValue_0 _left) (aref _parameters 1) (jm_number_1 this (aref _parameters 2))))))))
            (if (equal "Angle" _type)
                (progn
                (setf _layer (jm_get_1 (JR.lexicalField this 'f_arguments) (aref _parameters 0)))
                (return-from jreturn (not (eq _inverted (GDInstructionOperands.jm_compare_3 (jm_Angle_0 (slot-value _layer 'f_gdObject)) (aref _parameters 1) (jm_number_1 this (aref _parameters 2))))))))
            (setf _instruction (GDInstruction.jnew_6 (JR.lexicalField this 'f_scene) (JR.lexicalField this 'f_game) (JR.newArray nil 0) _type _inverted _parameters))
            (jm_putAll_1 (slot-value _instruction 'f_arguments) (JR.lexicalField this 'f_arguments))
            (return-from jreturn (jm_execute_0 _instruction)))))

        
(unless (fboundp 'jm_truth_1) (defgeneric jm_truth_1 (this p1)))
(defmethod jm_truth_1 ((this GDExtensionExpression_Frame) _value)
  (declare (ignorable this _value))
  (let ()
    (block jreturn
            (return-from jreturn (or (or (JR.equalsIgnoreCase "true" _value) (JR.equalsIgnoreCase "yes" _value)) (equal "1" _value))))))

        
(unless (fboundp 'jm_overlap_2) (defgeneric jm_overlap_2 (this p1 p2)))
(defmethod jm_overlap_2 ((this GDExtensionExpression_Frame) _a _b)
  (declare (ignorable this _a _b))
  (let ()
    (block jreturn
            (return-from jreturn (and (and (and (and (not (eq _a _b)) (< (jm_X_0 (slot-value _a 'f_gdObject)) (jm_X2_0 (slot-value _b 'f_gdObject)))) (> (jm_X2_0 (slot-value _a 'f_gdObject)) (jm_X_0 (slot-value _b 'f_gdObject)))) (< (jm_Y_0 (slot-value _a 'f_gdObject)) (jm_Y2_0 (slot-value _b 'f_gdObject)))) (> (jm_Y2_0 (slot-value _a 'f_gdObject)) (jm_Y_0 (slot-value _b 'f_gdObject))))))))

        
(unless (fboundp 'jm_collides_2) (defgeneric jm_collides_2 (this p1 p2)))
(defmethod jm_collides_2 ((this GDExtensionExpression_Frame) _first _second)
  (declare (ignorable this _first _second))
  (let (_a _b)
  (declare (ignorable _a _b))
    (block jreturn
            (if (not (jm_containsKey_1 (JR.lexicalField this 'f_arguments) _first))
                (progn
                (return-from jreturn nil)))
            (setf _a (jm_target_1 this _first))
            (let* ((jitems (jm_layers_1 this _second)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_b (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                    (block jcontinue
                (if (jm_overlap_2 this _a _b)
                    (progn
                    (return-from jreturn t))))))))
            (return-from jreturn nil))))

        
(unless (fboundp 'jm_separate_2) (defgeneric jm_separate_2 (this p1 p2)))
(defmethod jm_separate_2 ((this GDExtensionExpression_Frame) _a _b)
  (declare (ignorable this _a _b))
  (let (_left _right _top _bottom _dx _dy _horizontal)
  (declare (ignorable _left _right _top _bottom _dx _dy _horizontal))
    (block jreturn
            (if (not (jm_overlap_2 this _a _b))
                (progn
                (return-from jreturn)))
            (setf _left (JR.i32 (- (jm_X_0 (slot-value _b 'f_gdObject)) (jm_X2_0 (slot-value _a 'f_gdObject)))))
            (setf _right (JR.i32 (- (jm_X2_0 (slot-value _b 'f_gdObject)) (jm_X_0 (slot-value _a 'f_gdObject)))))
            (setf _top (JR.i32 (- (jm_Y_0 (slot-value _b 'f_gdObject)) (jm_Y2_0 (slot-value _a 'f_gdObject)))))
            (setf _bottom (JR.i32 (- (jm_Y2_0 (slot-value _b 'f_gdObject)) (jm_Y_0 (slot-value _a 'f_gdObject)))))
            (setf _dx (if (< (abs _left) (abs _right)) _left _right))
            (setf _dy (if (< (abs _top) (abs _bottom)) _top _bottom))
            (setf _horizontal (< (abs _dx) (abs _dy)))
            (jm_setPosition_3 _a (JR.i32 (+ (jm_X_0 (slot-value _a 'f_gdObject)) (if _horizontal _dx 0))) (JR.i32 (+ (jm_Y_0 (slot-value _a 'f_gdObject)) (if _horizontal 0 _dy))) (jm_getZP_0 _a))
            (jm_updateGDObject_1 _a 0))))

        
(unless (fboundp 'jm_target_1) (defgeneric jm_target_1 (this p1)))
(defmethod jm_target_1 ((this GDExtensionExpression_Frame) _name)
  (declare (ignorable this _name))
  (let (_value)
  (declare (ignorable _value))
    (block jreturn
            (setf _value (jm_get_1 (JR.lexicalField this 'f_arguments) _name))
            (if (not (typep _value 'GDGameLayer))
                (progn
                (JR.throw (JR.newException "IllegalArgumentException" (JR.concat "Missing object " _name)))))
            (return-from jreturn _value))))

        
(unless (fboundp 'jm_propertyPath_2) (defgeneric jm_propertyPath_2 (this p1 p2)))
(defmethod jm_propertyPath_2 ((this GDExtensionExpression_Frame) _behavior _property)
  (declare (ignorable this _behavior _property))
  (let ()
    (block jreturn
            (return-from jreturn (JR.concat (JR.concat (JR.concat "__behavior." _behavior) ".") _property)))))

        
(unless (fboundp 'jm_defaultValue_3) (defgeneric jm_defaultValue_3 (this p1 p2 p3)))
(defmethod jm_defaultValue_3 ((this GDExtensionExpression_Frame) _key _type _value)
  (declare (ignorable this _key _type _value))
  (let (_path _owner _initial)
  (declare (ignorable _path _owner _initial))
    (block jreturn
            (setf _path (jm_propertyPath_2 this (JR.str (jm_get_1 (JR.lexicalField this 'f_arguments) "Behavior")) _key))
            (setf _owner (jm_target_1 this "Object"))
            (if (not (jm_has_2 (JR.lexicalField this 'f_variables) (slot-value _owner 'f_gdObject) _path))
                (progn
                (setf _initial nil)
                (if (equal _type "Number")
                    (progn
                    (setf _initial (if (= (length _value) 0) 0.0d0 (Double.jm_parseDouble_1 (JR.replace _value (char-code #\,) (char-code #\.))))))
                    (if (equal _type "Boolean")
                    (progn
                    (setf _initial _value))
                    (progn
                    (setf _initial _value))))
                (jm_set_3 (JR.lexicalField this 'f_variables) (slot-value _owner 'f_gdObject) _path _initial))))))

        
(unless (fboundp 'jm_fieldPath_1) (defgeneric jm_fieldPath_1 (this p1)))
(defmethod jm_fieldPath_1 ((this GDExtensionExpression_Frame) _key)
  (declare (ignorable this _key))
  (let ()
    (block jreturn
            (return-from jreturn (jm_propertyPath_2 this (JR.str (jm_get_1 (JR.lexicalField this 'f_arguments) "Behavior")) _key)))))

        
(unless (fboundp 'jm_hasBehaviorField_1) (defgeneric jm_hasBehaviorField_1 (this p1)))
(defmethod jm_hasBehaviorField_1 ((this GDExtensionExpression_Frame) _key)
  (declare (ignorable this _key))
  (let ()
    (block jreturn
            (return-from jreturn (and (and (jm_containsKey_1 (JR.lexicalField this 'f_arguments) "Behavior") (typep (jm_get_1 (JR.lexicalField this 'f_arguments) "Object") 'GDGameLayer)) (jm_has_2 (JR.lexicalField this 'f_variables) (slot-value (jm_target_1 this "Object") 'f_gdObject) (jm_fieldPath_1 this _key)))))))

        
(unless (fboundp 'jm_behaviorField_1) (defgeneric jm_behaviorField_1 (this p1)))
(defmethod jm_behaviorField_1 ((this GDExtensionExpression_Frame) _key)
  (declare (ignorable this _key))
  (let ()
    (block jreturn
            (return-from jreturn (jm_get_2 (JR.lexicalField this 'f_variables) (slot-value (jm_target_1 this "Object") 'f_gdObject) (jm_fieldPath_1 this _key))))))

        
(unless (fboundp 'jm_text_1) (defgeneric jm_text_1 (this p1)))
(defmethod jm_text_1 ((this GDExtensionExpression_Frame) _value)
  (declare (ignorable this _value))
  (let (_expression _field _dot _separator)
  (declare (ignorable _expression _field _dot _separator))
    (block jreturn
            (setf _expression (JR.trim _value))
            (if (and (not (jm_containsKey_1 (JR.lexicalField this 'f_arguments) _expression)) (jm_hasBehaviorField_1 this _expression))
                (progn
                (setf _field (jm_behaviorField_1 this _expression))
                (if (stringp _field)
                    (progn
                    (return-from jreturn _field)))))
            (setf _dot (JR.indexOf _expression (char-code #\.)))
            (setf _separator (JR.indexOf _expression "::"))
            (if (and (and (and (and (and (and (> _dot 0) (> _separator _dot)) (JR.endsWith _expression "()")) (= (JR.indexOf _expression (char-code #\()) (JR.i32 (- (length _expression) 2)))) (typep (jm_get_1 (JR.lexicalField this 'f_arguments) (JR.substring _expression 0 _dot)) 'GDGameLayer)) (< (JR.indexOf _expression (char-code #\ )) 0)) (< (JR.indexOf _expression (char-code #\+)) 0))
                (progn
                (return-from jreturn (JR.str (jm_property_1 this (JR.replace _expression "::this.gdUtil." "::"))))))
            (return-from jreturn (JR.superCall (quote GDInstructionOperands) (function jm_text_1) this _value)))))

        
(unless (fboundp 'jm_property_1) (defgeneric jm_property_1 (this p1)))
(defmethod jm_property_1 ((this GDExtensionExpression_Frame) _expression)
  (declare (ignorable this _expression))
  (let (_dot _marker _name _behavior _owner _member _type _node)
  (declare (ignorable _dot _marker _name _behavior _owner _member _type _node))
    (block jreturn
            (setf _dot (JR.indexOf _expression (char-code #\.)))
            (setf _marker (JR.indexOf _expression "::"))
            (setf _name (JR.substring _expression (JR.i32 (+ _dot 1)) _marker))
            (setf _behavior (JR.str (jm_getOrDefault_2 (JR.lexicalField this 'f_arguments) _name _name)))
            (setf _owner (jm_target_1 this (JR.substring _expression 0 _dot)))
            (setf _member (JR.substring _expression (JR.i32 (+ _marker 2)) (JR.i32 (- (length _expression) 2))))
            (if (or (equal "PlayingCard" _behavior) (and (equal "Behavior" _name) (equal "PlayingCard" (JR.lexicalField this 'f_behaviorType))))
                (progn
                (if (or (or (equal "Value" _member) (equal "SuiteId" _member)) (equal "Id" _member))
                    (progn
                    (return-from jreturn (GDInstructionOperands.jm_cardNumber_2 (jm_cardId_2 this _owner _behavior) _member))))))
            (if (equal _member "MaxSpeed")
                (progn
                (return-from jreturn (jm_maximumSpeed_1 (slot-value (JR.lexicalField this 'f_state) 'f_platforms) _owner))))
            (if (JR.startsWith _member "Property")
                (progn
                (return-from jreturn (jm_get_2 (JR.lexicalField this 'f_variables) (slot-value _owner 'f_gdObject) (jm_propertyPath_2 this _behavior (JR.substring _member 8))))))
            (setf _type (if (and (equal "Behavior" _name) (not (= (length (JR.lexicalField this 'f_behaviorType)) 0))) (JR.lexicalField this 'f_behaviorType) _behavior))
            (setf _node (jm_extensionNode_2 (JR.lexicalField this 'f_game) (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat (JR.lexicalField this 'f_extension) "__") _type) "__") _member) "GDNode") (JR.lexicalField this 'f_registry)))
            (jm_processExtensionParams_4 _node (vector this _owner _behavior) (JR.tagArray "I" (JR.newArray 0 3)) (JR.tagArray "J" (JR.newArray 0 3)) (JR.tagArray "F" (JR.newArray 0.0f0 3)))
            (return-from jreturn (jm_getReturnValue_0 _node)))))

        
(unless (fboundp 'jm_number_1) (defgeneric jm_number_1 (this p1)))
(defmethod jm_number_1 ((this GDExtensionExpression_Frame) _source)
  (declare (ignorable this _source))
  (let (_expression _args _split _dot)
  (declare (ignorable _expression _args _split _dot))
    (block jreturn
            (setf _expression (JR.replace (JR.replace (JR.trim _source) "::this.gdUtil." "::") "this.gdUtil." ""))
            (if (JR.startsWith _expression "PlayingCard::")
                (progn
                (return-from jreturn (JR.superCall (quote GDInstructionOperands) (function jm_number_1) this _expression))))
            (if (and (jm_hasBehaviorField_1 this _expression) (numberp (jm_behaviorField_1 this _expression)))
                (progn
                (return-from jreturn (jm_doubleValue_0 (jm_behaviorField_1 this _expression)))))
            (if (JR.startsWith _expression "Inventories[")
                (progn
                (return-from jreturn (JR.superCall (quote GDInstructionOperands) (function jm_number_1) this (jm_structurePath_1 this _expression)))))
            (if (and (JR.startsWith _expression "round(") (JR.endsWith _expression ")"))
                (progn
                (return-from jreturn (JR.round (jm_number_1 this (JR.substring _expression 6 (JR.i32 (- (length _expression) 1))))))))
            (if (and (JR.startsWith _expression "RandomFloatInRange(") (JR.endsWith _expression ")"))
                (progn
                (setf _args (JR.substring _expression 19 (JR.i32 (- (length _expression) 1))))
                (setf _split (GDInstructionOperands.jm_operator_2 _args ","))
                (return-from jreturn (coerce (jm_RandomFloatInRange_2 (JR.lexicalField this 'f_util) (jm_number_1 this (JR.substring _args 0 _split)) (jm_number_1 this (JR.substring _args (JR.i32 (+ _split 1))))) 'double-float))))
            (if (and (JR.startsWith _expression "max(") (JR.endsWith _expression ")"))
                (progn
                (setf _args (JR.substring _expression 4 (JR.i32 (- (length _expression) 1))))
                (setf _split (GDInstructionOperands.jm_operator_2 _args ","))
                (return-from jreturn (max (jm_number_1 this (JR.substring _args 0 _split)) (jm_number_1 this (JR.substring _args (JR.i32 (+ _split 1))))))))
            (setf _dot (JR.indexOf _expression (char-code #\.)))
            (if (and (and (and (and (and (and (and (and (> _dot 0) (> (JR.indexOf _expression "::") _dot)) (typep (jm_get_1 (JR.lexicalField this 'f_arguments) (JR.substring _expression 0 _dot)) 'GDGameLayer)) (JR.endsWith _expression "()")) (= (JR.indexOf _expression (char-code #\()) (JR.i32 (- (length _expression) 2)))) (< (JR.indexOf _expression (char-code #\*)) 0)) (< (JR.indexOf _expression (char-code #\/)) 0)) (< (JR.indexOf _expression (char-code #\+)) 0)) (< (JR.indexOf _expression (char-code #\-)) 0))
                (progn
                (return-from jreturn (jm_doubleValue_0 (jm_property_1 this _expression)))))
            (return-from jreturn (JR.superCall (quote GDInstructionOperands) (function jm_number_1) this _expression)))))

        
(unless (fboundp 'jm_paintColor_3) (defgeneric jm_paintColor_3 (this p1 p2 p3)))
(defmethod jm_paintColor_3 ((this GDExtensionExpression_Frame) _drawing _color _alpha)
  (declare (ignorable this _drawing _color _alpha))
  (let (_first _last _rgb)
  (declare (ignorable _first _last _rgb))
    (block jreturn
            (setf _first (JR.indexOf _color (char-code #\;)))
            (setf _last (JR.lastIndexOf _color (char-code #\;)))
            (setf _rgb (JR.i32 (+ (JR.i32 (+ (JR.i32 (* (Integer.jm_parseInt_1 (JR.substring _color 0 _first)) 65536)) (JR.i32 (* (Integer.jm_parseInt_1 (JR.substring _color (JR.i32 (+ _first 1)) _last)) 256)))) (Integer.jm_parseInt_1 (JR.substring _color (JR.i32 (+ _last 1)))))))
            (jm_addFillColor_1 _drawing (jm_createInstanceA_2 (BasicColorFactory.jm_getInstance_0) (JR.i32 (ash _alpha (logand 24 31))) _rgb)))))

        
(unless (fboundp 'jm_draw_2) (defgeneric jm_draw_2 (this p1 p2)))
(defmethod jm_draw_2 ((this GDExtensionExpression_Frame) _kind _args)
  (declare (ignorable this _kind _args))
  (let (_drawing _x _y _right _bottom _border _cx _cy _radius _chord _row)
  (declare (ignorable _drawing _x _y _right _bottom _border _cx _cy _radius _chord _row))
    (block jreturn
            (setf _drawing (slot-value (jm_target_1 this (aref _args 0)) 'f_primitiveDrawing))
            (let ((jswitch _kind))
                (cond
                    ((or (equal jswitch "FillOpacity"))
                    (setf (JR.lexicalField this 'f_opacity) (JR.i32 (jm_number_1 this (aref _args 2))))
                    (return-from jreturn))
                    ((or (equal jswitch "OutlineOpacity"))
                    (setf (JR.lexicalField this 'f_outlineOpacity) (JR.i32 (jm_number_1 this (aref _args 2))))
                    (return-from jreturn))
                    ((or (equal jswitch "OutlineSize"))
                    (setf (JR.lexicalField this 'f_outlineWidth) (JR.i32 (jm_number_1 this (aref _args 2))))
                    (return-from jreturn))
                    ((or (equal jswitch "FillColor"))
                    (setf (JR.lexicalField this 'f_fillColor) (jm_color_1 this (aref _args 1)))
                    (return-from jreturn))
                    ((or (equal jswitch "OutlineColor"))
                    (setf (JR.lexicalField this 'f_outlineColor) (jm_color_1 this (aref _args 1)))
                    (return-from jreturn))
                    ((or (equal jswitch "Rectangle"))
                    (setf _x (JR.i32 (jm_number_1 this (aref _args 1))))
                    (setf _y (JR.i32 (jm_number_1 this (aref _args 2))))
                    (setf _right (JR.i32 (jm_number_1 this (aref _args 3))))
                    (setf _bottom (JR.i32 (jm_number_1 this (aref _args 4))))
                    (setf _border (JR.lexicalField this 'f_outlineWidth))
                    (if (> _border 0)
                        (progn
                        (jm_paintColor_3 this _drawing (JR.lexicalField this 'f_outlineColor) (JR.lexicalField this 'f_outlineOpacity))
                        (jm_addFillRectangle_4 _drawing _x _y _right _bottom)))
                    (jm_paintColor_3 this _drawing (JR.lexicalField this 'f_fillColor) (JR.lexicalField this 'f_opacity))
                    (jm_addFillRectangle_4 _drawing (JR.i32 (+ _x _border)) (JR.i32 (+ _y _border)) (JR.i32 (- _right _border)) (JR.i32 (- _bottom _border)))
                    (return-from jreturn))
                    ((or (equal jswitch "Circle"))
                    (setf _cx (JR.i32 (jm_number_1 this (aref _args 1))))
                    (setf _cy (JR.i32 (jm_number_1 this (aref _args 2))))
                    (setf _radius (JR.i32 (jm_number_1 this (aref _args 3))))
                    (jm_paintColor_3 this _drawing (JR.lexicalField this 'f_fillColor) (JR.lexicalField this 'f_opacity))
                    (progn
                        (setf _row (JR.i32 (- _radius)))
                        (block jbreak (loop while (<= _row _radius) do
                            (block jcontinue
                        (setf _chord (JR.i32 (sqrt (- (* (coerce _radius 'double-float) (coerce _radius 'double-float)) (* (coerce _row 'double-float) (coerce _row 'double-float))))))
                        (jm_addFillRectangle_4 _drawing (JR.i32 (- _cx _chord)) (JR.i32 (+ _cy _row)) (JR.i32 (+ (JR.i32 (+ _cx _chord)) 1)) (JR.i32 (+ (JR.i32 (+ _cy _row)) 1))))
                            (setf _row (JR.i32 (+ _row 1))))))
                    (return-from jreturn))
                    (t
                    (JR.throw (JR.newException "UnsupportedOperationException" (JR.concat "Primitive drawing " _kind)))))))))

        
(unless (fboundp 'jm_color_1) (defgeneric jm_color_1 (this p1)))
(defmethod jm_color_1 ((this GDExtensionExpression_Frame) _arg)
  (declare (ignorable this _arg))
  (let ()
    (block jreturn
            (return-from jreturn (if (JR.contains _arg "::") (JR.str (jm_property_1 this (JR.replace _arg "::this.gdUtil." "::"))) (jm_text_1 this _arg))))))

        
(unless (fboundp 'jm_action_3) (defgeneric jm_action_3 (this p1 p2 p3)))
(defmethod jm_action_3 ((this GDExtensionExpression_Frame) _type _inverted _parameters)
  (declare (ignorable this _type _inverted _parameters))
  (let (_outline _shadow _label _content _eventAction _actionArgs _action _turning _difference _speedLimit _maxTurn _rotated _aimed _dx _dy _direction _current _speed _limit _turn _prefix _operation _copyOut _operands _instruction _path _before _effect _name _created _target _size _anyType _other _ownerLayer _fieldName _separator _member _behavior _owner _node _objects)
  (declare (ignorable _outline _shadow _label _content _eventAction _actionArgs _action _turning _difference _speedLimit _maxTurn _rotated _aimed _dx _dy _direction _current _speed _limit _turn _prefix _operation _copyOut _operands _instruction _path _before _effect _name _created _target _size _anyType _other _ownerLayer _fieldName _separator _member _behavior _owner _node _objects))
    (block jreturn
            (if (JR.lexicalField this 'f_receiverDeleted)
                (progn
                (return-from jreturn)))
            (let ((jswitch _type))
                (cond
                    ((or (equal jswitch "PlayingCard::PlayingCard::SetCardId"))
                    (jm_setCardId_3 this (jm_target_1 this (aref _parameters 0)) (JR.str (jm_getOrDefault_2 (JR.lexicalField this 'f_arguments) (aref _parameters 1) (aref _parameters 1))) (jm_number_1 this (aref _parameters 2)))
                    (return-from jreturn))
                    ((or (equal jswitch "Tween::TweenBehavior::AddObjectWidthTween2") (equal jswitch "Tween::TweenBehavior::AddObjectHeightTween2"))
                    (jm_startSize_8 (slot-value (JR.lexicalField this 'f_state) 'f_tweens) (jm_target_1 this (aref _parameters 0)) (jm_text_1 this (aref _parameters 2)) (JR.endsWith _type "WidthTween2") (jm_number_1 this (aref _parameters 3)) (jm_text_1 this (aref _parameters 4)) (jm_sceneTime_0 (JR.lexicalField this 'f_state)) (JR.d2l (* 1000.0d0 (jm_number_1 this (aref _parameters 5)))) (jm_truth_1 this (aref _parameters 6)))
                    (return-from jreturn))
                    ((or (equal jswitch "TextObject::ChangeColor"))
                    (setf (slot-value (jm_textStyle_0 (jm_target_1 this (aref _parameters 0))) 'f_color) (GDRichText.jm_rgb_1 (jm_text_1 this (aref _parameters 1))))
                    (return-from jreturn))
                    ((or (equal jswitch "TextObject::ShowShadow"))
                    (setf (slot-value (jm_textStyle_0 (jm_target_1 this (aref _parameters 0))) 'f_shadow) (or (equal "yes" (aref _parameters 1)) (Boolean.jm_parseBoolean_1 (aref _parameters 1))))
                    (return-from jreturn))
                    ((or (equal jswitch "TextObject::SetOutline"))
                    (setf _outline (jm_textStyle_0 (jm_target_1 this (aref _parameters 0))))
                    (setf (slot-value _outline 'f_outline) (GDRichText.jm_rgb_1 (jm_text_1 this (aref _parameters 1))))
                    (setf (slot-value _outline 'f_outlineWidth) (JR.i32 (jm_number_1 this (aref _parameters 2))))
                    (return-from jreturn))
                    ((or (equal jswitch "TextObject::SetShadow"))
                    (setf _shadow (jm_textStyle_0 (jm_target_1 this (aref _parameters 0))))
                    (setf (slot-value _shadow 'f_shadowColor) (GDRichText.jm_rgb_1 (jm_text_1 this (aref _parameters 1))))
                    (setf (slot-value _shadow 'f_distance) (JR.i32 (jm_number_1 this (aref _parameters 3))))
                    (setf (slot-value _shadow 'f_direction) (jm_number_1 this (aref _parameters 4)))
                    (return-from jreturn))
                    ((or (equal jswitch "TextObject::Text::SetFontSize"))
                    (setf (slot-value (jm_textStyle_0 (jm_target_1 this (aref _parameters 0))) 'f_size) (max 1 (JR.i32 (jm_number_1 this (aref _parameters 2)))))
                    (return-from jreturn))
                    ((or (equal jswitch "TextObject::String"))
                    (setf _label (jm_target_1 this (aref _parameters 0)))
                    (setf _content (jm_text_1 this (aref _parameters 2)))
                    (jm_setText_1 _label (if (equal "+" (aref _parameters 1)) (JR.concat (jm_Text_0 _label) _content) _content))
                    (return-from jreturn))
                    ((or (equal jswitch "TiledSpriteObject::Opacity") (equal jswitch "SetX") (equal jswitch "SetY"))
                    (setf _eventAction (if (equal _type "SetX") "MettreX" (if (equal _type "SetY") "MettreY" (if (equal _type "TiledSpriteObject::Opacity") "Opacity" _type))))
                    (setf _actionArgs (Arrays.jm_copyOf_2 _parameters (length _parameters)))
                    (if (or (equal _type "SetX") (equal _type "SetY"))
                        (progn
                        (setf (aref _actionArgs 2) (JR.float (jm_number_1 this (aref _parameters 2))))))
                    (setf _action (GDInstruction.jnew_6 (JR.lexicalField this 'f_scene) (JR.lexicalField this 'f_game) (JR.newArray nil 0) _eventAction nil _actionArgs))
                    (jm_putAll_1 (slot-value _action 'f_arguments) (JR.lexicalField this 'f_arguments))
                    (jm_execute_0 _action)
                    (return-from jreturn))
                    ((or (equal jswitch "RotateTowardAngle"))
                    (setf _turning (jm_target_1 this (aref _parameters 0)))
                    (setf _difference (JR.IEEEremainder (- (jm_number_1 this (aref _parameters 1)) (coerce (jm_Angle_0 (slot-value _turning 'f_gdObject)) 'double-float)) 360.0d0))
                    (setf _speedLimit (abs (jm_number_1 this (aref _parameters 2))))
                    (setf _maxTurn (if (= _speedLimit 0.0d0) 180 (* _speedLimit (jm_TimeDelta_0 (JR.lexicalField this 'f_util)))))
                    (jm_rotate_2 (slot-value (JR.lexicalField this 'f_state) 'f_eventForces) _turning (max (- _maxTurn) (min _maxTurn _difference)))
                    (return-from jreturn))
                    ((or (equal jswitch "SetAngle"))
                    (setf _rotated (jm_target_1 this (aref _parameters 0)))
                    (jm_setAngle_2 (slot-value _rotated 'f_gdObject) (JR.i16 (JR.round (jm_number_1 this (aref _parameters 2)))) _rotated)
                    (return-from jreturn))
                    ((or (equal jswitch "AddForceTowardPosition") (equal jswitch "RotateTowardPosition"))
                    (setf _aimed (jm_target_1 this (aref _parameters 0)))
                    (setf _dx (- (jm_number_1 this (aref _parameters 1)) (coerce (jm_CenterX_0 (slot-value _aimed 'f_gdObject)) 'double-float)))
                    (setf _dy (- (jm_number_1 this (aref _parameters 2)) (coerce (jm_CenterY_0 (slot-value _aimed 'f_gdObject)) 'double-float)))
                    (if (and (= _dx 0.0d0) (= _dy 0.0d0))
                        (progn
                        (return-from jreturn)))
                    (setf _direction (JR.toDegrees (atan _dy _dx)))
                    (if (equal "AddForceTowardPosition" _type)
                        (progn
                        (jm_add_3 (slot-value (JR.lexicalField this 'f_state) 'f_eventForces) _aimed _direction (jm_number_1 this (aref _parameters 3))))
                        (progn
                        (setf _current (coerce (jm_Angle_0 (slot-value _aimed 'f_gdObject)) 'double-float))
                        (setf _speed (abs (jm_number_1 this (aref _parameters 3))))
                        (setf _limit (if (= _speed 0.0d0) 180 (* _speed (jm_TimeDelta_0 (JR.lexicalField this 'f_util)))))
                        (setf _turn (JR.IEEEremainder (- _direction _current) 360))
                        (jm_setAngle_2 (slot-value _aimed 'f_gdObject) (JR.i16 (JR.round (+ _current (max (- _limit) (min _limit _turn))))) _aimed)))
                    (return-from jreturn))
                    ((or (equal jswitch "AddForceAL"))
                    (jm_add_3 (slot-value (JR.lexicalField this 'f_state) 'f_eventForces) (jm_target_1 this (aref _parameters 0)) (jm_number_1 this (aref _parameters 1)) (jm_number_1 this (aref _parameters 2)))
                    (return-from jreturn))
                    ((or (equal jswitch "ClearForces") (equal jswitch "Arreter"))
                    (jm_stop_1 (slot-value (JR.lexicalField this 'f_state) 'f_eventForces) (jm_target_1 this (aref _parameters 0)))
                    (return-from jreturn))
                    ((or (equal jswitch "SetNumberVariable"))
                    (if (jm_hasBehaviorField_1 this (aref _parameters 0))
                        (progn
                        (jm_assign_4 this (slot-value (jm_target_1 this "Object") 'f_gdObject) (jm_fieldPath_1 this (aref _parameters 0)) (aref _parameters 1) (aref _parameters 2))
                        (return-from jreturn)))
                    (jm_assign_3 this (aref _parameters 0) (aref _parameters 1) (aref _parameters 2))
                    (return-from jreturn))
                    ((or (equal jswitch "SetBooleanVariable"))
                    (if (jm_hasBehaviorField_1 this (aref _parameters 0))
                        (progn
                        (jm_set_3 (JR.lexicalField this 'f_variables) (slot-value (jm_target_1 this "Object") 'f_gdObject) (jm_fieldPath_1 this (aref _parameters 0)) (jm_truth_1 this (aref _parameters 1)))
                        (return-from jreturn)))
                    nil)
                    ((or (equal jswitch "SetStringVariable"))
                    (if (and (not (jm_hasBehaviorField_1 this (aref _parameters 0))) (equal "=" (aref _parameters 1)))
                        (progn
                        (jm_set_3 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_scene) (jm_indexedPath_1 this (aref _parameters 0)) (jm_text_1 this (aref _parameters 2)))
                        (return-from jreturn)))
                    (if (jm_hasBehaviorField_1 this (aref _parameters 0))
                        (progn
                        (setf _prefix (if (equal "+" (aref _parameters 1)) (JR.str (jm_behaviorField_1 this (aref _parameters 0))) ""))
                        (jm_set_3 (JR.lexicalField this 'f_variables) (slot-value (jm_target_1 this "Object") 'f_gdObject) (jm_fieldPath_1 this (aref _parameters 0)) (JR.concat _prefix (JR.str (jm_text_1 this (aref _parameters 2)))))
                        (return-from jreturn)))
                    nil)
                    ((or (equal jswitch "PlaySound"))
                    (jm_playExtensionSound_1 (JR.lexicalField this 'f_game) (aref _parameters 1))
                    (return-from jreturn))
                    ((or (equal jswitch "SceneVariablePushNumber") (equal jswitch "SceneVariableRemoveAt") (equal jswitch "GlobalVariableRemoveAt") (equal jswitch "GlobalVariablePushString") (equal jswitch "PushStringToObjectVariable") (equal jswitch "CopyVariableToArgument") (equal jswitch "CopyVariableToArgument2") (equal jswitch "CopyArgumentToVariable") (equal jswitch "CopyArgumentToVariable2") (equal jswitch "SetZOrder") (equal jswitch "VariableRemoveChild"))
                    (setf _operation (if (equal "CopyArgumentToVariable" _type) "CopyArgumentToVariable2" _type))
                    (setf _copyOut (or (equal _type "CopyVariableToArgument") (equal _type "CopyVariableToArgument2")))
                    (setf _operands (if _copyOut (vector (aref _parameters 0) (jm_indexedPath_1 this (aref _parameters 1))) _parameters))
                    (setf _instruction (GDInstruction.jnew_6 (JR.lexicalField this 'f_scene) (JR.lexicalField this 'f_game) (JR.newArray nil 0) _operation nil _operands))
                    (jm_putAll_1 (slot-value _instruction 'f_arguments) (JR.lexicalField this 'f_arguments))
                    (jm_execute_0 _instruction)
                    (return-from jreturn))
                    ((or (equal jswitch "ResetTimer"))
                    (jm_resetTimer_1 (JR.lexicalField this 'f_state) (jm_text_1 this (aref _parameters 1)))
                    (return-from jreturn))
                    ((or (equal jswitch "RemoveTimer"))
                    (jm_removeTimer_1 (JR.lexicalField this 'f_state) (jm_text_1 this (aref _parameters 1)))
                    (return-from jreturn))
                    ((or (equal jswitch "ModVarGlobal"))
                    (jm_assign_4 this (JR.lexicalField this 'f_game) (jm_indexedPath_1 this (aref _parameters 0)) (aref _parameters 1) (aref _parameters 2))
                    (return-from jreturn))
                    ((or (equal jswitch "ModVarGlobalTxt"))
                    (progn
                        (setf _path (jm_indexedPath_1 this (aref _parameters 0)))
                        (setf _before (if (and (equal "+" (aref _parameters 1)) (jm_has_2 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_game) _path)) (JR.toString (jm_get_2 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_game) _path)) ""))
                        (jm_set_3 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_game) _path (JR.concat _before (JR.str (jm_text_1 this (aref _parameters 2)))))
                        (return-from jreturn)))
                    ((or (equal jswitch "SetGlobalVariableAsBoolean"))
                    (jm_set_3 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_game) (jm_indexedPath_1 this (aref _parameters 0)) (jm_truth_1 this (aref _parameters 1)))
                    (return-from jreturn))
                    ((or (equal jswitch "ResetObjectTimer"))
                    (jm_resetObjectTimer_2 (JR.lexicalField this 'f_state) (jm_target_1 this (aref _parameters 0)) (jm_text_1 this (aref _parameters 1)))
                    (return-from jreturn))
                    ((or (equal jswitch "RemoveObjectTimer"))
                    (jm_removeObjectTimer_2 (JR.lexicalField this 'f_state) (jm_target_1 this (aref _parameters 0)) (jm_text_1 this (aref _parameters 1)))
                    (return-from jreturn))
                    ((or (equal jswitch "SetReturnBoolean"))
                    (setf (JR.lexicalField this 'f_returned) (jm_truth_1 this (aref _parameters 0)))
                    (setf (JR.lexicalField this 'f_hasReturn) t)
                    (return-from jreturn))
                    ((or (equal jswitch "SetReturnString"))
                    (setf (JR.lexicalField this 'f_returned) (jm_text_1 this (aref _parameters 0)))
                    (setf (JR.lexicalField this 'f_hasReturn) t)
                    (return-from jreturn))
                    ((or (equal jswitch "EnableEffect") (equal jswitch "SetEffectStringParameter"))
                    (setf _effect (GDInstruction.jnew_6 (JR.lexicalField this 'f_scene) (JR.lexicalField this 'f_game) (JR.newArray nil 0) _type nil _parameters))
                    (jm_putAll_1 (slot-value _effect 'f_arguments) (JR.lexicalField this 'f_arguments))
                    (jm_execute_0 _effect)
                    (return-from jreturn))
                    ((or (equal jswitch "SetSceneVariableAsBoolean"))
                    (jm_set_3 (JR.lexicalField this 'f_variables) (JR.lexicalField this 'f_scene) (jm_indexedPath_1 this (aref _parameters 0)) (jm_truth_1 this (aref _parameters 1)))
                    (return-from jreturn))
                    ((or (equal jswitch "Create"))
                    (setf _name (aref _parameters 1))
                    (if (not (jm_containsKey_1 (JR.lexicalField this 'f_factories) _name))
                        (progn
                        (JR.throw (JR.newException "IllegalArgumentException" (JR.concat "No creation binding for " _name)))))
                    (setf _created (jm_create_4 (jm_get_1 (JR.lexicalField this 'f_factories) _name) (JR.lexicalField this 'f_state) (JR.i32 (jm_number_1 this (aref _parameters 2))) (JR.i32 (jm_number_1 this (aref _parameters 3))) (jm_text_1 this (aref _parameters 4))))
                    (jm_add_1 (jm_layers_1 this _name) _created)
                    (jm_select_2 this _name _created)
                    (return-from jreturn))
                    ((or (equal jswitch "ChangeWidth") (equal jswitch "ChangeHeight"))
                    (setf _target (jm_target_1 this (aref _parameters 0)))
                    (setf _size (JR.i32 (jm_number_1 this (aref _parameters 2))))
                    (if (not (equal "=" (aref _parameters 1)))
                        (progn
                        (JR.throw (JR.newException "UnsupportedOperationException" (JR.concat (JR.concat _type " ") (aref _parameters 1))))))
                    (jm_updateSize_2 (slot-value _target 'f_gdObject) (if (equal _type "ChangeWidth") _size (slot-value (slot-value _target 'f_gdObject) 'f_width)) (if (equal _type "ChangeHeight") _size (slot-value (slot-value _target 'f_gdObject) 'f_height)))
                    (jm_updateSize_0 _target)
                    (return-from jreturn))
                    ((or (equal jswitch "Delete"))
                    (let* ((jitems (jm_layers_1 this (aref _parameters 0))) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                    (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_anyType (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                            (block jcontinue
                        (if (not (jm_isDestroyed_0 _anyType))
                            (progn
                            (jm_setDestroyed_1 _anyType t))))))))
                    (jm_clear_0 (jm_layers_1 this (aref _parameters 0)))
                    (if (and (equal "Object" (aref _parameters 0)) (jm_containsKey_1 (JR.lexicalField this 'f_arguments) "Behavior"))
                        (progn
                        (setf (JR.lexicalField this 'f_receiverDeleted) t)))
                    (jm_remove_1 (JR.lexicalField this 'f_arguments) (aref _parameters 0))
                    (return-from jreturn))
                    ((or (equal jswitch "TopDownMovementBehavior::SimulateLeftKey") (equal jswitch "TopDownMovementBehavior::SimulateRightKey") (equal jswitch "TopDownMovementBehavior::SimulateUpKey") (equal jswitch "TopDownMovementBehavior::SimulateDownKey"))
                    (jm_control_2 (slot-value (JR.lexicalField this 'f_state) 'f_topDown) (jm_target_1 this (aref _parameters 0)) (JR.substring _type (JR.i32 (+ (JR.indexOf _type "::Simulate") 10)) (JR.i32 (- (length _type) 3))))
                    (return-from jreturn))
                    ((or (equal jswitch "PlatformBehavior::SimulateRightKey") (equal jswitch "PlatformBehavior::SimulateLeftKey"))
                    (jm_control_2 (slot-value (JR.lexicalField this 'f_state) 'f_platforms) (jm_target_1 this (aref _parameters 0)) (if (JR.endsWith _type "RightKey") "Right" "Left"))
                    (return-from jreturn))
                    ((or (equal jswitch "PlatformBehavior::MaxSpeed"))
                    (jm_setMaximumSpeed_2 (slot-value (JR.lexicalField this 'f_state) 'f_platforms) (jm_target_1 this (aref _parameters 0)) (jm_number_1 this (aref _parameters 3)))
                    (return-from jreturn))
                    ((or (equal jswitch "PlatformBehavior::IgnoreDefaultControls"))
                    (jm_ignoreControls_2 (slot-value (JR.lexicalField this 'f_state) 'f_platforms) (jm_target_1 this (aref _parameters 0)) (jm_truth_1 this (aref _parameters 2)))
                    (return-from jreturn))
                    ((or (equal jswitch "PlatformBehavior::ChangePlatformType"))
                    (jm_jumpThrough_2 (slot-value (JR.lexicalField this 'f_state) 'f_platforms) (jm_target_1 this (aref _parameters 0)) (equal "Jumpthru" (jm_text_1 this (aref _parameters 2))))
                    (return-from jreturn))
                    ((or (equal jswitch "SetBooleanObjectVariable") (equal jswitch "SetObjectVariableAsBoolean"))
                    (jm_set_3 (JR.lexicalField this 'f_variables) (slot-value (jm_target_1 this (aref _parameters 0)) 'f_gdObject) (aref _parameters 1) (jm_truth_1 this (aref _parameters 2)))
                    (return-from jreturn))
                    ((or (equal jswitch "SeparateFromObjects"))
                    (let* ((jitems (jm_layers_1 this (aref _parameters 1))) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                    (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_other (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                            (block jcontinue
                        (jm_separate_2 this (jm_target_1 this (aref _parameters 0)) _other))))))
                    (return-from jreturn))
                    ((or (equal jswitch "SetStringObjectVariable"))
                    (setf _ownerLayer (jm_target_1 this (aref _parameters 0)))
                    (setf _fieldName (jm_indexedPath_1 this (aref _parameters 1)))
                    (setf _prefix (if (and (equal "+" (aref _parameters 2)) (jm_has_2 (JR.lexicalField this 'f_variables) (slot-value _ownerLayer 'f_gdObject) _fieldName)) (JR.str (jm_get_2 (JR.lexicalField this 'f_variables) (slot-value _ownerLayer 'f_gdObject) _fieldName)) ""))
                    (jm_set_3 (JR.lexicalField this 'f_variables) (slot-value _ownerLayer 'f_gdObject) _fieldName (JR.concat _prefix (JR.str (jm_text_1 this (aref _parameters 3)))))
                    (return-from jreturn))
                    ((or (equal jswitch "SetNumberObjectVariable") (equal jswitch "ModVarObjet"))
                    (jm_assign_4 this (slot-value (jm_target_1 this (aref _parameters 0)) 'f_gdObject) (aref _parameters 1) (aref _parameters 2) (aref _parameters 3))
                    (return-from jreturn))
                    (t
                    nil)))
            (if (JR.startsWith _type "PrimitiveDrawing::")
                (progn
                (jm_draw_2 this (JR.substring _type (length "PrimitiveDrawing::")) _parameters)
                (return-from jreturn)))
            (if (or (or (or (equal _type "Montre") (equal _type "Cache")) (equal _type "Show")) (equal _type "Hide"))
                (progn
                (jm_setVisible_1 (jm_target_1 this (aref _parameters 0)) (or (equal _type "Montre") (equal _type "Show")))
                (return-from jreturn)))
            (setf _separator (JR.lastIndexOf _type "::"))
            (if (> _separator 0)
                (progn
                (setf _member (JR.substring _type (JR.i32 (+ _separator 2))))
                (if (and (JR.startsWith _member "SetProperty") (= (length _parameters) 3))
                    (progn
                    (setf _behavior (JR.str (jm_getOrDefault_2 (JR.lexicalField this 'f_arguments) (aref _parameters 1) (aref _parameters 1))))
                    (setf _path (jm_propertyPath_2 this _behavior (JR.substring _member (length "SetProperty"))))
                    (jm_set_3 (JR.lexicalField this 'f_variables) (slot-value (jm_target_1 this (aref _parameters 0)) 'f_gdObject) _path (jm_truth_1 this (aref _parameters 2)))
                    (return-from jreturn)))
                (if (and (JR.startsWith _member "SetProperty") (= (length _parameters) 4))
                    (progn
                    (setf _behavior (JR.str (jm_getOrDefault_2 (JR.lexicalField this 'f_arguments) (aref _parameters 1) (aref _parameters 1))))
                    (setf _path (jm_propertyPath_2 this _behavior (JR.substring _member (length "SetProperty"))))
                    (setf _owner (slot-value (jm_target_1 this (aref _parameters 0)) 'f_gdObject))
                    (if (stringp (jm_get_2 (JR.lexicalField this 'f_variables) _owner _path))
                        (progn
                        (jm_set_3 (JR.lexicalField this 'f_variables) _owner _path (jm_text_1 this (aref _parameters 3))))
                        (progn
                        (jm_assign_4 this _owner _path (aref _parameters 2) (aref _parameters 3))))
                    (return-from jreturn)))
                (if (and (>= (length _parameters) 4) (jm_equals_1 (aref _parameters 2) "="))
                    (progn
                    (setf _node (jm_extensionNode_2 (JR.lexicalField this 'f_game) (JR.concat (JR.replace _type "::" "__") "GDNode") (JR.lexicalField this 'f_registry)))
                    (setf _objects (vector this (jm_target_1 this (aref _parameters 0)) (aref _parameters 1) (JR.float (jm_number_1 this (aref _parameters 3)))))
                    (jm_processExtensionParams_4 _node _objects (JR.tagArray "I" (JR.newArray 0 4)) (JR.tagArray "J" (JR.newArray 0 4)) (JR.tagArray "F" (JR.newArray 0.0f0 4)))
                    (return-from jreturn)))))
            (if (JR.startsWith _type (JR.concat (JR.lexicalField this 'f_extension) "::"))
                (progn
                (jm_dispatch_2 this _type _parameters)
                (return-from jreturn)))
            (JR.throw (JR.newException "UnsupportedOperationException" (JR.concat "Extension action " _type))))))

        
(unless (fboundp 'jm_setResult_1) (defgeneric jm_setResult_1 (this p1)))
(defmethod jm_setResult_1 ((this GDExtensionExpression_Frame) _expression)
  (declare (ignorable this _expression))
  (let ()
    (block jreturn
            (setf (JR.lexicalField this 'f_result) (jm_number_1 this _expression)))))
(JR.inheritStatics "GDExtensionExpression_Frame" "GDInstructionOperands")


    
(defun GDExtensionExpression.jnew_4 (_id _game _registry _names)
  (declare (ignorable _id _game _registry _names))
  (let ((this (make-instance 'GDExtensionExpression)))
    (GDExtensionExpression.jinit_4 this _id _game _registry _names)
    this))

(defun GDExtensionExpression.jinit_4 (this _id _game _registry _names)
  (declare (ignorable this _id _game _registry _names))
  (let ()
    (block jreturn
        (progn (JR.superInit "GDNode" 1 this _id)
    
    
    
    (setf (slot-value this 'f_result) 0) nil)
        (setf (JR.lexicalField this 'f_game) _game)
        (setf (JR.lexicalField this 'f_names) _names)
        (setf (JR.lexicalField this 'f_registry) _registry)))
  this)

    
(unless (fboundp 'jm_processExtensionParams_4) (defgeneric jm_processExtensionParams_4 (this p1 p2 p3 p4)))
(defmethod jm_processExtensionParams_4 ((this GDExtensionExpression) _objects _ints _longs _floats)
  (declare (ignorable this _objects _ints _longs _floats))
  (let (_frame _entry _i)
  (declare (ignorable _frame _entry _i))
    (block jreturn
        (setf _frame (let ((*JR.enclosingInstance* this)) (GDExtensionExpression_Frame.jnew_3 (GDSceneGlobals.jm_current_0) (JR.lexicalField this 'f_game) (JR.lexicalField this 'f_registry))))
        (if (and (and (not (null _objects)) (> (length _objects) 0)) (typep (aref _objects 0) 'HashMap))
            (progn
            (let* ((jitems (jm_entrySet_0 (aref _objects 0))) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_entry (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                    (block jcontinue
                (if (typep (jm_getValue_0 _entry) 'GDGameLayer)
                    (progn
                    (jm_bind_2 _frame (JR.str (jm_getKey_0 _entry)) (jm_getValue_0 _entry)))))))))))
        (progn
            (setf _i 1)
            (block jbreak (loop while (< _i (length (JR.lexicalField this 'f_names))) do
                (block jcontinue
            (if (and (and (not (null _objects)) (< _i (length _objects))) (not (null (aref _objects _i))))
                (progn
                (jm_bind_2 _frame (aref (JR.lexicalField this 'f_names) _i) (aref _objects _i)))
                (if (and (not (null _ints)) (< _i (length _ints)))
                (progn
                (jm_bind_2 _frame (aref (JR.lexicalField this 'f_names) _i) (aref _ints _i))))))
                (setf _i (JR.i32 (+ _i 1))))))
        (handler-case (progn
            (if (and (and (not (null _objects)) (> (length _objects) 0)) (vectorp (aref _objects 0)))
                (progn
                (let* ((jitems (aref _objects 0)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_entry (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                        (block jcontinue
                    (jm_defaultValue_3 _frame (aref _entry 0) (aref _entry 1) (aref _entry 2)))))))))
            (jm_evaluate_1 this _frame)
            (setf (JR.lexicalField this 'f_result) (if (slot-value _frame 'f_hasReturn) (slot-value _frame 'f_returned) (JR.str (slot-value _frame 'f_result))))
            (return-from jreturn t)) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_problem (JR.caught jcaught))) (declare (ignorable _problem))
            (JR.throw (JR.newException "IllegalStateException" _problem)))) (t (error jcaught))))))))

    
(unless (fboundp 'jm_applyTo_3) (defgeneric jm_applyTo_3 (this p1 p2 p3)))
(defmethod jm_applyTo_3 ((this GDExtensionExpression) _caller _layer _defaults)
  (declare (ignorable this _caller _layer _defaults))
  (let (_args _argument _i)
  (declare (ignorable _args _argument _i))
    (block jreturn
        (setf _args (JR.newArray nil (length (JR.lexicalField this 'f_names))))
        (setf (aref _args 0) _defaults)
        (setf (aref _args 1) _layer)
        (setf (aref _args 2) (jm_p_1 _caller 1))
        (progn
            (setf _i 3)
            (block jbreak (loop while (< _i (length _args)) do
                (block jcontinue
            (setf _argument (jm_p_1 _caller (JR.i32 (- _i 1))))
            (if (jm_numericParameter_1 this _i)
                (progn
                (setf (aref _args _i) (JR.float (jm_n_1 _caller (JR.i32 (- _i 1))))))
                (progn
                (setf (aref _args _i) _argument))))
                (setf _i (JR.i32 (+ _i 1))))))
        (jm_processExtensionParams_4 this _args (JR.tagArray "I" (JR.newArray 0 (length _args))) (JR.tagArray "J" (JR.newArray 0 (length _args))) (JR.tagArray "F" (JR.newArray 0.0f0 (length _args)))))))

    
(unless (fboundp 'jm_processBehavior_6) (defgeneric jm_processBehavior_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_processBehavior_6 ((this GDExtensionExpression) _scene _params _types _index _picks _factories)
  (declare (ignorable this _scene _params _types _index _picks _factories))
  (let (_frame _layers _layer _args _p _valueIndex _i)
  (declare (ignorable _frame _layers _layer _args _p _valueIndex _i))
    (block jreturn
        (setf _frame (let ((*JR.enclosingInstance* this)) (GDExtensionExpression_Frame.jnew_3 _scene (JR.lexicalField this 'f_game) (JR.lexicalField this 'f_registry))))
        (setf _layers (ArrayList.jnew_0))
        (setf (slot-value _frame 'f_context) _picks)
        (jm_collect_2 _frame (aref _params 0) _layers)
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (jm_size_0 _layers)) do
                (block jcontinue
            (setf _layer (jm_get_1 _layers _i))
            (if (and (>= _index 0) (/= _i _index))
                (progn
                (return-from jcontinue)))
            (if (and (and (> (length _picks) 0) (not (GDExtensionExpression.jm_contains_2 _picks _layer))) (GDExtensionExpression.jm_hasSelection_2 _picks _layers))
                (progn
                (return-from jcontinue)))
            (setf _args (JR.newArray nil (length (JR.lexicalField this 'f_names))))
            (setf (aref _args 1) _layer)
            (progn
                (setf _p 1)
                (block jbreak (loop while (and (< _p (length _types)) (< _p (length _params))) do
                    (block jcontinue
                (if (and (or (equal "objectListOrEmptyIfJustDeclared" (aref _types _p)) (equal "objectList" (aref _types _p))) (> (length _factories) 0))
                    (progn
                    (setf (aref _args (JR.i32 (+ _p 1))) (aref _factories 0)))
                    (if (equal "expression" (aref _types _p))
                    (progn
                    (setf (aref _args (JR.i32 (+ _p 1))) (JR.float (jm_number_1 _frame (aref _params _p)))))
                    (progn
                    (setf (aref _args (JR.i32 (+ _p 1))) (jm_text_1 _frame (aref _params _p)))))))
                    (setf _p (JR.i32 (+ _p 1))))))
            (if (and (and (= (length _args) (JR.i32 (+ (length _types) 2))) (equal "Value" (aref (JR.lexicalField this 'f_names) (JR.i32 (- (length (JR.lexicalField this 'f_names)) 1))))) (> (length _params) (length _types)))
                (progn
                (setf _valueIndex (if (equal "=" (aref _params (JR.i32 (- (length _types) 1)))) (length _types) (JR.i32 (+ (length _types) 1))))
                (if (< _valueIndex (length _params))
                    (progn
                    (setf (aref _args (JR.i32 (- (length _args) 1))) (jm_number_1 _frame (aref _params _valueIndex)))))))
            (jm_processExtensionParams_4 this _args (JR.tagArray "I" (JR.newArray 0 (length _args))) (JR.tagArray "J" (JR.newArray 0 (length _args))) (JR.tagArray "F" (JR.newArray 0.0f0 (length _args)))))
                (setf _i (JR.i32 (+ _i 1))))))
        (return-from jreturn t))))

    
(defun GDExtensionExpression.jm_contains_2 (_picks _layer)
  (declare (ignorable _picks _layer))
  (let (_picked)
  (declare (ignorable _picked))
    (block jreturn
        (let* ((jitems _picks) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_picked (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (eq _picked _layer)
                (progn
                (return-from jreturn t))))))))
        (return-from jreturn nil))))

    
(defun GDExtensionExpression.jm_hasSelection_2 (_picks _layers)
  (declare (ignorable _picks _layers))
  (let (_picked)
  (declare (ignorable _picked))
    (block jreturn
        (let* ((jitems _picks) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_picked (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (jm_contains_1 _layers _picked)
                (progn
                (return-from jreturn t))))))))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_initializeBehavior_3) (defgeneric jm_initializeBehavior_3 (this p1 p2 p3)))
(defmethod jm_initializeBehavior_3 ((this GDExtensionExpression) _layers _behavior _defaults)
  (declare (ignorable this _layers _behavior _defaults))
  (let (_variables _initialized _layer _parameters _i)
  (declare (ignorable _variables _initialized _layer _parameters _i))
    (block jreturn
        (setf _variables (slot-value (slot-value (GDSceneGlobals.jm_current_0) 'f_instructions) 'f_variables))
        (setf _initialized (JR.concat (JR.concat "__behavior." _behavior) ".__initialized"))
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (jm_size_0 _layers)) do
                (block jcontinue
            (setf _layer (jm_get_1 _layers _i))
            (if (jm_has_2 _variables (slot-value _layer 'f_gdObject) _initialized)
                (progn
                (return-from jcontinue)))
            (setf _parameters (vector _defaults _layer _behavior))
            (jm_processExtensionParams_4 this _parameters (JR.tagArray "I" (JR.newArray 0 3)) (JR.tagArray "J" (JR.newArray 0 3)) (JR.tagArray "F" (JR.newArray 0.0f0 3)))
            (jm_set_3 _variables (slot-value _layer 'f_gdObject) _initialized t))
                (setf _i (JR.i32 (+ _i 1)))))))))

    
(unless (fboundp 'jm_stepBehavior_3) (defgeneric jm_stepBehavior_3 (this p1 p2 p3)))
(defmethod jm_stepBehavior_3 ((this GDExtensionExpression) _layers _behavior _defaults)
  (declare (ignorable this _layers _behavior _defaults))
  (let (_layer _parameters _i)
  (declare (ignorable _layer _parameters _i))
    (block jreturn
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (jm_size_0 _layers)) do
                (block jcontinue
            (setf _layer (jm_get_1 _layers _i))
            (if (not (jm_enabled_2 (slot-value (GDSceneGlobals.jm_current_0) 'f_instructions) _layer _behavior))
                (progn
                (return-from jcontinue)))
            (setf _parameters (vector _defaults _layer _behavior))
            (jm_processExtensionParams_4 this _parameters (JR.tagArray "I" (JR.newArray 0 3)) (JR.tagArray "J" (JR.newArray 0 3)) (JR.tagArray "F" (JR.newArray 0.0f0 3))))
                (setf _i (JR.i32 (+ _i 1)))))))))

    
(unless (fboundp 'jm_operatorGetter_0) (defgeneric jm_operatorGetter_0 (this)))
(defmethod jm_operatorGetter_0 ((this GDExtensionExpression))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn ""))))

    
(unless (fboundp 'jm_numericParameter_1) (defgeneric jm_numericParameter_1 (this p1)))
(defmethod jm_numericParameter_1 ((this GDExtensionExpression) _position)
  (declare (ignorable this _position))
  (let ()
    (block jreturn
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_evaluate_1) (defgeneric jm_evaluate_1 (this p1)))
(defmethod jm_evaluate_1 ((this GDExtensionExpression) _frame)
  (declare (ignorable this _frame))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "UnsupportedOperationException" "Missing expression body")))))

    
(unless (fboundp 'jm_getReturnValue_0) (defgeneric jm_getReturnValue_0 (this)))
(defmethod jm_getReturnValue_0 ((this GDExtensionExpression))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_result)))))
(JR.inheritStatics "GDExtensionExpression" "GDNode")


(JR.classPackage "GDExtensionExpression" "org.allbinary.game.canvas")

