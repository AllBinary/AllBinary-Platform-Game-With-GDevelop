# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/util/ArrayList :as ArrayList)
(import ../../../../java/util/HashMap :as HashMap)
(defn- JSONArray/jnew_0 [& args] (JR/call jfile "../../../../org/json/me/JSONArray" "jnew_0" args))
(defn- JSONObject/jnew_0 [& args] (JR/call jfile "../../../../org/json/me/JSONObject" "jnew_0" args))
(import ../../../../java/lang/Boolean :as Boolean)

# Local save slots for primitive scene variables and sprite placements. 
# Java class GDSceneSave
(var jproto nil)
(var jcell_DEFAULT :jnone)
(var jstatic_DEFAULT nil)
(var jsetstatic_DEFAULT nil)
(var jnew_0 nil)
(var jm_clear nil)
(var jm_configure nil)
(var jm_completed nil)
(var jm_elapsed nil)
(var jm_allowed nil)
(var jm_variables nil)
(var jm_capture nil)
(var jm_restore nil)
(var jm_run nil)
(JR/aliasClass (curenv) "GDSceneSave/")
(var Profiles/jproto nil)
(var Profiles/jnew_2 nil)
(var Profiles/jm_allows nil)
(var Definition/jproto nil)
(var Definition/jnew_0 nil)
(var Definition/jm_variable nil)
(var Definition/jm_anyType nil)

# Java member class Profiles
(def- jenv_Profiles (make-env (curenv)))
(each jform '[
# Java class Profiles
(var jproto nil)
(var jnew_2 nil)
(var jm_allows nil)

        
(set jnew_2 (fn jnew_2 [_standard _names]
    (var this (JR/constructorTable @{:jclass "Profiles" :jname "org.allbinary.game.canvas.Profiles" :f_standard false :f_names nil} jproto))
        
        
            (set (this :f_standard) _standard)
            (set (this :f_names) (JR/split _names ","))
    this))
        
(set jm_allows (fn jm_allows [this _profile]
    (label jreturn
            (do (def jeach (JR/iterableValues (JR/split _profile ","))) (var jindex 0)
                (while (< jindex (length jeach)) (var _candidate (jeach jindex)) (++ jindex)
                    (while true
                (var _value (JR/trim _candidate))
                (if (and (or (= _value "") (= (GDSceneSave/jstatic_DEFAULT) _value)) (this :f_standard))
                    (do
                    (return jreturn true)))
                (if (= _value "")
                    (do
                    (break)))
                (do (def jeach (JR/iterableValues (this :f_names))) (var jindex 0)
                    (while (< jindex (length jeach)) (var _name (jeach jindex)) (++ jindex)
                        (do
                    (if (= _value (JR/trim _name))
                        (do
                        (return jreturn true)))))) (break))))
            (return jreturn false))))

(set jproto @{:java-type "Profiles" :java-interfaces [] :jm_allows jm_allows :types_jm_allows_1 ["Any" "String" ]  :jm_allows_1 jm_allows})

] (eval jform jenv_Profiles))
(JR/mergeClass (curenv) jenv_Profiles "Profiles/")

# Java member class Definition
(def- jenv_Definition (make-env (curenv)))
(each jform '[
# Java class Definition
(var jproto nil)
(var jnew_0 nil)
(var jm_variable nil)
(var jm_anyType nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "Definition" :jname "org.allbinary.game.canvas.Definition" :f_profiles nil :f_types nil :f_globals nil :f_locals nil} jproto))
        (put this :f_profiles (HashMap/jnew_0))
        (put this :f_types (HashMap/jnew_0))
        (put this :f_globals (ArrayList/jnew_0))
        (put this :f_locals (ArrayList/jnew_0))
    this))

        
(set jm_variable (fn jm_variable [this _name _global]
            (if _global
                (do
                (JR/invoke (this :f_globals) :jm_add _name))
                (do
                (JR/invoke (this :f_locals) :jm_add _name)))))
        
(set jm_anyType (fn jm_anyType [this _name _factory _standard _profiles]
            (JR/invoke (this :f_profiles) :jm_put _name (Profiles/jnew_2 _standard _profiles))
            (JR/invoke (this :f_types) :jm_put _name _factory)))

(set jproto @{:java-type "Definition" :java-interfaces [] :jm_variable jm_variable :types_jm_variable_2 ["Any" "String" "BOOLEAN" ]  :jm_variable_2 jm_variable :jm_anyType jm_anyType :types_jm_anyType_4 ["Any" "String" "GDExtensionObjectList" "BOOLEAN" "String" ]  :jm_anyType_4 jm_anyType})

] (eval jform jenv_Definition))
(JR/mergeClass (curenv) jenv_Definition "Definition/")

(set jstatic_DEFAULT (fn jstatic_DEFAULT []
  (when (= jcell_DEFAULT :jnone) (set jcell_DEFAULT "default"))
  jcell_DEFAULT))
(set jsetstatic_DEFAULT (fn jsetstatic_DEFAULT [value] (set jcell_DEFAULT value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDSceneSave" :jname "org.allbinary.game.canvas.GDSceneSave" :f_settings nil :f_saveFrame 0 :f_loadFrame 0 :f_lastSave 0 :f_lastLoad 0 :f_saved false :f_loaded false} jproto))
    (put this :f_settings (HashMap/jnew_0))
    (put this :f_saveFrame (JR/i32 (- 1)))
    (put this :f_loadFrame (JR/i32 (- 1)))
    (put this :f_lastSave (JR/i32 (- 1)))
    (put this :f_lastLoad (JR/i32 (- 1)))
    
    
    this))

    
(set jm_clear (fn jm_clear [this]
        (set (this :f_saveFrame) (JR/i32 (- 1)))
        (set (this :f_loadFrame) (JR/i32 (- 1)))
        (set (this :f_lastSave) (JR/i32 (- 1)))
        (set (this :f_lastLoad) (JR/i32 (- 1)))
        (JR/invoke (this :f_settings) :jm_clear)))
    
(set jm_configure (fn jm_configure [this _name _standard _profiles]
        (JR/invoke (this :f_settings) :jm_put _name (Profiles/jnew_2 _standard _profiles))))
    
(set jm_completed (fn jm_completed [this _save _success _frame]
        (if _save (and (= (this :f_saveFrame) _frame) (= (this :f_saved) _success)) (and (= (this :f_loadFrame) _frame) (= (this :f_loaded) _success)))))
    
(set jm_elapsed (fn jm_elapsed [this _save _now]
        (var _then (if _save (this :f_lastSave) (this :f_lastLoad)))
        (if (JR/llt _then 0) (JR/i32 (- 1)) (* (JR/l2d (JR/lsub _now _then)) 0.001))))
    
(set jm_allowed (fn jm_allowed [this _variable _profile]
        (if (JR/invoke (this :f_settings) :jm_containsKey _variable)
            (do
            (break (JR/invoke (JR/invoke (this :f_settings) :jm_get _variable) :jm_allows _profile))))
        (break (or (= _profile "") (= (jstatic_DEFAULT) _profile)))))
    
(set jm_variables (fn jm_variables [this _vars _scope _names _profile _data _save]
        (do (def jeach (JR/iterableValues _names)) (var jindex 0)
            (while (< jindex (length jeach)) (var _name (jeach jindex)) (++ jindex)
                (while true
            (if (not (JR/invoke this :jm_allowed _name _profile))
                (do
                (break)))
            (if _save
                (do
                (var _value (JR/invoke _vars :jm_get _scope _name))
                (if (or (or (JR/instanceOf _value "Number") (JR/instanceOf _value "String")) (JR/instanceOf _value "Boolean"))
                    (do
                    (JR/invoke _data :jm_put _name _value))))
                (if (JR/invoke _data :jm_has _name)
                (do
                (JR/invoke _vars :jm_set _scope _name (JR/invoke _data :jm_get _name))))) (break))))))
    
(set jm_capture (fn jm_capture [_factory]
        (var _records (JSONArray/jnew_0))
        (do
            (var _i 0)
            (while (< (let [jv _i] jv) (JR/invoke (_factory :f_instances) :jm_size))
                (while true
            (var _layer (JR/invoke (_factory :f_instances) :jm_get _i))
            (if (JR/invoke _layer :jm_isDestroyed)
                (do
                (break)))
            (var _anyType (_layer :f_gdObject))
            (var _row (JSONObject/jnew_0))
            (JR/invoke _row :jm_put "x" (JR/invoke _anyType :jm_X))
            (JR/invoke _row :jm_put "y" (JR/invoke _anyType :jm_Y))
            (JR/invoke _row :jm_put "angle" (JR/invoke _anyType :jm_Angle))
            (JR/invoke _row :jm_put "animation" (_anyType :f_animation))
            (JR/invoke _row :jm_put "z" (_anyType :f_zOrder))
            (JR/invoke _row :jm_put "layer" (_anyType :f_gdLayerName))
            (JR/invoke _row :jm_put "visible" (JR/invoke _layer :jm_isVisible))
            (JR/invoke _records :jm_put _row) (break))
                (do (set _i (JR/i32 (+ _i 1))))))
        _records))
    
(set jm_restore (fn jm_restore [_state _factory _records]
        (do
            (var _i (JR/i32 (- (JR/invoke (_factory :f_instances) :jm_size) 1)))
            (while (>= (let [jv _i] jv) (JR/invoke _records :jm_length))
                (do
            (JR/invoke (JR/invoke (_factory :f_instances) :jm_get _i) :jm_setDestroyed true))
                (do (set _i (JR/i32 (- _i 1))))))
        (do
            (var _i 0)
            (while (< (let [jv _i] jv) (JR/invoke _records :jm_length))
                (do
            (var _row (JR/invoke _records :jm_getJSONObject _i))
            (var _x (JR/invoke _row :jm_getInt "x"))
            (var _y (JR/invoke _row :jm_getInt "y"))
            (var _layerName (JR/invoke _row :jm_getString "layer"))
            (var _layer (if (< _i (JR/invoke (_factory :f_instances) :jm_size)) (JR/invoke (_factory :f_instances) :jm_get _i) (JR/invoke _factory :jm_create _state _x _y _layerName)))
            (var _anyType (_layer :f_gdObject))
            (set (_anyType :f_gdLayerName) _layerName)
            (set (_anyType :f_zOrder) (JR/invoke _row :jm_getInt "z"))
            (JR/invoke _layer :jm_setPosition _x _y (_anyType :f_zOrder))
            (JR/invoke _layer :jm_updateGDObject 0)
            (if (JR/invoke _anyType :jm_setAnimationByIndex (JR/invoke _row :jm_getInt "animation"))
                (do
                (JR/invoke _layer :jm_resetAnimation)))
            (JR/invoke _anyType :jm_setAngle (JR/i16 (JR/invoke _row :jm_getInt "angle")) _layer)
            (if (JR/invoke _state :jm_hasPhysics)
                (do
                (JR/invoke (JR/invoke _state :jm_physics) :jm_restorePlacement _layer)))
            (JR/invoke _layer :jm_setVisible (JR/invoke _row :jm_getBoolean "visible")))
                (do (set _i (JR/i32 (+ _i 1))))))))
    
(set jm_run (fn jm_run [this _state _scene _globals _definition _slot _profile _save _client]
        (var _name (string "GDState_" (JR/str (JR/replace (JR/replace _slot (get "/" 0) (get "_" 0)) (get "\\" 0) (get "_" 0)))))
        (try
            (do
            (var _data nil)
            (if _save
                (do
                (set _data (JSONObject/jnew_0))
                (JR/invoke _data :jm_put "globals" (JSONObject/jnew_0))
                (JR/invoke _data :jm_put "scene" (JSONObject/jnew_0))
                (JR/invoke _data :jm_put "sprites" (JSONObject/jnew_0)))
                (do
                (set _data (JR/invoke (JR/invoke (JR/invoke _state :jm_load _name _client false) :jm_getJSONObject "snapshot") :jm_getJSONObject "value"))))
            (JR/invoke this :jm_variables (_state :f_variables) _globals (_definition :f_globals) _profile (JR/invoke _data :jm_getJSONObject "globals") _save)
            (JR/invoke this :jm_variables (_state :f_variables) _scene (_definition :f_locals) _profile (JR/invoke _data :jm_getJSONObject "scene") _save)
            (var _sprites (JR/invoke _data :jm_getJSONObject "sprites"))
            (do (def jeach (JR/iterableValues (JR/invoke (_definition :f_types) :jm_keySet))) (var jindex 0)
                (while (< jindex (length jeach)) (var _type (jeach jindex)) (++ jindex)
                    (while true
                (if (not (JR/invoke (JR/invoke (_definition :f_profiles) :jm_get _type) :jm_allows _profile))
                    (do
                    (break)))
                (var _factory (JR/invoke (_definition :f_types) :jm_get _type))
                (if _save
                    (do
                    (JR/invoke _sprites :jm_put _type (jm_capture _factory)))
                    (if (JR/invoke _sprites :jm_has _type)
                    (do
                    (jm_restore _state _factory (JR/invoke _sprites :jm_getJSONArray _type))))) (break))))
            (if _save
                (do
                (JR/invoke _state :jm_storeValue _name (JSONObject/jnew_0) "snapshot" _data _client)
                (set (this :f_lastSave) (JR/invoke _state :jm_sceneTime))
                (set (this :f_saved) true))
                (do
                (set (this :f_lastLoad) (JR/invoke _state :jm_sceneTime))
                (set (this :f_loaded) true))))
            ([jerror jfiber] (do (def jexception (JR/javaException jerror)) (cond (or (JR/exceptionIs jexception "Exception"))
            (do (var _failure jexception)
            (if _save
                (do
                (set (this :f_saved) false))
                (do
                (set (this :f_loaded) false)))) (propagate jerror jfiber)))))
        (if _save
            (do
            (set (this :f_saveFrame) (JR/invoke _state :jm_frameIndex)))
            (do
            (set (this :f_loadFrame) (JR/invoke _state :jm_frameIndex))))
        (if _save (this :f_saved) (this :f_loaded))))

(set jproto @{:java-type "GDSceneSave" :java-interfaces [] :jm_clear jm_clear :jm_clear_0 jm_clear :jm_configure jm_configure :types_jm_configure_3 ["Any" "String" "BOOLEAN" "String" ]  :jm_configure_3 jm_configure :jm_completed jm_completed :jm_completed_3 jm_completed :jm_elapsed jm_elapsed :jm_elapsed_2 jm_elapsed :jm_allowed jm_allowed :types_jm_allowed_2 ["Any" "String" "String" ]  :jm_allowed_2 jm_allowed :jm_variables jm_variables :types_jm_variables_6 ["Any" "GDInstructionVariables" "Any" "ArrayList" "String" "JSONObject" "BOOLEAN" ]  :jm_variables_6 jm_variables :jm_run jm_run :types_jm_run_8 ["Any" "GDInstructionState" "GDSceneGlobals" "GDGlobals" "Definition" "String" "String" "BOOLEAN" "AbeClientInformationInterface" ]  :jm_run_8 jm_run})


