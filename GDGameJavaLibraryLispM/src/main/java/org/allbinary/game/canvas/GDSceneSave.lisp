;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Local save slots for primitive scene variables and sprite placements. 
(defclass GDSceneSave (JObject)
  ((f_settings :initform nil)
   (f_saveFrame :initform 0)
   (f_loadFrame :initform 0)
   (f_lastSave :initform 0)
   (f_lastLoad :initform 0)
   (f_saved :initform nil)
   (f_loaded :initform nil)))

(defclass GDSceneSave_Profiles (JObject)
  ((f_standard :initform nil)
   (f_names :initform nil)))

        
(defun GDSceneSave_Profiles.jnew_2 (_standard _names)
  (declare (ignorable _standard _names))
  (let ((this (make-instance 'GDSceneSave_Profiles)))
    (JR.rememberOuter this)
    (GDSceneSave_Profiles.jinit_2 this _standard _names)
    this))

(defun GDSceneSave_Profiles.jinit_2 (this _standard _names)
  (declare (ignorable this _standard _names))
        
        
  (let ()
    (block jreturn
            (setf (JR.lexicalField this 'f_standard) _standard)
            (setf (JR.lexicalField this 'f_names) (JR.split _names ","))))
  this)

        
(unless (fboundp 'jm_allows_1) (defgeneric jm_allows_1 (this p1)))
(defmethod jm_allows_1 ((this GDSceneSave_Profiles) _profile)
  (declare (ignorable this _profile))
  (let (_value _name _candidate)
  (declare (ignorable _value _name _candidate))
    (block jreturn
            (let* ((jitems (JR.split _profile ",")) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_candidate (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                    (block jcontinue
                (setf _value (JR.trim _candidate))
                (if (and (or (= (length _value) 0) (jm_equals_1 (GDSceneSave.jstatic_DEFAULT) _value)) (JR.lexicalField this 'f_standard))
                    (progn
                    (return-from jreturn t)))
                (if (= (length _value) 0)
                    (progn
                    (return-from jcontinue)))
                (let* ((jitems (JR.lexicalField this 'f_names)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_name (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                        (block jcontinue
                    (if (equal _value (JR.trim _name))
                        (progn
                        (return-from jreturn t)))))))))))))
            (return-from jreturn nil))))


(defclass GDSceneSave_Definition (JObject)
  ((f_profiles :initform nil)
   (f_types :initform nil)
   (f_globals :initform nil)
   (f_locals :initform nil)))

(defun GDSceneSave_Definition.jnew_0 ()
  (let ((this (make-instance 'GDSceneSave_Definition)))
    (JR.rememberOuter this)
    (GDSceneSave_Definition.jinit_0 this)
    this))

(defun GDSceneSave_Definition.jinit_0 (this)
        (setf (slot-value this 'f_profiles) (HashMap.jnew_0))
        (setf (slot-value this 'f_types) (HashMap.jnew_0))
        (setf (slot-value this 'f_globals) (ArrayList.jnew_0))
        (setf (slot-value this 'f_locals) (ArrayList.jnew_0))
  this)

        
(unless (fboundp 'jm_variable_2) (defgeneric jm_variable_2 (this p1 p2)))
(defmethod jm_variable_2 ((this GDSceneSave_Definition) _name _global)
  (declare (ignorable this _name _global))
  (let ()
    (block jreturn
            (if _global
                (progn
                (jm_add_1 (JR.lexicalField this 'f_globals) _name))
                (progn
                (jm_add_1 (JR.lexicalField this 'f_locals) _name))))))

        
(unless (fboundp 'jm_anyType_4) (defgeneric jm_anyType_4 (this p1 p2 p3 p4)))
(defmethod jm_anyType_4 ((this GDSceneSave_Definition) _name _factory _standard _profiles)
  (declare (ignorable this _name _factory _standard _profiles))
  (let ()
    (block jreturn
            (jm_put_2 (JR.lexicalField this 'f_profiles) _name (let ((*JR.enclosingInstance* this)) (GDSceneSave_Profiles.jnew_2 _standard _profiles)))
            (jm_put_2 (JR.lexicalField this 'f_types) _name _factory))))


(defvar GDSceneSave.jcell_DEFAULT :jnone)
(defun GDSceneSave.jstatic_DEFAULT ()
  (when (eq GDSceneSave.jcell_DEFAULT :jnone) (setf GDSceneSave.jcell_DEFAULT "default"))
  GDSceneSave.jcell_DEFAULT)
(defun (setf GDSceneSave.jstatic_DEFAULT) (value) (setf GDSceneSave.jcell_DEFAULT value))

(defun GDSceneSave.jnew_0 ()
  (let ((this (make-instance 'GDSceneSave)))
    (GDSceneSave.jinit_0 this)
    this))

(defun GDSceneSave.jinit_0 (this)
    (setf (slot-value this 'f_settings) (HashMap.jnew_0))
    (setf (slot-value this 'f_saveFrame) (JR.i64 (JR.i32 (- 1))))
    (setf (slot-value this 'f_loadFrame) (JR.i64 (JR.i32 (- 1))))
    (setf (slot-value this 'f_lastSave) (JR.i64 (JR.i32 (- 1))))
    (setf (slot-value this 'f_lastLoad) (JR.i64 (JR.i32 (- 1))))
    
    
  this)

    
(unless (fboundp 'jm_clear_0) (defgeneric jm_clear_0 (this)))
(defmethod jm_clear_0 ((this GDSceneSave))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_saveFrame) (JR.i64 (JR.i32 (- 1))))
        (setf (JR.lexicalField this 'f_loadFrame) (JR.i64 (JR.i32 (- 1))))
        (setf (JR.lexicalField this 'f_lastSave) (JR.i64 (JR.i32 (- 1))))
        (setf (JR.lexicalField this 'f_lastLoad) (JR.i64 (JR.i32 (- 1))))
        (jm_clear_0 (JR.lexicalField this 'f_settings)))))

    
(unless (fboundp 'jm_configure_3) (defgeneric jm_configure_3 (this p1 p2 p3)))
(defmethod jm_configure_3 ((this GDSceneSave) _name _standard _profiles)
  (declare (ignorable this _name _standard _profiles))
  (let ()
    (block jreturn
        (jm_put_2 (JR.lexicalField this 'f_settings) _name (let ((*JR.enclosingInstance* this)) (GDSceneSave_Profiles.jnew_2 _standard _profiles))))))

    
(unless (fboundp 'jm_completed_3) (defgeneric jm_completed_3 (this p1 p2 p3)))
(defmethod jm_completed_3 ((this GDSceneSave) _save _success _frame)
  (declare (ignorable this _save _success _frame))
  (let ()
    (block jreturn
        (return-from jreturn (if _save (and (= (JR.lexicalField this 'f_saveFrame) _frame) (eq (JR.lexicalField this 'f_saved) _success)) (and (= (JR.lexicalField this 'f_loadFrame) _frame) (eq (JR.lexicalField this 'f_loaded) _success)))))))

    
(unless (fboundp 'jm_elapsed_2) (defgeneric jm_elapsed_2 (this p1 p2)))
(defmethod jm_elapsed_2 ((this GDSceneSave) _save _now)
  (declare (ignorable this _save _now))
  (let (_then)
  (declare (ignorable _then))
    (block jreturn
        (setf _then (if _save (JR.lexicalField this 'f_lastSave) (JR.lexicalField this 'f_lastLoad)))
        (return-from jreturn (if (< _then 0) (JR.i32 (- 1)) (* (coerce (JR.i64 (- _now _then)) 'double-float) 0.001d0))))))

    
(unless (fboundp 'jm_allowed_2) (defgeneric jm_allowed_2 (this p1 p2)))
(defmethod jm_allowed_2 ((this GDSceneSave) _variable _profile)
  (declare (ignorable this _variable _profile))
  (let ()
    (block jreturn
        (if (jm_containsKey_1 (JR.lexicalField this 'f_settings) _variable)
            (progn
            (return-from jreturn (jm_allows_1 (jm_get_1 (JR.lexicalField this 'f_settings) _variable) _profile))))
        (return-from jreturn (or (= (length _profile) 0) (jm_equals_1 (GDSceneSave.jstatic_DEFAULT) _profile))))))

    
(unless (fboundp 'jm_variables_6) (defgeneric jm_variables_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_variables_6 ((this GDSceneSave) _vars _scope _names _profile _data _save)
  (declare (ignorable this _vars _scope _names _profile _data _save))
  (let (_value _name)
  (declare (ignorable _value _name))
    (block jreturn
        (let* ((jitems _names) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_name (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (not (jm_allowed_2 this _name _profile))
                (progn
                (return-from jcontinue)))
            (if _save
                (progn
                (setf _value (jm_get_2 _vars _scope _name))
                (if (or (or (numberp _value) (stringp _value)) (typep _value 'boolean))
                    (progn
                    (jm_put_2 _data _name _value))))
                (if (jm_has_1 _data _name)
                (progn
                (jm_set_3 _vars _scope _name (jm_get_1 _data _name)))))))))))))

    
(defun GDSceneSave.jm_capture_1 (_factory)
  (declare (ignorable _factory))
  (let (_records _layer _anyType _row _i)
  (declare (ignorable _records _layer _anyType _row _i))
    (block jreturn
        (setf _records (JSONArray.jnew_0))
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (jm_size_0 (slot-value _factory 'f_instances))) do
                (block jcontinue
            (setf _layer (jm_get_1 (slot-value _factory 'f_instances) _i))
            (if (jm_isDestroyed_0 _layer)
                (progn
                (return-from jcontinue)))
            (setf _anyType (slot-value _layer 'f_gdObject))
            (setf _row (JSONObject.jnew_0))
            (jm_put_2 _row "x" (jm_X_0 _anyType))
            (jm_put_2 _row "y" (jm_Y_0 _anyType))
            (jm_put_2 _row "angle" (JR.i32 (jm_Angle_0 _anyType)))
            (jm_put_2 _row "animation" (slot-value _anyType 'f_animation))
            (jm_put_2 _row "z" (slot-value _anyType 'f_zOrder))
            (jm_put_2 _row "layer" (slot-value _anyType 'f_gdLayerName))
            (jm_put_2 _row "visible" (jm_isVisible_0 _layer))
            (jm_put_1 _records _row))
                (setf _i (JR.i32 (+ _i 1))))))
        (return-from jreturn _records))))

    
(defun GDSceneSave.jm_restore_3 (_state _factory _records)
  (declare (ignorable _state _factory _records))
  (let (_i _row _x _y _layerName _layer _anyType)
  (declare (ignorable _i _row _x _y _layerName _layer _anyType))
    (block jreturn
        (progn
            (setf _i (JR.i32 (- (jm_size_0 (slot-value _factory 'f_instances)) 1)))
            (block jbreak (loop while (>= _i (jm_length_0 _records)) do
                (block jcontinue
            (jm_setDestroyed_1 (jm_get_1 (slot-value _factory 'f_instances) _i) t))
                (setf _i (JR.i32 (- _i 1))))))
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (jm_length_0 _records)) do
                (block jcontinue
            (setf _row (jm_getJSONObject_1 _records _i))
            (setf _x (jm_getInt_1 _row "x"))
            (setf _y (jm_getInt_1 _row "y"))
            (setf _layerName (jm_getString_1 _row "layer"))
            (setf _layer (if (< _i (jm_size_0 (slot-value _factory 'f_instances))) (jm_get_1 (slot-value _factory 'f_instances) _i) (jm_create_4 _factory _state _x _y _layerName)))
            (setf _anyType (slot-value _layer 'f_gdObject))
            (setf (slot-value _anyType 'f_gdLayerName) _layerName)
            (setf (slot-value _anyType 'f_zOrder) (jm_getInt_1 _row "z"))
            (jm_setPosition_3 _layer _x _y (slot-value _anyType 'f_zOrder))
            (jm_updateGDObject_1 _layer 0)
            (if (jm_setAnimationByIndex_1 _anyType (jm_getInt_1 _row "animation"))
                (progn
                (jm_resetAnimation_0 _layer)))
            (jm_setAngle_2 _anyType (JR.i16 (jm_getInt_1 _row "angle")) _layer)
            (if (jm_hasPhysics_0 _state)
                (progn
                (jm_restorePlacement_1 (jm_physics_0 _state) _layer)))
            (jm_setVisible_1 _layer (jm_getBoolean_1 _row "visible")))
                (setf _i (JR.i32 (+ _i 1)))))))))

    
(unless (fboundp 'jm_run_8) (defgeneric jm_run_8 (this p1 p2 p3 p4 p5 p6 p7 p8)))
(defmethod jm_run_8 ((this GDSceneSave) _state _scene _globals _definition _slot _profile _save _client)
  (declare (ignorable this _state _scene _globals _definition _slot _profile _save _client))
  (let (_name _data _sprites _factory _type)
  (declare (ignorable _name _data _sprites _factory _type))
    (block jreturn
        (setf _name (JR.concat "GDState_" (JR.replace (JR.replace _slot (char-code #\/) (char-code #\_)) 92 (char-code #\_))))
        (handler-case (progn
            (setf _data nil)
            (if _save
                (progn
                (setf _data (JSONObject.jnew_0))
                (jm_put_2 _data "globals" (JSONObject.jnew_0))
                (jm_put_2 _data "scene" (JSONObject.jnew_0))
                (jm_put_2 _data "sprites" (JSONObject.jnew_0)))
                (progn
                (setf _data (jm_getJSONObject_1 (jm_getJSONObject_1 (jm_load_3 _state _name _client nil) "snapshot") "value"))))
            (jm_variables_6 this (slot-value _state 'f_variables) _globals (slot-value _definition 'f_globals) _profile (jm_getJSONObject_1 _data "globals") _save)
            (jm_variables_6 this (slot-value _state 'f_variables) _scene (slot-value _definition 'f_locals) _profile (jm_getJSONObject_1 _data "scene") _save)
            (setf _sprites (jm_getJSONObject_1 _data "sprites"))
            (let* ((jitems (jm_keySet_0 (slot-value _definition 'f_types))) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_type (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                    (block jcontinue
                (if (not (jm_allows_1 (jm_get_1 (slot-value _definition 'f_profiles) _type) _profile))
                    (progn
                    (return-from jcontinue)))
                (setf _factory (jm_get_1 (slot-value _definition 'f_types) _type))
                (if _save
                    (progn
                    (jm_put_2 _sprites _type (GDSceneSave.jm_capture_1 _factory)))
                    (if (jm_has_1 _sprites _type)
                    (progn
                    (GDSceneSave.jm_restore_3 _state _factory (jm_getJSONArray_1 _sprites _type))))))))))
            (if _save
                (progn
                (jm_storeValue_5 _state _name (JSONObject.jnew_0) "snapshot" _data _client)
                (setf (JR.lexicalField this 'f_lastSave) (jm_sceneTime_0 _state))
                (setf (JR.lexicalField this 'f_saved) t))
                (progn
                (setf (JR.lexicalField this 'f_lastLoad) (jm_sceneTime_0 _state))
                (setf (JR.lexicalField this 'f_loaded) t)))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_failure (JR.caught jcaught))) (declare (ignorable _failure))
            (if _save
                (progn
                (setf (JR.lexicalField this 'f_saved) nil))
                (progn
                (setf (JR.lexicalField this 'f_loaded) nil))))) (t (error jcaught)))))
        (if _save
            (progn
            (setf (JR.lexicalField this 'f_saveFrame) (jm_frameIndex_0 _state)))
            (progn
            (setf (JR.lexicalField this 'f_loadFrame) (jm_frameIndex_0 _state))))
        (return-from jreturn (if _save (JR.lexicalField this 'f_saved) (JR.lexicalField this 'f_loaded))))))


(JR.classPackage "GDSceneSave" "org.allbinary.game.canvas")

