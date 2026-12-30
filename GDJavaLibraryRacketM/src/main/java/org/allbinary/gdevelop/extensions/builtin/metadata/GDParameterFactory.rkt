#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.extensions.builtin.metadata

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define GDParameterFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.extensions.builtin.metadata.GDParameterFactory")
    (field [f_OBJECT JR.null])
    (field [f_OBJECT_PTR JR.null])
    (field [f_OBJECT_LIST JR.null])
    (field [f_OBJECT_LIST_WITHOUT_PICKING JR.null])
    (field [f_BEHAVIOR JR.null])
    (field [f_NUMBER JR.null])
    (field [f_EXPRESSION JR.null])
    (field [f_CAMERA JR.null])
    (field [f_FORCE_MULTIPLIER JR.null])
    (field [f_STRING JR.null])
    (field [f_LAYER JR.null])
    (field [f_COLOR JR.null])
    (field [f_FILE JR.null])
    (field [f_JOY_AXIS JR.null])
    (field [f_STRING_WITH_SELECTOR JR.null])
    (field [f_SCENE_NAME JR.null])
    (field [f_OBJECT_POINT_NAME JR.null])
    (field [f_OBJECT_ANIMATION_NAME JR.null])
    (field [f_VARIABLE JR.null])
    (field [f_OBJECT_VAR JR.null])
    (field [f_GLOBAL_VAR JR.null])
    (field [f_SCENE_VAR JR.null])
    (field [f_RELATIONAL_OPERATOR JR.null])
    (field [f_OPERATOR JR.null])
    (field [f_TRUE_OR_FALSE JR.null])
    (field [f_YES_OR_NO JR.null])
    (define/public (jm_get_1 _parameterType)
    (let ()
      (let/ec jreturn
        (if (eq? (JR.compareTo _parameterType (JR.get-field f_OBJECT this)) 0)
            (begin
            (jreturn (JR.get-field f_OBJECT this)))
            (if (eq? (JR.compareTo _parameterType (JR.get-field f_OBJECT_PTR this)) 0)
            (begin
            (jreturn (JR.get-field f_OBJECT_PTR this)))
            (if (eq? (JR.compareTo _parameterType (JR.get-field f_OBJECT_LIST this)) 0)
            (begin
            (jreturn (JR.get-field f_OBJECT_LIST this)))
            (if (eq? (JR.compareTo _parameterType (JR.get-field f_OBJECT_LIST_WITHOUT_PICKING this)) 0)
            (begin
            (jreturn (JR.get-field f_OBJECT_LIST_WITHOUT_PICKING this)))
            (if (eq? (JR.compareTo _parameterType (JR.get-field f_BEHAVIOR this)) 0)
            (begin
            (jreturn (JR.get-field f_BEHAVIOR this)))
            (if (eq? (JR.compareTo _parameterType (JR.get-field f_NUMBER this)) 0)
            (begin
            (jreturn (JR.get-field f_NUMBER this)))
            (if (eq? (JR.compareTo _parameterType (JR.get-field f_EXPRESSION this)) 0)
            (begin
            (jreturn (JR.get-field f_EXPRESSION this)))
            (if (eq? (JR.compareTo _parameterType (JR.get-field f_CAMERA this)) 0)
            (begin
            (jreturn (JR.get-field f_CAMERA this)))
            (if (eq? (JR.compareTo _parameterType (JR.get-field f_FORCE_MULTIPLIER this)) 0)
            (begin
            (jreturn (JR.get-field f_FORCE_MULTIPLIER this)))
            (if (eq? (JR.compareTo _parameterType (JR.get-field f_STRING this)) 0)
            (begin
            (jreturn (JR.get-field f_STRING this)))
            (if (eq? (JR.compareTo _parameterType (JR.get-field f_LAYER this)) 0)
            (begin
            (jreturn (JR.get-field f_LAYER this)))
            (if (eq? (JR.compareTo _parameterType (JR.get-field f_COLOR this)) 0)
            (begin
            (jreturn (JR.get-field f_COLOR this)))
            (if (eq? (JR.compareTo _parameterType (JR.get-field f_FILE this)) 0)
            (begin
            (jreturn (JR.get-field f_FILE this)))
            (if (eq? (JR.compareTo _parameterType (JR.get-field f_JOY_AXIS this)) 0)
            (begin
            (jreturn (JR.get-field f_JOY_AXIS this)))
            (if (eq? (JR.compareTo _parameterType (JR.get-field f_STRING_WITH_SELECTOR this)) 0)
            (begin
            (jreturn (JR.get-field f_STRING_WITH_SELECTOR this)))
            (if (eq? (JR.compareTo _parameterType (JR.get-field f_SCENE_NAME this)) 0)
            (begin
            (jreturn (JR.get-field f_SCENE_NAME this)))
            (if (eq? (JR.compareTo _parameterType (JR.get-field f_OBJECT_POINT_NAME this)) 0)
            (begin
            (jreturn (JR.get-field f_OBJECT_POINT_NAME this)))
            (if (eq? (JR.compareTo _parameterType (JR.get-field f_OBJECT_ANIMATION_NAME this)) 0)
            (begin
            (jreturn (JR.get-field f_OBJECT_ANIMATION_NAME this)))
            (if (eq? (JR.compareTo _parameterType (JR.get-field f_VARIABLE this)) 0)
            (begin
            (jreturn (JR.get-field f_VARIABLE this)))
            (if (eq? (JR.compareTo _parameterType (JR.get-field f_OBJECT_VAR this)) 0)
            (begin
            (jreturn (JR.get-field f_OBJECT_VAR this)))
            (if (eq? (JR.compareTo _parameterType (JR.get-field f_GLOBAL_VAR this)) 0)
            (begin
            (jreturn (JR.get-field f_GLOBAL_VAR this)))
            (if (eq? (JR.compareTo _parameterType (JR.get-field f_SCENE_VAR this)) 0)
            (begin
            (jreturn (JR.get-field f_SCENE_VAR this)))
            (if (eq? (JR.compareTo _parameterType (JR.get-field f_RELATIONAL_OPERATOR this)) 0)
            (begin
            (jreturn (JR.get-field f_RELATIONAL_OPERATOR this)))
            (begin
            (raise (JR.newException "RuntimeException")))))))))))))))))))))))))))))
    (define/public (jm_isObject_1 _parameterType)
    (let ()
      (let/ec jreturn
        (jreturn (or (or (or (eq? _parameterType (JR.get-field f_OBJECT this)) (eq? _parameterType (JR.get-field f_OBJECT_PTR this))) (eq? _parameterType (JR.get-field f_OBJECT_LIST this))) (eq? _parameterType (JR.get-field f_OBJECT_LIST_WITHOUT_PICKING this)))))))
    (define/public (jm_isBehavior_1 _parameterType)
    (let ()
      (let/ec jreturn
        (jreturn (eq? _parameterType (JR.get-field f_BEHAVIOR this))))))
    (define/public (jm_isExpression_2 _type _parameterType)
    (let ()
      (let/ec jreturn
        (if (eq? _type (JR.get-field f_NUMBER this))
            (begin
            (jreturn (or (or (eq? _parameterType (JR.get-field f_EXPRESSION this)) (eq? _parameterType (JR.get-field f_CAMERA this))) (eq? _parameterType (JR.get-field f_FORCE_MULTIPLIER this)))))
            (if (eq? _type "string")
            (begin
            (jreturn (or (or (or (or (or (or (or (or (eq? _parameterType (JR.get-field f_STRING this)) (eq? _parameterType (JR.get-field f_LAYER this))) (eq? _parameterType (JR.get-field f_COLOR this))) (eq? _parameterType (JR.get-field f_FILE this))) (eq? _parameterType (JR.get-field f_JOY_AXIS this))) (eq? _parameterType (JR.get-field f_STRING_WITH_SELECTOR this))) (eq? _parameterType (JR.get-field f_SCENE_NAME this))) (eq? _parameterType (JR.get-field f_OBJECT_POINT_NAME this))) (eq? _parameterType (JR.get-field f_OBJECT_ANIMATION_NAME this)))))
            (when (eq? _type (JR.get-field f_VARIABLE this))
            (begin
            (jreturn (or (or (eq? _parameterType (JR.get-field f_OBJECT_VAR this)) (eq? _parameterType (JR.get-field f_GLOBAL_VAR this))) (eq? _parameterType (JR.get-field f_SCENE_VAR this))))))))
        (jreturn #f))))))
(define (GDParameterFactory.jclassValue) GDParameterFactory%)
(JR.registerType "GDParameterFactory" GDParameterFactory%)

(define GDParameterFactory.jcell_instance 'jnone)
(define (GDParameterFactory.jstatic_instance)
  (when (eq? GDParameterFactory.jcell_instance 'jnone) (set! GDParameterFactory.jcell_instance (GDParameterFactory.jnew_0)))
  GDParameterFactory.jcell_instance)
(define (GDParameterFactory.jsetstatic_instance value) (set! GDParameterFactory.jcell_instance value))

(define (GDParameterFactory.jinit_0 this)
    (set-field! f_OBJECT this "anyType")
    (set-field! f_OBJECT_PTR this "objectPtr")
    (set-field! f_OBJECT_LIST this "objectList")
    (set-field! f_OBJECT_LIST_WITHOUT_PICKING this "objectListWithoutPicking")
    (set-field! f_BEHAVIOR this "behavior")
    (set-field! f_NUMBER this "number")
    (set-field! f_EXPRESSION this "expression")
    (set-field! f_CAMERA this "camera")
    (set-field! f_FORCE_MULTIPLIER this "forceMultiplier")
    (set-field! f_STRING this "string")
    (set-field! f_LAYER this "layer")
    (set-field! f_COLOR this "color")
    (set-field! f_FILE this "file")
    (set-field! f_JOY_AXIS this "joyaxis")
    (set-field! f_STRING_WITH_SELECTOR this "stringWithSelector")
    (set-field! f_SCENE_NAME this "sceneName")
    (set-field! f_OBJECT_POINT_NAME this "objectPointName")
    (set-field! f_OBJECT_ANIMATION_NAME this "objectAnimationName")
    (set-field! f_VARIABLE this "variable")
    (set-field! f_OBJECT_VAR this "objectvar")
    (set-field! f_GLOBAL_VAR this "globalvar")
    (set-field! f_SCENE_VAR this "scenevar")
    (set-field! f_RELATIONAL_OPERATOR this "relationalOperator")
    (set-field! f_OPERATOR this "operator")
    (set-field! f_TRUE_OR_FALSE this "trueorfale")
    (set-field! f_YES_OR_NO this "yesorno")
  (void))
(define (GDParameterFactory.jnew_0)
  (define this (new GDParameterFactory% [jclass "GDParameterFactory"]))
  (GDParameterFactory.jinit_0 this)
  this)

(define (GDParameterFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (GDParameterFactory.jstatic_instance)))))



