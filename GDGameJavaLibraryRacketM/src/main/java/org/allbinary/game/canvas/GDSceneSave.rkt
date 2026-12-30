#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/ArrayList.rkt"
  "../../../../java/util/HashMap.rkt"
  "../../../../java/lang/Boolean.rkt")
(lazy-require ["../../../../org/json/me/JSONArray.rkt" (JSONArray.jnew_0)])
(lazy-require ["../../../../org/json/me/JSONObject.rkt" (JSONObject.jnew_0)])
(provide (all-defined-out))

; Local save slots for primitive scene variables and sprite placements. 
(define GDSceneSave%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDSceneSave")
    (field [f_settings JR.null])
    (field [f_saveFrame 0])
    (field [f_loadFrame 0])
    (field [f_lastSave 0])
    (field [f_lastLoad 0])
    (field [f_saved #f])
    (field [f_loaded #f])
    (define/public (jm_clear_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_saveFrame this (JR.i32 (- 1)))
        (JR.set-field! f_loadFrame this (JR.i32 (- 1)))
        (JR.set-field! f_lastSave this (JR.i32 (- 1)))
        (JR.set-field! f_lastLoad this (JR.i32 (- 1)))
        (JR.send (JR.get-field f_settings this) jm_clear_0))))
    (define/public (jm_configure_3 _name _standard _profiles)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_settings this) jm_put_2 _name (GDSceneSave_Profiles.jnew_2 _standard _profiles)))))
    (define/public (jm_completed_3 _save _success _frame)
    (let ()
      (let/ec jreturn
        (jreturn (if _save (and (= (JR.get-field f_saveFrame this) _frame) (eq? (JR.get-field f_saved this) _success)) (and (= (JR.get-field f_loadFrame this) _frame) (eq? (JR.get-field f_loaded this) _success)))))))
    (define/public (jm_elapsed_2 _save _now)
    (let ([_then JR.null])
      (let/ec jreturn
        (set! _then (if _save (JR.get-field f_lastSave this) (JR.get-field f_lastLoad this)))
        (jreturn (if (< _then 0) (JR.toDouble (JR.i32 (- 1))) (* (JR.toDouble (JR.i64 (- _now _then))) 0.001))))))
    (define/public (jm_allowed_2 _variable _profile)
    (let ()
      (let/ec jreturn
        (when (JR.send (JR.get-field f_settings this) jm_containsKey_1 _variable)
            (begin
            (jreturn (JR.send (JR.send (JR.get-field f_settings this) jm_get_1 _variable) jm_allows_1 _profile))))
        (jreturn (or (= (string-length _profile) 0) (JR.equals (GDSceneSave.jstatic_DEFAULT) _profile))))))
    (define/public (jm_variables_6 _vars _scope _names _profile _data _save)
    (let ([_value JR.null][_name JR.null])
      (let/ec jreturn
        (let/ec jbreak (JR.forEach _names (lambda (_name)
                (let/ec jcontinue
            (when (not (JR.send this jm_allowed_2 _name _profile))
                (begin
                (jcontinue (void))))
            (if _save
                (begin
                (set! _value (JR.send _vars jm_get_2 _scope _name))
                (when (or (or (real? _value) (string? _value)) (boolean? _value))
                    (begin
                    (JR.send _data jm_put_2 _name _value))))
                (when (JR.send _data jm_has_1 _name)
                (begin
                (JR.send _vars jm_set_3 _scope _name (JR.send _data jm_get_1 _name))))))))))))
    (define/public (jm_run_8 _state _scene _globals _definition _slot _profile _save _client)
    (let ([_name JR.null][_data JR.null][_sprites JR.null][_factory JR.null][_type JR.null])
      (let/ec jreturn
        (set! _name (JR.concat "GDState_" (JR.replace (JR.replace _slot (char->integer #\/) (char->integer #\_)) 92 (char->integer #\_))))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_failure (JR.caughtThrowable jerror)])
            (if _save
                (begin
                (JR.set-field! f_saved this #f))
                (begin
                (JR.set-field! f_loaded this #f)))))])
            (set! _data JR.null)
            (if _save
                (begin
                (set! _data (JSONObject.jnew_0))
                (JR.send _data jm_put_2 "globals" (JSONObject.jnew_0))
                (JR.send _data jm_put_2 "scene" (JSONObject.jnew_0))
                (JR.send _data jm_put_2 "sprites" (JSONObject.jnew_0)))
                (begin
                (set! _data (JR.send (JR.send (JR.send _state jm_load_3 _name _client #f) jm_getJSONObject_1 "snapshot") jm_getJSONObject_1 "value"))))
            (JR.send this jm_variables_6 (JR.get-field f_variables _state) _globals (JR.get-field f_globals _definition) _profile (JR.send _data jm_getJSONObject_1 "globals") _save)
            (JR.send this jm_variables_6 (JR.get-field f_variables _state) _scene (JR.get-field f_locals _definition) _profile (JR.send _data jm_getJSONObject_1 "scene") _save)
            (set! _sprites (JR.send _data jm_getJSONObject_1 "sprites"))
            (let/ec jbreak (JR.forEach (JR.send (JR.get-field f_types _definition) jm_keySet_0) (lambda (_type)
                    (let/ec jcontinue
                (when (not (JR.send (JR.send (JR.get-field f_profiles _definition) jm_get_1 _type) jm_allows_1 _profile))
                    (begin
                    (jcontinue (void))))
                (set! _factory (JR.send (JR.get-field f_types _definition) jm_get_1 _type))
                (if _save
                    (begin
                    (JR.send _sprites jm_put_2 _type (GDSceneSave.jm_capture_1 _factory)))
                    (when (JR.send _sprites jm_has_1 _type)
                    (begin
                    (GDSceneSave.jm_restore_3 _state _factory (JR.send _sprites jm_getJSONArray_1 _type)))))))))
            (if _save
                (begin
                (JR.send _state jm_storeValue_5 _name (JSONObject.jnew_0) "snapshot" _data _client)
                (JR.set-field! f_lastSave this (JR.send _state jm_sceneTime_0))
                (JR.set-field! f_saved this #t))
                (begin
                (JR.set-field! f_lastLoad this (JR.send _state jm_sceneTime_0))
                (JR.set-field! f_loaded this #t))))
        (if _save
            (begin
            (JR.set-field! f_saveFrame this (JR.send _state jm_frameIndex_0)))
            (begin
            (JR.set-field! f_loadFrame this (JR.send _state jm_frameIndex_0))))
        (jreturn (if _save (JR.get-field f_saved this) (JR.get-field f_loaded this))))))))
(define (GDSceneSave.jclassValue) GDSceneSave%)
(JR.registerType "GDSceneSave" GDSceneSave%)

(define GDSceneSave.jcell_DEFAULT 'jnone)
(define (GDSceneSave.jstatic_DEFAULT)
  (when (eq? GDSceneSave.jcell_DEFAULT 'jnone) (set! GDSceneSave.jcell_DEFAULT "default"))
  GDSceneSave.jcell_DEFAULT)
(define (GDSceneSave.jsetstatic_DEFAULT value) (set! GDSceneSave.jcell_DEFAULT value))

(define (GDSceneSave.jinit_0 this)
    (set-field! f_settings this (HashMap.jnew_0))
    (set-field! f_saveFrame this (JR.i32 (- 1)))
    (set-field! f_loadFrame this (JR.i32 (- 1)))
    (set-field! f_lastSave this (JR.i32 (- 1)))
    (set-field! f_lastLoad this (JR.i32 (- 1)))
    
    
  (void))
(define (GDSceneSave.jnew_0)
  (define this (new GDSceneSave% [jclass "GDSceneSave"]))
  (GDSceneSave.jinit_0 this)
  this)

(define (GDSceneSave.jm_capture_1 _factory)
    (let ([_records JR.null][_layer JR.null][_anyType JR.null][_row JR.null][_i JR.null])
      (let/ec jreturn
        (set! _records (JSONArray.jnew_0))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.send (JR.get-field f_instances _factory) jm_size_0))
                (let/ec jcontinue
            (set! _layer (JR.send (JR.get-field f_instances _factory) jm_get_1 _i))
            (when (JR.send _layer jm_isDestroyed_0)
                (begin
                (jcontinue (void))))
            (set! _anyType (JR.get-field f_gdObject _layer))
            (set! _row (JSONObject.jnew_0))
            (JR.send _row jm_put_2 "x" (JR.send _anyType jm_X_0))
            (JR.send _row jm_put_2 "y" (JR.send _anyType jm_Y_0))
            (JR.send _row jm_put_2 "angle" (JR.castIntegral 'INT (JR.send _anyType jm_Angle_0)))
            (JR.send _row jm_put_2 "animation" (JR.get-field f_animation _anyType))
            (JR.send _row jm_put_2 "z" (JR.get-field f_zOrder _anyType))
            (JR.send _row jm_put_2 "layer" (JR.get-field f_gdLayerName _anyType))
            (JR.send _row jm_put_2 "visible" (JR.send _layer jm_isVisible_0))
            (JR.send _records jm_put_1 _row))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (jreturn _records))))

(define (GDSceneSave.jm_restore_3 _state _factory _records)
    (let ([_i JR.null][_row JR.null][_x JR.null][_y JR.null][_layerName JR.null][_layer JR.null][_anyType JR.null])
      (let/ec jreturn
        (begin
            (set! _i (JR.i32 (- (JR.send (JR.get-field f_instances _factory) jm_size_0) 1)))
            (let/ec jbreak (let jloop () (when (>= _i (JR.valueCall _records 'jm_length_0))
                (let/ec jcontinue
            (JR.send (JR.send (JR.get-field f_instances _factory) jm_get_1 _i) jm_setDestroyed_1 #t))
                (set! _i (JR.i32 (- _i 1))) (jloop)))))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.valueCall _records 'jm_length_0))
                (let/ec jcontinue
            (set! _row (JR.send _records jm_getJSONObject_1 _i))
            (set! _x (JR.send _row jm_getInt_1 "x"))
            (set! _y (JR.send _row jm_getInt_1 "y"))
            (set! _layerName (JR.send _row jm_getString_1 "layer"))
            (set! _layer (if (< _i (JR.send (JR.get-field f_instances _factory) jm_size_0)) (JR.send (JR.get-field f_instances _factory) jm_get_1 _i) (JR.send _factory jm_create_4 _state _x _y _layerName)))
            (set! _anyType (JR.get-field f_gdObject _layer))
            (JR.set-field! f_gdLayerName _anyType _layerName)
            (JR.set-field! f_zOrder _anyType (JR.send _row jm_getInt_1 "z"))
            (JR.send _layer jm_setPosition_3 _x _y (JR.get-field f_zOrder _anyType))
            (JR.send _layer jm_updateGDObject_1 0)
            (when (JR.send _anyType jm_setAnimationByIndex_1 (JR.send _row jm_getInt_1 "animation"))
                (begin
                (JR.send _layer jm_resetAnimation_0)))
            (JR.send _anyType jm_setAngle_2 (JR.castIntegral 'SHORT (JR.send _row jm_getInt_1 "angle")) _layer)
            (when (JR.send _state jm_hasPhysics_0)
                (begin
                (JR.send (JR.send _state jm_physics_0) jm_restorePlacement_1 _layer)))
            (JR.send _layer jm_setVisible_1 (JR.send _row jm_getBoolean_1 "visible")))
                (set! _i (JR.i32 (+ _i 1))) (jloop))))))))

(define GDSceneSave_Profiles%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDSceneSave_Profiles")
    (field [f_standard #f])
    (field [f_names JR.null])
    (define/public (jm_allows_1 _profile)
    (let ([_value JR.null][_name JR.null][_candidate JR.null])
      (let/ec jreturn
            (let/ec jbreak (JR.forEach (JR.split _profile ",") (lambda (_candidate)
                    (let/ec jcontinue
                (set! _value (JR.trim _candidate))
                (when (and (or (= (string-length _value) 0) (JR.equals (GDSceneSave.jstatic_DEFAULT) _value)) (JR.get-field f_standard this))
                    (begin
                    (jreturn #t)))
                (when (= (string-length _value) 0)
                    (begin
                    (jcontinue (void))))
                (let/ec jbreak (JR.forEach (JR.get-field f_names this) (lambda (_name)
                        (let/ec jcontinue
                    (when (equal? _value (JR.trim _name))
                        (begin
                        (jreturn #t)))))))))))
            (jreturn #f))))))
(define (GDSceneSave_Profiles.jclassValue) GDSceneSave_Profiles%)
(JR.registerType "GDSceneSave_Profiles" GDSceneSave_Profiles%)

(define (GDSceneSave_Profiles.jinit_2 this _standard _names)
        
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_standard this _standard)
            (JR.set-field! f_names this (JR.split _names ",")))))
(define (GDSceneSave_Profiles.jnew_2 _standard _names)
  (define this (new GDSceneSave_Profiles% [jclass "GDSceneSave_Profiles"]))
  (GDSceneSave_Profiles.jinit_2 this _standard _names)
  this)


(define GDSceneSave_Definition%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDSceneSave_Definition")
    (field [f_profiles JR.null])
    (field [f_types JR.null])
    (field [f_globals JR.null])
    (field [f_locals JR.null])
    (define/public (jm_variable_2 _name _global)
    (let ()
      (let/ec jreturn
            (if _global
                (begin
                (JR.send (JR.get-field f_globals this) jm_add_1 _name))
                (begin
                (JR.send (JR.get-field f_locals this) jm_add_1 _name))))))
    (define/public (jm_anyType_4 _name _factory _standard _profiles)
    (let ()
      (let/ec jreturn
            (JR.send (JR.get-field f_profiles this) jm_put_2 _name (GDSceneSave_Profiles.jnew_2 _standard _profiles))
            (JR.send (JR.get-field f_types this) jm_put_2 _name _factory))))))
(define (GDSceneSave_Definition.jclassValue) GDSceneSave_Definition%)
(JR.registerType "GDSceneSave_Definition" GDSceneSave_Definition%)

(define (GDSceneSave_Definition.jinit_0 this)
        (set-field! f_profiles this (HashMap.jnew_0))
        (set-field! f_types this (HashMap.jnew_0))
        (set-field! f_globals this (ArrayList.jnew_0))
        (set-field! f_locals this (ArrayList.jnew_0))
  (void))
(define (GDSceneSave_Definition.jnew_0)
  (define this (new GDSceneSave_Definition% [jclass "GDSceneSave_Definition"]))
  (GDSceneSave_Definition.jinit_0 this)
  this)




