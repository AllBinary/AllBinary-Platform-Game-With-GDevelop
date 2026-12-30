#lang racket/base
;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/ABHashMap.rkt" (ABHashMap.jnew_0)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["./GDProjectStrings.rkt" (GDProjectStrings.jm_getInstance_0)])
(lazy-require ["./GDTypeFactory.rkt" (GDTypeFactory.jm_getInstance_0)])
(provide (all-defined-out))

(define GDVariable%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.json.GDVariable")
    (field [f_type JR.null])
    (field [f_string JR.null])
    (field [f_value 0.0])
    (field [f_boolValue #f])
    (field [f_childVariableMap JR.null])
    (field [f_childVariableList JR.null])))
(define (GDVariable.jclassValue) GDVariable%)
(JR.registerType "GDVariable" GDVariable%)

(define (GDVariable.jinit_1 this _jsonObject)
    
    
    
    
    (set-field! f_childVariableMap this (ABHashMap.jnew_0))
    (set-field! f_childVariableList this (BasicArrayListD.jnew_0))
    (let ([_gdProjectStrings JR.null][_typeFactory JR.null][_string JR.null][_value JR.null][_boolValue JR.null][_variableJSONArray JR.null][_size JR.null][_childJSONObject JR.null][_index JR.null])
      (let/ec jreturn
        (set! _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
        (set! _typeFactory (GDTypeFactory.jm_getInstance_0))
        (JR.set-field! f_type this (JR.send _typeFactory jm_get_1 (JR.send _jsonObject jm_getString_1 (JR.get-field f_TYPE _gdProjectStrings))))
        (set! _string JR.null)
        (set! _value 0.0)
        (set! _boolValue #f)
        (if (JR.send _typeFactory jm_isPrimitive_1 (JR.get-field f_type this))
            (begin
            (if (eq? (JR.get-field f_type this) (JR.get-field f_STRING _typeFactory))
                (begin
                (set! _string (JR.send _jsonObject jm_getString_1 (JR.get-field f_VALUE _gdProjectStrings)))
                (set! _value (JR.toDouble 0))
                (set! _boolValue #f))
                (if (eq? (JR.get-field f_type this) (JR.get-field f_NUMBER _typeFactory))
                (begin
                (set! _string (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
                (set! _value (JR.send _jsonObject jm_getDouble_1 (JR.get-field f_VALUE _gdProjectStrings)))
                (set! _boolValue #f))
                (if (eq? (JR.get-field f_type this) (JR.get-field f_BOOLEAN _typeFactory))
                (begin
                (set! _string (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
                (set! _value (JR.toDouble 0))
                (set! _boolValue (JR.send _jsonObject jm_getBoolean_1 (JR.get-field f_VALUE _gdProjectStrings))))
                (begin
                (set! _string (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
                (set! _value (JR.toDouble 0))
                (set! _boolValue #f))))))
            (begin
            (set! _string (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
            (set! _value (JR.toDouble 0))
            (set! _boolValue #f)
            (when (JR.send _jsonObject jm_has_1 (JR.get-field f_CHILDREN _gdProjectStrings))
                (begin
                (set! _variableJSONArray (JR.send _jsonObject jm_getJSONArray_1 (JR.get-field f_CHILDREN _gdProjectStrings)))
                (set! _size (JR.valueCall _variableJSONArray 'jm_length_0))
                (set! _childJSONObject JR.null)
                (begin
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (< _index _size)
                        (let/ec jcontinue
                    (set! _childJSONObject (JR.send _variableJSONArray jm_getJSONObject_1 _index))
                    (if (eq? (JR.get-field f_type this) (JR.get-field f_STRUCTURE _typeFactory))
                        (begin
                        (JR.send (JR.get-field f_childVariableMap this) jm_put_2 (JR.send _childJSONObject jm_getString_1 (JR.get-field f_NAME _gdProjectStrings)) (GDVariable.jnew_1 _childJSONObject)))
                        (when (eq? (JR.get-field f_type this) (JR.get-field f_ARRAY _typeFactory))
                        (begin
                        (JR.send (JR.get-field f_childVariableList this) jm_add_1 (GDVariable.jnew_1 _childJSONObject))))))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))))))
        (JR.set-field! f_string this _string)
        (JR.set-field! f_value this _value)
        (JR.set-field! f_boolValue this _boolValue))))
(define (GDVariable.jnew_1 _jsonObject)
  (define this (new GDVariable% [jclass "GDVariable"]))
  (GDVariable.jinit_1 this _jsonObject)
  this)



