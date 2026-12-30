#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/ArrayList.rkt"
  "../../../../java/util/Arrays.rkt"
  "../../../../java/util/HashMap.rkt"
  "../../../../java/util/Map.rkt"
  "../../../../java/util/WeakHashMap.rkt"
  "../../../../java/lang/System.rkt"
  "../../../../java/lang/Integer.rkt"
  "../../../../java/lang/Long.rkt"
  "../../../../java/lang/Short.rkt"
  "../../../../java/lang/Character.rkt"
  "../../../../java/lang/Float.rkt"
  "../../../../java/lang/Double.rkt"
  "../../../../java/lang/Boolean.rkt")
(lazy-require ["../../../../org/allbinary/game/layer/GDGameLayer.rkt" (GDGameLayer.jclassValue)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayList.rkt" (BasicArrayList.jclassValue)])
(lazy-require ["./GDVariableNames.rkt" (GDVariableNames.jclassValue)])
(lazy-require ["./GDVariableNameUtil.rkt" (GDVariableNameUtil.jm_getInstance_0)])
(lazy-require ["./GDSceneGlobals.rkt" (GDSceneGlobals.jclassValue)])
(provide (all-defined-out))

(define GDInstructionVariables%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDInstructionVariables")
    (field [f_dynamic JR.null])
    (field [f_fields JR.null])
    (field [f_removed JR.null])
    (define/public (jm_reset_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_dynamic this) jm_clear_0))))
    (define/public (jm_field_2 _owner _key)
    (let ([_type JR.null][_names JR.null][_previous JR.null][_field JR.null])
      (let/ec jreturn
        (set! _type (JR.javaClass _owner))
        (when (not (JR.send (JR.get-field f_fields this) jm_containsKey_1 _type))
            (begin
            (set! _names (HashMap.jnew_0))
            (let/ec jbreak (JR.forEach (JR.send _type jm_getFields_0) (lambda (_field)
                    (let/ec jcontinue
                (when (not (Modifier.jm_isStatic_1 (JR.send _field jm_getModifiers_0)))
                    (begin
                    (set! _previous (JR.send _names jm_get_1 (JR.send _field jm_getName_0)))
                    (when (or (JR.null? _previous) (JR.send (JR.send _previous jm_getDeclaringClass_0) jm_isAssignableFrom_1 (JR.send _field jm_getDeclaringClass_0)))
                        (begin
                        (JR.send _names jm_put_2 (JR.send _field jm_getName_0) _field)))))))))
            (JR.send (JR.get-field f_fields this) jm_put_2 _type _names)))
        (when (and (not (= (string-length _key) 0)) (Character.jm_isDigit_1 (JR.charAt _key 0)))
            (begin
            (jreturn (JR.send (JR.send (JR.get-field f_fields this) jm_get_1 _type) jm_get_1 (JR.concat "_" _key)))))
        (jreturn (JR.send (JR.send (JR.get-field f_fields this) jm_get_1 _type) jm_get_1 _key)))))
    (define/public (jm_get_2 _owner _path)
    (let ([_dot JR.null][_index JR.null][_list JR.null][_field JR.null][_value JR.null])
      (let/ec jreturn
        (when (or (JR.null? _owner) (eq? _owner (JR.get-field f_removed this)))
            (begin
            (jreturn (JR.get-field f_removed this))))
        (set! _dot (JR.indexOf _path (char->integer #\.)))
        (when (> _dot 0)
            (begin
            (jreturn (JR.send this jm_get_2 (JR.send this jm_get_2 _owner (JR.substring _path 0 _dot)) (JR.substring _path (JR.i32 (+ _dot 1)))))))
        (when (and (and (JR.send (JR.javaClass _owner) jm_isArray_0) (not (= (string-length _path) 0))) (Character.jm_isDigit_1 (JR.charAt _path 0)))
            (begin
            (set! _index (Integer.jm_parseInt_1 _path))
            (when (and (>= _index 0) (< _index (Array.jm_getLength_1 _owner)))
                (begin
                (jreturn (Array.jm_get_2 _owner _index))))))
        (when (and (and (or (is-a? _owner ArrayList%) (is-a? _owner (BasicArrayList.jclassValue))) (not (= (string-length _path) 0))) (Character.jm_isDigit_1 (JR.charAt _path 0)))
            (begin
            (set! _index (Integer.jm_parseInt_1 _path))
            (when (is-a? _owner ArrayList%)
                (begin
                (set! _list _owner)
                (jreturn (if (< _index (JR.send _list jm_size_0)) (JR.send _list jm_get_1 _index) (JR.get-field f_removed this)))))
            (set! _list _owner)
            (jreturn (if (< _index (JR.send _list jm_size_0)) (JR.send _list jm_get_1 _index) (JR.get-field f_removed this)))))
        (when (is-a? _owner Map%)
            (begin
            (jreturn (JR.send _owner jm_get_1 _path))))
        (when (and (JR.send (JR.get-field f_dynamic this) jm_containsKey_1 _owner) (JR.send (JR.send (JR.get-field f_dynamic this) jm_get_1 _owner) jm_containsKey_1 _path))
            (begin
            (jreturn (JR.send (JR.send (JR.get-field f_dynamic this) jm_get_1 _owner) jm_get_1 _path))))
        (set! _field (JR.send this jm_field_2 _owner _path))
        (when (JR.null? _field)
            (begin
            (when (is-a? _owner (GDVariableNames.jclassValue))
                (begin
                (set! _value (JR.send _owner jm_getVariableByName_1 _path))
                (when (not (eq? _value (JR.get-field f_NOT_FOUND (GDVariableNameUtil.jm_getInstance_0))))
                    (begin
                    (jreturn _value)))))
            (jreturn (JR.get-field f_removed this))))
        (jreturn (JR.send _field jm_get_1 _owner)))))
    (define/public (jm_has_2 _owner _path)
    (let ([_dot JR.null][_value JR.null])
      (let/ec jreturn
        (when (> (JR.indexOf _path (char->integer #\.)) 0)
            (begin
            (set! _dot (JR.indexOf _path (char->integer #\.)))
            (jreturn (and (JR.send this jm_has_2 _owner (JR.substring _path 0 _dot)) (JR.send this jm_has_2 (JR.send this jm_get_2 _owner (JR.substring _path 0 _dot)) (JR.substring _path (JR.i32 (+ _dot 1))))))))
        (set! _value (JR.send this jm_get_2 _owner _path))
        (jreturn (and (not (eq? _value (JR.get-field f_removed this))) (not (JR.null? _value)))))))
    (define/public (jm_set_3 _owner _path _value)
    (let ([_dot JR.null][_name JR.null][_index JR.null][_values JR.null][_field JR.null])
      (let/ec jreturn
        (when (= (string-length _path) 0)
            (begin
            (jreturn (void))))
        (set! _dot (JR.indexOf _path (char->integer #\.)))
        (when (> _dot 0)
            (begin
            (set! _name (JR.substring _path 0 _dot))
            (when (not (JR.send this jm_has_2 _owner _name))
                (begin
                (JR.send this jm_set_3 _owner _name (HashMap.jnew_0))))
            (JR.send this jm_set_3 (JR.send this jm_get_2 _owner _name) (JR.substring _path (JR.i32 (+ _dot 1))) _value)
            (jreturn (void))))
        (when (and (and (JR.send (JR.javaClass _owner) jm_isArray_0) (Character.jm_isDigit_1 (JR.charAt _path 0))) (not (eq? _value (JR.get-field f_removed this))))
            (begin
            (set! _index (Integer.jm_parseInt_1 _path))
            (when (and (>= _index 0) (< _index (Array.jm_getLength_1 _owner)))
                (begin
                (Array.jm_set_3 _owner _index (GDInstructionVariables.jm_convert_2 (JR.send (JR.javaClass _owner) jm_getComponentType_0) _value))
                (jreturn (void))))))
        (when (is-a? _owner Map%)
            (begin
            (set! _values _owner)
            (if (eq? _value (JR.get-field f_removed this))
                (begin
                (JR.send _values jm_remove_1 _path))
                (begin
                (JR.send _values jm_put_2 _path _value)))
            (jreturn (void))))
        (set! _field (JR.send this jm_field_2 _owner _path))
        (when (and (and (and (JR.null? _field) (not (eq? _value (JR.get-field f_removed this)))) (is-a? _owner (GDVariableNames.jclassValue))) (JR.send _owner jm_setVariableByName_2 _path _value))
            (begin
            (jreturn (void))))
        (if (and (and (and (and (not (JR.null? _field)) (not (eq? _value (JR.get-field f_removed this)))) (not (Modifier.jm_isFinal_1 (JR.send _field jm_getModifiers_0)))) (or (not (JR.send (JR.send _field jm_getType_0) jm_isPrimitive_0)) (not (string? _value)))) (or (not (JR.send (JR.javaClass _value) jm_isArray_0)) (JR.send (JR.send _field jm_getType_0) jm_isAssignableFrom_1 (JR.javaClass _value))))
            (begin
            (JR.send _field jm_set_2 _owner (GDInstructionVariables.jm_convert_2 (JR.send _field jm_getType_0) _value))
            (when (JR.send (JR.get-field f_dynamic this) jm_containsKey_1 _owner)
                (begin
                (JR.send (JR.send (JR.get-field f_dynamic this) jm_get_1 _owner) jm_remove_1 _path))))
            (begin
            (JR.send this jm_putDynamic_3 _owner _path _value))))))
    (define/public (jm_putDynamic_3 _owner _path _value)
    (let ()
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_dynamic this) jm_containsKey_1 _owner))
            (begin
            (JR.send (JR.get-field f_dynamic this) jm_put_2 _owner (HashMap.jnew_0))))
        (JR.send (JR.send (JR.get-field f_dynamic this) jm_get_1 _owner) jm_put_2 _path _value))))
    (define/public (jm_appendAll_3 _owner _source _name)
    (let ([_array JR.null][_target JR.null][_rows JR.null][_previous JR.null][_joined JR.null][_index JR.null][_start JR.null][_size JR.null][_result JR.null][_value JR.null][_i JR.null])
      (let/ec jreturn
        (set! _array (JR.send this jm_get_2 _owner _source))
        (set! _target (JR.send this jm_get_2 _owner _name))
        (when (and (vector? _array) (vector? _target))
            (begin
            (set! _rows _array)
            (set! _previous _target)
            (set! _joined (JR.newArray JR.null (JR.i32 (+ (JR.length _previous) (JR.length _rows)))))
            (JR.arraycopy _previous 0 _joined 0 (JR.length _previous))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.length _rows))
                    (let/ec jcontinue
                (vector-set! _joined (JR.i32 (+ (JR.length _previous) _index)) (Arrays.jm_copyOf_2 (vector-ref _rows _index) (JR.length (vector-ref _rows _index)))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (JR.send this jm_set_3 _owner _name _joined)
            (jreturn (void))))
        (set! _start (Array.jm_getLength_1 _target))
        (set! _size (Array.jm_getLength_1 _array))
        (set! _result (Array.jm_newInstance_2 (JR.send (JR.javaClass _target) jm_getComponentType_0) (JR.i32 (+ _start _size))))
        (JR.arraycopy _target 0 _result 0 _start)
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i _size)
                (let/ec jcontinue
            (set! _value (Array.jm_get_2 _array _i))
            (if (vector? _value)
                (begin
                (Array.jm_set_3 _result (JR.i32 (+ _start _i)) (Arrays.jm_copyOf_2 _value (JR.length _value))))
                (begin
                (Array.jm_set_3 _result (JR.i32 (+ _start _i)) _value))))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (JR.send this jm_set_3 _owner _name _result))))
    (define/public (jm_reorder_3 _owner _name _shuffle)
    (let ([_array JR.null][_minimum JR.null][_j JR.null][_value JR.null][_pick JR.null][_i JR.null])
      (let/ec jreturn
        (set! _array (JR.send this jm_get_2 _owner _name))
        (begin
            (set! _i (JR.i32 (- (Array.jm_getLength_1 _array) 1)))
            (let/ec jbreak (let jloop () (when (> _i 0)
                (let/ec jcontinue
            (if _shuffle
                (begin
                (set! _pick (JR.castIntegral 'INT (* (random) (JR.toDouble (JR.i32 (+ _i 1))))))
                (set! _value (Array.jm_get_2 _array _i))
                (Array.jm_set_3 _array _i (Array.jm_get_2 _array _pick))
                (Array.jm_set_3 _array _pick _value))
                (begin
                (set! _minimum _i)
                (begin
                    (set! _j 0)
                    (let/ec jbreak (let jloop () (when (< _j _i)
                        (let/ec jcontinue
                    (when (< (Double.jm_parseDouble_1 (JR.toString (Array.jm_get_2 _array _j))) (Double.jm_parseDouble_1 (JR.toString (Array.jm_get_2 _array _minimum))))
                        (begin
                        (set! _minimum _j))))
                        (set! _j (JR.i32 (+ _j 1))) (jloop)))))
                (set! _value (Array.jm_get_2 _array _i))
                (Array.jm_set_3 _array _i (Array.jm_get_2 _array _minimum))
                (Array.jm_set_3 _array _minimum _value))))
                (set! _i (JR.i32 (- _i 1))) (jloop))))))))
    (define/public (jm_pushString_3 _owner _path _value)
    (let ([_current JR.null][_size JR.null][_result JR.null][_index JR.null])
      (let/ec jreturn
        (set! _current (JR.send this jm_get_2 _owner _path))
        (set! _size (if (and (not (JR.null? _current)) (JR.send (JR.javaClass _current) jm_isArray_0)) (Array.jm_getLength_1 _current) 0))
        (set! _result (JR.newArray JR.null (JR.i32 (+ _size 1))))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (vector-set! _result _index (JR.str (Array.jm_get_2 _current _index))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (vector-set! _result _size _value)
        (JR.send this jm_set_3 _owner _path _result))))
    (define/public (jm_removeChild_3 _owner _path _child)
    (let ()
      (let/ec jreturn
        (when (JR.send this jm_has_2 _owner _path)
            (begin
            (JR.send this jm_set_3 (JR.send this jm_get_2 _owner _path) _child (JR.get-field f_removed this)))))))
    (define/public (jm_childKeys_2 _owner _path)
    (let ([_value JR.null][_names JR.null][_key JR.null][_indices JR.null][_index JR.null][_field JR.null])
      (let/ec jreturn
        (when (not (JR.send this jm_has_2 _owner _path))
            (begin
            (jreturn (JR.newArray JR.null 0))))
        (set! _value (JR.send this jm_get_2 _owner _path))
        (when (is-a? _value Map%)
            (begin
            (set! _names (ArrayList.jnew_0))
            (let/ec jbreak (JR.forEach (JR.send _value jm_keySet_0) (lambda (_key)
                    (let/ec jcontinue
                (JR.send _names jm_add_1 (JR.str _key))))))
            (jreturn (JR.send _names jm_toArray_1 (JR.newArray JR.null 0)))))
        (when (or (or (JR.send (JR.javaClass _value) jm_isArray_0) (is-a? _value ArrayList%)) (is-a? _value (BasicArrayList.jclassValue)))
            (begin
            (set! _indices (JR.newArray JR.null (JR.send this jm_count_2 _owner _path)))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.length _indices))
                    (let/ec jcontinue
                (vector-set! _indices _index (JR.str _index)))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (jreturn _indices)))
        (when (or (or (string? _value) (boolean? _value)) (real? _value))
            (begin
            (jreturn (JR.newArray JR.null 0))))
        (set! _names (ArrayList.jnew_0))
        (let/ec jbreak (JR.forEach (JR.send (JR.javaClass _value) jm_getFields_0) (lambda (_field)
                (let/ec jcontinue
            (when (not (Modifier.jm_isStatic_1 (JR.send _field jm_getModifiers_0)))
                (begin
                (JR.send _names jm_add_1 (JR.send _field jm_getName_0))))))))
        (jreturn (JR.send this jm_structureKeys_2 _value (JR.send _names jm_toArray_1 (JR.newArray JR.null 0)))))))
    (define/public (jm_structureKeys_2 _structure _declared)
    (let ([_names JR.null][_name JR.null])
      (let/ec jreturn
        (set! _names (ArrayList.jnew_0))
        (let/ec jbreak (JR.forEach _declared (lambda (_name)
                (let/ec jcontinue
            (when (JR.send this jm_has_2 _structure _name)
                (begin
                (JR.send _names jm_add_1 _name)))))))
        (when (JR.send (JR.get-field f_dynamic this) jm_containsKey_1 _structure)
            (begin
            (let/ec jbreak (JR.forEach (JR.send (JR.send (JR.get-field f_dynamic this) jm_get_1 _structure) jm_keySet_0) (lambda (_name)
                    (let/ec jcontinue
                (when (and (not (JR.send _names jm_contains_1 _name)) (JR.send this jm_has_2 _structure _name))
                    (begin
                    (JR.send _names jm_add_1 _name)))))))))
        (jreturn (JR.send _names jm_toArray_1 (JR.newArray JR.null 0))))))
    (define/public (jm_count_2 _owner _name)
    (let ([_value JR.null][_count JR.null][_field JR.null])
      (let/ec jreturn
        (when (not (JR.send this jm_has_2 _owner _name))
            (begin
            (jreturn 0)))
        (set! _value (JR.send this jm_get_2 _owner _name))
        (when (JR.send (JR.javaClass _value) jm_isArray_0)
            (begin
            (jreturn (Array.jm_getLength_1 _value))))
        (when (is-a? _value Map%)
            (begin
            (jreturn (JR.send _value jm_size_0))))
        (when (is-a? _value ArrayList%)
            (begin
            (jreturn (JR.send _value jm_size_0))))
        (when (is-a? _value (BasicArrayList.jclassValue))
            (begin
            (jreturn (JR.send _value jm_size_0))))
        (when (or (or (real? _value) (string? _value)) (boolean? _value))
            (begin
            (jreturn 0)))
        (set! _count 0)
        (let/ec jbreak (JR.forEach (JR.send (JR.javaClass _value) jm_getDeclaredFields_0) (lambda (_field)
                (let/ec jcontinue
            (when (and (and (Modifier.jm_isPublic_1 (JR.send _field jm_getModifiers_0)) (not (Modifier.jm_isStatic_1 (JR.send _field jm_getModifiers_0)))) (JR.send this jm_has_2 _value (JR.send _field jm_getName_0)))
                (begin
                (set! _count (JR.i32 (+ _count 1)))))))))
        (jreturn _count))))
    (define/public (jm_removeAt_3 _owner _path _index)
    (let ([_current JR.null][_size JR.null][_position JR.null])
      (let/ec jreturn
        (when (not (JR.send this jm_has_2 _owner _path))
            (begin
            (jreturn (void))))
        (set! _current (JR.send this jm_get_2 _owner _path))
        (when (and (and (not (JR.send (JR.javaClass _current) jm_isArray_0)) (not (is-a? _current (BasicArrayList.jclassValue)))) (not (is-a? _current ArrayList%)))
            (begin
            (jreturn (void))))
        (set! _size (JR.send this jm_count_2 _owner _path))
        (set! _position (if (< _index 0) (max 0 (JR.i32 (+ _size _index))) _index))
        (when (>= _position _size)
            (begin
            (jreturn (void))))
        (when (is-a? _current ArrayList%)
            (begin
            (JR.send _current jm_remove_1 _position)
            (jreturn (void))))
        (JR.send this jm_resize_5 _owner _path _position 0 #f))))
    (define/public (jm_resize_5 _owner _name _index _number _push)
    (let ([_array JR.null][_size JR.null][_list JR.null][_type JR.null][_result JR.null])
      (let/ec jreturn
        (when (not (JR.send this jm_has_2 _owner _name))
            (begin
            (when _push
                (begin
                (JR.send this jm_set_3 _owner _name (JR.typedArray #\D (vector _number)))))
            (jreturn (void))))
        (set! _array (JR.send this jm_get_2 _owner _name))
        (set! _size (JR.send this jm_count_2 _owner _name))
        (when (and (not _push) (or (< _index 0) (>= _index _size)))
            (begin
            (jreturn (void))))
        (when (is-a? _array (BasicArrayList.jclassValue))
            (begin
            (set! _list _array)
            (if _push
                (begin
                (JR.send _list jm_add_1 (JR.toDouble _number)))
                (begin
                (JR.send _list jm_remove_1 _index)))
            (jreturn (void))))
        (set! _type (JR.send (JR.javaClass _array) jm_getComponentType_0))
        (when (JR.null? _type)
            (begin
            (raise (JR.newException "IllegalArgumentException" (JR.concat "Expected array " _name)))))
        (set! _result (Array.jm_newInstance_2 _type (if _push (JR.i32 (+ _size 1)) (JR.i32 (- _size 1)))))
        (if _push
            (begin
            (JR.arraycopy _array 0 _result 0 _size)
            (Array.jm_set_3 _result _size (GDInstructionVariables.jm_convert_2 _type _number)))
            (begin
            (JR.arraycopy _array 0 _result 0 _index)
            (JR.arraycopy _array (JR.i32 (+ _index 1)) _result _index (JR.i32 (- (JR.i32 (- _size _index)) 1)))))
        (JR.send this jm_set_3 _owner _name _result))))
    (define/public (jm_collect_3 _owner _anyType _layers)
    (let ([_list JR.null][_state JR.null])
      (let/ec jreturn
        (set! _list (JR.concat _anyType "GDGameLayerList"))
        (if (JR.send this jm_has_2 _owner _list)
            (begin
            (JR.send this jm_collectList_2 (JR.send this jm_get_2 _owner _list) _layers))
            (if (JR.send this jm_has_2 _owner (JR.concat _list "OfList"))
            (begin
            (JR.send this jm_collectList_2 (JR.send this jm_get_2 _owner (JR.concat _list "OfList")) _layers))
            (when (is-a? _owner (GDSceneGlobals.jclassValue))
            (begin
            (set! _state (JR.get-field f_instructions _owner))
            (when (JR.send (JR.get-field f_layerListMap _state) jm_containsKey_1 _anyType)
                (begin
                (JR.send this jm_collectList_2 (JR.send (JR.get-field f_layerListMap _state) jm_get_1 _anyType) _layers))))))))))
    (define/public (jm_collectList_2 _list _layers)
    (let ([_element JR.null][_index JR.null])
      (let/ec jreturn
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.send _list jm_size_0))
                (let/ec jcontinue
            (set! _element (JR.send _list jm_get_1 _index))
            (if (is-a? _element (GDGameLayer.jclassValue))
                (begin
                (JR.send _layers jm_add_1 _element))
                (when (is-a? _element (BasicArrayList.jclassValue))
                (begin
                (JR.send this jm_collectList_2 _element _layers)))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))))
(define (GDInstructionVariables.jclassValue) GDInstructionVariables%)
(JR.registerType "GDInstructionVariables" GDInstructionVariables%)

(define (GDInstructionVariables.jinit_0 this)
    (set-field! f_dynamic this (WeakHashMap.jnew_0))
    (set-field! f_fields this (HashMap.jnew_0))
    (set-field! f_removed this (JR.newJObject "Object"))
  (void))
(define (GDInstructionVariables.jnew_0)
  (define this (new GDInstructionVariables% [jclass "GDInstructionVariables"]))
  (GDInstructionVariables.jinit_0 this)
  this)

(define (GDInstructionVariables.jm_convert_2 _type _value)
    (let ([_number JR.null])
      (let/ec jreturn
        (when (eq? _type "String")
            (begin
            (jreturn (JR.toString _value))))
        (when (real? _value)
            (begin
            (set! _number _value)
            (when (eq? _type (Integer.jstatic_TYPE))
                (begin
                (jreturn (JR.i32 (JR.toIntegral _number)))))
            (when (eq? _type (Long.jstatic_TYPE))
                (begin
                (jreturn (JR.i64 (JR.toIntegral _number)))))
            (when (eq? _type (Float.jstatic_TYPE))
                (begin
                (jreturn (JR.toDouble _number))))
            (when (eq? _type (Double.jstatic_TYPE))
                (begin
                (jreturn (JR.toDouble _number))))
            (when (eq? _type (Short.jstatic_TYPE))
                (begin
                (jreturn (JR.i16 (JR.toIntegral _number)))))))
        (jreturn _value))))



