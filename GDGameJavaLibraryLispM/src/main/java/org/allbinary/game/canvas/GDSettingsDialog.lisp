;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Original dialog bounds and labels, shared settings by storage name. 
(defclass GDSettingsDialog (JObject)
  ((f_pause :initform nil)
   (f_freeze :initform nil)
   (f_save :initform nil)
   (f_closeOnEscape :initform nil)
   (f_title :initform nil)
   (f_storage :initform nil)
   (f_resetLabel :initform nil)
   (f_bounds :initform nil)
   (f_buttons :initform nil)
   (f_rows :initform nil)
   (f_categories :initform nil)
   (f_page :initform 0)
   (f_selection :initform 0)
   (f_first :initform 0)
   (f_previousScale :initform 0.0d0)
   (f_lastInput :initform 0)
   (f_changed :initform 0)
   (f_moved :initform 0)
   (f_closed :initform 0)
   (f_clicked :initform nil)))

(defclass GDSettingsDialog_Values (JObject)
  ((f_settings :initform nil)
   (f_active :initform nil)
   (f_client :initform nil)))

(defun GDSettingsDialog_Values.jnew_0 ()
  (let ((this (make-instance 'GDSettingsDialog_Values)))
    (JR.rememberOuter this)
    (GDSettingsDialog_Values.jinit_0 this)
    this))

(defun GDSettingsDialog_Values.jinit_0 (this)
        (setf (slot-value this 'f_settings) (HashMap.jnew_0))
        (setf (slot-value this 'f_active) "")
        
  this)

        
(unless (fboundp 'jm_bind_1) (defgeneric jm_bind_1 (this p1)))
(defmethod jm_bind_1 ((this GDSettingsDialog_Values) _client)
  (declare (ignorable this _client))
  (let ()
    (block jreturn
            (setf (JR.lexicalField this 'f_client) _client))))

        
(unless (fboundp 'jm_clear_0) (defgeneric jm_clear_0 (this)))
(defmethod jm_clear_0 ((this GDSettingsDialog_Values))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (jm_clear_0 (JR.lexicalField this 'f_settings))
            (setf (JR.lexicalField this 'f_active) ""))))

        
(unless (fboundp 'jm_register_3) (defgeneric jm_register_3 (this p1 p2 p3)))
(defmethod jm_register_3 ((this GDSettingsDialog_Values) _state _dialog _item)
  (declare (ignorable this _state _dialog _item))
  (let (_key _record _entry _number)
  (declare (ignorable _key _record _entry _number))
    (block jreturn
            (setf (JR.lexicalField this 'f_active) (slot-value _dialog 'f_storage))
            (setf _key (JR.concat (JR.concat (JR.lexicalField this 'f_active) "/") (JR.str (slot-value _item 'f_id))))
            (if (jm_containsKey_1 (JR.lexicalField this 'f_settings) _key)
                (progn
                (return-from jreturn (jm_get_1 (JR.lexicalField this 'f_settings) _key))))
            (if (and (slot-value _dialog 'f_save) (not (= (length (JR.lexicalField this 'f_active)) 0)))
                (progn
                (setf _record (jm_load_3 _state (JR.lexicalField this 'f_active) (JR.lexicalField this 'f_client) t))
                (if (jm_has_1 _record (slot-value _item 'f_id))
                    (progn
                    (setf _entry (jm_get_1 _record (slot-value _item 'f_id)))
                    (setf _number (if (typep _entry 'JSONObject) (jm_get_1 _entry "value") _entry))
                    (jm_assign_1 _item (Double.jm_parseDouble_1 (JR.toString _number)))))))
            (jm_put_2 (JR.lexicalField this 'f_settings) _key _item)
            (return-from jreturn _item))))

        
(unless (fboundp 'jm_write_3) (defgeneric jm_write_3 (this p1 p2 p3)))
(defmethod jm_write_3 ((this GDSettingsDialog_Values) _state _dialog _item)
  (declare (ignorable this _state _dialog _item))
  (let ()
    (block jreturn
            (setf (JR.lexicalField this 'f_active) (slot-value _dialog 'f_storage))
            (if (and (slot-value _dialog 'f_save) (not (= (length (JR.lexicalField this 'f_active)) 0)))
                (progn
                (jm_storeValue_5 _state (JR.lexicalField this 'f_active) (jm_load_3 _state (JR.lexicalField this 'f_active) (JR.lexicalField this 'f_client) nil) (slot-value _item 'f_id) (slot-value _item 'f_value) (JR.lexicalField this 'f_client)))))))

        
(unless (fboundp 'jm_number_1) (defgeneric jm_number_1 (this p1)))
(defmethod jm_number_1 ((this GDSettingsDialog_Values) _id)
  (declare (ignorable this _id))
  (let (_key)
  (declare (ignorable _key))
    (block jreturn
            (setf _key (JR.concat (JR.concat (JR.lexicalField this 'f_active) "/") _id))
            (return-from jreturn (if (jm_containsKey_1 (JR.lexicalField this 'f_settings) _key) (slot-value (jm_get_1 (JR.lexicalField this 'f_settings) _key) 'f_value) 0)))))

        
(unless (fboundp 'jm_label_1) (defgeneric jm_label_1 (this p1)))
(defmethod jm_label_1 ((this GDSettingsDialog_Values) _id)
  (declare (ignorable this _id))
  (let (_key)
  (declare (ignorable _key))
    (block jreturn
            (setf _key (JR.concat (JR.concat (JR.lexicalField this 'f_active) "/") _id))
            (return-from jreturn (if (jm_containsKey_1 (JR.lexicalField this 'f_settings) _key) (jm_label_0 (jm_get_1 (JR.lexicalField this 'f_settings) _key)) "")))))


(defclass GDSettingsDialog_Item (JObject)
  ((f_kind :initform 0)
   (f_id :initform nil)
   (f_low :initform 0.0d0)
   (f_high :initform 0.0d0)
   (f_step :initform 0.0d0)
   (f_initial :initform 0.0d0)
   (f_choices :initform nil)
   (f_suffix :initform nil)
   (f_value :initform 0.0d0)))

        
(defun GDSettingsDialog_Item.jnew_8 (_kind _id _low _high _step _initial _choices _suffix)
  (declare (ignorable _kind _id _low _high _step _initial _choices _suffix))
  (let ((this (make-instance 'GDSettingsDialog_Item)))
    (JR.rememberOuter this)
    (GDSettingsDialog_Item.jinit_8 this _kind _id _low _high _step _initial _choices _suffix)
    this))

(defun GDSettingsDialog_Item.jinit_8 (this _kind _id _low _high _step _initial _choices _suffix)
  (declare (ignorable this _kind _id _low _high _step _initial _choices _suffix))
        
        
        
        
        
        
        
        
        
  (let ()
    (block jreturn
            (setf (JR.lexicalField this 'f_kind) _kind)
            (setf (JR.lexicalField this 'f_id) _id)
            (setf (JR.lexicalField this 'f_low) _low)
            (setf (JR.lexicalField this 'f_high) (max _low _high))
            (setf (JR.lexicalField this 'f_step) (if (> _step 0.0d0) _step 1))
            (setf (JR.lexicalField this 'f_initial) _initial)
            (setf (JR.lexicalField this 'f_choices) _choices)
            (setf (JR.lexicalField this 'f_suffix) _suffix)
            (jm_assign_1 this _initial)))
  this)

        
(unless (fboundp 'jm_assign_1) (defgeneric jm_assign_1 (this p1)))
(defmethod jm_assign_1 ((this GDSettingsDialog_Item) _requested)
  (declare (ignorable this _requested))
  (let (_snapped)
  (declare (ignorable _snapped))
    (block jreturn
            (setf _snapped (+ (JR.lexicalField this 'f_low) (* (JR.round (/ (- _requested (JR.lexicalField this 'f_low)) (JR.lexicalField this 'f_step))) (JR.lexicalField this 'f_step))))
            (setf (JR.lexicalField this 'f_value) (max (JR.lexicalField this 'f_low) (min (JR.lexicalField this 'f_high) (/ (JR.round (* _snapped 1000000.0d0)) 1000000.0d0)))))))

        
(unless (fboundp 'jm_label_0) (defgeneric jm_label_0 (this)))
(defmethod jm_label_0 ((this GDSettingsDialog_Item))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (if (= (JR.lexicalField this 'f_kind) (GDSettingsDialog.jstatic_TOGGLE))
                (progn
                (return-from jreturn (if (>= (JR.lexicalField this 'f_value) 0.5d0) "On" "Off"))))
            (if (and (= (JR.lexicalField this 'f_kind) (GDSettingsDialog.jstatic_CHOICE)) (> (length (JR.lexicalField this 'f_choices)) 0))
                (progn
                (return-from jreturn (jm_trim_0 (aref (JR.lexicalField this 'f_choices) (JR.i32 (JR.lexicalField this 'f_value)))))))
            (return-from jreturn (JR.concat (JR.str (if (= (JR.lexicalField this 'f_value) (coerce (JR.d2l (JR.lexicalField this 'f_value)) 'double-float)) (JR.str (JR.d2l (JR.lexicalField this 'f_value))) (JR.float (JR.lexicalField this 'f_value)))) (JR.lexicalField this 'f_suffix))))))


(defclass GDSettingsDialog_Row (JObject)
  ((f_item :initform nil)
   (f_caption :initform nil)
   (f_category :initform nil)
   (f_description :initform nil)))

        
(defun GDSettingsDialog_Row.jnew_3 (_item _caption _category)
  (declare (ignorable _item _caption _category))
  (let ((this (make-instance 'GDSettingsDialog_Row)))
    (JR.rememberOuter this)
    (GDSettingsDialog_Row.jinit_3 this _item _caption _category)
    this))

(defun GDSettingsDialog_Row.jinit_3 (this _item _caption _category)
  (declare (ignorable this _item _caption _category))
        
        
        
        (setf (slot-value this 'f_description) "")
  (let ()
    (block jreturn
            (setf (JR.lexicalField this 'f_item) _item)
            (setf (JR.lexicalField this 'f_caption) _caption)
            (setf (JR.lexicalField this 'f_category) _category)))
  this)


(defvar GDSettingsDialog.jcell_EMPTY :jnone)
(defun GDSettingsDialog.jstatic_EMPTY ()
  (when (eq GDSettingsDialog.jcell_EMPTY :jnone) (setf GDSettingsDialog.jcell_EMPTY (GDSettingsDialog.jnew_9 nil nil nil nil "" "" "" (JR.tagArray "I" (JR.newArray 0 0)) (JR.newArray nil 0))))
  GDSettingsDialog.jcell_EMPTY)
(defun (setf GDSettingsDialog.jstatic_EMPTY) (value) (setf GDSettingsDialog.jcell_EMPTY value))

(defvar GDSettingsDialog.jcell_SLIDER :jnone)
(defun GDSettingsDialog.jstatic_SLIDER ()
  (when (eq GDSettingsDialog.jcell_SLIDER :jnone) (setf GDSettingsDialog.jcell_SLIDER 0))
  GDSettingsDialog.jcell_SLIDER)
(defun (setf GDSettingsDialog.jstatic_SLIDER) (value) (setf GDSettingsDialog.jcell_SLIDER value))

(defvar GDSettingsDialog.jcell_TOGGLE :jnone)
(defun GDSettingsDialog.jstatic_TOGGLE ()
  (when (eq GDSettingsDialog.jcell_TOGGLE :jnone) (setf GDSettingsDialog.jcell_TOGGLE 1))
  GDSettingsDialog.jcell_TOGGLE)
(defun (setf GDSettingsDialog.jstatic_TOGGLE) (value) (setf GDSettingsDialog.jcell_TOGGLE value))

(defvar GDSettingsDialog.jcell_CHOICE :jnone)
(defun GDSettingsDialog.jstatic_CHOICE ()
  (when (eq GDSettingsDialog.jcell_CHOICE :jnone) (setf GDSettingsDialog.jcell_CHOICE 2))
  GDSettingsDialog.jcell_CHOICE)
(defun (setf GDSettingsDialog.jstatic_CHOICE) (value) (setf GDSettingsDialog.jcell_CHOICE value))

    
(defun GDSettingsDialog.jnew_9 (_pause _freeze _save _closeOnEscape _title _storage _resetLabel _bounds _buttons)
  (declare (ignorable _pause _freeze _save _closeOnEscape _title _storage _resetLabel _bounds _buttons))
  (let ((this (make-instance 'GDSettingsDialog)))
    (GDSettingsDialog.jinit_9 this _pause _freeze _save _closeOnEscape _title _storage _resetLabel _bounds _buttons)
    this))

(defun GDSettingsDialog.jinit_9 (this _pause _freeze _save _closeOnEscape _title _storage _resetLabel _bounds _buttons)
  (declare (ignorable this _pause _freeze _save _closeOnEscape _title _storage _resetLabel _bounds _buttons))
    
    
    
    
    
    
    
    
    
    (setf (slot-value this 'f_rows) (ArrayList.jnew_0))
    (setf (slot-value this 'f_categories) (ArrayList.jnew_0))
    
    
    
    (setf (slot-value this 'f_previousScale) 1.0d0)
    (setf (slot-value this 'f_lastInput) (JR.i64 (JR.i32 (- 1))))
    (setf (slot-value this 'f_changed) (JR.i64 (JR.i32 (- 1))))
    (setf (slot-value this 'f_moved) (JR.i64 (JR.i32 (- 1))))
    (setf (slot-value this 'f_closed) (JR.i64 (JR.i32 (- 1))))
    (setf (slot-value this 'f_clicked) "")
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_pause) _pause)
        (setf (JR.lexicalField this 'f_freeze) _freeze)
        (setf (JR.lexicalField this 'f_save) _save)
        (setf (JR.lexicalField this 'f_closeOnEscape) _closeOnEscape)
        (setf (JR.lexicalField this 'f_title) _title)
        (setf (JR.lexicalField this 'f_storage) _storage)
        (setf (JR.lexicalField this 'f_resetLabel) _resetLabel)
        (setf (JR.lexicalField this 'f_bounds) _bounds)
        (setf (JR.lexicalField this 'f_buttons) _buttons)))
  this)

    
(unless (fboundp 'jm_add_4) (defgeneric jm_add_4 (this p1 p2 p3 p4)))
(defmethod jm_add_4 ((this GDSettingsDialog) _state _item _caption _category)
  (declare (ignorable this _state _item _caption _category))
  (let (_row _shared)
  (declare (ignorable _row _shared))
    (block jreturn
        (let* ((jitems (JR.lexicalField this 'f_rows)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_row (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (jm_equals_1 (slot-value (slot-value _row 'f_item) 'f_id) (slot-value _item 'f_id))
                (progn
                (return-from jreturn))))))))
        (setf _shared (jm_register_3 (slot-value _state 'f_dialogs) _state this _item))
        (jm_add_1 (JR.lexicalField this 'f_rows) (let ((*JR.enclosingInstance* this)) (GDSettingsDialog_Row.jnew_3 _shared _caption _category)))
        (if (not (jm_contains_1 (JR.lexicalField this 'f_categories) _category))
            (progn
            (jm_add_1 (JR.lexicalField this 'f_categories) _category))))))

    
(unless (fboundp 'jm_slider_9) (defgeneric jm_slider_9 (this p1 p2 p3 p4 p5 p6 p7 p8 p9)))
(defmethod jm_slider_9 ((this GDSettingsDialog) _state _id _label _low _high _initial _step _suffix _group)
  (declare (ignorable this _state _id _label _low _high _initial _step _suffix _group))
  (let ()
    (block jreturn
        (jm_add_4 this _state (let ((*JR.enclosingInstance* this)) (GDSettingsDialog_Item.jnew_8 (GDSettingsDialog.jstatic_SLIDER) _id _low _high _step _initial (JR.newArray nil 0) _suffix)) _label _group))))

    
(unless (fboundp 'jm_toggle_5) (defgeneric jm_toggle_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_toggle_5 ((this GDSettingsDialog) _state _id _label _on _group)
  (declare (ignorable this _state _id _label _on _group))
  (let ()
    (block jreturn
        (jm_add_4 this _state (let ((*JR.enclosingInstance* this)) (GDSettingsDialog_Item.jnew_8 (GDSettingsDialog.jstatic_TOGGLE) _id 0 1 1 (if _on 1 0) (JR.newArray nil 0) "")) _label _group))))

    
(unless (fboundp 'jm_choice_6) (defgeneric jm_choice_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_choice_6 ((this GDSettingsDialog) _state _id _label _values _initial _group)
  (declare (ignorable this _state _id _label _values _initial _group))
  (let (_options)
  (declare (ignorable _options))
    (block jreturn
        (setf _options (JR.split _values ","))
        (jm_add_4 this _state (let ((*JR.enclosingInstance* this)) (GDSettingsDialog_Item.jnew_8 (GDSettingsDialog.jstatic_CHOICE) _id 0 (JR.i32 (- (length _options) 1)) 1 _initial _options "")) _label _group))))

    
(unless (fboundp 'jm_describe_2) (defgeneric jm_describe_2 (this p1 p2)))
(defmethod jm_describe_2 ((this GDSettingsDialog) _id _text)
  (declare (ignorable this _id _text))
  (let (_row)
  (declare (ignorable _row))
    (block jreturn
        (let* ((jitems (JR.lexicalField this 'f_rows)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_row (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (jm_equals_1 (slot-value (slot-value _row 'f_item) 'f_id) _id)
                (progn
                (setf (slot-value _row 'f_description) _text)))))))))))

    
(unless (fboundp 'jm_reset_1) (defgeneric jm_reset_1 (this p1)))
(defmethod jm_reset_1 ((this GDSettingsDialog) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_rows))
        (jm_clear_0 (JR.lexicalField this 'f_categories))
        (setf (JR.lexicalField this 'f_lastInput) (JR.i64 (JR.i32 (- 1))))
        (setf (JR.lexicalField this 'f_closed) (JR.i64 (JR.i32 (- 1))))
        (setf (JR.lexicalField this 'f_moved) (JR.i64 (JR.i32 (- 1))))
        (setf (JR.lexicalField this 'f_changed) (JR.i64 (JR.i32 (- 1))))
        (setf (JR.lexicalField this 'f_clicked) "")
        (jm_setVisible_1 _layer nil))))

    
(unless (fboundp 'jm_open_2) (defgeneric jm_open_2 (this p1 p2)))
(defmethod jm_open_2 ((this GDSettingsDialog) _state _layer)
  (declare (ignorable this _state _layer))
  (let ()
    (block jreturn
        (if (and (not (jm_isVisible_0 _layer)) (JR.lexicalField this 'f_freeze))
            (progn
            (setf (JR.lexicalField this 'f_previousScale) (slot-value _state 'f_timeScale))
            (setf (slot-value _state 'f_timeScale) 0.0d0)))
        (if (not (JR.lexicalField this 'f_pause))
            (progn
            (setf (slot-value (slot-value _state 'f_dialogs) 'f_active) (JR.lexicalField this 'f_storage))))
        (setf (JR.lexicalField this 'f_page) 0)
        (setf (JR.lexicalField this 'f_selection) 0)
        (setf (JR.lexicalField this 'f_first) 0)
        (setf (JR.lexicalField this 'f_lastInput) (jm_frameIndex_0 _state))
        (setf (JR.lexicalField this 'f_closed) (JR.i64 (JR.i32 (- 1))))
        (setf (JR.lexicalField this 'f_clicked) "")
        (jm_setVisible_1 _layer t))))

    
(unless (fboundp 'jm_close_2) (defgeneric jm_close_2 (this p1 p2)))
(defmethod jm_close_2 ((this GDSettingsDialog) _state _layer)
  (declare (ignorable this _state _layer))
  (let ()
    (block jreturn
        (if (JR.lexicalField this 'f_freeze)
            (progn
            (setf (slot-value _state 'f_timeScale) (JR.lexicalField this 'f_previousScale))))
        (setf (JR.lexicalField this 'f_closed) (jm_frameIndex_0 _state))
        (jm_setVisible_1 _layer nil))))

    
(unless (fboundp 'jm_page_0) (defgeneric jm_page_0 (this)))
(defmethod jm_page_0 ((this GDSettingsDialog))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_page)))))

    
(unless (fboundp 'jm_rowCount_0) (defgeneric jm_rowCount_0 (this)))
(defmethod jm_rowCount_0 ((this GDSettingsDialog))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_size_0 (JR.lexicalField this 'f_rows))))))

    
(unless (fboundp 'jm_wasClosed_1) (defgeneric jm_wasClosed_1 (this p1)))
(defmethod jm_wasClosed_1 ((this GDSettingsDialog) _frame)
  (declare (ignorable this _frame))
  (let ()
    (block jreturn
        (return-from jreturn (= (JR.lexicalField this 'f_closed) _frame)))))

    
(unless (fboundp 'jm_moved_1) (defgeneric jm_moved_1 (this p1)))
(defmethod jm_moved_1 ((this GDSettingsDialog) _frame)
  (declare (ignorable this _frame))
  (let ()
    (block jreturn
        (return-from jreturn (= (JR.lexicalField this 'f_moved) _frame)))))

    
(unless (fboundp 'jm_changed_1) (defgeneric jm_changed_1 (this p1)))
(defmethod jm_changed_1 ((this GDSettingsDialog) _frame)
  (declare (ignorable this _frame))
  (let ()
    (block jreturn
        (return-from jreturn (= (JR.lexicalField this 'f_changed) _frame)))))

    
(unless (fboundp 'jm_clicked_1) (defgeneric jm_clicked_1 (this p1)))
(defmethod jm_clicked_1 ((this GDSettingsDialog) _name)
  (declare (ignorable this _name))
  (let ()
    (block jreturn
        (return-from jreturn (and (not (= (length _name) 0)) (JR.equalsIgnoreCase (JR.lexicalField this 'f_clicked) _name))))))

    
(unless (fboundp 'jm_count_0) (defgeneric jm_count_0 (this)))
(defmethod jm_count_0 ((this GDSettingsDialog))
  (declare (ignorable this))
  (let (_count _category _row)
  (declare (ignorable _count _category _row))
    (block jreturn
        (if (JR.lexicalField this 'f_pause)
            (progn
            (return-from jreturn (length (JR.lexicalField this 'f_buttons)))))
        (if (jm_isEmpty_0 (JR.lexicalField this 'f_categories))
            (progn
            (return-from jreturn 0)))
        (setf _count 0)
        (setf _category (jm_get_1 (JR.lexicalField this 'f_categories) (JR.lexicalField this 'f_page)))
        (let* ((jitems (JR.lexicalField this 'f_rows)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_row (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (jm_equals_1 (slot-value _row 'f_category) _category)
                (progn
                (setf _count (JR.i32 (+ _count 1))))))))))
        (return-from jreturn _count))))

    
(unless (fboundp 'jm_row_1) (defgeneric jm_row_1 (this p1)))
(defmethod jm_row_1 ((this GDSettingsDialog) _index)
  (declare (ignorable this _index))
  (let (_category _current _row)
  (declare (ignorable _category _current _row))
    (block jreturn
        (setf _category (jm_get_1 (JR.lexicalField this 'f_categories) (JR.lexicalField this 'f_page)))
        (setf _current 0)
        (let* ((jitems (JR.lexicalField this 'f_rows)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_row (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (and (jm_equals_1 (slot-value _row 'f_category) _category) (= (prog1 _current (setf _current (JR.i32 (+ _current 1)))) _index))
                (progn
                (return-from jreturn _row))))))))
        (JR.throw (JR.newException "IndexOutOfBoundsException" (JR.concat "Settings row " (JR.str _index)))))))

    
(unless (fboundp 'jm_capacity_0) (defgeneric jm_capacity_0 (this)))
(defmethod jm_capacity_0 ((this GDSettingsDialog))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (JR.lexicalField this 'f_pause)
            (progn
            (return-from jreturn (length (JR.lexicalField this 'f_buttons)))))
        (return-from jreturn (max 1 (JR.idiv (JR.i32 (+ (aref (JR.lexicalField this 'f_bounds) 22) (aref (JR.lexicalField this 'f_bounds) 2))) (JR.i32 (+ (aref (JR.lexicalField this 'f_bounds) 6) (aref (JR.lexicalField this 'f_bounds) 2)))))))))

    
(unless (fboundp 'jm_top_1) (defgeneric jm_top_1 (this p1)))
(defmethod jm_top_1 ((this GDSettingsDialog) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (+ (aref (JR.lexicalField this 'f_bounds) 4) (JR.i32 (* (JR.i32 (- _index (JR.lexicalField this 'f_first))) (JR.i32 (+ (aref (JR.lexicalField this 'f_bounds) 6) (aref (JR.lexicalField this 'f_bounds) 2)))))))))))

    
(defun GDSettingsDialog.jm_contains_4 (_bounds _offset _x _y)
  (declare (ignorable _bounds _offset _x _y))
  (let ()
    (block jreturn
        (return-from jreturn (and (and (and (>= _x (aref _bounds _offset)) (>= _y (aref _bounds (JR.i32 (+ _offset 1))))) (< _x (JR.i32 (+ (aref _bounds _offset) (aref _bounds (JR.i32 (+ _offset 2))))))) (< _y (JR.i32 (+ (aref _bounds (JR.i32 (+ _offset 1))) (aref _bounds (JR.i32 (+ _offset 3)))))))))))

    
(unless (fboundp 'jm_adjust_3) (defgeneric jm_adjust_3 (this p1 p2 p3)))
(defmethod jm_adjust_3 ((this GDSettingsDialog) _state _item _desired)
  (declare (ignorable this _state _item _desired))
  (let (_previous)
  (declare (ignorable _previous))
    (block jreturn
        (setf _previous (slot-value _item 'f_value))
        (jm_assign_1 _item _desired)
        (if (/= _previous (slot-value _item 'f_value))
            (progn
            (setf (JR.lexicalField this 'f_changed) (jm_frameIndex_0 _state))
            (jm_write_3 (slot-value _state 'f_dialogs) _state this _item))))))

    
(unless (fboundp 'jm_select_2) (defgeneric jm_select_2 (this p1 p2)))
(defmethod jm_select_2 ((this GDSettingsDialog) _state _index)
  (declare (ignorable this _state _index))
  (let ()
    (block jreturn
        (if (/= (JR.lexicalField this 'f_selection) _index)
            (progn
            (setf (JR.lexicalField this 'f_moved) (jm_frameIndex_0 _state))))
        (setf (JR.lexicalField this 'f_selection) _index)
        (setf (JR.lexicalField this 'f_first) (max 0 (min (JR.lexicalField this 'f_first) _index)))
        (if (>= _index (JR.i32 (+ (JR.lexicalField this 'f_first) (jm_capacity_0 this))))
            (progn
            (setf (JR.lexicalField this 'f_first) (JR.i32 (+ (JR.i32 (- _index (jm_capacity_0 this))) 1))))))))

    
(unless (fboundp 'jm_input_2) (defgeneric jm_input_2 (this p1 p2)))
(defmethod jm_input_2 ((this GDSettingsDialog) _state _layer)
  (declare (ignorable this _state _layer))
  (let (_frame _px _py _row _requested _count _left _width _hit _i _confirm _previous _next _item _sliderLeft _fraction _step _size)
  (declare (ignorable _frame _px _py _row _requested _count _left _width _hit _i _confirm _previous _next _item _sliderLeft _fraction _step _size))
    (block jreturn
        (setf _frame (jm_frameIndex_0 _state))
        (if (= (JR.lexicalField this 'f_lastInput) _frame)
            (progn
            (return-from jreturn)))
        (setf (JR.lexicalField this 'f_lastInput) _frame)
        (setf (JR.lexicalField this 'f_clicked) "")
        (if (not (jm_isVisible_0 _layer))
            (progn
            (return-from jreturn)))
        (setf _px (jm_dialogCoordinate_2 _state _layer t))
        (setf _py (jm_dialogCoordinate_2 _state _layer nil))
        (if (or (and (JR.lexicalField this 'f_closeOnEscape) (jm_justPressed_1 _state "Escape")) (and (not (JR.lexicalField this 'f_pause)) (GDSettingsDialog.jm_contains_4 (JR.lexicalField this 'f_bounds) 11 _px _py)))
            (progn
            (jm_close_2 this _state _layer)
            (return-from jreturn)))
        (if (not (JR.lexicalField this 'f_pause))
            (progn
            (if (GDSettingsDialog.jm_contains_4 (JR.lexicalField this 'f_bounds) 15 _px _py)
                (progn
                (let* ((jitems (JR.lexicalField this 'f_rows)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_row (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                        (block jcontinue
                    (jm_adjust_3 this _state (slot-value _row 'f_item) (slot-value (slot-value _row 'f_item) 'f_initial)))))))
                (return-from jreturn)))
            (if (and (and (and (> (jm_size_0 (JR.lexicalField this 'f_categories)) 1) (>= _py (aref (JR.lexicalField this 'f_bounds) 8))) (< _py (JR.i32 (+ (aref (JR.lexicalField this 'f_bounds) 8) (aref (JR.lexicalField this 'f_bounds) 10))))) (>= _px (aref (JR.lexicalField this 'f_bounds) 7)))
                (progn
                (setf _requested (JR.idiv (JR.i32 (- _px (aref (JR.lexicalField this 'f_bounds) 7))) (JR.i32 (+ (aref (JR.lexicalField this 'f_bounds) 9) (aref (JR.lexicalField this 'f_bounds) 2)))))
                (if (and (< _requested (jm_size_0 (JR.lexicalField this 'f_categories))) (/= _requested (JR.lexicalField this 'f_page)))
                    (progn
                    (setf (JR.lexicalField this 'f_page) _requested)
                    (setf (JR.lexicalField this 'f_first) 0)
                    (setf (JR.lexicalField this 'f_selection) 0)
                    (setf (JR.lexicalField this 'f_moved) _frame)))
                (return-from jreturn)))))
        (setf _count (jm_count_0 this))
        (if (= _count 0)
            (progn
            (return-from jreturn)))
        (if (or (jm_justPressed_1 _state "Up") (jm_justPressed_1 _state "w"))
            (progn
            (jm_select_2 this _state (rem (JR.i32 (- (JR.i32 (+ (JR.lexicalField this 'f_selection) _count)) 1)) _count))))
        (if (or (jm_justPressed_1 _state "Down") (jm_justPressed_1 _state "s"))
            (progn
            (jm_select_2 this _state (rem (JR.i32 (+ (JR.lexicalField this 'f_selection) 1)) _count))))
        (setf _left (aref (JR.lexicalField this 'f_bounds) 3))
        (setf _width (aref (JR.lexicalField this 'f_bounds) 5))
        (setf _hit nil)
        (if (and (>= _px _left) (< _px (JR.i32 (+ _left _width))))
            (progn
            (progn
                (setf _i (JR.lexicalField this 'f_first))
                (block jbreak (loop while (< _i (min _count (JR.i32 (+ (JR.lexicalField this 'f_first) (jm_capacity_0 this))))) do
                    (block jcontinue
                (if (and (>= _py (jm_top_1 this _i)) (< _py (JR.i32 (+ (jm_top_1 this _i) (aref (JR.lexicalField this 'f_bounds) 6)))))
                    (progn
                    (jm_select_2 this _state _i)
                    (setf _hit t)
                    (return-from jbreak))))
                    (setf _i (JR.i32 (+ _i 1))))))))
        (setf _confirm (or (jm_justPressed_1 _state "Return") (jm_justPressed_1 _state "Space")))
        (if (JR.lexicalField this 'f_pause)
            (progn
            (if (or _hit _confirm)
                (progn
                (setf (JR.lexicalField this 'f_clicked) (aref (JR.lexicalField this 'f_buttons) (JR.lexicalField this 'f_selection)))
                (jm_close_2 this _state _layer)))
            (return-from jreturn)))
        (setf _previous (or (jm_justPressed_1 _state "Left") (jm_justPressed_1 _state "a")))
        (setf _next (or (jm_justPressed_1 _state "Right") (jm_justPressed_1 _state "d")))
        (if (and (and (and (not _hit) (not _previous)) (not _next)) (not _confirm))
            (progn
            (return-from jreturn)))
        (setf _item (slot-value (jm_row_1 this (JR.lexicalField this 'f_selection)) 'f_item))
        (if (eq (slot-value _item 'f_kind) (GDSettingsDialog.jstatic_TOGGLE))
            (progn
            (jm_adjust_3 this _state _item (if (>= (slot-value _item 'f_value) 0.5d0) 0 1)))
            (if (eq (slot-value _item 'f_kind) (GDSettingsDialog.jstatic_CHOICE))
            (progn
            (setf _step (if (or _previous (and _hit (< _px (JR.i32 (+ _left (JR.idiv (JR.i32 (* _width 3)) 5)))))) (JR.i32 (- 1)) 1))
            (setf _size (length (slot-value _item 'f_choices)))
            (if (> _size 0)
                (progn
                (jm_adjust_3 this _state _item (rem (JR.i32 (+ (JR.i32 (+ (JR.i32 (slot-value _item 'f_value)) _size)) _step)) _size)))))
            (if _hit
            (progn
            (setf _sliderLeft (JR.i32 (+ _left (JR.idiv _width 2))))
            (setf _fraction (/ (coerce (JR.i32 (- _px _sliderLeft)) 'double-float) (coerce (max 1 (JR.i32 (- (JR.idiv _width 2) 100))) 'double-float)))
            (jm_adjust_3 this _state _item (JR.i32 (+ (slot-value _item 'f_low) (JR.i32 (* (JR.i32 (- (slot-value _item 'f_high) (slot-value _item 'f_low))) (max 0 (min 1 _fraction))))))))
            (if (not _confirm)
            (progn
            (jm_adjust_3 this _state _item (JR.i32 (+ (slot-value _item 'f_value) (if _previous (JR.i32 (- (slot-value _item 'f_step))) (slot-value _item 'f_step)))))))))))))

    
(defun GDSettingsDialog.jm_box_6 (_g _left _top _w _h _color)
  (declare (ignorable _g _left _top _w _h _color))
  (let ()
    (block jreturn
        (if (or (<= _w 0) (<= _h 0))
            (progn
            (return-from jreturn)))
        (jm_setColor_1 _g (logior (JR.i32 #xff000000) _color))
        (if (or (< _w 12) (< _h 12))
            (progn
            (jm_fillRect_4 _g _left _top _w _h)
            (return-from jreturn)))
        (jm_fillRect_4 _g _left (JR.i32 (+ _top 4)) _w (JR.i32 (- _h 8)))
        (jm_fillRect_4 _g (JR.i32 (+ _left 1)) (JR.i32 (+ _top 2)) (JR.i32 (- _w 2)) 2)
        (jm_fillRect_4 _g (JR.i32 (+ _left 1)) (JR.i32 (- (JR.i32 (+ _top _h)) 4)) (JR.i32 (- _w 2)) 2)
        (jm_fillRect_4 _g (JR.i32 (+ _left 2)) (JR.i32 (+ _top 1)) (JR.i32 (- _w 4)) 1)
        (jm_fillRect_4 _g (JR.i32 (+ _left 2)) (JR.i32 (- (JR.i32 (+ _top _h)) 2)) (JR.i32 (- _w 4)) 1)
        (jm_fillRect_4 _g (JR.i32 (+ _left 4)) _top (JR.i32 (- _w 8)) 1)
        (jm_fillRect_4 _g (JR.i32 (+ _left 4)) (JR.i32 (- (JR.i32 (+ _top _h)) 1)) (JR.i32 (- _w 8)) 1))))

    
(defun GDSettingsDialog.jm_text_5 (_g _label _left _middle _color)
  (declare (ignorable _g _label _left _middle _color))
  (let ()
    (block jreturn
        (jm_setColor_1 _g (logior (JR.i32 #xff000000) _color))
        (jm_drawString_4 _g _label _left (JR.i32 (- _middle (JR.idiv (jm_getHeight_0 (jm_getFont_0 _g)) 2))) (logior (Graphics.jstatic_TOP) (Graphics.jstatic_LEFT))))))

    
(defun GDSettingsDialog.jm_center_4 (_g _label _x _middle)
  (declare (ignorable _g _label _x _middle))
  (let ()
    (block jreturn
        (GDSettingsDialog.jm_text_5 _g _label (JR.i32 (- _x (JR.idiv (jm_stringWidth_1 (jm_getFont_0 _g) _label) 2))) _middle #xffffff))))

    
(unless (fboundp 'jm_paint_3) (defgeneric jm_paint_3 (this p1 p2 p3)))
(defmethod jm_paint_3 ((this GDSettingsDialog) _graphics _x _y)
  (declare (ignorable this _graphics _x _y))
  (let (_original _color _width _height _accent _left _i _w _h _top _middle _row _item _track _range _fill)
  (declare (ignorable _original _color _width _height _accent _left _i _w _h _top _middle _row _item _track _range _fill))
    (block jreturn
        (setf _original (jm_getFont_0 _graphics))
        (setf _color (jm_getColor_0 _graphics))
        (setf _width (aref (JR.lexicalField this 'f_bounds) 0))
        (setf _height (aref (JR.lexicalField this 'f_bounds) 1))
        (setf _accent (if (JR.lexicalField this 'f_pause) #x9959ba #x316eaf))
        (unwind-protect (progn
            (GDSettingsDialog.jm_box_6 _graphics (JR.i32 (+ _x 16)) (JR.i32 (+ _y 16)) (JR.i32 (- _width 32)) (JR.i32 (- _height 32)) #x172640)
            (jm_setFont_1 _graphics (Font.jm_getFont_3 (Font.jstatic_FACE_SYSTEM) (Font.jstatic_STYLE_BOLD) 30))
            (GDSettingsDialog.jm_center_4 _graphics (JR.lexicalField this 'f_title) (JR.i32 (+ _x (JR.idiv _width 2))) (JR.i32 (+ _y 58)))
            (jm_setFont_1 _graphics (Font.jm_getFont_3 (Font.jstatic_FACE_SYSTEM) (Font.jstatic_STYLE_BOLD) 22))
            (if (not (JR.lexicalField this 'f_pause))
                (progn
                (GDSettingsDialog.jm_box_6 _graphics (JR.i32 (+ _x (aref (JR.lexicalField this 'f_bounds) 11))) (JR.i32 (+ _y (aref (JR.lexicalField this 'f_bounds) 12))) (aref (JR.lexicalField this 'f_bounds) 13) (aref (JR.lexicalField this 'f_bounds) 14) #x953a64)
                (GDSettingsDialog.jm_center_4 _graphics "X" (JR.i32 (+ (JR.i32 (+ _x (aref (JR.lexicalField this 'f_bounds) 11))) (JR.idiv (aref (JR.lexicalField this 'f_bounds) 13) 2))) (JR.i32 (+ (JR.i32 (+ _y (aref (JR.lexicalField this 'f_bounds) 12))) (JR.idiv (aref (JR.lexicalField this 'f_bounds) 14) 2))))
                (if (> (jm_size_0 (JR.lexicalField this 'f_categories)) 1)
                    (progn
                    (progn
                        (setf _i 0)
                        (block jbreak (loop while (< _i (jm_size_0 (JR.lexicalField this 'f_categories))) do
                            (block jcontinue
                        (setf _left (JR.i32 (+ (JR.i32 (+ _x (aref (JR.lexicalField this 'f_bounds) 7))) (JR.i32 (* _i (JR.i32 (+ (aref (JR.lexicalField this 'f_bounds) 9) (aref (JR.lexicalField this 'f_bounds) 2))))))))
                        (GDSettingsDialog.jm_box_6 _graphics _left (JR.i32 (+ _y (aref (JR.lexicalField this 'f_bounds) 8))) (aref (JR.lexicalField this 'f_bounds) 9) (aref (JR.lexicalField this 'f_bounds) 10) (if (= _i (JR.lexicalField this 'f_page)) _accent #x324763))
                        (GDSettingsDialog.jm_center_4 _graphics (jm_get_1 (JR.lexicalField this 'f_categories) _i) (JR.i32 (+ _left (JR.idiv (aref (JR.lexicalField this 'f_bounds) 9) 2))) (JR.i32 (+ (JR.i32 (+ _y (aref (JR.lexicalField this 'f_bounds) 8))) (JR.idiv (aref (JR.lexicalField this 'f_bounds) 10) 2)))))
                            (setf _i (JR.i32 (+ _i 1))))))))
                (GDSettingsDialog.jm_box_6 _graphics (JR.i32 (+ _x (aref (JR.lexicalField this 'f_bounds) 15))) (JR.i32 (+ _y (aref (JR.lexicalField this 'f_bounds) 16))) (aref (JR.lexicalField this 'f_bounds) 17) (aref (JR.lexicalField this 'f_bounds) 18) #x804666)
                (GDSettingsDialog.jm_center_4 _graphics (JR.lexicalField this 'f_resetLabel) (JR.i32 (+ (JR.i32 (+ _x (aref (JR.lexicalField this 'f_bounds) 15))) (JR.idiv (aref (JR.lexicalField this 'f_bounds) 17) 2))) (JR.i32 (+ (JR.i32 (+ _y (aref (JR.lexicalField this 'f_bounds) 16))) (JR.idiv (aref (JR.lexicalField this 'f_bounds) 18) 2))))
                (if (and (and (> (jm_count_0 this) 0) (not (jm_isEmpty_0 (slot-value (jm_row_1 this (JR.lexicalField this 'f_selection)) 'f_description)))) (> _width 700))
                    (progn
                    (jm_setFont_1 _graphics (Font.jm_getFont_3 (Font.jstatic_FACE_SYSTEM) (Font.jstatic_STYLE_PLAIN) 18))
                    (GDSettingsDialog.jm_text_5 _graphics (slot-value (jm_row_1 this (JR.lexicalField this 'f_selection)) 'f_description) (JR.i32 (+ (JR.i32 (+ (JR.i32 (+ _x (aref (JR.lexicalField this 'f_bounds) 15))) (aref (JR.lexicalField this 'f_bounds) 17))) 14)) (JR.i32 (+ (JR.i32 (+ _y (aref (JR.lexicalField this 'f_bounds) 16))) (JR.idiv (aref (JR.lexicalField this 'f_bounds) 18) 2))) #xbbcde4)
                    (jm_setFont_1 _graphics (Font.jm_getFont_3 (Font.jstatic_FACE_SYSTEM) (Font.jstatic_STYLE_BOLD) 22))))))
            (setf _left (JR.i32 (+ _x (aref (JR.lexicalField this 'f_bounds) 3))))
            (setf _w (aref (JR.lexicalField this 'f_bounds) 5))
            (setf _h (aref (JR.lexicalField this 'f_bounds) 6))
            (progn
                (setf _i (JR.lexicalField this 'f_first))
                (block jbreak (loop while (< _i (min (jm_count_0 this) (JR.i32 (+ (JR.lexicalField this 'f_first) (jm_capacity_0 this))))) do
                    (block jcontinue
                (setf _top (JR.i32 (+ _y (jm_top_1 this _i))))
                (setf _middle (JR.i32 (+ _top (JR.idiv _h 2))))
                (GDSettingsDialog.jm_box_6 _graphics _left _top _w _h (if (= _i (JR.lexicalField this 'f_selection)) _accent #x2a415e))
                (if (JR.lexicalField this 'f_pause)
                    (progn
                    (GDSettingsDialog.jm_center_4 _graphics (aref (JR.lexicalField this 'f_buttons) _i) (JR.i32 (+ _left (JR.idiv _w 2))) _middle))
                    (progn
                    (setf _row (jm_row_1 this _i))
                    (setf _item (slot-value _row 'f_item))
                    (GDSettingsDialog.jm_text_5 _graphics (slot-value _row 'f_caption) (JR.i32 (+ _left 16)) _middle #xffffff)
                    (if (eq (slot-value _item 'f_kind) (GDSettingsDialog.jstatic_SLIDER))
                        (progn
                        (setf _track (JR.i32 (+ _left (JR.idiv _w 2))))
                        (setf _range (JR.i32 (- (JR.idiv _w 2) 100)))
                        (setf _fill (JR.i32 (JR.round (JR.idiv (JR.i32 (* _range (JR.i32 (- (slot-value _item 'f_value) (slot-value _item 'f_low))))) (max 0.000001d0 (JR.i32 (- (slot-value _item 'f_high) (slot-value _item 'f_low))))))))
                        (GDSettingsDialog.jm_box_6 _graphics _track (JR.i32 (- _middle 4)) _range 8 #x101c2b)
                        (if (> _fill 0)
                            (progn
                            (GDSettingsDialog.jm_box_6 _graphics _track (JR.i32 (- _middle 4)) _fill 8 #x88d9ed)))
                        (jm_setColor_1 _graphics (JR.i32 #xffffffff))
                        (jm_fillArc_6 _graphics (JR.i32 (- (JR.i32 (+ _track _fill)) 8)) (JR.i32 (- _middle 8)) 16 16 0 360)
                        (GDSettingsDialog.jm_center_4 _graphics (jm_label_0 _item) (JR.i32 (- (JR.i32 (+ _left _w)) 51)) _middle))
                        (if (eq (slot-value _item 'f_kind) (GDSettingsDialog.jstatic_TOGGLE))
                        (progn
                        (GDSettingsDialog.jm_box_6 _graphics (JR.i32 (- (JR.i32 (+ _left _w)) 108)) (JR.i32 (+ _top 14)) 90 (JR.i32 (- _h 28)) (if (>= (slot-value _item 'f_value) 0.5d0) #x267958 #x536079))
                        (GDSettingsDialog.jm_center_4 _graphics (jm_label_0 _item) (JR.i32 (- (JR.i32 (+ _left _w)) 63)) _middle))
                        (progn
                        (GDSettingsDialog.jm_center_4 _graphics (JR.concat (JR.concat "<  " (JR.str (jm_label_0 _item))) "  >") (JR.i32 (+ _left (JR.idiv (JR.i32 (* 3 _w)) 4))) _middle)))))))
                    (setf _i (JR.i32 (+ _i 1)))))))
            (progn
            (jm_setFont_1 _graphics _original)
            (jm_setColor_1 _graphics _color))))))


(JR.classPackage "GDSettingsDialog" "org.allbinary.game.canvas")

