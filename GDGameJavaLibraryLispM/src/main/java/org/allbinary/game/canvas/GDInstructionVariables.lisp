;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDInstructionVariables (JObject)
  ((f_dynamic :initform nil)
   (f_fields :initform nil)
   (f_removed :initform nil)))

(defun GDInstructionVariables.jnew_0 ()
  (let ((this (make-instance 'GDInstructionVariables)))
    (GDInstructionVariables.jinit_0 this)
    this))

(defun GDInstructionVariables.jinit_0 (this)
    (setf (slot-value this 'f_dynamic) (WeakHashMap.jnew_0))
    (setf (slot-value this 'f_fields) (HashMap.jnew_0))
    (setf (slot-value this 'f_removed) (JR.newJObject "Object"))
  this)

    
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this GDInstructionVariables))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_dynamic)))))

    
(unless (fboundp 'jm_field_2) (defgeneric jm_field_2 (this p1 p2)))
(defmethod jm_field_2 ((this GDInstructionVariables) _owner _key)
  (declare (ignorable this _owner _key))
  (let (_type _names _previous _field)
  (declare (ignorable _type _names _previous _field))
    (block jreturn
        (setf _type (JR.className _owner))
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_fields) _type))
            (progn
            (setf _names (HashMap.jnew_0))
            (let* ((jitems (jm_getFields_0 _type)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_field (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                    (block jcontinue
                (if (not (Modifier.jm_isStatic_1 (jm_getModifiers_0 _field)))
                    (progn
                    (setf _previous (jm_get_1 _names (jm_getName_0 _field)))
                    (if (or (null _previous) (jm_isAssignableFrom_1 (jm_getDeclaringClass_0 _previous) (jm_getDeclaringClass_0 _field)))
                        (progn
                        (jm_put_2 _names (jm_getName_0 _field) _field))))))))))
            (jm_put_2 (JR.lexicalField this 'f_fields) _type _names)))
        (if (and (not (= (length _key) 0)) (Character.jm_isDigit_1 (JR.charAt _key 0)))
            (progn
            (return-from jreturn (jm_get_1 (jm_get_1 (JR.lexicalField this 'f_fields) _type) (JR.concat "_" _key)))))
        (return-from jreturn (jm_get_1 (jm_get_1 (JR.lexicalField this 'f_fields) _type) _key)))))

    
(unless (fboundp 'jm_get_2) (defgeneric jm_get_2 (this p1 p2)))
(defmethod jm_get_2 ((this GDInstructionVariables) _owner _path)
  (declare (ignorable this _owner _path))
  (let (_dot _index _list _field _value)
  (declare (ignorable _dot _index _list _field _value))
    (block jreturn
        (if (or (null _owner) (eq _owner (JR.lexicalField this 'f_removed)))
            (progn
            (return-from jreturn (JR.lexicalField this 'f_removed))))
        (setf _dot (JR.indexOf _path (char-code #\.)))
        (if (> _dot 0)
            (progn
            (return-from jreturn (jm_get_2 this (jm_get_2 this _owner (JR.substring _path 0 _dot)) (JR.substring _path (JR.i32 (+ _dot 1)))))))
        (if (and (and (jm_isArray_0 (JR.className _owner)) (not (= (length _path) 0))) (Character.jm_isDigit_1 (JR.charAt _path 0)))
            (progn
            (setf _index (Integer.jm_parseInt_1 _path))
            (if (and (>= _index 0) (< _index (Array.jm_getLength_1 _owner)))
                (progn
                (return-from jreturn (Array.jm_get_2 _owner _index))))))
        (if (and (and (or (typep _owner 'ArrayList) (typep _owner 'BasicArrayList)) (not (= (length _path) 0))) (Character.jm_isDigit_1 (JR.charAt _path 0)))
            (progn
            (setf _index (Integer.jm_parseInt_1 _path))
            (if (typep _owner 'ArrayList)
                (progn
                (setf _list _owner)
                (return-from jreturn (if (< _index (jm_size_0 _list)) (jm_get_1 _list _index) (JR.lexicalField this 'f_removed)))))
            (setf _list _owner)
            (return-from jreturn (if (< _index (jm_size_0 _list)) (jm_get_1 _list _index) (JR.lexicalField this 'f_removed)))))
        (if (typep _owner 'Map)
            (progn
            (return-from jreturn (jm_get_1 _owner _path))))
        (if (and (jm_containsKey_1 (JR.lexicalField this 'f_dynamic) _owner) (jm_containsKey_1 (jm_get_1 (JR.lexicalField this 'f_dynamic) _owner) _path))
            (progn
            (return-from jreturn (jm_get_1 (jm_get_1 (JR.lexicalField this 'f_dynamic) _owner) _path))))
        (setf _field (jm_field_2 this _owner _path))
        (if (null _field)
            (progn
            (if (typep _owner 'GDVariableNames)
                (progn
                (setf _value (jm_getVariableByName_1 _owner _path))
                (if (not (eq _value (slot-value (GDVariableNameUtil.jm_getInstance_0) 'f_NOT_FOUND)))
                    (progn
                    (return-from jreturn _value)))))
            (return-from jreturn (JR.lexicalField this 'f_removed))))
        (return-from jreturn (jm_get_1 _field _owner)))))

    
(unless (fboundp 'jm_has_2) (defgeneric jm_has_2 (this p1 p2)))
(defmethod jm_has_2 ((this GDInstructionVariables) _owner _path)
  (declare (ignorable this _owner _path))
  (let (_dot _value)
  (declare (ignorable _dot _value))
    (block jreturn
        (if (> (JR.indexOf _path (char-code #\.)) 0)
            (progn
            (setf _dot (JR.indexOf _path (char-code #\.)))
            (return-from jreturn (and (jm_has_2 this _owner (JR.substring _path 0 _dot)) (jm_has_2 this (jm_get_2 this _owner (JR.substring _path 0 _dot)) (JR.substring _path (JR.i32 (+ _dot 1))))))))
        (setf _value (jm_get_2 this _owner _path))
        (return-from jreturn (and (not (eq _value (JR.lexicalField this 'f_removed))) (not (null _value)))))))

    
(defun GDInstructionVariables.jm_convert_2 (_type _value)
  (declare (ignorable _type _value))
  (let (_number)
  (declare (ignorable _number))
    (block jreturn
        (if (eq _type "String")
            (progn
            (return-from jreturn (JR.toString _value))))
        (if (numberp _value)
            (progn
            (setf _number _value)
            (if (eq _type (Integer.jstatic_TYPE))
                (progn
                (return-from jreturn (jm_intValue_0 _number))))
            (if (eq _type (Long.jstatic_TYPE))
                (progn
                (return-from jreturn (jm_longValue_0 _number))))
            (if (eq _type (Float.jstatic_TYPE))
                (progn
                (return-from jreturn (jm_floatValue_0 _number))))
            (if (eq _type (Double.jstatic_TYPE))
                (progn
                (return-from jreturn (jm_doubleValue_0 _number))))
            (if (eq _type (Short.jstatic_TYPE))
                (progn
                (return-from jreturn (jm_shortValue_0 _number))))))
        (return-from jreturn _value))))

    
(unless (fboundp 'jm_set_3) (defgeneric jm_set_3 (this p1 p2 p3)))
(defmethod jm_set_3 ((this GDInstructionVariables) _owner _path _value)
  (declare (ignorable this _owner _path _value))
  (let (_dot _name _index _values _field)
  (declare (ignorable _dot _name _index _values _field))
    (block jreturn
        (if (= (length _path) 0)
            (progn
            (return-from jreturn)))
        (setf _dot (JR.indexOf _path (char-code #\.)))
        (if (> _dot 0)
            (progn
            (setf _name (JR.substring _path 0 _dot))
            (if (not (jm_has_2 this _owner _name))
                (progn
                (jm_set_3 this _owner _name (HashMap.jnew_0))))
            (jm_set_3 this (jm_get_2 this _owner _name) (JR.substring _path (JR.i32 (+ _dot 1))) _value)
            (return-from jreturn)))
        (if (and (and (jm_isArray_0 (JR.className _owner)) (Character.jm_isDigit_1 (JR.charAt _path 0))) (not (eq _value (JR.lexicalField this 'f_removed))))
            (progn
            (setf _index (Integer.jm_parseInt_1 _path))
            (if (and (>= _index 0) (< _index (Array.jm_getLength_1 _owner)))
                (progn
                (Array.jm_set_3 _owner _index (GDInstructionVariables.jm_convert_2 (jm_getComponentType_0 (JR.className _owner)) _value))
                (return-from jreturn)))))
        (if (typep _owner 'Map)
            (progn
            (setf _values _owner)
            (if (eq _value (JR.lexicalField this 'f_removed))
                (progn
                (jm_remove_1 _values _path))
                (progn
                (jm_put_2 _values _path _value)))
            (return-from jreturn)))
        (setf _field (jm_field_2 this _owner _path))
        (if (and (and (and (null _field) (not (eq _value (JR.lexicalField this 'f_removed)))) (typep _owner 'GDVariableNames)) (jm_setVariableByName_2 _owner _path _value))
            (progn
            (return-from jreturn)))
        (if (and (and (and (and (not (null _field)) (not (eq _value (JR.lexicalField this 'f_removed)))) (not (Modifier.jm_isFinal_1 (jm_getModifiers_0 _field)))) (or (not (jm_isPrimitive_0 (jm_getType_0 _field))) (not (stringp _value)))) (or (not (jm_isArray_0 (JR.className _value))) (jm_isAssignableFrom_1 (jm_getType_0 _field) (JR.className _value))))
            (progn
            (jm_set_2 _field _owner (GDInstructionVariables.jm_convert_2 (jm_getType_0 _field) _value))
            (if (jm_containsKey_1 (JR.lexicalField this 'f_dynamic) _owner)
                (progn
                (jm_remove_1 (jm_get_1 (JR.lexicalField this 'f_dynamic) _owner) _path))))
            (progn
            (jm_putDynamic_3 this _owner _path _value))))))

    
(unless (fboundp 'jm_putDynamic_3) (defgeneric jm_putDynamic_3 (this p1 p2 p3)))
(defmethod jm_putDynamic_3 ((this GDInstructionVariables) _owner _path _value)
  (declare (ignorable this _owner _path _value))
  (let ()
    (block jreturn
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_dynamic) _owner))
            (progn
            (jm_put_2 (JR.lexicalField this 'f_dynamic) _owner (HashMap.jnew_0))))
        (jm_put_2 (jm_get_1 (JR.lexicalField this 'f_dynamic) _owner) _path _value))))

    
(unless (fboundp 'jm_appendAll_3) (defgeneric jm_appendAll_3 (this p1 p2 p3)))
(defmethod jm_appendAll_3 ((this GDInstructionVariables) _owner _source _name)
  (declare (ignorable this _owner _source _name))
  (let (_array _target _rows _previous _joined _index _start _size _result _value _i)
  (declare (ignorable _array _target _rows _previous _joined _index _start _size _result _value _i))
    (block jreturn
        (setf _array (jm_get_2 this _owner _source))
        (setf _target (jm_get_2 this _owner _name))
        (if (and (vectorp _array) (vectorp _target))
            (progn
            (setf _rows _array)
            (setf _previous _target)
            (setf _joined (JR.newArray nil (JR.i32 (+ (length _previous) (length _rows)))))
            (JR.arraycopy _previous 0 _joined 0 (length _previous))
            (progn
                (setf _index 0)
                (block jbreak (loop while (< _index (length _rows)) do
                    (block jcontinue
                (setf (aref _joined (JR.i32 (+ (length _previous) _index))) (Arrays.jm_copyOf_2 (aref _rows _index) (length (aref _rows _index)))))
                    (setf _index (JR.i32 (+ _index 1))))))
            (jm_set_3 this _owner _name _joined)
            (return-from jreturn)))
        (setf _start (Array.jm_getLength_1 _target))
        (setf _size (Array.jm_getLength_1 _array))
        (setf _result (Array.jm_newInstance_2 (jm_getComponentType_0 (JR.className _target)) (JR.i32 (+ _start _size))))
        (JR.arraycopy _target 0 _result 0 _start)
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i _size) do
                (block jcontinue
            (setf _value (Array.jm_get_2 _array _i))
            (if (vectorp _value)
                (progn
                (Array.jm_set_3 _result (JR.i32 (+ _start _i)) (Arrays.jm_copyOf_2 _value (length _value))))
                (progn
                (Array.jm_set_3 _result (JR.i32 (+ _start _i)) _value))))
                (setf _i (JR.i32 (+ _i 1))))))
        (jm_set_3 this _owner _name _result))))

    
(unless (fboundp 'jm_reorder_3) (defgeneric jm_reorder_3 (this p1 p2 p3)))
(defmethod jm_reorder_3 ((this GDInstructionVariables) _owner _name _shuffle)
  (declare (ignorable this _owner _name _shuffle))
  (let (_array _minimum _j _value _pick _i)
  (declare (ignorable _array _minimum _j _value _pick _i))
    (block jreturn
        (setf _array (jm_get_2 this _owner _name))
        (progn
            (setf _i (JR.i32 (- (Array.jm_getLength_1 _array) 1)))
            (block jbreak (loop while (> _i 0) do
                (block jcontinue
            (if _shuffle
                (progn
                (setf _pick (JR.i32 (* (random 1d0) (coerce (JR.i32 (+ _i 1)) 'double-float))))
                (setf _value (Array.jm_get_2 _array _i))
                (Array.jm_set_3 _array _i (Array.jm_get_2 _array _pick))
                (Array.jm_set_3 _array _pick _value))
                (progn
                (setf _minimum _i)
                (progn
                    (setf _j 0)
                    (block jbreak (loop while (< _j _i) do
                        (block jcontinue
                    (if (< (Double.jm_parseDouble_1 (JR.toString (Array.jm_get_2 _array _j))) (Double.jm_parseDouble_1 (JR.toString (Array.jm_get_2 _array _minimum))))
                        (progn
                        (setf _minimum _j))))
                        (setf _j (JR.i32 (+ _j 1))))))
                (setf _value (Array.jm_get_2 _array _i))
                (Array.jm_set_3 _array _i (Array.jm_get_2 _array _minimum))
                (Array.jm_set_3 _array _minimum _value))))
                (setf _i (JR.i32 (- _i 1)))))))))

    
(unless (fboundp 'jm_pushString_3) (defgeneric jm_pushString_3 (this p1 p2 p3)))
(defmethod jm_pushString_3 ((this GDInstructionVariables) _owner _path _value)
  (declare (ignorable this _owner _path _value))
  (let (_current _size _result _index)
  (declare (ignorable _current _size _result _index))
    (block jreturn
        (setf _current (jm_get_2 this _owner _path))
        (setf _size (if (and (not (null _current)) (jm_isArray_0 (JR.className _current))) (Array.jm_getLength_1 _current) 0))
        (setf _result (JR.newArray nil (JR.i32 (+ _size 1))))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (setf (aref _result _index) (JR.str (Array.jm_get_2 _current _index))))
                (setf _index (JR.i32 (+ _index 1))))))
        (setf (aref _result _size) _value)
        (jm_set_3 this _owner _path _result))))

    
(unless (fboundp 'jm_removeChild_3) (defgeneric jm_removeChild_3 (this p1 p2 p3)))
(defmethod jm_removeChild_3 ((this GDInstructionVariables) _owner _path _child)
  (declare (ignorable this _owner _path _child))
  (let ()
    (block jreturn
        (if (jm_has_2 this _owner _path)
            (progn
            (jm_set_3 this (jm_get_2 this _owner _path) _child (JR.lexicalField this 'f_removed)))))))

    
(unless (fboundp 'jm_childKeys_2) (defgeneric jm_childKeys_2 (this p1 p2)))
(defmethod jm_childKeys_2 ((this GDInstructionVariables) _owner _path)
  (declare (ignorable this _owner _path))
  (let (_value _names _key _indices _index _field)
  (declare (ignorable _value _names _key _indices _index _field))
    (block jreturn
        (if (not (jm_has_2 this _owner _path))
            (progn
            (return-from jreturn (JR.newArray nil 0))))
        (setf _value (jm_get_2 this _owner _path))
        (if (typep _value 'Map)
            (progn
            (setf _names (ArrayList.jnew_0))
            (let* ((jitems (jm_keySet_0 _value)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_key (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                    (block jcontinue
                (jm_add_1 _names (JR.str _key)))))))
            (return-from jreturn (jm_toArray_1 _names (JR.newArray nil 0)))))
        (if (or (or (jm_isArray_0 (JR.className _value)) (typep _value 'ArrayList)) (typep _value 'BasicArrayList))
            (progn
            (setf _indices (JR.newArray nil (jm_count_2 this _owner _path)))
            (progn
                (setf _index 0)
                (block jbreak (loop while (< _index (length _indices)) do
                    (block jcontinue
                (setf (aref _indices _index) (JR.str _index)))
                    (setf _index (JR.i32 (+ _index 1))))))
            (return-from jreturn _indices)))
        (if (or (or (stringp _value) (typep _value 'boolean)) (numberp _value))
            (progn
            (return-from jreturn (JR.newArray nil 0))))
        (setf _names (ArrayList.jnew_0))
        (let* ((jitems (jm_getFields_0 (JR.className _value))) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_field (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (not (Modifier.jm_isStatic_1 (jm_getModifiers_0 _field)))
                (progn
                (jm_add_1 _names (jm_getName_0 _field)))))))))
        (return-from jreturn (jm_structureKeys_2 this _value (jm_toArray_1 _names (JR.newArray nil 0)))))))

    
(unless (fboundp 'jm_structureKeys_2) (defgeneric jm_structureKeys_2 (this p1 p2)))
(defmethod jm_structureKeys_2 ((this GDInstructionVariables) _structure _declared)
  (declare (ignorable this _structure _declared))
  (let (_names _name)
  (declare (ignorable _names _name))
    (block jreturn
        (setf _names (ArrayList.jnew_0))
        (let* ((jitems _declared) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_name (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (jm_has_2 this _structure _name)
                (progn
                (jm_add_1 _names _name))))))))
        (if (jm_containsKey_1 (JR.lexicalField this 'f_dynamic) _structure)
            (progn
            (let* ((jitems (jm_keySet_0 (jm_get_1 (JR.lexicalField this 'f_dynamic) _structure))) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_name (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                    (block jcontinue
                (if (and (not (jm_contains_1 _names _name)) (jm_has_2 this _structure _name))
                    (progn
                    (jm_add_1 _names _name))))))))))
        (return-from jreturn (jm_toArray_1 _names (JR.newArray nil 0))))))

    
(unless (fboundp 'jm_count_2) (defgeneric jm_count_2 (this p1 p2)))
(defmethod jm_count_2 ((this GDInstructionVariables) _owner _name)
  (declare (ignorable this _owner _name))
  (let (_value _count _field)
  (declare (ignorable _value _count _field))
    (block jreturn
        (if (not (jm_has_2 this _owner _name))
            (progn
            (return-from jreturn 0)))
        (setf _value (jm_get_2 this _owner _name))
        (if (jm_isArray_0 (JR.className _value))
            (progn
            (return-from jreturn (Array.jm_getLength_1 _value))))
        (if (typep _value 'Map)
            (progn
            (return-from jreturn (jm_size_0 _value))))
        (if (typep _value 'ArrayList)
            (progn
            (return-from jreturn (jm_size_0 _value))))
        (if (typep _value 'BasicArrayList)
            (progn
            (return-from jreturn (jm_size_0 _value))))
        (if (or (or (numberp _value) (stringp _value)) (typep _value 'boolean))
            (progn
            (return-from jreturn 0)))
        (setf _count 0)
        (let* ((jitems (jm_getDeclaredFields_0 (JR.className _value))) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_field (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (and (and (Modifier.jm_isPublic_1 (jm_getModifiers_0 _field)) (not (Modifier.jm_isStatic_1 (jm_getModifiers_0 _field)))) (jm_has_2 this _value (jm_getName_0 _field)))
                (progn
                (setf _count (JR.i32 (+ _count 1))))))))))
        (return-from jreturn _count))))

    
(unless (fboundp 'jm_removeAt_3) (defgeneric jm_removeAt_3 (this p1 p2 p3)))
(defmethod jm_removeAt_3 ((this GDInstructionVariables) _owner _path _index)
  (declare (ignorable this _owner _path _index))
  (let (_current _size _position)
  (declare (ignorable _current _size _position))
    (block jreturn
        (if (not (jm_has_2 this _owner _path))
            (progn
            (return-from jreturn)))
        (setf _current (jm_get_2 this _owner _path))
        (if (and (and (not (jm_isArray_0 (JR.className _current))) (not (typep _current 'BasicArrayList))) (not (typep _current 'ArrayList)))
            (progn
            (return-from jreturn)))
        (setf _size (jm_count_2 this _owner _path))
        (setf _position (if (< _index 0) (max 0 (JR.i32 (+ _size _index))) _index))
        (if (>= _position _size)
            (progn
            (return-from jreturn)))
        (if (typep _current 'ArrayList)
            (progn
            (jm_remove_1 _current _position)
            (return-from jreturn)))
        (jm_resize_5 this _owner _path _position 0 nil))))

    
(unless (fboundp 'jm_resize_5) (defgeneric jm_resize_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_resize_5 ((this GDInstructionVariables) _owner _name _index _number _push)
  (declare (ignorable this _owner _name _index _number _push))
  (let (_array _size _list _type _result)
  (declare (ignorable _array _size _list _type _result))
    (block jreturn
        (if (not (jm_has_2 this _owner _name))
            (progn
            (if _push
                (progn
                (jm_set_3 this _owner _name (vector _number))))
            (return-from jreturn)))
        (setf _array (jm_get_2 this _owner _name))
        (setf _size (jm_count_2 this _owner _name))
        (if (and (not _push) (or (< _index 0) (>= _index _size)))
            (progn
            (return-from jreturn)))
        (if (typep _array 'BasicArrayList)
            (progn
            (setf _list _array)
            (if _push
                (progn
                (jm_add_1 _list (JR.float _number)))
                (progn
                (jm_remove_1 _list _index)))
            (return-from jreturn)))
        (setf _type (jm_getComponentType_0 (JR.className _array)))
        (if (null _type)
            (progn
            (JR.throw (JR.newException "IllegalArgumentException" (JR.concat "Expected array " _name)))))
        (setf _result (Array.jm_newInstance_2 _type (if _push (JR.i32 (+ _size 1)) (JR.i32 (- _size 1)))))
        (if _push
            (progn
            (JR.arraycopy _array 0 _result 0 _size)
            (Array.jm_set_3 _result _size (GDInstructionVariables.jm_convert_2 _type _number)))
            (progn
            (JR.arraycopy _array 0 _result 0 _index)
            (JR.arraycopy _array (JR.i32 (+ _index 1)) _result _index (JR.i32 (- (JR.i32 (- _size _index)) 1)))))
        (jm_set_3 this _owner _name _result))))

    
(unless (fboundp 'jm_collect_3) (defgeneric jm_collect_3 (this p1 p2 p3)))
(defmethod jm_collect_3 ((this GDInstructionVariables) _owner _anyType _layers)
  (declare (ignorable this _owner _anyType _layers))
  (let (_list _state)
  (declare (ignorable _list _state))
    (block jreturn
        (setf _list (JR.concat _anyType "GDGameLayerList"))
        (if (jm_has_2 this _owner _list)
            (progn
            (jm_collectList_2 this (jm_get_2 this _owner _list) _layers))
            (if (jm_has_2 this _owner (JR.concat _list "OfList"))
            (progn
            (jm_collectList_2 this (jm_get_2 this _owner (JR.concat _list "OfList")) _layers))
            (if (typep _owner 'GDSceneGlobals)
            (progn
            (setf _state (slot-value _owner 'f_instructions))
            (if (jm_containsKey_1 (slot-value _state 'f_layerListMap) _anyType)
                (progn
                (jm_collectList_2 this (jm_get_1 (slot-value _state 'f_layerListMap) _anyType) _layers))))))))))

    
(unless (fboundp 'jm_collectList_2) (defgeneric jm_collectList_2 (this p1 p2)))
(defmethod jm_collectList_2 ((this GDInstructionVariables) _list _layers)
  (declare (ignorable this _list _layers))
  (let (_element _index)
  (declare (ignorable _element _index))
    (block jreturn
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index (jm_size_0 _list)) do
                (block jcontinue
            (setf _element (jm_get_1 _list _index))
            (if (typep _element 'GDGameLayer)
                (progn
                (jm_add_1 _layers _element))
                (if (typep _element 'BasicArrayList)
                (progn
                (jm_collectList_2 this _element _layers)))))
                (setf _index (JR.i32 (+ _index 1)))))))))


(JR.classPackage "GDInstructionVariables" "org.allbinary.game.canvas")

