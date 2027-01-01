;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;; Local save slots for primitive scene variables and sprite placements. 
(ns GDSceneSave)

(JR/register 'GDSceneSave nil '[])

(def jsv_DEFAULT (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_DEFAULT [] (JR/ensure-init jclinit-state jclinit) @jsv_DEFAULT)
(defn jstatic_set_DEFAULT [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_DEFAULT v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_DEFAULT "default")
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :settings nil)
  (JR/fdefault this :saveFrame 0)
  (JR/fdefault this :loadFrame 0)
  (JR/fdefault this :lastSave 0)
  (JR/fdefault this :lastLoad 0)
  (JR/fdefault this :saved false)
  (JR/fdefault this :loaded false)
    (JR/fset this :settings (JR/jvm-new java.util.HashMap))
    (JR/fset this :saveFrame (unchecked-int (unchecked-negate (JR/c2i 1))))
    (JR/fset this :loadFrame (unchecked-int (unchecked-negate (JR/c2i 1))))
    (JR/fset this :lastSave (unchecked-int (unchecked-negate (JR/c2i 1))))
    (JR/fset this :lastLoad (unchecked-int (unchecked-negate (JR/c2i 1))))
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDSceneSave)] (jinit_0 o) o))

    
(defn jm_clear_0 [this]
  (let []
        (JR/fset this :saveFrame (unchecked-int (unchecked-negate (JR/c2i 1))))
        (JR/fset this :loadFrame (unchecked-int (unchecked-negate (JR/c2i 1))))
        (JR/fset this :lastSave (unchecked-int (unchecked-negate (JR/c2i 1))))
        (JR/fset this :lastLoad (unchecked-int (unchecked-negate (JR/c2i 1))))
        (JR/invoke (JR/fget this :settings) :jm_clear_0)))

    
(defn jm_configure_3 [this p_name p_standard p_profiles]
  (let [ l_name p_name l_standard p_standard l_profiles p_profiles]
        (JR/invoke (JR/fget this :settings) :jm_put_2 l_name (GDSceneSave_Profiles/jnew_2 l_standard l_profiles))))
(JR/signature 'GDSceneSave :jm_configure_3 "Ljava/lang/String;ZLjava/lang/String;" 'jm_configure_3)

    
(defn jm_completed_3 [this p_save p_success p_frame]
  (let [ l_save p_save l_success p_success l_frame p_frame]
        (if l_save (and (== (JR/fget this :saveFrame) l_frame) (= (JR/fget this :saved) l_success)) (and (== (JR/fget this :loadFrame) l_frame) (= (JR/fget this :loaded) l_success)))))
(JR/signature 'GDSceneSave :jm_completed_3 "ZZJ" 'jm_completed_3)

    
(defn jm_elapsed_2 [this p_save p_now]
  (let [ l_save p_save l_now p_now l_then (volatile! nil)]
        (vreset! l_then (if l_save (JR/fget this :lastSave) (JR/fget this :lastLoad)))
        (if (< @l_then 0) (unchecked-int (unchecked-negate (JR/c2i 1))) (* (double (JR/c2i (unchecked-subtract l_now @l_then))) 0.001))))
(JR/signature 'GDSceneSave :jm_elapsed_2 "ZJ" 'jm_elapsed_2)

    
(defn jm_allowed_2 [this p_variable p_profile]
  (let [ l_variable p_variable l_profile p_profile](JR/method
        (if (JR/invoke (JR/fget this :settings) :jm_containsKey_1 l_variable)
            (do
            (JR/jreturn (JR/invoke (JR/invoke (JR/fget this :settings) :jm_get_1 l_variable) :jm_allows_1 l_profile))))
        (or (JR/invoke l_profile :jm_isEmpty_0) (JR/invoke (GDSceneSave/jstatic_DEFAULT) :jm_equals_1 l_profile)))))
(JR/signature 'GDSceneSave :jm_allowed_2 "Ljava/lang/String;Ljava/lang/String;" 'jm_allowed_2)

    
(defn jm_variables_6 [this p_vars p_scope p_names p_profile p_data p_save]
  (let [ l_vars p_vars l_scope p_scope l_names p_names l_profile p_profile l_data p_data l_save p_save l_value (volatile! nil) l_ (volatile! nil) l_name (volatile! nil)]
        (let [jfe_N91577 (JR/invoke l_names :jm_iterator_0)]
            (JR/jwhile false true (JR/invoke jfe_N91577 :jm_hasNext_0) (vreset! l_name (JR/invoke jfe_N91577 :jm_next_0))
            (if (not (GDSceneSave/jm_allowed_2 this @l_name l_profile))
                (do
                (JR/jcontinue)))
            (if l_save
                (do
                (vreset! l_value (JR/invoke l_vars :jm_get_2 l_scope @l_name))
                (if (or (or (JR/instance-of @l_value java.lang.Number) (string? @l_value)) (JR/instance-of @l_value java.lang.Boolean))
                    (do
                    (JR/invoke l_data :jm_put_2 @l_name @l_value))))
                (if (JR/invoke l_data :jm_has_1 @l_name)
                (do
                (JR/invoke l_vars :jm_set_3 l_scope @l_name (JR/invoke l_data :jm_get_1 @l_name)))))))))
(JR/signature 'GDSceneSave :jm_variables_6 "Lorg/allbinary/game/canvas/GDInstructionVariables;Ljava/lang/Object;Ljava/util/ArrayList;Ljava/lang/String;Lorg/json/me/JSONObject;Z" 'jm_variables_6)

    
(defn jm_capture_1 [p_factory]
  (let [this nil l_factory p_factory l_records (volatile! nil) l_layer (volatile! nil) l_anyType (volatile! nil) l_row (volatile! nil) l_i (volatile! nil)]
        (vreset! l_records (JSONArray/jnew_0))
        (do (vreset! l_i 0)
            (JR/jfor false true (< @l_i (JR/invoke (JR/fget l_factory :instances) :jm_size_0)) (do (JR/vinc l_i 1 :int false))
            (vreset! l_layer (JR/invoke (JR/fget l_factory :instances) :jm_get_1 @l_i))
            (if (JR/invoke @l_layer :jm_isDestroyed_0)
                (do
                (JR/jcontinue)))
            (vreset! l_anyType (JR/fget @l_layer :gdObject))
            (vreset! l_row (JSONObject/jnew_0))
            (JR/invoke @l_row :jm_put_2 "x" (JR/invoke @l_anyType :jm_X_0))
            (JR/invoke @l_row :jm_put_2 "y" (JR/invoke @l_anyType :jm_Y_0))
            (JR/invoke @l_row :jm_put_2 "angle" (JR/invoke @l_anyType :jm_Angle_0))
            (JR/invoke @l_row :jm_put_2 "animation" (JR/fget @l_anyType :animation))
            (JR/invoke @l_row :jm_put_2 "z" (JR/fget @l_anyType :zOrder))
            (JR/invoke @l_row :jm_put_2 "layer" (JR/fget @l_anyType :gdLayerName))
            (JR/invoke @l_row :jm_put_2 "visible" (JR/invoke @l_layer :jm_isVisible_0))
            (JR/invoke @l_records :jm_put_1 @l_row)))
        @l_records))

    
(defn jm_restore_3 [p_state p_factory p_records]
  (let [this nil l_state p_state l_factory p_factory l_records p_records l_i (volatile! nil) l_row (volatile! nil) l_x (volatile! nil) l_y (volatile! nil) l_layerName (volatile! nil) l_layer (volatile! nil) l_anyType (volatile! nil)]
        (do (vreset! l_i (unchecked-int (unchecked-subtract (JR/invoke (JR/fget l_factory :instances) :jm_size_0) 1)))
            (JR/jfor false false (>= @l_i (JR/invoke l_records :jm_length_0)) (do (JR/vinc l_i -1 :int false))
            (JR/invoke (JR/invoke (JR/fget l_factory :instances) :jm_get_1 @l_i) :jm_setDestroyed_1 true)))
        (do (vreset! l_i 0)
            (JR/jfor false false (< @l_i (JR/invoke l_records :jm_length_0)) (do (JR/vinc l_i 1 :int false))
            (vreset! l_row (JR/invoke l_records :jm_getJSONObject_1 @l_i))
            (vreset! l_x (JR/invoke @l_row :jm_getInt_1 "x"))
            (vreset! l_y (JR/invoke @l_row :jm_getInt_1 "y"))
            (vreset! l_layerName (JR/invoke @l_row :jm_getString_1 "layer"))
            (vreset! l_layer (if (< @l_i (JR/invoke (JR/fget l_factory :instances) :jm_size_0)) (JR/invoke (JR/fget l_factory :instances) :jm_get_1 @l_i) (JR/invoke l_factory :jm_create_4 l_state @l_x @l_y @l_layerName)))
            (vreset! l_anyType (JR/fget @l_layer :gdObject))
            (JR/fset @l_anyType :gdLayerName @l_layerName)
            (JR/fset @l_anyType :zOrder (JR/invoke @l_row :jm_getInt_1 "z"))
            (JR/invoke @l_layer :jm_setPosition_3 @l_x @l_y (JR/fget @l_anyType :zOrder))
            (JR/invoke @l_layer :jm_updateGDObject_1 0)
            (if (JR/invoke @l_anyType :jm_setAnimationByIndex_1 (JR/invoke @l_row :jm_getInt_1 "animation"))
                (do
                (JR/invoke @l_layer :jm_resetAnimation_0)))
            (JR/invoke @l_anyType :jm_setAngle_2 (JR/i16 (JR/invoke @l_row :jm_getInt_1 "angle")) @l_layer)
            (if (JR/invoke l_state :jm_hasPhysics_0)
                (do
                (JR/invoke (JR/invoke l_state :jm_physics_0) :jm_restorePlacement_1 @l_layer)))
            (JR/invoke @l_layer :jm_setVisible_1 (JR/invoke @l_row :jm_getBoolean_1 "visible"))))))

    
(defn jm_run_8 [this p_state p_scene p_globals p_definition p_slot p_profile p_save p_client]
  (let [ l_state p_state l_scene p_scene l_globals p_globals l_definition p_definition l_slot p_slot l_profile p_profile l_save p_save l_client p_client l_name (volatile! nil) l_data (volatile! nil) l_sprites (volatile! nil) l_factory (volatile! nil) l_ (volatile! nil) l_type (volatile! nil) l_failure (volatile! nil)]
        (vreset! l_name (str (JR/s "GDState_") (JR/s (JR/invoke (JR/invoke l_slot :jm_replace_2 \/ \_) :jm_replace_2 \\ \_))))
        (try (do
            (vreset! l_data nil)
            (if l_save
                (do
                (vreset! l_data (JSONObject/jnew_0))
                (JR/invoke @l_data :jm_put_2 "globals" (JSONObject/jnew_0))
                (JR/invoke @l_data :jm_put_2 "scene" (JSONObject/jnew_0))
                (JR/invoke @l_data :jm_put_2 "sprites" (JSONObject/jnew_0)))
                (do
                (vreset! l_data (JR/invoke (JR/invoke (JR/invoke l_state :jm_load_3 @l_name l_client false) :jm_getJSONObject_1 "snapshot") :jm_getJSONObject_1 "value"))))
            (GDSceneSave/jm_variables_6 this (JR/fget l_state :variables) l_globals (JR/fget l_definition :globals) l_profile (JR/invoke @l_data :jm_getJSONObject_1 "globals") l_save)
            (GDSceneSave/jm_variables_6 this (JR/fget l_state :variables) l_scene (JR/fget l_definition :locals) l_profile (JR/invoke @l_data :jm_getJSONObject_1 "scene") l_save)
            (vreset! l_sprites (JR/invoke @l_data :jm_getJSONObject_1 "sprites"))
            (let [jfe_N94819 (JR/invoke (JR/invoke (JR/fget l_definition :types) :jm_keySet_0) :jm_iterator_0)]
                (JR/jwhile false true (JR/invoke jfe_N94819 :jm_hasNext_0) (vreset! l_type (JR/invoke jfe_N94819 :jm_next_0))
                (if (not (JR/invoke (JR/invoke (JR/fget l_definition :profiles) :jm_get_1 @l_type) :jm_allows_1 l_profile))
                    (do
                    (JR/jcontinue)))
                (vreset! l_factory (JR/invoke (JR/fget l_definition :types) :jm_get_1 @l_type))
                (if l_save
                    (do
                    (JR/invoke @l_sprites :jm_put_2 @l_type (GDSceneSave/jm_capture_1 @l_factory)))
                    (if (JR/invoke @l_sprites :jm_has_1 @l_type)
                    (do
                    (GDSceneSave/jm_restore_3 l_state @l_factory (JR/invoke @l_sprites :jm_getJSONArray_1 @l_type)))))))
            (if l_save
                (do
                (JR/invoke l_state :jm_storeValue_5 @l_name (JSONObject/jnew_0) "snapshot" @l_data l_client)
                (JR/fset this :lastSave (JR/invoke l_state :jm_sceneTime_0))
                (JR/fset this :saved true))
                (do
                (JR/fset this :lastLoad (JR/invoke l_state :jm_sceneTime_0))
                (JR/fset this :loaded true))))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_failure je)
            (if l_save
                (do
                (JR/fset this :saved false))
                (do
                (JR/fset this :loaded false)))) :else (throw jt)))))
        (if l_save
            (do
            (JR/fset this :saveFrame (JR/invoke l_state :jm_frameIndex_0)))
            (do
            (JR/fset this :loadFrame (JR/invoke l_state :jm_frameIndex_0))))
        (if l_save (JR/fget this :saved) (JR/fget this :loaded))))
(JR/signature 'GDSceneSave :jm_run_8 "Lorg/allbinary/game/canvas/GDInstructionState;Lorg/allbinary/game/canvas/GDSceneGlobals;Lorg/allbinary/game/canvas/GDGlobals;Lorg/allbinary/game/canvas/GDSceneSave$Definition;Ljava/lang/String;Ljava/lang/String;ZLorg/allbinary/logic/system/security/licensing/AbeClientInformationInterface;" 'jm_run_8)


(ns GDSceneSave_Profiles)

(JR/register 'GDSceneSave_Profiles nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :standard false)
  (JR/fdefault this :names nil)
  this)

        
(defn jinit_2 [this p_standard p_names]
  (let [ l_standard p_standard l_names p_names]
    nil (jinitfields this)
            (JR/fset this :standard l_standard)
            (JR/fset this :names (JR/invoke l_names :jm_split_1 ",")))
  this)

(defn jnew_2 [p_standard p_names ]
  (let [o (JR/alloc 'GDSceneSave_Profiles)] (jinit_2 o p_standard p_names) o))

        
(defn jm_allows_1 [this p_profile]
  (let [ l_profile p_profile l_value (volatile! nil) l_ (volatile! nil) l_name (volatile! nil) l_ (volatile! nil) l_candidate (volatile! nil)](JR/method
            (let [jfe_N89297 (JR/invoke l_profile :jm_split_1 ",") jfi_N89297 (volatile! 0)]
                (JR/jfor false true (< @jfi_N89297 (JR/alen jfe_N89297)) (vswap! jfi_N89297 inc) (vreset! l_candidate (JR/aget* jfe_N89297 @jfi_N89297))
                (vreset! l_value (JR/invoke @l_candidate :jm_trim_0))
                (if (and (or (JR/invoke @l_value :jm_isEmpty_0) (JR/invoke (GDSceneSave/jstatic_DEFAULT) :jm_equals_1 @l_value)) (JR/fget this :standard))
                    (do
                    (JR/jreturn true)))
                (if (JR/invoke @l_value :jm_isEmpty_0)
                    (do
                    (JR/jcontinue)))
                (let [jfe_N89480 (JR/fget this :names) jfi_N89480 (volatile! 0)]
                    (JR/jfor false false (< @jfi_N89480 (JR/alen jfe_N89480)) (vswap! jfi_N89480 inc) (vreset! l_name (JR/aget* jfe_N89480 @jfi_N89480))
                    (if (JR/sequals @l_value (JR/invoke @l_name :jm_trim_0))
                        (do
                        (JR/jreturn true)))))))
            false)))
(JR/signature 'GDSceneSave_Profiles :jm_allows_1 "Ljava/lang/String;" 'jm_allows_1)


(ns GDSceneSave_Definition)

(JR/register 'GDSceneSave_Definition nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :profiles nil)
  (JR/fdefault this :types nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :locals nil)
        (JR/fset this :profiles (JR/jvm-new java.util.HashMap))
        (JR/fset this :types (JR/jvm-new java.util.HashMap))
        (JR/fset this :globals (JR/jvm-new java.util.ArrayList))
        (JR/fset this :locals (JR/jvm-new java.util.ArrayList))
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDSceneSave_Definition)] (jinit_0 o) o))

        
(defn jm_variable_2 [this p_name p_global]
  (let [ l_name p_name l_global p_global]
            (if l_global
                (do
                (JR/invoke (JR/fget this :globals) :jm_add_1 l_name))
                (do
                (JR/invoke (JR/fget this :locals) :jm_add_1 l_name)))))
(JR/signature 'GDSceneSave_Definition :jm_variable_2 "Ljava/lang/String;Z" 'jm_variable_2)

        
(defn jm_anyType_4 [this p_name p_factory p_standard p_profiles]
  (let [ l_name p_name l_factory p_factory l_standard p_standard l_profiles p_profiles]
            (JR/invoke (JR/fget this :profiles) :jm_put_2 l_name (GDSceneSave_Profiles/jnew_2 l_standard l_profiles))
            (JR/invoke (JR/fget this :types) :jm_put_2 l_name l_factory)))
(JR/signature 'GDSceneSave_Definition :jm_anyType_4 "Ljava/lang/String;Lorg/allbinary/game/canvas/GDExtensionObjectList;ZLjava/lang/String;" 'jm_anyType_4)



