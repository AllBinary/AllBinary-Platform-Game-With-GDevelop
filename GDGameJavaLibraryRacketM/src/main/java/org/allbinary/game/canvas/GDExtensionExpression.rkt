#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/ArrayList.rkt"
  "../../../../java/util/Arrays.rkt"
  "../../../../java/util/HashMap.rkt"
  "../../../../java/util/Map.rkt"
  "../../../../org/allbinary/game/layout/GDNode.rkt"
  "../../../../java/lang/System.rkt"
  "../../../../java/lang/Integer.rkt"
  "../../../../java/lang/Double.rkt"
  "../../../../java/lang/Boolean.rkt"
  "../../../../java/lang/StringBuilder.rkt"
  "./GDInstructionOperands.rkt")
(lazy-require ["../../../../org/allbinary/game/layer/GDGameLayer.rkt" (GDGameLayer.jclassValue)])
(lazy-require ["../../../../org/allbinary/game/layer/GDRichText.rkt" (GDRichText.jm_rgb_1)])
(lazy-require ["../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayList.rkt" (BasicArrayList.jclassValue)])
(lazy-require ["./GDSceneGlobals.rkt" (GDSceneGlobals.jm_current_0)])
(lazy-require ["./GDInstruction.rkt" (GDInstruction.jnew_6)])
(lazy-require ["./GDExtensionObjectList.rkt" (GDExtensionObjectList.jclassValue)])
(lazy-require ["./GDShadowClones.rkt" (GDShadowClones.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/game/layout/GDNode.rkt"))

; Event-based extension wrapper with a fresh parameter and object scope on every invocation. 
(define GDExtensionExpression%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDExtensionExpression")
    (field [f_game JR.null])
    (field [f_registry JR.null])
    (field [f_names JR.null])
    (field [f_result JR.null])
    (define/override (jm_processExtensionParams_4 _objects _ints _longs _floats)
    (let ([_frame JR.null][_entry JR.null][_i JR.null])
      (let/ec jreturn
        (set! _frame (GDExtensionExpression_Frame.jnew_3 (GDSceneGlobals.jm_current_0) (JR.get-field f_game this) (JR.get-field f_registry this)))
        (when (and (and (not (JR.null? _objects)) (> (JR.length _objects) 0)) (is-a? (vector-ref _objects 0) HashMap%))
            (begin
            (let/ec jbreak (JR.forEach (JR.send (vector-ref _objects 0) jm_entrySet_0) (lambda (_entry)
                    (let/ec jcontinue
                (when (is-a? (JR.send _entry jm_getValue_0) (GDGameLayer.jclassValue))
                    (begin
                    (JR.send _frame jm_bind_2 (JR.str (JR.send _entry jm_getKey_0)) (JR.send _entry jm_getValue_0))))))))))
        (begin
            (set! _i 1)
            (let/ec jbreak (let jloop () (when (< _i (JR.length (JR.get-field f_names this)))
                (let/ec jcontinue
            (if (and (and (not (JR.null? _objects)) (< _i (JR.length _objects))) (not (JR.null? (vector-ref _objects _i))))
                (begin
                (JR.send _frame jm_bind_2 (vector-ref (JR.get-field f_names this) _i) (vector-ref _objects _i)))
                (when (and (not (JR.null? _ints)) (< _i (JR.length _ints)))
                (begin
                (JR.send _frame jm_bind_2 (vector-ref (JR.get-field f_names this) _i) (vector-ref _ints _i))))))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_problem (JR.caughtThrowable jerror)])
            (raise (JR.newException "IllegalStateException" _problem))))])
            (when (and (and (not (JR.null? _objects)) (> (JR.length _objects) 0)) (vector? (vector-ref _objects 0)))
                (begin
                (let/ec jbreak (JR.forEach (vector-ref _objects 0) (lambda (_entry)
                        (let/ec jcontinue
                    (JR.send _frame jm_defaultValue_3 (vector-ref _entry 0) (vector-ref _entry 1) (vector-ref _entry 2))))))))
            (JR.send this jm_evaluate_1 _frame)
            (JR.set-field! f_result this (if (JR.get-field f_hasReturn _frame) (JR.get-field f_returned _frame) (JR.str (JR.get-field f_result _frame))))
            (jreturn #t)))))
    (define/public (jm_applyTo_3 _caller _layer _defaults)
    (let ([_args JR.null][_argument JR.null][_i JR.null])
      (let/ec jreturn
        (set! _args (JR.newArray JR.null (JR.length (JR.get-field f_names this))))
        (vector-set! _args 0 _defaults)
        (vector-set! _args 1 _layer)
        (vector-set! _args 2 (JR.send _caller jm_p_1 1))
        (begin
            (set! _i 3)
            (let/ec jbreak (let jloop () (when (< _i (JR.length _args))
                (let/ec jcontinue
            (set! _argument (JR.send _caller jm_p_1 (JR.i32 (- _i 1))))
            (if (JR.send this jm_numericParameter_1 _i)
                (begin
                (vector-set! _args _i (JR.toDouble (JR.send _caller jm_n_1 (JR.i32 (- _i 1))))))
                (begin
                (vector-set! _args _i _argument))))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (JR.send this jm_processExtensionParams_4 _args (JR.newTypedArray #\I 0 (JR.length _args)) (JR.newTypedArray #\J 0 (JR.length _args)) (JR.newTypedArray #\F 0.0 (JR.length _args))))))
    (define/public (jm_processBehavior_6 _scene _params _types _index _picks _factories)
    (let ([_frame JR.null][_layers JR.null][_layer JR.null][_args JR.null][_p JR.null][_valueIndex JR.null][_i JR.null])
      (let/ec jreturn
        (set! _frame (GDExtensionExpression_Frame.jnew_3 _scene (JR.get-field f_game this) (JR.get-field f_registry this)))
        (set! _layers (ArrayList.jnew_0))
        (JR.set-field! f_context _frame _picks)
        (JR.send _frame jm_collect_2 (vector-ref _params 0) _layers)
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.send _layers jm_size_0))
                (let/ec jcontinue
            (set! _layer (JR.send _layers jm_get_1 _i))
            (when (and (>= _index 0) (not (= _i _index)))
                (begin
                (jcontinue (void))))
            (when (and (and (> (JR.length _picks) 0) (not (GDExtensionExpression.jm_contains_2 _picks _layer))) (GDExtensionExpression.jm_hasSelection_2 _picks _layers))
                (begin
                (jcontinue (void))))
            (set! _args (JR.newArray JR.null (JR.length (JR.get-field f_names this))))
            (vector-set! _args 1 _layer)
            (begin
                (set! _p 1)
                (let/ec jbreak (let jloop () (when (and (< _p (JR.length _types)) (< _p (JR.length _params)))
                    (let/ec jcontinue
                (if (and (or (equal? "objectListOrEmptyIfJustDeclared" (vector-ref _types _p)) (equal? "objectList" (vector-ref _types _p))) (> (JR.length _factories) 0))
                    (begin
                    (vector-set! _args (JR.i32 (+ _p 1)) (vector-ref _factories 0)))
                    (if (equal? "expression" (vector-ref _types _p))
                    (begin
                    (vector-set! _args (JR.i32 (+ _p 1)) (JR.toDouble (JR.send _frame jm_number_1 (vector-ref _params _p)))))
                    (begin
                    (vector-set! _args (JR.i32 (+ _p 1)) (JR.send _frame jm_text_1 (vector-ref _params _p)))))))
                    (set! _p (JR.i32 (+ _p 1))) (jloop)))))
            (when (and (and (= (JR.length _args) (JR.i32 (+ (JR.length _types) 2))) (equal? "Value" (vector-ref (JR.get-field f_names this) (JR.i32 (- (JR.length (JR.get-field f_names this)) 1))))) (> (JR.length _params) (JR.length _types)))
                (begin
                (set! _valueIndex (if (equal? "=" (vector-ref _params (JR.i32 (- (JR.length _types) 1)))) (JR.length _types) (JR.i32 (+ (JR.length _types) 1))))
                (when (< _valueIndex (JR.length _params))
                    (begin
                    (vector-set! _args (JR.i32 (- (JR.length _args) 1)) (JR.send _frame jm_number_1 (vector-ref _params _valueIndex)))))))
            (JR.send this jm_processExtensionParams_4 _args (JR.newTypedArray #\I 0 (JR.length _args)) (JR.newTypedArray #\J 0 (JR.length _args)) (JR.newTypedArray #\F 0.0 (JR.length _args))))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (jreturn #t))))
    (define/public (jm_initializeBehavior_3 _layers _behavior _defaults)
    (let ([_variables JR.null][_initialized JR.null][_layer JR.null][_parameters JR.null][_i JR.null])
      (let/ec jreturn
        (set! _variables (JR.get-field f_variables (JR.get-field f_instructions (GDSceneGlobals.jm_current_0))))
        (set! _initialized (JR.concat (JR.concat "__behavior." _behavior) ".__initialized"))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.send _layers jm_size_0))
                (let/ec jcontinue
            (set! _layer (JR.send _layers jm_get_1 _i))
            (when (JR.send _variables jm_has_2 (JR.get-field f_gdObject _layer) _initialized)
                (begin
                (jcontinue (void))))
            (set! _parameters (vector _defaults _layer _behavior))
            (JR.send this jm_processExtensionParams_4 _parameters (JR.newTypedArray #\I 0 3) (JR.newTypedArray #\J 0 3) (JR.newTypedArray #\F 0.0 3))
            (JR.send _variables jm_set_3 (JR.get-field f_gdObject _layer) _initialized #t))
                (set! _i (JR.i32 (+ _i 1))) (jloop))))))))
    (define/public (jm_stepBehavior_3 _layers _behavior _defaults)
    (let ([_layer JR.null][_parameters JR.null][_i JR.null])
      (let/ec jreturn
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.send _layers jm_size_0))
                (let/ec jcontinue
            (set! _layer (JR.send _layers jm_get_1 _i))
            (when (not (JR.send (JR.get-field f_instructions (GDSceneGlobals.jm_current_0)) jm_enabled_2 _layer _behavior))
                (begin
                (jcontinue (void))))
            (set! _parameters (vector _defaults _layer _behavior))
            (JR.send this jm_processExtensionParams_4 _parameters (JR.newTypedArray #\I 0 3) (JR.newTypedArray #\J 0 3) (JR.newTypedArray #\F 0.0 3)))
                (set! _i (JR.i32 (+ _i 1))) (jloop))))))))
    (define/public (jm_operatorGetter_0)
    (let ()
      (let/ec jreturn
        (jreturn ""))))
    (define/public (jm_numericParameter_1 _position)
    (let ()
      (let/ec jreturn
        (jreturn #f))))
    (define/public (jm_evaluate_1 _frame)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "UnsupportedOperationException" "Missing expression body")))))
    (define/override (jm_getReturnValue_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_result this)))))))
(define (GDExtensionExpression.jclassValue) GDExtensionExpression%)
(JR.registerType "GDExtensionExpression" GDExtensionExpression%)

(JR.registerClass! GDExtensionExpression% GDNode% #f)

(define (GDExtensionExpression.jinit_4 this _id _game _registry _names)
  (GDNode.jinit_1 this _id)
    
    
    
    (set-field! f_result this 0)
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_game this _game)
        (JR.set-field! f_names this _names)
        (JR.set-field! f_registry this _registry))))
(define (GDExtensionExpression.jnew_4 _id _game _registry _names)
  (JR.clinitChain GDNode%)
  (define this (new GDExtensionExpression% [jclass "GDExtensionExpression"]))
  (GDExtensionExpression.jinit_4 this _id _game _registry _names)
  this)

(define (GDExtensionExpression.jm_contains_2 _picks _layer)
  (JR.clinitChain GDNode%)
    (let ([_picked JR.null])
      (let/ec jreturn
        (let/ec jbreak (JR.forEach _picks (lambda (_picked)
                (let/ec jcontinue
            (when (eq? _picked _layer)
                (begin
                (jreturn #t)))))))
        (jreturn #f))))

(define (GDExtensionExpression.jm_hasSelection_2 _picks _layers)
  (JR.clinitChain GDNode%)
    (let ([_picked JR.null])
      (let/ec jreturn
        (let/ec jbreak (JR.forEach _picks (lambda (_picked)
                (let/ec jcontinue
            (when (JR.send _layers jm_contains_1 _picked)
                (begin
                (jreturn #t)))))))
        (jreturn #f))))

(define GDExtensionExpression_Frame%
  (class GDInstructionOperands%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDExtensionExpression_Frame")
    (field [f_groups JR.null])
    (field [f_factories JR.null])
    (field [f_iterationCount 0])
    (field [f_result 0.0])
    (field [f_returned JR.null])
    (field [f_hasReturn #f])
    (field [f_receiverDeleted #f])
    (field [f_registry JR.null])
    (field [f_extension JR.null])
    (field [f_behaviorType JR.null])
    (field [f_opacity 0])
    (field [f_outlineOpacity 0])
    (field [f_outlineWidth 0])
    (field [f_fillColor JR.null])
    (field [f_outlineColor JR.null])
    (define/public (jm_canContinue_0)
    (let ()
      (let/ec jreturn
            (when (> (JR.update! (JR.get-field f_iterationCount this) jold (JR.i32 (+ jold 1))) 1000000)
                (begin
                (raise (JR.newException "IllegalStateException" "Extension loop did not finish"))))
            (jreturn #t))))
    (define/public (jm_repetitions_1 _expression)
    (let ()
      (let/ec jreturn
            (jreturn (max 0 (JR.castIntegral 'INT (JR.send this jm_number_1 _expression)))))))
    (define/public (jm_indexedPath_1 _path)
    (let ([_start JR.null][_result JR.null][_end JR.null][_key JR.null])
      (let/ec jreturn
            (set! _start (JR.indexOf _path (char->integer #\[)))
            (when (< _start 0)
                (begin
                (jreturn _path)))
            (set! _result (StringBuilder.jnew_1 (JR.substring _path 0 _start)))
            (let/ec jbreak (let jloop () (when (>= _start 0)
                    (let/ec jcontinue
                (set! _end (JR.indexOf _path (char->integer #\]) (JR.i32 (+ _start 1))))
                (when (< _end 0)
                    (begin
                    (raise (JR.newException "IllegalArgumentException" _path))))
                (set! _key (JR.substring _path (JR.i32 (+ _start 1)) _end))
                (if (JR.contains _key "GetArgumentAsString(")
                    (begin
                    (JR.send (send _result jm_append_1 (JR.charString (char->integer #\.))) jm_append_1 (JR.send this jm_text_1 _key)))
                    (if (string? (JR.send (JR.get-field f_arguments this) jm_get_1 _key))
                    (begin
                    (JR.send (send _result jm_append_1 (JR.charString (char->integer #\.))) jm_append_1 (JR.send (JR.get-field f_arguments this) jm_get_1 _key)))
                    (begin
                    (JR.send (send _result jm_append_1 (JR.charString (char->integer #\.))) jm_append_1 (JR.castIntegral 'INT (JR.send this jm_number_1 _key))))))
                (set! _start (JR.indexOf _path (char->integer #\[) (JR.i32 (+ _end 1))))
                (JR.send _result jm_append_3 _path (JR.i32 (+ _end 1)) (if (< _start 0) (string-length _path) _start))) (jloop))))
            (jreturn (JR.send _result jm_toString_0)))))
    (define/public (jm_bind_2 _name _value)
    (let ([_layers JR.null][_factory JR.null][_layer JR.null][_group JR.null][_i JR.null])
      (let/ec jreturn
            (set! _layers (ArrayList.jnew_0))
            (when (is-a? _value (GDExtensionObjectList.jclassValue))
                (begin
                (set! _factory _value)
                (JR.send (JR.get-field f_factories this) jm_put_2 _name _factory)
                (JR.send this jm_bind_2 _name (JR.get-field f_instances _factory))
                (jreturn (void))))
            (if (is-a? _value (BasicArrayList.jclassValue))
                (begin
                (set! _group _value)
                (begin
                    (set! _i 0)
                    (let/ec jbreak (let jloop () (when (< _i (JR.send _group jm_size_0))
                        (let/ec jcontinue
                    (JR.send _layers jm_add_1 (JR.send _group jm_get_1 _i)))
                        (set! _i (JR.i32 (+ _i 1))) (jloop))))))
                (if (vector? _value)
                (begin
                (let/ec jbreak (JR.forEach _value (lambda (_layer)
                        (let/ec jcontinue
                    (when (not (JR.null? _layer))
                        (begin
                        (JR.send _layers jm_add_1 _layer))))))))
                (if (is-a? _value (GDGameLayer.jclassValue))
                (begin
                (JR.send _layers jm_add_1 _value))
                (begin
                (JR.send (JR.get-field f_arguments this) jm_put_2 _name _value)
                (jreturn (void))))))
            (JR.send (JR.get-field f_groups this) jm_put_2 _name _layers)
            (when (not (JR.send _layers jm_isEmpty_0))
                (begin
                (JR.send this jm_select_2 _name (JR.send _layers jm_get_1 0)))))))
    (define/public (jm_layers_1 _name)
    (let ()
      (let/ec jreturn
            (when (not (JR.send (JR.get-field f_groups this) jm_containsKey_1 _name))
                (begin
                (raise (JR.newException "IllegalArgumentException" (JR.concat "No object argument " _name)))))
            (jreturn (JR.send (JR.get-field f_groups this) jm_get_1 _name)))))
    (define/public (jm_snapshot_1 _name)
    (let ()
      (let/ec jreturn
            (jreturn (ArrayList.jnew_1 (JR.send this jm_layers_1 _name))))))
    (define/public (jm_select_2 _name _layer)
    (let ()
      (let/ec jreturn
            (JR.send (JR.get-field f_arguments this) jm_put_2 _name _layer))))
    (define/override (jm_collect_2 _name _list)
    (let ()
      (let/ec jreturn
            (if (JR.send (JR.get-field f_groups this) jm_containsKey_1 _name)
                (begin
                (JR.send _list jm_clear_0)
                (when (is-a? (JR.send (JR.get-field f_arguments this) jm_get_1 _name) (GDGameLayer.jclassValue))
                    (begin
                    (JR.send _list jm_add_1 (JR.send (JR.get-field f_arguments this) jm_get_1 _name)))))
                (begin
                (super jm_collect_2 _name _list))))))
    (define/override (jm_countInstances_2 _name _picked)
    (let ()
      (let/ec jreturn
            (when (JR.send (JR.get-field f_groups this) jm_containsKey_1 _name)
                (begin
                (jreturn (JR.send (JR.send (JR.get-field f_groups this) jm_get_1 _name) jm_size_0))))
            (jreturn (super jm_countInstances_2 _name _picked)))))
    (define/public (jm_childKeys_1 _source)
    (let ([_keys JR.null][_container JR.null][_i JR.null][_key JR.null])
      (let/ec jreturn
            (set! _keys (ArrayList.jnew_0))
            (set! _container (JR.send (JR.get-field f_variables this) jm_get_2 (JR.get-field f_scene this) _source))
            (if (is-a? _container Map%)
                (begin
                (let/ec jbreak (JR.forEach (JR.send _container jm_keySet_0) (lambda (_key)
                        (let/ec jcontinue
                    (JR.send _keys jm_add_1 (JR.str _key)))))))
                (when (JR.send (JR.javaClass _container) jm_isArray_0)
                (begin
                (begin
                    (set! _i 0)
                    (let/ec jbreak (let jloop () (when (< _i (Array.jm_getLength_1 _container))
                        (let/ec jcontinue
                    (JR.send _keys jm_add_1 (JR.str _i)))
                        (set! _i (JR.i32 (+ _i 1))) (jloop))))))))
            (jreturn _keys))))
    (define/public (jm_bindChild_4 _source _key _keyName _valueName)
    (let ([_container JR.null][_child JR.null])
      (let/ec jreturn
            (set! _container (JR.send (JR.get-field f_variables this) jm_get_2 (JR.get-field f_scene this) _source))
            (set! _child (if (is-a? _container Map%) (JR.send _container jm_get_1 _key) (Array.jm_get_2 _container (Integer.jm_parseInt_1 _key))))
            (when (not (= (string-length _keyName) 0))
                (begin
                (JR.send (JR.get-field f_arguments this) jm_put_2 _keyName _key)))
            (when (not (= (string-length _valueName) 0))
                (begin
                (JR.send (JR.get-field f_arguments this) jm_put_2 _valueName _child))))))
    (define/public (jm_animateClones_0)
    (let ([_source JR.null][_shadows JR.null])
      (let/ec jreturn
            (set! _source (JR.send this jm_target_1 "Object"))
            (when (JR.send _source jm_isDestroyed_0)
                (begin
                (jreturn (void))))
            (set! _shadows (JR.send (JR.get-field f_shadows (JR.get-field f_state this)) jm_get_1 _source))
            (when (JR.null? _shadows)
                (begin
                (set! _shadows (GDShadowClones.jnew_1 _source))
                (JR.send (JR.get-field f_shadows (JR.get-field f_state this)) jm_put_2 _source _shadows)))
            (JR.send _shadows jm_animate_14 (JR.get-field f_state this) (JR.send (JR.get-field f_factories this) jm_get_1 "Clone") (JR.castIntegral 'INT (JR.send this jm_number_1 "ClonesCount")) (JR.castIntegral 'INT (JR.send this jm_number_1 "FramesGap")) (JR.send this jm_number_1 "OpacityStart") (JR.send this jm_number_1 "OpacityEnd") (JR.send this jm_number_1 "ScaleEnd") (JR.equals #t (JR.send this jm_behaviorField_1 "MatchScaleX")) (JR.equals #t (JR.send this jm_behaviorField_1 "MatchScaleY")) (JR.equals #t (JR.send this jm_behaviorField_1 "MatchAngle")) (JR.equals #t (JR.send this jm_behaviorField_1 "MatchAnimation")) (JR.equals #t (JR.send this jm_behaviorField_1 "MatchAnimationFrame")) (JR.equals #t (JR.send this jm_behaviorField_1 "MatchHorizontalFlip")) (JR.equals #t (JR.send this jm_behaviorField_1 "MatchVerticalFlip"))))))
    (define/public (jm_snapPointyGrid_0)
    (let ([_width JR.null][_height JR.null][_offsetX JR.null][_offsetY JR.null][_z JR.null][_x JR.null][_y JR.null][_column JR.null][_row JR.null][_diagonal JR.null][_dx JR.null][_dy JR.null][_dz JR.null][_px JR.null][_py JR.null][_layer JR.null])
      (let/ec jreturn
            (set! _width (JR.send this jm_number_1 "CellWidth"))
            (set! _height (JR.send this jm_number_1 "CellHeight"))
            (when (or (<= _width 0.0) (<= _height 0.0))
                (begin
                (jreturn (void))))
            (set! _offsetX (JR.send this jm_number_1 "OffsetX"))
            (set! _offsetY (JR.send this jm_number_1 "OffsetY"))
            (let/ec jbreak (JR.forEach (JR.send this jm_layers_1 "Object") (lambda (_layer)
                    (let/ec jcontinue
                (set! _z (JR.fdiv (* (- (JR.toDouble (JR.send (JR.get-field f_gdObject _layer) jm_Y_0)) _offsetY) 4.0) (* 3.0 _height)))
                (set! _x (- (JR.fdiv (- (JR.toDouble (JR.send (JR.get-field f_gdObject _layer) jm_X_0)) _offsetX) _width) (* 0.5 _z)))
                (set! _y (- (- _x) _z))
                (set! _column (floor (+ _x 0.5)))
                (set! _row (floor (+ _z 0.5)))
                (set! _diagonal (floor (+ _y 0.5)))
                (set! _dx (abs (- _column _x)))
                (set! _dy (abs (- _diagonal _y)))
                (set! _dz (abs (- _row _z)))
                (if (and (> _dx _dy) (> _dx _dz))
                    (begin
                    (set! _column (- (- _diagonal) _row)))
                    (when (<= _dy _dz)
                    (begin
                    (set! _row (- (- _column) _diagonal)))))
                (set! _px (JR.castIntegral 'INT (JR.round JR.d2l (+ (* (+ _column (* _row 0.5)) _width) _offsetX))))
                (set! _py (JR.castIntegral 'INT (JR.round JR.d2l (+ (* (* _row 0.75) _height) _offsetY))))
                (JR.send _layer jm_setPosition_3 _px _py (JR.send _layer jm_getZP_0))
                (JR.send _layer jm_updateGDObject_1 0))))))))
    (define/public (jm_setNoiseFrequency_0)
    (let ([_name JR.null])
      (let/ec jreturn
            (set! _name (JR.concat (JR.concat (JR.get-field f_extension this) "/") (JR.str (JR.send (JR.get-field f_arguments this) jm_get_1 "Name"))))
            (JR.send (JR.get-field f_noiseFrequencies (JR.get-field f_state this)) jm_put_2 _name (Double.jm_parseDouble_1 (JR.str (JR.send (JR.get-field f_arguments this) jm_get_1 "Frequency")))))))
    (define/public (jm_readNoiseFrequency_0)
    (let ([_name JR.null])
      (let/ec jreturn
            (set! _name (JR.concat (JR.concat (JR.get-field f_extension this) "/") (JR.str (JR.send (JR.get-field f_arguments this) jm_get_1 "Name"))))
            (JR.set-field! f_result this (JR.send (JR.get-field f_noiseFrequencies (JR.get-field f_state this)) jm_getOrDefault_2 _name 0.0)))))
    (define/public (jm_assign_3 _path _op _source)
    (let ()
      (let/ec jreturn
            (JR.send this jm_assign_4 (JR.get-field f_scene this) (JR.send this jm_indexedPath_1 _path) _op _source))))
    (define/public (jm_assign_4 _owner _path _op _source)
    (let ([_right JR.null][_left JR.null])
      (let/ec jreturn
            (set! _right (JR.send this jm_number_1 _source))
            (when (equal? "=" _op)
                (begin
                (JR.send (JR.get-field f_variables this) jm_set_3 _owner _path _right)
                (jreturn (void))))
            (set! _left (if (JR.send (JR.get-field f_variables this) jm_has_2 _owner _path) (JR.toDouble (JR.send (JR.get-field f_variables this) jm_get_2 _owner _path)) 0))
            (let ([jswitch _op]) (let/ec jbreak (letrec (
            [jcase1 (lambda () (void)
                    (JR.send (JR.get-field f_variables this) jm_set_3 _owner _path (+ _left _right))
                    (jbreak (void)) (jcase2))]
            [jcase2 (lambda () (void)
                    (JR.send (JR.get-field f_variables this) jm_set_3 _owner _path (- _left _right))
                    (jbreak (void)) (jcase3))]
            [jcase3 (lambda () (void)
                    (JR.send (JR.get-field f_variables this) jm_set_3 _owner _path (* _left _right))
                    (jbreak (void)) (jcase4))]
            [jcase4 (lambda () (void)
                    (JR.send (JR.get-field f_variables this) jm_set_3 _owner _path (JR.fdiv _left _right))
                    (jbreak (void)) (jcase5))]
            [jcase5 (lambda () (void)
                    (raise (JR.newException "IllegalArgumentException" (JR.concat "Assignment " _op))))]) (cond
            [(or (equal? jswitch "+")) (jcase1)]
            [(or (equal? jswitch "-")) (jcase2)]
            [(or (equal? jswitch "*")) (jcase3)]
            [(or (equal? jswitch "/")) (jcase4)] [else (jcase5)])))))))
    (define/public (jm_firstStep_1 _event)
    (let ([_layer JR.null][_key JR.null])
      (let/ec jreturn
            (set! _layer (JR.send this jm_target_1 "Object"))
            (set! _key (JR.send this jm_propertyPath_2 (JR.str (JR.send (JR.get-field f_arguments this) jm_get_1 "Behavior")) (JR.concat "firstStep" _event)))
            (when (JR.send (JR.get-field f_variables this) jm_has_2 (JR.get-field f_gdObject _layer) _key)
                (begin
                (jreturn #f)))
            (JR.send (JR.get-field f_variables this) jm_set_3 (JR.get-field f_gdObject _layer) _key #t)
            (jreturn #t))))
    (define/public (jm_timerSeconds_1 _params)
    (let ()
      (let/ec jreturn
            (jreturn (JR.send (JR.get-field f_state this) jm_objectSeconds_2 (JR.send this jm_target_1 (vector-ref _params 0)) (JR.send this jm_text_1 (vector-ref _params 1)))))))
    (define/public (jm_dispatch_2 _type _parameters)
    (let ([_function JR.null][_callerSlot JR.null][_start JR.null][_args JR.null][_token JR.null][_dot JR.null][_i JR.null][_action JR.null][_getterName JR.null][_operator JR.null][_operand JR.null][_target JR.null][_value JR.null][_getter JR.null][_previous JR.null])
      (let/ec jreturn
            (set! _function (JR.send (JR.get-field f_game this) jm_extensionNode_2 (JR.concat (JR.replace _type "::" "__") "GDNode") (JR.get-field f_registry this)))
            (set! _callerSlot (and (and (and (is-a? _function GDExtensionExpression%) (= (JR.indexOf _type "::") (JR.lastIndexOf _type "::"))) (> (JR.length _parameters) (JR.length (JR.get-field f_names _function)))) (is-a? (JR.send (JR.get-field f_arguments this) jm_get_1 (vector-ref _parameters 0)) (GDGameLayer.jclassValue))))
            (set! _start (if (and (> (JR.length _parameters) 0) (or (JR.send (vector-ref _parameters 0) jm_isEmpty_0) _callerSlot)) 1 0))
            (set! _args (JR.newArray JR.null (JR.i32 (+ (JR.length _parameters) 1))))
            (begin
                (set! _i _start)
                (let/ec jbreak (let jloop () (when (< _i (JR.length _parameters))
                    (let/ec jcontinue
                (set! _token (vector-ref _parameters _i))
                (set! _dot (JR.indexOf _token (char->integer #\.)))
                (if (JR.send (JR.get-field f_factories this) jm_containsKey_1 _token)
                    (begin
                    (vector-set! _args (JR.i32 (+ (JR.i32 (- _i _start)) 1)) (JR.send (JR.get-field f_factories this) jm_get_1 _token)))
                    (if (and (> _dot 0) (is-a? (JR.send (JR.get-field f_arguments this) jm_get_1 (JR.substring _token 0 _dot)) Map%))
                    (begin
                    (vector-set! _args (JR.i32 (+ (JR.i32 (- _i _start)) 1)) (JR.send (JR.get-field f_variables this) jm_get_2 (JR.send (JR.get-field f_arguments this) jm_get_1 (JR.substring _token 0 _dot)) (JR.substring _token (JR.i32 (+ _dot 1))))))
                    (if (JR.send (JR.get-field f_arguments this) jm_containsKey_1 _token)
                    (begin
                    (vector-set! _args (JR.i32 (+ (JR.i32 (- _i _start)) 1)) (JR.send (JR.get-field f_arguments this) jm_get_1 _token)))
                    (if (and (and (is-a? _function GDExtensionExpression%) (JR.send _function jm_numericParameter_1 (JR.i32 (+ (JR.i32 (- _i _start)) 1)))) (not (= (string-length _token) 0)))
                    (begin
                    (vector-set! _args (JR.i32 (+ (JR.i32 (- _i _start)) 1)) (JR.send this jm_number_1 _token)))
                    (if (JR.contains _token "::")
                    (begin
                    (vector-set! _args (JR.i32 (+ (JR.i32 (- _i _start)) 1)) (JR.send this jm_property_1 (JR.replace _token "::this.gdUtil." "::"))))
                    (begin
                    (vector-set! _args (JR.i32 (+ (JR.i32 (- _i _start)) 1)) (JR.send this jm_text_1 _token)))))))))
                    (set! _i (JR.i32 (+ _i 1))) (jloop)))))
            (when (is-a? _function GDExtensionExpression%)
                (begin
                (set! _action _function)
                (set! _getterName (JR.send _action jm_operatorGetter_0))
                (when (and (and (not (= (string-length _getterName) 0)) (> (JR.length _args) 2)) (>= (JR.length _parameters) (JR.i32 (+ _start 2))))
                    (begin
                    (set! _operator (vector-ref _parameters _start))
                    (set! _operand (JR.send this jm_number_1 (vector-ref _parameters (JR.i32 (+ _start 1)))))
                    (set! _target (JR.i32 (- (JR.length (JR.get-field f_names _action)) 1)))
                    (JR.arraycopy _args 3 _args 1 (JR.i32 (- _target 1)))
                    (set! _value _operand)
                    (when (not (equal? "=" _operator))
                        (begin
                        (set! _getter (JR.send (JR.get-field f_game this) jm_extensionNode_2 _getterName (JR.get-field f_registry this)))
                        (JR.send _getter jm_processExtensionParams_4 _args (JR.newTypedArray #\I 0 (JR.length _args)) (JR.newTypedArray #\J 0 (JR.length _args)) (JR.newTypedArray #\F 0.0 (JR.length _args)))
                        (set! _previous (JR.toDouble (JR.send _getter jm_getReturnValue_0)))
                        (let ([jswitch _operator]) (let/ec jbreak (letrec (
                        [jcase1 (lambda () (void)
                                (set! _value (+ _previous _operand))
                                (jbreak (void)) (jcase2))]
                        [jcase2 (lambda () (void)
                                (set! _value (- _previous _operand))
                                (jbreak (void)) (jcase3))]
                        [jcase3 (lambda () (void)
                                (set! _value (* _previous _operand))
                                (jbreak (void)) (jcase4))]
                        [jcase4 (lambda () (void)
                                (set! _value (JR.fdiv _previous _operand))
                                (jbreak (void)) (jcase5))]
                        [jcase5 (lambda () (void)
                                (raise (JR.newException "IllegalArgumentException" (JR.concat "Unsupported operator " _operator))))]) (cond
                        [(or (equal? jswitch "+")) (jcase1)]
                        [(or (equal? jswitch "-")) (jcase2)]
                        [(or (equal? jswitch "*")) (jcase3)]
                        [(or (equal? jswitch "/")) (jcase4)] [else (jcase5)]))))))
                    (vector-set! _args _target _value)))))
            (JR.send _function jm_processExtensionParams_4 _args (JR.newTypedArray #\I 0 (JR.length _args)) (JR.newTypedArray #\J 0 (JR.length _args)) (JR.newTypedArray #\F 0.0 (JR.length _args)))
            (jreturn (JR.send _function jm_getReturnValue_0)))))
    (define/public (jm_condition_3 _type _inverted _parameters)
    (let ([_button JR.null][_layer JR.null][_path JR.null][_current JR.null][_numericText JR.null][_number JR.null][_source JR.null][_argument JR.null][_dx JR.null][_dy JR.null][_flag JR.null][_position JR.null][_coordinate JR.null][_property JR.null][_name JR.null][_value JR.null][_left JR.null][_instruction JR.null])
      (let/ec jreturn
            (when (JR.get-field f_receiverDeleted this)
                (begin
                (jreturn #f)))
            (when (JR.startsWith _type "PlayingCard::PlayingCard::Check")
                (begin
                (jreturn (not (eq? _inverted (JR.send this jm_checkCard_4 (JR.send this jm_target_1 (vector-ref _parameters 0)) _type (JR.str (JR.send (JR.get-field f_arguments this) jm_getOrDefault_2 (vector-ref _parameters 1) (vector-ref _parameters 1))) (vector-ref _parameters 2)))))))
            (when (equal? "GlobalVolume" _type)
                (begin
                (jreturn (not (eq? _inverted (GDInstructionOperands.jm_compare_3 (JR.send (JR.get-field f_game this) jm_masterVolume_0) (vector-ref _parameters 1) (JR.send this jm_number_1 (vector-ref _parameters 2))))))))
            (when (or (equal? "SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked" _type) (equal? "SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked" _type))
                (begin
                (jreturn (not (eq? _inverted (JR.send (JR.get-field f_state this) jm_justSwitched_2 (JR.send this jm_target_1 (vector-ref _parameters 0)) (JR.endsWith _type "BeenChecked")))))))
            (when (equal? "SpriteToggleSwitch::SpriteToggleSwitch::IsHovered" _type)
                (begin
                (set! _button (JR.send this jm_target_1 (vector-ref _parameters 0)))
                (jreturn (not (eq? _inverted (and (JR.send _button jm_isVisible_0) (JR.send (JR.get-field f_state this) jm_hovered_3 _button (JR.send (JR.get-field f_util this) jm_MouseX_0) (JR.send (JR.get-field f_util this) jm_MouseY_0))))))))
            (when (equal? "ObjectTimer" _type)
                (begin
                (jreturn (not (eq? _inverted (> (JR.send this jm_timerSeconds_1 _parameters) (JR.send this jm_number_1 (vector-ref _parameters 2))))))))
            (when (equal? "CompareObjectTimer" _type)
                (begin
                (jreturn (not (eq? _inverted (GDInstructionOperands.jm_compare_3 (JR.send this jm_timerSeconds_1 _parameters) (vector-ref _parameters 2) (JR.send this jm_number_1 (vector-ref _parameters 3))))))))
            (let ([jswitch _type]) (let/ec jbreak (letrec (
            [jcase1 (lambda () (void)
                    (jreturn (not (eq? _inverted (GDInstructionOperands.jm_compare_3 (JR.send this jm_numericVariable_2 (JR.get-field f_game this) (JR.send this jm_indexedPath_1 (vector-ref _parameters 0))) (vector-ref _parameters 1) (JR.send this jm_number_1 (vector-ref _parameters 2)))))) (jcase2))]
            [jcase2 (lambda () (void)
                (void) (jcase3))]
            [jcase3 (lambda () (void)
                    (jreturn (not (eq? _inverted (GDInstructionOperands.jm_compare_3 (JR.send this jm_number_1 (vector-ref _parameters 0)) (vector-ref _parameters 1) (JR.send this jm_number_1 (vector-ref _parameters 2)))))) (jcase4))]
            [jcase4 (lambda () (void)
                    (jreturn (not (eq? _inverted (JR.send (JR.get-field f_state this) jm_enabled_2 (JR.send this jm_target_1 (vector-ref _parameters 0)) (JR.str (JR.send (JR.get-field f_arguments this) jm_getOrDefault_2 (vector-ref _parameters 1) (vector-ref _parameters 1))))))) (jcase5))]
            [jcase5 (lambda () (void)
                (void) (jcase6))]
            [jcase6 (lambda () (void)
                    (jreturn (not (eq? _inverted (GDInstructionOperands.jm_compare_3 (JR.send (JR.get-field f_eventForces (JR.get-field f_state this)) jm_speed_1 (JR.send this jm_target_1 (vector-ref _parameters 0))) (vector-ref _parameters 1) (JR.send this jm_number_1 (vector-ref _parameters 2)))))) (jcase7))]
            [jcase7 (lambda () (void)
                    (jreturn (not (eq? _inverted (JR.send (JR.get-field f_state this) jm_pointerDown_0)))) (jcase8))]
            [jcase8 (lambda () (void)
                    (jreturn (not (eq? _inverted (JR.send (JR.get-field f_state this) jm_hovered_3 (JR.send this jm_target_1 (vector-ref _parameters 0)) (JR.send (JR.get-field f_util this) jm_MouseX_0) (JR.send (JR.get-field f_util this) jm_MouseY_0))))) (jcase9))]
            [jcase9 (lambda () (void)
                (void) (jcase10))]
            [jcase10 (lambda () (void)
                    (jreturn (not (eq? _inverted (GDInstructionOperands.jm_compare_3 (JR.send (JR.send (JR.send this jm_target_1 (vector-ref _parameters 0)) jm_Text_0) jm_compareTo_1 (JR.send this jm_text_1 (vector-ref _parameters 2))) (vector-ref _parameters 1) 0)))) (jcase11))]
            [jcase11 (lambda () (void)
                    (set! _layer (JR.send this jm_target_1 (vector-ref _parameters 0)))
                    (set! _path (JR.send this jm_indexedPath_1 (vector-ref _parameters 1)))
                    (set! _current (if (JR.send (JR.get-field f_variables this) jm_has_2 (JR.get-field f_gdObject _layer) _path) (JR.send (JR.get-field f_variables this) jm_get_2 (JR.get-field f_gdObject _layer) _path) 0))
                    (set! _numericText (JR.send (JR.str _current) jm_trim_0))
                    (set! _number (if (= (string-length _numericText) 0) 0 (Double.jm_parseDouble_1 _numericText)))
                    (jreturn (not (eq? _inverted (GDInstructionOperands.jm_compare_3 _number (vector-ref _parameters 2) (JR.send this jm_number_1 (vector-ref _parameters 3)))))) (jcase12))]
            [jcase12 (lambda () (void)
                    (when (JR.send (JR.get-field f_arguments this) jm_containsKey_1 (vector-ref _parameters 0))
                        (begin
                        (jreturn (not (eq? _inverted (JR.send (JR.get-field f_variables this) jm_has_2 (JR.send (JR.get-field f_arguments this) jm_get_1 (vector-ref _parameters 0)) (JR.send this jm_text_1 (vector-ref _parameters 1))))))))
                    (jbreak (void)) (jcase13))]
            [jcase13 (lambda () (void)
                    (when (JR.send (vector-ref _parameters 0) jm_contains_1 "[")
                        (begin
                        (jreturn (not (eq? _inverted (eq? (JR.equals #t (JR.send (JR.get-field f_variables this) jm_get_2 (JR.get-field f_scene this) (JR.send this jm_indexedPath_1 (vector-ref _parameters 0)))) (JR.send this jm_truth_1 (vector-ref _parameters 1))))))))
                    (when (JR.send (JR.get-field f_arguments this) jm_containsKey_1 (vector-ref _parameters 0))
                        (begin
                        (jreturn (not (eq? _inverted (eq? (JR.send this jm_truth_1 (JR.str (JR.send (JR.get-field f_arguments this) jm_get_1 (vector-ref _parameters 0)))) (JR.send this jm_truth_1 (vector-ref _parameters 1))))))))
                    (when (JR.send this jm_hasBehaviorField_1 (vector-ref _parameters 0))
                        (begin
                        (jreturn (not (eq? _inverted (eq? (JR.equals #t (JR.send this jm_behaviorField_1 (vector-ref _parameters 0))) (JR.send this jm_truth_1 (vector-ref _parameters 1))))))))
                    (jbreak (void)) (jcase14))]
            [jcase14 (lambda () (void)
                    (when (or (JR.send (JR.get-field f_arguments this) jm_containsKey_1 (vector-ref _parameters 0)) (JR.send this jm_hasBehaviorField_1 (vector-ref _parameters 0)))
                        (begin
                        (set! _source (if (JR.send (JR.get-field f_arguments this) jm_containsKey_1 (vector-ref _parameters 0)) (JR.send (JR.get-field f_arguments this) jm_get_1 (vector-ref _parameters 0)) (JR.send this jm_behaviorField_1 (vector-ref _parameters 0))))
                        (jreturn (not (eq? _inverted (GDInstructionOperands.jm_compare_3 (JR.send (JR.str _source) jm_compareTo_1 (JR.send this jm_text_1 (vector-ref _parameters 2))) (vector-ref _parameters 1) 0))))))
                    (jbreak (void)) (jcase15))]
            [jcase15 (lambda () (void)
                    (set! _argument (JR.str (JR.send (JR.get-field f_arguments this) jm_getOrDefault_2 (JR.send this jm_text_1 (vector-ref _parameters 0)) "")))
                    (jreturn (not (eq? _inverted (GDInstructionOperands.jm_compare_3 (JR.compareTo _argument (JR.send this jm_text_1 (vector-ref _parameters 2))) (vector-ref _parameters 1) 0)))) (jcase16))]
            [jcase16 (lambda () (void)
                    (jreturn (not (eq? _inverted (GDInstructionOperands.jm_compare_3 (JR.get-field f_opacity (JR.get-field f_gdObject (JR.send this jm_target_1 (vector-ref _parameters 0)))) (vector-ref _parameters 1) (JR.send this jm_number_1 (vector-ref _parameters 2)))))) (jcase17))]
            [jcase17 (lambda () (void)
                    (jreturn (not (eq? _inverted (eq? (JR.equals #t (JR.send (JR.get-field f_variables this) jm_get_2 (JR.get-field f_scene this) (vector-ref _parameters 0))) (JR.send this jm_truth_1 (vector-ref _parameters 1)))))) (jcase18))]
            [jcase18 (lambda () (void)
                    (jreturn (not (eq? _inverted (JR.get-field f_sceneStarted (JR.get-field f_state this))))) (jcase19))]
            [jcase19 (lambda () (void)
                    (jreturn (not (eq? _inverted (JR.send (JR.get-field f_state this) jm_held_1 (JR.send this jm_text_1 (vector-ref _parameters 1)))))) (jcase20))]
            [jcase20 (lambda () (void)
                    (jreturn (not (eq? _inverted (JR.send (JR.get-field f_state this) jm_justReleased_1 (JR.send this jm_text_1 (vector-ref _parameters 1)))))) (jcase21))]
            [jcase21 (lambda () (void)
                    (jreturn (not (eq? _inverted (JR.send this jm_collides_2 (vector-ref _parameters 0) (vector-ref _parameters 1))))) (jcase22))]
            [jcase22 (lambda () (void)
                (void) (jcase23))]
            [jcase23 (lambda () (void)
                    (jreturn (not (eq? _inverted (< (JR.get-field f_scaleY (JR.get-field f_gdObject (JR.send this jm_target_1 (vector-ref _parameters 0)))) 0)))) (jcase24))]
            [jcase24 (lambda () (void)
                (void) (jcase25))]
            [jcase25 (lambda () (void)
                    (jreturn (not (eq? _inverted (< (JR.get-field f_scaleX (JR.get-field f_gdObject (JR.send this jm_target_1 (vector-ref _parameters 0)))) 0)))) (jcase26))]
            [jcase26 (lambda () (void)
                    (set! _dx (- (JR.send this jm_number_1 (JR.concat (vector-ref _parameters 0) ".CenterX()")) (JR.send this jm_number_1 (JR.concat (vector-ref _parameters 1) ".CenterX()"))))
                    (set! _dy (- (JR.send this jm_number_1 (JR.concat (vector-ref _parameters 0) ".CenterY()")) (JR.send this jm_number_1 (JR.concat (vector-ref _parameters 1) ".CenterY()"))))
                    (jreturn (not (eq? _inverted (<= (hypot _dx _dy) (JR.send this jm_number_1 (vector-ref _parameters 2)))))) (jcase27))]
            [jcase27 (lambda () (void)
                    (set! _flag (JR.send (JR.get-field f_variables this) jm_get_2 (JR.get-field f_gdObject (JR.send this jm_target_1 (vector-ref _parameters 0))) (vector-ref _parameters 1)))
                    (jreturn (not (eq? _inverted (eq? (JR.equals #t _flag) (JR.send this jm_truth_1 (vector-ref _parameters 2)))))) (jcase28))]
            [jcase28 (lambda () (void)
                (void) (jcase29))]
            [jcase29 (lambda () (void)
                    (set! _position (JR.send this jm_number_1 (JR.concat (JR.concat (JR.concat (vector-ref _parameters 0) ".") (JR.substring _type 3)) "()")))
                    (jreturn (not (eq? _inverted (GDInstructionOperands.jm_compare_3 _position (vector-ref _parameters 1) (JR.send this jm_number_1 (vector-ref _parameters 2)))))) (jcase30))]
            [jcase30 (lambda () (void)
                (void) (jcase31))]
            [jcase31 (lambda () (void)
                (void) (jcase32))]
            [jcase32 (lambda () (void)
                (void) (jcase33))]
            [jcase33 (lambda () (void)
                (void) (jcase34))]
            [jcase34 (lambda () (void)
                (void) (jcase35))]
            [jcase35 (lambda () (void)
                    (jreturn (not (eq? _inverted (GDInstructionOperands.jm_compare_3 (GDInstructionOperands.jm_property_2 (JR.get-field f_gdObject (JR.send this jm_target_1 (vector-ref _parameters 0))) _type) (vector-ref _parameters 1) (JR.send this jm_number_1 (vector-ref _parameters 2)))))) (jcase36))]
            [jcase36 (lambda () (void)
                    (jreturn (not (eq? _inverted (GDInstructionOperands.jm_compare_3 (JR.send (JR.send this jm_layers_1 (vector-ref _parameters 0)) jm_size_0) (vector-ref _parameters 1) (JR.send this jm_number_1 (vector-ref _parameters 2)))))) (jcase37))]
            [jcase37 (lambda () (void)
                    (jreturn (not (eq? _inverted (JR.send (JR.get-field f_platforms (JR.get-field f_instructions (JR.get-field f_scene this))) jm_moving_1 (JR.send this jm_target_1 (vector-ref _parameters 0)))))) (jcase38))]
            [jcase38 (lambda () (void)
                    (jreturn (not (eq? _inverted (JR.send (JR.get-field f_platforms (JR.get-field f_state this)) jm_canJump_1 (JR.send this jm_target_1 (vector-ref _parameters 0)))))) (jcase39))]
            [jcase39 (lambda () (void)
                    (jreturn (not (eq? _inverted (JR.send (JR.get-field f_platforms (JR.get-field f_state this)) jm_jumping_1 (JR.send this jm_target_1 (vector-ref _parameters 0)))))) (jcase40))]
            [jcase40 (lambda () (void)
                    (jreturn (not (eq? _inverted (JR.send this jm_truth_1 (JR.str (JR.send (JR.get-field f_arguments this) jm_get_1 (GDInstructionOperands.jm_unquote_1 (vector-ref _parameters 0)))))))) (jcase41))]
            [jcase41 (lambda () (void)
                    (jbreak (void)))]) (cond
            [(or (equal? jswitch "VarGlobal")) (jcase1)]
            [(or (equal? jswitch "NumberVariable")) (jcase2)]
            [(or (equal? jswitch "BuiltinCommonInstructions::CompareNumbers")) (jcase3)]
            [(or (equal? jswitch "BehaviorActivated")) (jcase4)]
            [(or (equal? jswitch "Speed")) (jcase5)]
            [(or (equal? jswitch "Vitesse")) (jcase6)]
            [(or (equal? jswitch "MouseButtonPressed")) (jcase7)]
            [(or (equal? jswitch "IsCursorOnObject")) (jcase8)]
            [(or (equal? jswitch "CompareObjectText")) (jcase9)]
            [(or (equal? jswitch "TextObject::String")) (jcase10)]
            [(or (equal? jswitch "VarObjet")) (jcase11)]
            [(or (equal? jswitch "VariableChildExists2")) (jcase12)]
            [(or (equal? jswitch "BooleanVariable")) (jcase13)]
            [(or (equal? jswitch "StringVariable")) (jcase14)]
            [(or (equal? jswitch "CompareArgumentAsString")) (jcase15)]
            [(or (equal? jswitch "TiledSpriteObject::Opacity")) (jcase16)]
            [(or (equal? jswitch "SceneVariableAsBoolean")) (jcase17)]
            [(or (equal? jswitch "DepartScene")) (jcase18)]
            [(or (equal? jswitch "KeyFromTextPressed")) (jcase19)]
            [(or (equal? jswitch "KeyFromTextReleased")) (jcase20)]
            [(or (equal? jswitch "CollisionNP")) (jcase21)]
            [(or (equal? jswitch "FlippableCapability::FlippableBehavior::FlippedY")) (jcase22)]
            [(or (equal? jswitch "FlippedY")) (jcase23)]
            [(or (equal? jswitch "FlippableCapability::FlippableBehavior::FlippedX")) (jcase24)]
            [(or (equal? jswitch "FlippedX")) (jcase25)]
            [(or (equal? jswitch "Distance")) (jcase26)]
            [(or (equal? jswitch "ObjectVariableAsBoolean")) (jcase27)]
            [(or (equal? jswitch "PosX")) (jcase28)]
            [(or (equal? jswitch "PosY")) (jcase29)]
            [(or (equal? jswitch "BoundingBoxCenterX")) (jcase30)]
            [(or (equal? jswitch "BoundingBoxLeft")) (jcase31)]
            [(or (equal? jswitch "BoundingBoxRight")) (jcase32)]
            [(or (equal? jswitch "BoundingBoxCenterY")) (jcase33)]
            [(or (equal? jswitch "BoundingBoxTop")) (jcase34)]
            [(or (equal? jswitch "BoundingBoxBottom")) (jcase35)]
            [(or (equal? jswitch "PickedInstancesCount")) (jcase36)]
            [(or (equal? jswitch "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle")) (jcase37)]
            [(or (equal? jswitch "PlatformBehavior::CanJump")) (jcase38)]
            [(or (equal? jswitch "PlatformBehavior::IsJumping")) (jcase39)]
            [(or (equal? jswitch "GetArgumentAsBoolean")) (jcase40)] [else (jcase41)]))))
            (when (equal? _type "LayerVisible")
                (begin
                (set! _layer (JR.send this jm_target_1 "Object"))
                (jreturn (not (eq? _inverted (and (JR.send _layer jm_isVisible_0) (JR.equals (JR.get-field f_gdLayerName (JR.get-field f_gdObject _layer)) (JR.send this jm_text_1 (vector-ref _parameters 1)))))))))
            (when (equal? _type "Visible")
                (begin
                (jreturn (not (eq? _inverted (JR.send (JR.send this jm_target_1 (vector-ref _parameters 0)) jm_isVisible_0))))))
            (when (or (equal? _type "SourisX") (equal? _type "SourisY"))
                (begin
                (set! _layer (JR.send this jm_text_1 (vector-ref _parameters 3)))
                (set! _coordinate (JR.toDouble (if (equal? _type "SourisX") (JR.i32 (+ (JR.send (JR.get-field f_util this) jm_MouseX_0) (JR.send (JR.get-field f_state this) jm_cameraLeft_1 _layer))) (JR.i32 (+ (JR.send (JR.get-field f_util this) jm_MouseY_0) (JR.send (JR.get-field f_state this) jm_cameraTop_1 _layer))))))
                (jreturn (not (eq? _inverted (GDInstructionOperands.jm_compare_3 _coordinate (vector-ref _parameters 1) (JR.send this jm_number_1 (vector-ref _parameters 2))))))))
            (when (equal? _type "SourisBouton")
                (begin
                (jreturn (not (eq? _inverted (JR.get-field f_touchStarted (JR.get-field f_state this)))))))
            (when (equal? _type "Egal")
                (begin
                (jreturn (not (eq? _inverted (GDInstructionOperands.jm_compare_3 (JR.send this jm_number_1 (vector-ref _parameters 0)) (vector-ref _parameters 1) (JR.send this jm_number_1 (vector-ref _parameters 2))))))))
            (set! _property (JR.lastIndexOf _type "::Property"))
            (when (> _property 0)
                (begin
                (set! _name (JR.send this jm_propertyPath_2 (JR.str (JR.send (JR.get-field f_arguments this) jm_get_1 (vector-ref _parameters 1))) (JR.substring _type (JR.i32 (+ _property 10)))))
                (set! _value (JR.send (JR.get-field f_variables this) jm_get_2 (JR.get-field f_gdObject (JR.send this jm_target_1 (vector-ref _parameters 0))) _name))
                (when (= (JR.length _parameters) 2)
                    (begin
                    (jreturn (not (eq? _inverted (JR.equals #t _value))))))
                (when (string? _value)
                    (begin
                    (jreturn (not (eq? _inverted (GDInstructionOperands.jm_compare_3 (JR.compareTo _value (JR.send this jm_text_1 (vector-ref _parameters 3))) (vector-ref _parameters 2) 0))))))
                (jreturn (not (eq? _inverted (GDInstructionOperands.jm_compare_3 (JR.toDouble _value) (vector-ref _parameters 2) (JR.send this jm_number_1 (vector-ref _parameters 3))))))))
            (when (JR.startsWith _type (JR.concat (JR.get-field f_extension this) "::"))
                (begin
                (jreturn (not (eq? _inverted (JR.equals #t (JR.send this jm_dispatch_2 _type _parameters)))))))
            (when (equal? "VarScene" _type)
                (begin
                (when (JR.send (vector-ref _parameters 0) jm_endsWith_1 "]")
                    (begin
                    (jreturn (not (eq? _inverted (GDInstructionOperands.jm_compare_3 (JR.send this jm_number_1 (vector-ref _parameters 0)) (vector-ref _parameters 1) (JR.send this jm_number_1 (vector-ref _parameters 2))))))))
                (set! _path (JR.send this jm_indexedPath_1 (vector-ref _parameters 0)))
                (set! _left (if (JR.send (JR.get-field f_variables this) jm_has_2 (JR.get-field f_scene this) _path) (JR.send (JR.get-field f_variables this) jm_get_2 (JR.get-field f_scene this) _path) 0))
                (jreturn (not (eq? _inverted (GDInstructionOperands.jm_compare_3 (JR.toDouble _left) (vector-ref _parameters 1) (JR.send this jm_number_1 (vector-ref _parameters 2))))))))
            (when (equal? "Angle" _type)
                (begin
                (set! _layer (JR.send (JR.get-field f_arguments this) jm_get_1 (vector-ref _parameters 0)))
                (jreturn (not (eq? _inverted (GDInstructionOperands.jm_compare_3 (JR.send (JR.get-field f_gdObject _layer) jm_Angle_0) (vector-ref _parameters 1) (JR.send this jm_number_1 (vector-ref _parameters 2))))))))
            (set! _instruction (GDInstruction.jnew_6 (JR.get-field f_scene this) (JR.get-field f_game this) (JR.newArray JR.null 0) _type _inverted _parameters))
            (JR.send (JR.get-field f_arguments _instruction) jm_putAll_1 (JR.get-field f_arguments this))
            (jreturn (JR.send _instruction jm_execute_0)))))
    (define/public (jm_truth_1 _value)
    (let ()
      (let/ec jreturn
            (jreturn (or (or (JR.equalsIgnoreCase "true" _value) (JR.equalsIgnoreCase "yes" _value)) (equal? "1" _value))))))
    (define/public (jm_overlap_2 _a _b)
    (let ()
      (let/ec jreturn
            (jreturn (and (and (and (and (not (eq? _a _b)) (< (JR.send (JR.get-field f_gdObject _a) jm_X_0) (JR.send (JR.get-field f_gdObject _b) jm_X2_0))) (> (JR.send (JR.get-field f_gdObject _a) jm_X2_0) (JR.send (JR.get-field f_gdObject _b) jm_X_0))) (< (JR.send (JR.get-field f_gdObject _a) jm_Y_0) (JR.send (JR.get-field f_gdObject _b) jm_Y2_0))) (> (JR.send (JR.get-field f_gdObject _a) jm_Y2_0) (JR.send (JR.get-field f_gdObject _b) jm_Y_0)))))))
    (define/public (jm_collides_2 _first _second)
    (let ([_a JR.null][_b JR.null])
      (let/ec jreturn
            (when (not (JR.send (JR.get-field f_arguments this) jm_containsKey_1 _first))
                (begin
                (jreturn #f)))
            (set! _a (JR.send this jm_target_1 _first))
            (let/ec jbreak (JR.forEach (JR.send this jm_layers_1 _second) (lambda (_b)
                    (let/ec jcontinue
                (when (JR.send this jm_overlap_2 _a _b)
                    (begin
                    (jreturn #t)))))))
            (jreturn #f))))
    (define/public (jm_separate_2 _a _b)
    (let ([_left JR.null][_right JR.null][_top JR.null][_bottom JR.null][_dx JR.null][_dy JR.null][_horizontal JR.null])
      (let/ec jreturn
            (when (not (JR.send this jm_overlap_2 _a _b))
                (begin
                (jreturn (void))))
            (set! _left (JR.i32 (- (JR.send (JR.get-field f_gdObject _b) jm_X_0) (JR.send (JR.get-field f_gdObject _a) jm_X2_0))))
            (set! _right (JR.i32 (- (JR.send (JR.get-field f_gdObject _b) jm_X2_0) (JR.send (JR.get-field f_gdObject _a) jm_X_0))))
            (set! _top (JR.i32 (- (JR.send (JR.get-field f_gdObject _b) jm_Y_0) (JR.send (JR.get-field f_gdObject _a) jm_Y2_0))))
            (set! _bottom (JR.i32 (- (JR.send (JR.get-field f_gdObject _b) jm_Y2_0) (JR.send (JR.get-field f_gdObject _a) jm_Y_0))))
            (set! _dx (if (< (JR.i32 (abs _left)) (JR.i32 (abs _right))) _left _right))
            (set! _dy (if (< (JR.i32 (abs _top)) (JR.i32 (abs _bottom))) _top _bottom))
            (set! _horizontal (< (JR.i32 (abs _dx)) (JR.i32 (abs _dy))))
            (JR.send _a jm_setPosition_3 (JR.i32 (+ (JR.send (JR.get-field f_gdObject _a) jm_X_0) (if _horizontal _dx 0))) (JR.i32 (+ (JR.send (JR.get-field f_gdObject _a) jm_Y_0) (if _horizontal 0 _dy))) (JR.send _a jm_getZP_0))
            (JR.send _a jm_updateGDObject_1 0))))
    (define/public (jm_target_1 _name)
    (let ([_value JR.null])
      (let/ec jreturn
            (set! _value (JR.send (JR.get-field f_arguments this) jm_get_1 _name))
            (when (not (is-a? _value (GDGameLayer.jclassValue)))
                (begin
                (raise (JR.newException "IllegalArgumentException" (JR.concat "Missing object " _name)))))
            (jreturn _value))))
    (define/public (jm_propertyPath_2 _behavior _property)
    (let ()
      (let/ec jreturn
            (jreturn (JR.concat (JR.concat (JR.concat "__behavior." _behavior) ".") _property)))))
    (define/public (jm_defaultValue_3 _key _type _value)
    (let ([_path JR.null][_owner JR.null][_initial JR.null])
      (let/ec jreturn
            (set! _path (JR.send this jm_propertyPath_2 (JR.str (JR.send (JR.get-field f_arguments this) jm_get_1 "Behavior")) _key))
            (set! _owner (JR.send this jm_target_1 "Object"))
            (when (not (JR.send (JR.get-field f_variables this) jm_has_2 (JR.get-field f_gdObject _owner) _path))
                (begin
                (set! _initial JR.null)
                (if (equal? _type "Number")
                    (begin
                    (set! _initial (if (= (string-length _value) 0) 0.0 (Double.jm_parseDouble_1 (JR.replace _value (char->integer #\,) (char->integer #\.))))))
                    (if (equal? _type "Boolean")
                    (begin
                    (set! _initial (Boolean.jm_valueOf_1 _value)))
                    (begin
                    (set! _initial _value))))
                (JR.send (JR.get-field f_variables this) jm_set_3 (JR.get-field f_gdObject _owner) _path _initial))))))
    (define/public (jm_fieldPath_1 _key)
    (let ()
      (let/ec jreturn
            (jreturn (JR.send this jm_propertyPath_2 (JR.str (JR.send (JR.get-field f_arguments this) jm_get_1 "Behavior")) _key)))))
    (define/public (jm_hasBehaviorField_1 _key)
    (let ()
      (let/ec jreturn
            (jreturn (and (and (JR.send (JR.get-field f_arguments this) jm_containsKey_1 "Behavior") (is-a? (JR.send (JR.get-field f_arguments this) jm_get_1 "Object") (GDGameLayer.jclassValue))) (JR.send (JR.get-field f_variables this) jm_has_2 (JR.get-field f_gdObject (JR.send this jm_target_1 "Object")) (JR.send this jm_fieldPath_1 _key)))))))
    (define/public (jm_behaviorField_1 _key)
    (let ()
      (let/ec jreturn
            (jreturn (JR.send (JR.get-field f_variables this) jm_get_2 (JR.get-field f_gdObject (JR.send this jm_target_1 "Object")) (JR.send this jm_fieldPath_1 _key))))))
    (define/override (jm_text_1 _value)
    (let ([_expression JR.null][_field JR.null][_dot JR.null][_separator JR.null])
      (let/ec jreturn
            (set! _expression (JR.trim _value))
            (when (and (not (JR.send (JR.get-field f_arguments this) jm_containsKey_1 _expression)) (JR.send this jm_hasBehaviorField_1 _expression))
                (begin
                (set! _field (JR.send this jm_behaviorField_1 _expression))
                (when (string? _field)
                    (begin
                    (jreturn _field)))))
            (set! _dot (JR.indexOf _expression (char->integer #\.)))
            (set! _separator (JR.indexOf _expression "::"))
            (when (and (and (and (and (and (and (> _dot 0) (> _separator _dot)) (JR.endsWith _expression "()")) (= (JR.indexOf _expression (char->integer #\()) (JR.i32 (- (string-length _expression) 2)))) (is-a? (JR.send (JR.get-field f_arguments this) jm_get_1 (JR.substring _expression 0 _dot)) (GDGameLayer.jclassValue))) (< (JR.indexOf _expression 32) 0)) (< (JR.indexOf _expression (char->integer #\+)) 0))
                (begin
                (jreturn (JR.str (JR.send this jm_property_1 (JR.replace _expression "::this.gdUtil." "::"))))))
            (jreturn (super jm_text_1 _value)))))
    (define/public (jm_property_1 _expression)
    (let ([_dot JR.null][_marker JR.null][_name JR.null][_behavior JR.null][_owner JR.null][_member JR.null][_type JR.null][_node JR.null])
      (let/ec jreturn
            (set! _dot (JR.indexOf _expression (char->integer #\.)))
            (set! _marker (JR.indexOf _expression "::"))
            (set! _name (JR.substring _expression (JR.i32 (+ _dot 1)) _marker))
            (set! _behavior (JR.str (JR.send (JR.get-field f_arguments this) jm_getOrDefault_2 _name _name)))
            (set! _owner (JR.send this jm_target_1 (JR.substring _expression 0 _dot)))
            (set! _member (JR.substring _expression (JR.i32 (+ _marker 2)) (JR.i32 (- (string-length _expression) 2))))
            (when (or (equal? "PlayingCard" _behavior) (and (equal? "Behavior" _name) (equal? "PlayingCard" (JR.get-field f_behaviorType this))))
                (begin
                (when (or (or (equal? "Value" _member) (equal? "SuiteId" _member)) (equal? "Id" _member))
                    (begin
                    (jreturn (GDInstructionOperands.jm_cardNumber_2 (JR.send this jm_cardId_2 _owner _behavior) _member))))))
            (when (equal? _member "MaxSpeed")
                (begin
                (jreturn (JR.send (JR.get-field f_platforms (JR.get-field f_state this)) jm_maximumSpeed_1 _owner))))
            (when (JR.startsWith _member "Property")
                (begin
                (jreturn (JR.send (JR.get-field f_variables this) jm_get_2 (JR.get-field f_gdObject _owner) (JR.send this jm_propertyPath_2 _behavior (JR.substring _member 8))))))
            (set! _type (if (and (equal? "Behavior" _name) (not (= (string-length (JR.get-field f_behaviorType this)) 0))) (JR.get-field f_behaviorType this) _behavior))
            (set! _node (JR.send (JR.get-field f_game this) jm_extensionNode_2 (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat (JR.get-field f_extension this) "__") _type) "__") _member) "GDNode") (JR.get-field f_registry this)))
            (JR.send _node jm_processExtensionParams_4 (vector this _owner _behavior) (JR.newTypedArray #\I 0 3) (JR.newTypedArray #\J 0 3) (JR.newTypedArray #\F 0.0 3))
            (jreturn (JR.send _node jm_getReturnValue_0)))))
    (define/override (jm_number_1 _source)
    (let ([_expression JR.null][_args JR.null][_split JR.null][_dot JR.null])
      (let/ec jreturn
            (set! _expression (JR.replace (JR.replace (JR.trim _source) "::this.gdUtil." "::") "this.gdUtil." ""))
            (when (JR.startsWith _expression "PlayingCard::")
                (begin
                (jreturn (super jm_number_1 _expression))))
            (when (and (JR.send this jm_hasBehaviorField_1 _expression) (real? (JR.send this jm_behaviorField_1 _expression)))
                (begin
                (jreturn (JR.toDouble (JR.send this jm_behaviorField_1 _expression)))))
            (when (JR.startsWith _expression "Inventories[")
                (begin
                (jreturn (super jm_number_1 (JR.send this jm_structurePath_1 _expression)))))
            (when (and (JR.startsWith _expression "round(") (JR.endsWith _expression ")"))
                (begin
                (jreturn (JR.round JR.d2l (JR.send this jm_number_1 (JR.substring _expression 6 (JR.i32 (- (string-length _expression) 1))))))))
            (when (and (JR.startsWith _expression "RandomFloatInRange(") (JR.endsWith _expression ")"))
                (begin
                (set! _args (JR.substring _expression 19 (JR.i32 (- (string-length _expression) 1))))
                (set! _split (GDInstructionOperands.jm_operator_2 _args ","))
                (jreturn (JR.send (JR.get-field f_util this) jm_RandomFloatInRange_2 (JR.send this jm_number_1 (JR.substring _args 0 _split)) (JR.send this jm_number_1 (JR.substring _args (JR.i32 (+ _split 1))))))))
            (when (and (JR.startsWith _expression "max(") (JR.endsWith _expression ")"))
                (begin
                (set! _args (JR.substring _expression 4 (JR.i32 (- (string-length _expression) 1))))
                (set! _split (GDInstructionOperands.jm_operator_2 _args ","))
                (jreturn (max (JR.send this jm_number_1 (JR.substring _args 0 _split)) (JR.send this jm_number_1 (JR.substring _args (JR.i32 (+ _split 1))))))))
            (set! _dot (JR.indexOf _expression (char->integer #\.)))
            (when (and (and (and (and (and (and (and (and (> _dot 0) (> (JR.indexOf _expression "::") _dot)) (is-a? (JR.send (JR.get-field f_arguments this) jm_get_1 (JR.substring _expression 0 _dot)) (GDGameLayer.jclassValue))) (JR.endsWith _expression "()")) (= (JR.indexOf _expression (char->integer #\()) (JR.i32 (- (string-length _expression) 2)))) (< (JR.indexOf _expression (char->integer #\*)) 0)) (< (JR.indexOf _expression (char->integer #\/)) 0)) (< (JR.indexOf _expression (char->integer #\+)) 0)) (< (JR.indexOf _expression (char->integer #\-)) 0))
                (begin
                (jreturn (JR.toDouble (JR.send this jm_property_1 _expression)))))
            (jreturn (super jm_number_1 _expression)))))
    (define/public (jm_paintColor_3 _drawing _color _alpha)
    (let ([_first JR.null][_last JR.null][_rgb JR.null])
      (let/ec jreturn
            (set! _first (JR.indexOf _color (char->integer #\;)))
            (set! _last (JR.lastIndexOf _color (char->integer #\;)))
            (set! _rgb (JR.i32 (+ (JR.i32 (+ (JR.i32 (* (Integer.jm_parseInt_1 (JR.substring _color 0 _first)) 65536)) (JR.i32 (* (Integer.jm_parseInt_1 (JR.substring _color (JR.i32 (+ _first 1)) _last)) 256)))) (Integer.jm_parseInt_1 (JR.substring _color (JR.i32 (+ _last 1)))))))
            (JR.send _drawing jm_addFillColor_1 (JR.send (BasicColorFactory.jm_getInstance_0) jm_createInstanceA_2 (JR.i32 (arithmetic-shift _alpha (bitwise-and 24 31))) _rgb)))))
    (define/public (jm_draw_2 _kind _args)
    (let ([_drawing JR.null][_x JR.null][_y JR.null][_right JR.null][_bottom JR.null][_border JR.null][_cx JR.null][_cy JR.null][_radius JR.null][_chord JR.null][_row JR.null])
      (let/ec jreturn
            (set! _drawing (JR.get-field f_primitiveDrawing (JR.send this jm_target_1 (vector-ref _args 0))))
            (let ([jswitch _kind]) (let/ec jbreak (letrec (
            [jcase1 (lambda () (void)
                    (JR.set-field! f_opacity this (JR.castIntegral 'INT (JR.send this jm_number_1 (vector-ref _args 2))))
                    (jreturn (void)) (jcase2))]
            [jcase2 (lambda () (void)
                    (JR.set-field! f_outlineOpacity this (JR.castIntegral 'INT (JR.send this jm_number_1 (vector-ref _args 2))))
                    (jreturn (void)) (jcase3))]
            [jcase3 (lambda () (void)
                    (JR.set-field! f_outlineWidth this (JR.castIntegral 'INT (JR.send this jm_number_1 (vector-ref _args 2))))
                    (jreturn (void)) (jcase4))]
            [jcase4 (lambda () (void)
                    (JR.set-field! f_fillColor this (JR.send this jm_color_1 (vector-ref _args 1)))
                    (jreturn (void)) (jcase5))]
            [jcase5 (lambda () (void)
                    (JR.set-field! f_outlineColor this (JR.send this jm_color_1 (vector-ref _args 1)))
                    (jreturn (void)) (jcase6))]
            [jcase6 (lambda () (void)
                    (set! _x (JR.castIntegral 'INT (JR.send this jm_number_1 (vector-ref _args 1))))
                    (set! _y (JR.castIntegral 'INT (JR.send this jm_number_1 (vector-ref _args 2))))
                    (set! _right (JR.castIntegral 'INT (JR.send this jm_number_1 (vector-ref _args 3))))
                    (set! _bottom (JR.castIntegral 'INT (JR.send this jm_number_1 (vector-ref _args 4))))
                    (set! _border (JR.get-field f_outlineWidth this))
                    (when (> _border 0)
                        (begin
                        (JR.send this jm_paintColor_3 _drawing (JR.get-field f_outlineColor this) (JR.get-field f_outlineOpacity this))
                        (JR.send _drawing jm_addFillRectangle_4 _x _y _right _bottom)))
                    (JR.send this jm_paintColor_3 _drawing (JR.get-field f_fillColor this) (JR.get-field f_opacity this))
                    (JR.send _drawing jm_addFillRectangle_4 (JR.i32 (+ _x _border)) (JR.i32 (+ _y _border)) (JR.i32 (- _right _border)) (JR.i32 (- _bottom _border)))
                    (jreturn (void)) (jcase7))]
            [jcase7 (lambda () (void)
                    (set! _cx (JR.castIntegral 'INT (JR.send this jm_number_1 (vector-ref _args 1))))
                    (set! _cy (JR.castIntegral 'INT (JR.send this jm_number_1 (vector-ref _args 2))))
                    (set! _radius (JR.castIntegral 'INT (JR.send this jm_number_1 (vector-ref _args 3))))
                    (JR.send this jm_paintColor_3 _drawing (JR.get-field f_fillColor this) (JR.get-field f_opacity this))
                    (begin
                        (set! _row (JR.i32 (- _radius)))
                        (let/ec jbreak (let jloop () (when (<= _row _radius)
                            (let/ec jcontinue
                        (set! _chord (JR.castIntegral 'INT (sqrt (- (* (JR.toDouble _radius) (JR.toDouble _radius)) (* (JR.toDouble _row) (JR.toDouble _row))))))
                        (JR.send _drawing jm_addFillRectangle_4 (JR.i32 (- _cx _chord)) (JR.i32 (+ _cy _row)) (JR.i32 (+ (JR.i32 (+ _cx _chord)) 1)) (JR.i32 (+ (JR.i32 (+ _cy _row)) 1))))
                            (set! _row (JR.i32 (+ _row 1))) (jloop)))))
                    (jreturn (void)) (jcase8))]
            [jcase8 (lambda () (void)
                    (raise (JR.newException "UnsupportedOperationException" (JR.concat "Primitive drawing " _kind))))]) (cond
            [(or (equal? jswitch "FillOpacity")) (jcase1)]
            [(or (equal? jswitch "OutlineOpacity")) (jcase2)]
            [(or (equal? jswitch "OutlineSize")) (jcase3)]
            [(or (equal? jswitch "FillColor")) (jcase4)]
            [(or (equal? jswitch "OutlineColor")) (jcase5)]
            [(or (equal? jswitch "Rectangle")) (jcase6)]
            [(or (equal? jswitch "Circle")) (jcase7)] [else (jcase8)])))))))
    (define/public (jm_color_1 _arg)
    (let ()
      (let/ec jreturn
            (jreturn (if (JR.contains _arg "::") (JR.str (JR.send this jm_property_1 (JR.replace _arg "::this.gdUtil." "::"))) (JR.send this jm_text_1 _arg))))))
    (define/public (jm_action_3 _type _inverted _parameters)
    (let ([_outline JR.null][_shadow JR.null][_label JR.null][_content JR.null][_eventAction JR.null][_actionArgs JR.null][_action JR.null][_turning JR.null][_difference JR.null][_speedLimit JR.null][_maxTurn JR.null][_rotated JR.null][_aimed JR.null][_dx JR.null][_dy JR.null][_direction JR.null][_current JR.null][_speed JR.null][_limit JR.null][_turn JR.null][_prefix JR.null][_operation JR.null][_copyOut JR.null][_operands JR.null][_instruction JR.null][_path JR.null][_before JR.null][_effect JR.null][_name JR.null][_created JR.null][_target JR.null][_size JR.null][_anyType JR.null][_other JR.null][_ownerLayer JR.null][_fieldName JR.null][_separator JR.null][_member JR.null][_behavior JR.null][_owner JR.null][_node JR.null][_objects JR.null])
      (let/ec jreturn
            (when (JR.get-field f_receiverDeleted this)
                (begin
                (jreturn (void))))
            (let ([jswitch _type]) (let/ec jbreak (letrec (
            [jcase1 (lambda () (void)
                    (JR.send this jm_setCardId_3 (JR.send this jm_target_1 (vector-ref _parameters 0)) (JR.str (JR.send (JR.get-field f_arguments this) jm_getOrDefault_2 (vector-ref _parameters 1) (vector-ref _parameters 1))) (JR.send this jm_number_1 (vector-ref _parameters 2)))
                    (jreturn (void)) (jcase2))]
            [jcase2 (lambda () (void)
                (void) (jcase3))]
            [jcase3 (lambda () (void)
                    (JR.send (JR.get-field f_tweens (JR.get-field f_state this)) jm_startSize_8 (JR.send this jm_target_1 (vector-ref _parameters 0)) (JR.send this jm_text_1 (vector-ref _parameters 2)) (JR.endsWith _type "WidthTween2") (JR.send this jm_number_1 (vector-ref _parameters 3)) (JR.send this jm_text_1 (vector-ref _parameters 4)) (JR.send (JR.get-field f_state this) jm_sceneTime_0) (JR.castIntegral 'LONG (* 1000.0 (JR.send this jm_number_1 (vector-ref _parameters 5)))) (JR.send this jm_truth_1 (vector-ref _parameters 6)))
                    (jreturn (void)) (jcase4))]
            [jcase4 (lambda () (void)
                    (JR.set-field! f_color (JR.send (JR.send this jm_target_1 (vector-ref _parameters 0)) jm_textStyle_0) (GDRichText.jm_rgb_1 (JR.send this jm_text_1 (vector-ref _parameters 1))))
                    (jreturn (void)) (jcase5))]
            [jcase5 (lambda () (void)
                    (JR.set-field! f_shadow (JR.send (JR.send this jm_target_1 (vector-ref _parameters 0)) jm_textStyle_0) (or (equal? "yes" (vector-ref _parameters 1)) (Boolean.jm_parseBoolean_1 (vector-ref _parameters 1))))
                    (jreturn (void)) (jcase6))]
            [jcase6 (lambda () (void)
                    (set! _outline (JR.send (JR.send this jm_target_1 (vector-ref _parameters 0)) jm_textStyle_0))
                    (JR.set-field! f_outline _outline (GDRichText.jm_rgb_1 (JR.send this jm_text_1 (vector-ref _parameters 1))))
                    (JR.set-field! f_outlineWidth _outline (JR.castIntegral 'INT (JR.send this jm_number_1 (vector-ref _parameters 2))))
                    (jreturn (void)) (jcase7))]
            [jcase7 (lambda () (void)
                    (set! _shadow (JR.send (JR.send this jm_target_1 (vector-ref _parameters 0)) jm_textStyle_0))
                    (JR.set-field! f_shadowColor _shadow (GDRichText.jm_rgb_1 (JR.send this jm_text_1 (vector-ref _parameters 1))))
                    (JR.set-field! f_distance _shadow (JR.castIntegral 'INT (JR.send this jm_number_1 (vector-ref _parameters 3))))
                    (JR.set-field! f_direction _shadow (JR.send this jm_number_1 (vector-ref _parameters 4)))
                    (jreturn (void)) (jcase8))]
            [jcase8 (lambda () (void)
                    (JR.set-field! f_size (JR.send (JR.send this jm_target_1 (vector-ref _parameters 0)) jm_textStyle_0) (max 1 (JR.castIntegral 'INT (JR.send this jm_number_1 (vector-ref _parameters 2)))))
                    (jreturn (void)) (jcase9))]
            [jcase9 (lambda () (void)
                    (set! _label (JR.send this jm_target_1 (vector-ref _parameters 0)))
                    (set! _content (JR.send this jm_text_1 (vector-ref _parameters 2)))
                    (JR.send _label jm_setText_1 (if (equal? "+" (vector-ref _parameters 1)) (JR.concat (JR.send _label jm_Text_0) _content) _content))
                    (jreturn (void)) (jcase10))]
            [jcase10 (lambda () (void)
                (void) (jcase11))]
            [jcase11 (lambda () (void)
                (void) (jcase12))]
            [jcase12 (lambda () (void)
                    (set! _eventAction (if (equal? _type "SetX") "MettreX" (if (equal? _type "SetY") "MettreY" (if (equal? _type "TiledSpriteObject::Opacity") "Opacity" _type))))
                    (set! _actionArgs (Arrays.jm_copyOf_2 _parameters (JR.length _parameters)))
                    (when (or (equal? _type "SetX") (equal? _type "SetY"))
                        (begin
                        (vector-set! _actionArgs 2 (JR.float (JR.send this jm_number_1 (vector-ref _parameters 2))))))
                    (set! _action (GDInstruction.jnew_6 (JR.get-field f_scene this) (JR.get-field f_game this) (JR.newArray JR.null 0) _eventAction #f _actionArgs))
                    (JR.send (JR.get-field f_arguments _action) jm_putAll_1 (JR.get-field f_arguments this))
                    (JR.send _action jm_execute_0)
                    (jreturn (void)) (jcase13))]
            [jcase13 (lambda () (void)
                    (set! _turning (JR.send this jm_target_1 (vector-ref _parameters 0)))
                    (set! _difference (IEEEremainder (- (JR.send this jm_number_1 (vector-ref _parameters 1)) (JR.toDouble (JR.send (JR.get-field f_gdObject _turning) jm_Angle_0))) 360.0))
                    (set! _speedLimit (abs (JR.send this jm_number_1 (vector-ref _parameters 2))))
                    (set! _maxTurn (if (= _speedLimit 0.0) (JR.toDouble 180) (* _speedLimit (JR.send (JR.get-field f_util this) jm_TimeDelta_0))))
                    (JR.send (JR.get-field f_eventForces (JR.get-field f_state this)) jm_rotate_2 _turning (max (- _maxTurn) (min _maxTurn _difference)))
                    (jreturn (void)) (jcase14))]
            [jcase14 (lambda () (void)
                    (set! _rotated (JR.send this jm_target_1 (vector-ref _parameters 0)))
                    (JR.send (JR.get-field f_gdObject _rotated) jm_setAngle_2 (JR.castIntegral 'SHORT (JR.round JR.d2l (JR.send this jm_number_1 (vector-ref _parameters 2)))) _rotated)
                    (jreturn (void)) (jcase15))]
            [jcase15 (lambda () (void)
                (void) (jcase16))]
            [jcase16 (lambda () (void)
                    (set! _aimed (JR.send this jm_target_1 (vector-ref _parameters 0)))
                    (set! _dx (- (JR.send this jm_number_1 (vector-ref _parameters 1)) (JR.toDouble (JR.send (JR.get-field f_gdObject _aimed) jm_CenterX_0))))
                    (set! _dy (- (JR.send this jm_number_1 (vector-ref _parameters 2)) (JR.toDouble (JR.send (JR.get-field f_gdObject _aimed) jm_CenterY_0))))
                    (when (and (= _dx 0.0) (= _dy 0.0))
                        (begin
                        (jreturn (void))))
                    (set! _direction (toDegrees (atan2 _dy _dx)))
                    (if (equal? "AddForceTowardPosition" _type)
                        (begin
                        (JR.send (JR.get-field f_eventForces (JR.get-field f_state this)) jm_add_3 _aimed _direction (JR.send this jm_number_1 (vector-ref _parameters 3))))
                        (begin
                        (set! _current (JR.toDouble (JR.send (JR.get-field f_gdObject _aimed) jm_Angle_0)))
                        (set! _speed (abs (JR.send this jm_number_1 (vector-ref _parameters 3))))
                        (set! _limit (if (= _speed 0.0) (JR.toDouble 180) (* _speed (JR.send (JR.get-field f_util this) jm_TimeDelta_0))))
                        (set! _turn (IEEEremainder (- _direction _current) 360))
                        (JR.send (JR.get-field f_gdObject _aimed) jm_setAngle_2 (JR.castIntegral 'SHORT (JR.round JR.d2i (+ _current (max (- _limit) (min _limit _turn))))) _aimed)))
                    (jreturn (void)) (jcase17))]
            [jcase17 (lambda () (void)
                    (JR.send (JR.get-field f_eventForces (JR.get-field f_state this)) jm_add_3 (JR.send this jm_target_1 (vector-ref _parameters 0)) (JR.send this jm_number_1 (vector-ref _parameters 1)) (JR.send this jm_number_1 (vector-ref _parameters 2)))
                    (jreturn (void)) (jcase18))]
            [jcase18 (lambda () (void)
                (void) (jcase19))]
            [jcase19 (lambda () (void)
                    (JR.send (JR.get-field f_eventForces (JR.get-field f_state this)) jm_stop_1 (JR.send this jm_target_1 (vector-ref _parameters 0)))
                    (jreturn (void)) (jcase20))]
            [jcase20 (lambda () (void)
                    (when (JR.send this jm_hasBehaviorField_1 (vector-ref _parameters 0))
                        (begin
                        (JR.send this jm_assign_4 (JR.get-field f_gdObject (JR.send this jm_target_1 "Object")) (JR.send this jm_fieldPath_1 (vector-ref _parameters 0)) (vector-ref _parameters 1) (vector-ref _parameters 2))
                        (jreturn (void))))
                    (JR.send this jm_assign_3 (vector-ref _parameters 0) (vector-ref _parameters 1) (vector-ref _parameters 2))
                    (jreturn (void)) (jcase21))]
            [jcase21 (lambda () (void)
                    (when (JR.send this jm_hasBehaviorField_1 (vector-ref _parameters 0))
                        (begin
                        (JR.send (JR.get-field f_variables this) jm_set_3 (JR.get-field f_gdObject (JR.send this jm_target_1 "Object")) (JR.send this jm_fieldPath_1 (vector-ref _parameters 0)) (JR.send this jm_truth_1 (vector-ref _parameters 1)))
                        (jreturn (void))))
                    (jbreak (void)) (jcase22))]
            [jcase22 (lambda () (void)
                    (when (and (not (JR.send this jm_hasBehaviorField_1 (vector-ref _parameters 0))) (equal? "=" (vector-ref _parameters 1)))
                        (begin
                        (JR.send (JR.get-field f_variables this) jm_set_3 (JR.get-field f_scene this) (JR.send this jm_indexedPath_1 (vector-ref _parameters 0)) (JR.send this jm_text_1 (vector-ref _parameters 2)))
                        (jreturn (void))))
                    (when (JR.send this jm_hasBehaviorField_1 (vector-ref _parameters 0))
                        (begin
                        (set! _prefix (if (equal? "+" (vector-ref _parameters 1)) (JR.str (JR.send this jm_behaviorField_1 (vector-ref _parameters 0))) ""))
                        (JR.send (JR.get-field f_variables this) jm_set_3 (JR.get-field f_gdObject (JR.send this jm_target_1 "Object")) (JR.send this jm_fieldPath_1 (vector-ref _parameters 0)) (JR.concat _prefix (JR.str (JR.send this jm_text_1 (vector-ref _parameters 2)))))
                        (jreturn (void))))
                    (jbreak (void)) (jcase23))]
            [jcase23 (lambda () (void)
                (void) (jcase24))]
            [jcase24 (lambda () (void)
                (void) (jcase25))]
            [jcase25 (lambda () (void)
                (void) (jcase26))]
            [jcase26 (lambda () (void)
                (void) (jcase27))]
            [jcase27 (lambda () (void)
                (void) (jcase28))]
            [jcase28 (lambda () (void)
                (void) (jcase29))]
            [jcase29 (lambda () (void)
                (void) (jcase30))]
            [jcase30 (lambda () (void)
                (void) (jcase31))]
            [jcase31 (lambda () (void)
                (void) (jcase32))]
            [jcase32 (lambda () (void)
                    (JR.send (JR.get-field f_game this) jm_playExtensionSound_1 (vector-ref _parameters 1))
                    (jreturn (void)) (jcase33))]
            [jcase33 (lambda () (void)
                (void) (jcase34))]
            [jcase34 (lambda () (void)
                    (set! _operation (if (equal? "CopyArgumentToVariable" _type) "CopyArgumentToVariable2" _type))
                    (set! _copyOut (or (equal? _type "CopyVariableToArgument") (equal? _type "CopyVariableToArgument2")))
                    (set! _operands (if _copyOut (vector (vector-ref _parameters 0) (JR.send this jm_indexedPath_1 (vector-ref _parameters 1))) _parameters))
                    (set! _instruction (GDInstruction.jnew_6 (JR.get-field f_scene this) (JR.get-field f_game this) (JR.newArray JR.null 0) _operation #f _operands))
                    (JR.send (JR.get-field f_arguments _instruction) jm_putAll_1 (JR.get-field f_arguments this))
                    (JR.send _instruction jm_execute_0)
                    (jreturn (void)) (jcase35))]
            [jcase35 (lambda () (void)
                    (JR.send (JR.get-field f_state this) jm_resetTimer_1 (JR.send this jm_text_1 (vector-ref _parameters 1)))
                    (jreturn (void)) (jcase36))]
            [jcase36 (lambda () (void)
                    (JR.send (JR.get-field f_state this) jm_removeTimer_1 (JR.send this jm_text_1 (vector-ref _parameters 1)))
                    (jreturn (void)) (jcase37))]
            [jcase37 (lambda () (void)
                    (JR.send this jm_assign_4 (JR.get-field f_game this) (JR.send this jm_indexedPath_1 (vector-ref _parameters 0)) (vector-ref _parameters 1) (vector-ref _parameters 2))
                    (jreturn (void)) (jcase38))]
            [jcase38 (lambda () (void)
                    (begin
                        (set! _path (JR.send this jm_indexedPath_1 (vector-ref _parameters 0)))
                        (set! _before (if (and (equal? "+" (vector-ref _parameters 1)) (JR.send (JR.get-field f_variables this) jm_has_2 (JR.get-field f_game this) _path)) (JR.toString (JR.send (JR.get-field f_variables this) jm_get_2 (JR.get-field f_game this) _path)) ""))
                        (JR.send (JR.get-field f_variables this) jm_set_3 (JR.get-field f_game this) _path (JR.concat _before (JR.str (JR.send this jm_text_1 (vector-ref _parameters 2)))))
                        (jreturn (void))) (jcase39))]
            [jcase39 (lambda () (void)
                    (JR.send (JR.get-field f_variables this) jm_set_3 (JR.get-field f_game this) (JR.send this jm_indexedPath_1 (vector-ref _parameters 0)) (JR.send this jm_truth_1 (vector-ref _parameters 1)))
                    (jreturn (void)) (jcase40))]
            [jcase40 (lambda () (void)
                    (JR.send (JR.get-field f_state this) jm_resetObjectTimer_2 (JR.send this jm_target_1 (vector-ref _parameters 0)) (JR.send this jm_text_1 (vector-ref _parameters 1)))
                    (jreturn (void)) (jcase41))]
            [jcase41 (lambda () (void)
                    (JR.send (JR.get-field f_state this) jm_removeObjectTimer_2 (JR.send this jm_target_1 (vector-ref _parameters 0)) (JR.send this jm_text_1 (vector-ref _parameters 1)))
                    (jreturn (void)) (jcase42))]
            [jcase42 (lambda () (void)
                    (JR.set-field! f_returned this (JR.send this jm_truth_1 (vector-ref _parameters 0)))
                    (JR.set-field! f_hasReturn this #t)
                    (jreturn (void)) (jcase43))]
            [jcase43 (lambda () (void)
                    (JR.set-field! f_returned this (JR.send this jm_text_1 (vector-ref _parameters 0)))
                    (JR.set-field! f_hasReturn this #t)
                    (jreturn (void)) (jcase44))]
            [jcase44 (lambda () (void)
                (void) (jcase45))]
            [jcase45 (lambda () (void)
                    (set! _effect (GDInstruction.jnew_6 (JR.get-field f_scene this) (JR.get-field f_game this) (JR.newArray JR.null 0) _type #f _parameters))
                    (JR.send (JR.get-field f_arguments _effect) jm_putAll_1 (JR.get-field f_arguments this))
                    (JR.send _effect jm_execute_0)
                    (jreturn (void)) (jcase46))]
            [jcase46 (lambda () (void)
                    (JR.send (JR.get-field f_variables this) jm_set_3 (JR.get-field f_scene this) (JR.send this jm_indexedPath_1 (vector-ref _parameters 0)) (JR.send this jm_truth_1 (vector-ref _parameters 1)))
                    (jreturn (void)) (jcase47))]
            [jcase47 (lambda () (void)
                    (set! _name (vector-ref _parameters 1))
                    (when (not (JR.send (JR.get-field f_factories this) jm_containsKey_1 _name))
                        (begin
                        (raise (JR.newException "IllegalArgumentException" (JR.concat "No creation binding for " _name)))))
                    (set! _created (JR.send (JR.send (JR.get-field f_factories this) jm_get_1 _name) jm_create_4 (JR.get-field f_state this) (JR.castIntegral 'INT (JR.send this jm_number_1 (vector-ref _parameters 2))) (JR.castIntegral 'INT (JR.send this jm_number_1 (vector-ref _parameters 3))) (JR.send this jm_text_1 (vector-ref _parameters 4))))
                    (JR.send (JR.send this jm_layers_1 _name) jm_add_1 _created)
                    (JR.send this jm_select_2 _name _created)
                    (jreturn (void)) (jcase48))]
            [jcase48 (lambda () (void)
                (void) (jcase49))]
            [jcase49 (lambda () (void)
                    (set! _target (JR.send this jm_target_1 (vector-ref _parameters 0)))
                    (set! _size (JR.castIntegral 'INT (JR.send this jm_number_1 (vector-ref _parameters 2))))
                    (when (not (equal? "=" (vector-ref _parameters 1)))
                        (begin
                        (raise (JR.newException "UnsupportedOperationException" (JR.concat (JR.concat _type " ") (vector-ref _parameters 1))))))
                    (JR.send (JR.get-field f_gdObject _target) jm_updateSize_2 (if (equal? _type "ChangeWidth") _size (JR.get-field f_width (JR.get-field f_gdObject _target))) (if (equal? _type "ChangeHeight") _size (JR.get-field f_height (JR.get-field f_gdObject _target))))
                    (JR.send _target jm_updateSize_0)
                    (jreturn (void)) (jcase50))]
            [jcase50 (lambda () (void)
                    (let/ec jbreak (JR.forEach (JR.send this jm_layers_1 (vector-ref _parameters 0)) (lambda (_anyType)
                            (let/ec jcontinue
                        (when (not (JR.send _anyType jm_isDestroyed_0))
                            (begin
                            (JR.send _anyType jm_setDestroyed_1 #t)))))))
                    (JR.send (JR.send this jm_layers_1 (vector-ref _parameters 0)) jm_clear_0)
                    (when (and (equal? "Object" (vector-ref _parameters 0)) (JR.send (JR.get-field f_arguments this) jm_containsKey_1 "Behavior"))
                        (begin
                        (JR.set-field! f_receiverDeleted this #t)))
                    (JR.send (JR.get-field f_arguments this) jm_remove_1 (vector-ref _parameters 0))
                    (jreturn (void)) (jcase51))]
            [jcase51 (lambda () (void)
                (void) (jcase52))]
            [jcase52 (lambda () (void)
                (void) (jcase53))]
            [jcase53 (lambda () (void)
                (void) (jcase54))]
            [jcase54 (lambda () (void)
                    (JR.send (JR.get-field f_topDown (JR.get-field f_state this)) jm_control_2 (JR.send this jm_target_1 (vector-ref _parameters 0)) (JR.substring _type (JR.i32 (+ (JR.indexOf _type "::Simulate") 10)) (JR.i32 (- (string-length _type) 3))))
                    (jreturn (void)) (jcase55))]
            [jcase55 (lambda () (void)
                (void) (jcase56))]
            [jcase56 (lambda () (void)
                    (JR.send (JR.get-field f_platforms (JR.get-field f_state this)) jm_control_2 (JR.send this jm_target_1 (vector-ref _parameters 0)) (if (JR.endsWith _type "RightKey") "Right" "Left"))
                    (jreturn (void)) (jcase57))]
            [jcase57 (lambda () (void)
                    (JR.send (JR.get-field f_platforms (JR.get-field f_state this)) jm_setMaximumSpeed_2 (JR.send this jm_target_1 (vector-ref _parameters 0)) (JR.send this jm_number_1 (vector-ref _parameters 3)))
                    (jreturn (void)) (jcase58))]
            [jcase58 (lambda () (void)
                    (JR.send (JR.get-field f_platforms (JR.get-field f_state this)) jm_ignoreControls_2 (JR.send this jm_target_1 (vector-ref _parameters 0)) (JR.send this jm_truth_1 (vector-ref _parameters 2)))
                    (jreturn (void)) (jcase59))]
            [jcase59 (lambda () (void)
                    (JR.send (JR.get-field f_platforms (JR.get-field f_state this)) jm_jumpThrough_2 (JR.send this jm_target_1 (vector-ref _parameters 0)) (equal? "Jumpthru" (JR.send this jm_text_1 (vector-ref _parameters 2))))
                    (jreturn (void)) (jcase60))]
            [jcase60 (lambda () (void)
                (void) (jcase61))]
            [jcase61 (lambda () (void)
                    (JR.send (JR.get-field f_variables this) jm_set_3 (JR.get-field f_gdObject (JR.send this jm_target_1 (vector-ref _parameters 0))) (vector-ref _parameters 1) (JR.send this jm_truth_1 (vector-ref _parameters 2)))
                    (jreturn (void)) (jcase62))]
            [jcase62 (lambda () (void)
                    (let/ec jbreak (JR.forEach (JR.send this jm_layers_1 (vector-ref _parameters 1)) (lambda (_other)
                            (let/ec jcontinue
                        (JR.send this jm_separate_2 (JR.send this jm_target_1 (vector-ref _parameters 0)) _other)))))
                    (jreturn (void)) (jcase63))]
            [jcase63 (lambda () (void)
                    (set! _ownerLayer (JR.send this jm_target_1 (vector-ref _parameters 0)))
                    (set! _fieldName (JR.send this jm_indexedPath_1 (vector-ref _parameters 1)))
                    (set! _prefix (if (and (equal? "+" (vector-ref _parameters 2)) (JR.send (JR.get-field f_variables this) jm_has_2 (JR.get-field f_gdObject _ownerLayer) _fieldName)) (JR.str (JR.send (JR.get-field f_variables this) jm_get_2 (JR.get-field f_gdObject _ownerLayer) _fieldName)) ""))
                    (JR.send (JR.get-field f_variables this) jm_set_3 (JR.get-field f_gdObject _ownerLayer) _fieldName (JR.concat _prefix (JR.str (JR.send this jm_text_1 (vector-ref _parameters 3)))))
                    (jreturn (void)) (jcase64))]
            [jcase64 (lambda () (void)
                (void) (jcase65))]
            [jcase65 (lambda () (void)
                    (JR.send this jm_assign_4 (JR.get-field f_gdObject (JR.send this jm_target_1 (vector-ref _parameters 0))) (vector-ref _parameters 1) (vector-ref _parameters 2) (vector-ref _parameters 3))
                    (jreturn (void)) (jcase66))]
            [jcase66 (lambda () (void)
                    (jbreak (void)))]) (cond
            [(or (equal? jswitch "PlayingCard::PlayingCard::SetCardId")) (jcase1)]
            [(or (equal? jswitch "Tween::TweenBehavior::AddObjectWidthTween2")) (jcase2)]
            [(or (equal? jswitch "Tween::TweenBehavior::AddObjectHeightTween2")) (jcase3)]
            [(or (equal? jswitch "TextObject::ChangeColor")) (jcase4)]
            [(or (equal? jswitch "TextObject::ShowShadow")) (jcase5)]
            [(or (equal? jswitch "TextObject::SetOutline")) (jcase6)]
            [(or (equal? jswitch "TextObject::SetShadow")) (jcase7)]
            [(or (equal? jswitch "TextObject::Text::SetFontSize")) (jcase8)]
            [(or (equal? jswitch "TextObject::String")) (jcase9)]
            [(or (equal? jswitch "TiledSpriteObject::Opacity")) (jcase10)]
            [(or (equal? jswitch "SetX")) (jcase11)]
            [(or (equal? jswitch "SetY")) (jcase12)]
            [(or (equal? jswitch "RotateTowardAngle")) (jcase13)]
            [(or (equal? jswitch "SetAngle")) (jcase14)]
            [(or (equal? jswitch "AddForceTowardPosition")) (jcase15)]
            [(or (equal? jswitch "RotateTowardPosition")) (jcase16)]
            [(or (equal? jswitch "AddForceAL")) (jcase17)]
            [(or (equal? jswitch "ClearForces")) (jcase18)]
            [(or (equal? jswitch "Arreter")) (jcase19)]
            [(or (equal? jswitch "SetNumberVariable")) (jcase20)]
            [(or (equal? jswitch "SetBooleanVariable")) (jcase21)]
            [(or (equal? jswitch "SetStringVariable")) (jcase22)]
            [(or (equal? jswitch "SceneVariablePushNumber")) (jcase23)]
            [(or (equal? jswitch "SceneVariableRemoveAt")) (jcase24)]
            [(or (equal? jswitch "GlobalVariableRemoveAt")) (jcase25)]
            [(or (equal? jswitch "GlobalVariablePushString")) (jcase26)]
            [(or (equal? jswitch "PushStringToObjectVariable")) (jcase27)]
            [(or (equal? jswitch "CopyVariableToArgument")) (jcase28)]
            [(or (equal? jswitch "CopyVariableToArgument2")) (jcase29)]
            [(or (equal? jswitch "CopyArgumentToVariable")) (jcase30)]
            [(or (equal? jswitch "CopyArgumentToVariable2")) (jcase31)]
            [(or (equal? jswitch "PlaySound")) (jcase32)]
            [(or (equal? jswitch "SetZOrder")) (jcase33)]
            [(or (equal? jswitch "VariableRemoveChild")) (jcase34)]
            [(or (equal? jswitch "ResetTimer")) (jcase35)]
            [(or (equal? jswitch "RemoveTimer")) (jcase36)]
            [(or (equal? jswitch "ModVarGlobal")) (jcase37)]
            [(or (equal? jswitch "ModVarGlobalTxt")) (jcase38)]
            [(or (equal? jswitch "SetGlobalVariableAsBoolean")) (jcase39)]
            [(or (equal? jswitch "ResetObjectTimer")) (jcase40)]
            [(or (equal? jswitch "RemoveObjectTimer")) (jcase41)]
            [(or (equal? jswitch "SetReturnBoolean")) (jcase42)]
            [(or (equal? jswitch "SetReturnString")) (jcase43)]
            [(or (equal? jswitch "EnableEffect")) (jcase44)]
            [(or (equal? jswitch "SetEffectStringParameter")) (jcase45)]
            [(or (equal? jswitch "SetSceneVariableAsBoolean")) (jcase46)]
            [(or (equal? jswitch "Create")) (jcase47)]
            [(or (equal? jswitch "ChangeWidth")) (jcase48)]
            [(or (equal? jswitch "ChangeHeight")) (jcase49)]
            [(or (equal? jswitch "Delete")) (jcase50)]
            [(or (equal? jswitch "TopDownMovementBehavior::SimulateLeftKey")) (jcase51)]
            [(or (equal? jswitch "TopDownMovementBehavior::SimulateRightKey")) (jcase52)]
            [(or (equal? jswitch "TopDownMovementBehavior::SimulateUpKey")) (jcase53)]
            [(or (equal? jswitch "TopDownMovementBehavior::SimulateDownKey")) (jcase54)]
            [(or (equal? jswitch "PlatformBehavior::SimulateRightKey")) (jcase55)]
            [(or (equal? jswitch "PlatformBehavior::SimulateLeftKey")) (jcase56)]
            [(or (equal? jswitch "PlatformBehavior::MaxSpeed")) (jcase57)]
            [(or (equal? jswitch "PlatformBehavior::IgnoreDefaultControls")) (jcase58)]
            [(or (equal? jswitch "PlatformBehavior::ChangePlatformType")) (jcase59)]
            [(or (equal? jswitch "SetBooleanObjectVariable")) (jcase60)]
            [(or (equal? jswitch "SetObjectVariableAsBoolean")) (jcase61)]
            [(or (equal? jswitch "SeparateFromObjects")) (jcase62)]
            [(or (equal? jswitch "SetStringObjectVariable")) (jcase63)]
            [(or (equal? jswitch "SetNumberObjectVariable")) (jcase64)]
            [(or (equal? jswitch "ModVarObjet")) (jcase65)] [else (jcase66)]))))
            (when (JR.startsWith _type "PrimitiveDrawing::")
                (begin
                (JR.send this jm_draw_2 (JR.substring _type (string-length "PrimitiveDrawing::")) _parameters)
                (jreturn (void))))
            (when (or (or (or (equal? _type "Montre") (equal? _type "Cache")) (equal? _type "Show")) (equal? _type "Hide"))
                (begin
                (JR.send (JR.send this jm_target_1 (vector-ref _parameters 0)) jm_setVisible_1 (or (equal? _type "Montre") (equal? _type "Show")))
                (jreturn (void))))
            (set! _separator (JR.lastIndexOf _type "::"))
            (when (> _separator 0)
                (begin
                (set! _member (JR.substring _type (JR.i32 (+ _separator 2))))
                (when (and (JR.startsWith _member "SetProperty") (= (JR.length _parameters) 3))
                    (begin
                    (set! _behavior (JR.str (JR.send (JR.get-field f_arguments this) jm_getOrDefault_2 (vector-ref _parameters 1) (vector-ref _parameters 1))))
                    (set! _path (JR.send this jm_propertyPath_2 _behavior (JR.substring _member (string-length "SetProperty"))))
                    (JR.send (JR.get-field f_variables this) jm_set_3 (JR.get-field f_gdObject (JR.send this jm_target_1 (vector-ref _parameters 0))) _path (JR.send this jm_truth_1 (vector-ref _parameters 2)))
                    (jreturn (void))))
                (when (and (JR.startsWith _member "SetProperty") (= (JR.length _parameters) 4))
                    (begin
                    (set! _behavior (JR.str (JR.send (JR.get-field f_arguments this) jm_getOrDefault_2 (vector-ref _parameters 1) (vector-ref _parameters 1))))
                    (set! _path (JR.send this jm_propertyPath_2 _behavior (JR.substring _member (string-length "SetProperty"))))
                    (set! _owner (JR.get-field f_gdObject (JR.send this jm_target_1 (vector-ref _parameters 0))))
                    (if (string? (JR.send (JR.get-field f_variables this) jm_get_2 _owner _path))
                        (begin
                        (JR.send (JR.get-field f_variables this) jm_set_3 _owner _path (JR.send this jm_text_1 (vector-ref _parameters 3))))
                        (begin
                        (JR.send this jm_assign_4 _owner _path (vector-ref _parameters 2) (vector-ref _parameters 3))))
                    (jreturn (void))))
                (when (and (>= (JR.length _parameters) 4) (JR.equals (vector-ref _parameters 2) "="))
                    (begin
                    (set! _node (JR.send (JR.get-field f_game this) jm_extensionNode_2 (JR.concat (JR.replace _type "::" "__") "GDNode") (JR.get-field f_registry this)))
                    (set! _objects (vector this (JR.send this jm_target_1 (vector-ref _parameters 0)) (vector-ref _parameters 1) (JR.toDouble (JR.send this jm_number_1 (vector-ref _parameters 3)))))
                    (JR.send _node jm_processExtensionParams_4 _objects (JR.newTypedArray #\I 0 4) (JR.newTypedArray #\J 0 4) (JR.newTypedArray #\F 0.0 4))
                    (jreturn (void))))))
            (when (JR.startsWith _type (JR.concat (JR.get-field f_extension this) "::"))
                (begin
                (JR.send this jm_dispatch_2 _type _parameters)
                (jreturn (void))))
            (raise (JR.newException "UnsupportedOperationException" (JR.concat "Extension action " _type))))))
    (define/public (jm_setResult_1 _expression)
    (let ()
      (let/ec jreturn
            (JR.set-field! f_result this (JR.send this jm_number_1 _expression)))))))
(define (GDExtensionExpression_Frame.jclassValue) GDExtensionExpression_Frame%)
(JR.registerType "GDExtensionExpression_Frame" GDExtensionExpression_Frame%)

(JR.registerClass! GDExtensionExpression_Frame% GDInstructionOperands% #f)

(define (GDExtensionExpression_Frame.jinit_3 this _scene _game _registry)
  (GDInstructionOperands.jinit_2 this _scene _game)
        (set-field! f_groups this (HashMap.jnew_0))
        (set-field! f_factories this (HashMap.jnew_0))
        
        
        (set-field! f_returned this 0)
        
        
        
        (set-field! f_extension this "")
        (set-field! f_behaviorType this "")
        (set-field! f_opacity this 255)
        (set-field! f_outlineOpacity this 255)
        
        (set-field! f_fillColor this "255;255;255")
        (set-field! f_outlineColor this "0;0;0")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_registry this _registry))))
(define (GDExtensionExpression_Frame.jnew_3 _scene _game _registry)
  (JR.clinitChain GDInstructionOperands%)
  (define this (new GDExtensionExpression_Frame% [jclass "GDExtensionExpression_Frame"]))
  (GDExtensionExpression_Frame.jinit_3 this _scene _game _registry)
  this)




