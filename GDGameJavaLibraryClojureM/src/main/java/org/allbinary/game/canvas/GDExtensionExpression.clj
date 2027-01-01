;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;; Event-based extension wrapper with a fresh parameter and object scope on every invocation. 
(ns GDExtensionExpression)

(JR/register 'GDExtensionExpression 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :game nil)
  (JR/fdefault this :registry nil)
  (JR/fdefault this :names nil)
  (JR/fdefault this :result nil)
    (JR/fset this :result 0)
  this)

    
(defn jinit_4 [this p_id p_game p_registry p_names]
  (let [ l_id p_id l_game p_game l_registry p_registry l_names p_names]
        (GDNode/jinit_1 this l_id) (jinitfields this)
        (JR/fset this :game l_game)
        (JR/fset this :names l_names)
        (JR/fset this :registry l_registry))
  this)

(defn jnew_4 [p_id p_game p_registry p_names ]
  (let [o (JR/alloc 'GDExtensionExpression)] (jinit_4 o p_id p_game p_registry p_names) o))

    
(defn jm_processExtensionParams_4 [this p_objects p_ints p_longs p_floats]
  (let [ l_objects p_objects l_ints p_ints l_longs p_longs l_floats p_floats l_frame (volatile! nil) l_ (volatile! nil) l_entry (volatile! nil) l_i (volatile! nil) l_ (volatile! nil) l_problem (volatile! nil)](JR/method
        (vreset! l_frame (GDExtensionExpression_Frame/jnew_3 (JR/scall 'GDSceneGlobals :jm_current_0) (JR/fget this :game) (JR/fget this :registry)))
        (if (and (and (some? l_objects) (> (JR/alen l_objects) 0)) (JR/instance-of (JR/aget* l_objects 0) java.util.HashMap))
            (do
            (let [jfe_N101953 (JR/invoke (JR/invoke (JR/aget* l_objects 0) :jm_entrySet_0) :jm_iterator_0)]
                (JR/jwhile false false (JR/invoke jfe_N101953 :jm_hasNext_0) (vreset! l_entry (JR/invoke jfe_N101953 :jm_next_0))
                (if (JR/instance-of (JR/invoke @l_entry :jm_getValue_0) 'GDGameLayer)
                    (do
                    (JR/invoke @l_frame :jm_bind_2 (JR/s (JR/invoke @l_entry :jm_getKey_0)) (JR/invoke @l_entry :jm_getValue_0))))))))
        (do (vreset! l_i 1)
            (JR/jfor false false (< @l_i (JR/alen (JR/fget this :names))) (do (JR/vinc l_i 1 :int false))
            (if (and (and (some? l_objects) (< @l_i (JR/alen l_objects))) (some? (JR/aget* l_objects @l_i)))
                (do
                (JR/invoke @l_frame :jm_bind_2 (JR/aget* (JR/fget this :names) @l_i) (JR/aget* l_objects @l_i)))
                (if (and (some? l_ints) (< @l_i (JR/alen l_ints)))
                (do
                (JR/invoke @l_frame :jm_bind_2 (JR/aget* (JR/fget this :names) @l_i) (JR/aget* l_ints @l_i)))))))
        (try (do
            (if (and (and (some? l_objects) (> (JR/alen l_objects) 0)) (let [ja (JR/aget* l_objects 0)] (and (some? ja) (.isArray (class ja)) (not (.isPrimitive (.getComponentType (class ja)))))))
                (do
                (let [jfe_N102653 (JR/invoke (JR/aget* l_objects 0) :jm_iterator_0)]
                    (JR/jwhile false false (JR/invoke jfe_N102653 :jm_hasNext_0) (vreset! l_entry (JR/invoke jfe_N102653 :jm_next_0))
                    (JR/invoke @l_frame :jm_defaultValue_3 (JR/aget* @l_entry 0) (JR/aget* @l_entry 1) (JR/aget* @l_entry 2))))))
            (JR/invoke this :jm_evaluate_1 @l_frame)
            (JR/fset this :result (if (JR/fget @l_frame :hasReturn) (JR/fget @l_frame :returned) (JR/s (JR/fget @l_frame :result))))
            (JR/jreturn true))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_problem je)
            (JR/jthrow (JR/jvm-new java.lang.IllegalStateException @l_problem))) :else (throw jt))))))))
(JR/signature 'GDExtensionExpression :jm_processExtensionParams_4 "[Ljava/lang/Object;[I[J[F" 'jm_processExtensionParams_4)

    
(defn jm_applyTo_3 [this p_caller p_layer p_defaults]
  (let [ l_caller p_caller l_layer p_layer l_defaults p_defaults l_args (volatile! nil) l_argument (volatile! nil) l_i (volatile! nil)]
        (vreset! l_args (JR/anew "Object" 1 (JR/alen (JR/fget this :names))))
        (JR/aset* @l_args 0 l_defaults)
        (JR/aset* @l_args 1 l_layer)
        (JR/aset* @l_args 2 (JR/invoke l_caller :jm_p_1 1))
        (do (vreset! l_i 3)
            (JR/jfor false false (< @l_i (JR/alen @l_args)) (do (JR/vinc l_i 1 :int false))
            (vreset! l_argument (JR/invoke l_caller :jm_p_1 (unchecked-int (unchecked-subtract @l_i 1))))
            (if (JR/invoke this :jm_numericParameter_1 @l_i)
                (do
                (JR/aset* @l_args @l_i (JR/s (JR/invoke l_caller :jm_n_1 (unchecked-int (unchecked-subtract @l_i 1))))))
                (do
                (JR/aset* @l_args @l_i @l_argument)))))
        (GDExtensionExpression/jm_processExtensionParams_4 this @l_args (JR/anew "INT" 1 (JR/alen @l_args)) (JR/anew "LONG" 1 (JR/alen @l_args)) (JR/anew "FLOAT" 1 (JR/alen @l_args)))))
(JR/signature 'GDExtensionExpression :jm_applyTo_3 "Lorg/allbinary/game/canvas/GDInstruction;Lorg/allbinary/game/layer/GDGameLayer;[[Ljava/lang/String;" 'jm_applyTo_3)

    
(defn jm_processBehavior_6 [this p_scene p_params p_types p_index p_picks p_factories]
  (let [ l_scene p_scene l_params p_params l_types p_types l_index p_index l_picks p_picks l_factories p_factories l_frame (volatile! nil) l_layers (volatile! nil) l_layer (volatile! nil) l_args (volatile! nil) l_p (volatile! nil) l_valueIndex (volatile! nil) l_i (volatile! nil)]
        (vreset! l_frame (GDExtensionExpression_Frame/jnew_3 l_scene (JR/fget this :game) (JR/fget this :registry)))
        (vreset! l_layers (JR/jvm-new java.util.ArrayList))
        (JR/fset @l_frame :context l_picks)
        (JR/invoke @l_frame :jm_collect_2 (JR/aget* l_params 0) @l_layers)
        (do (vreset! l_i 0)
            (JR/jfor false true (< @l_i (JR/invoke @l_layers :jm_size_0)) (do (JR/vinc l_i 1 :int false))
            (vreset! l_layer (JR/invoke @l_layers :jm_get_1 @l_i))
            (if (and (>= l_index 0) (not (== @l_i l_index)))
                (do
                (JR/jcontinue)))
            (if (and (and (> (JR/alen l_picks) 0) (not (GDExtensionExpression/jm_contains_2 l_picks @l_layer))) (GDExtensionExpression/jm_hasSelection_2 l_picks @l_layers))
                (do
                (JR/jcontinue)))
            (vreset! l_args (JR/anew "Object" 1 (JR/alen (JR/fget this :names))))
            (JR/aset* @l_args 1 @l_layer)
            (do (vreset! l_p 1)
                (JR/jfor false false (and (< @l_p (JR/alen l_types)) (< @l_p (JR/alen l_params))) (do (JR/vinc l_p 1 :int false))
                (if (and (or (JR/sequals "objectListOrEmptyIfJustDeclared" (JR/aget* l_types @l_p)) (JR/sequals "objectList" (JR/aget* l_types @l_p))) (> (JR/alen l_factories) 0))
                    (do
                    (JR/aset* @l_args (unchecked-int (unchecked-add @l_p 1)) (JR/aget* l_factories 0)))
                    (if (JR/sequals "expression" (JR/aget* l_types @l_p))
                    (do
                    (JR/aset* @l_args (unchecked-int (unchecked-add @l_p 1)) (JR/s (JR/invoke @l_frame :jm_number_1 (JR/aget* l_params @l_p)))))
                    (do
                    (JR/aset* @l_args (unchecked-int (unchecked-add @l_p 1)) (JR/invoke @l_frame :jm_text_1 (JR/aget* l_params @l_p))))))))
            (if (and (and (== (JR/alen @l_args) (unchecked-int (unchecked-add (JR/alen l_types) 2))) (JR/sequals "Value" (JR/aget* (JR/fget this :names) (unchecked-int (unchecked-subtract (JR/alen (JR/fget this :names)) 1))))) (> (JR/alen l_params) (JR/alen l_types)))
                (do
                (vreset! l_valueIndex (if (JR/sequals "=" (JR/aget* l_params (unchecked-int (unchecked-subtract (JR/alen l_types) 1)))) (JR/alen l_types) (unchecked-int (unchecked-add (JR/alen l_types) 1))))
                (if (< @l_valueIndex (JR/alen l_params))
                    (do
                    (JR/aset* @l_args (unchecked-int (unchecked-subtract (JR/alen @l_args) 1)) (JR/invoke @l_frame :jm_number_1 (JR/aget* l_params @l_valueIndex)))))))
            (GDExtensionExpression/jm_processExtensionParams_4 this @l_args (JR/anew "INT" 1 (JR/alen @l_args)) (JR/anew "LONG" 1 (JR/alen @l_args)) (JR/anew "FLOAT" 1 (JR/alen @l_args)))))
        true))
(JR/signature 'GDExtensionExpression :jm_processBehavior_6 "Lorg/allbinary/game/canvas/GDSceneGlobals;[Ljava/lang/String;[Ljava/lang/String;I[Lorg/allbinary/game/layer/GDGameLayer;Lorg/allbinary/game/canvas/GDExtensionObjectList;" 'jm_processBehavior_6)

    
(defn jm_contains_2 [p_picks p_layer]
  (let [this nil l_picks p_picks l_layer p_layer l_ (volatile! nil) l_picked (volatile! nil)](JR/method
        (let [jfe_N105805 l_picks jfi_N105805 (volatile! 0)]
            (JR/jfor false false (< @jfi_N105805 (JR/alen jfe_N105805)) (vswap! jfi_N105805 inc) (vreset! l_picked (JR/aget* jfe_N105805 @jfi_N105805))
            (if (JR/eq @l_picked l_layer)
                (do
                (JR/jreturn true)))))
        false)))

    
(defn jm_hasSelection_2 [p_picks p_layers]
  (let [this nil l_picks p_picks l_layers p_layers l_ (volatile! nil) l_picked (volatile! nil)](JR/method
        (let [jfe_N105988 l_picks jfi_N105988 (volatile! 0)]
            (JR/jfor false false (< @jfi_N105988 (JR/alen jfe_N105988)) (vswap! jfi_N105988 inc) (vreset! l_picked (JR/aget* jfe_N105988 @jfi_N105988))
            (if (JR/invoke l_layers :jm_contains_1 @l_picked)
                (do
                (JR/jreturn true)))))
        false)))

    
(defn jm_initializeBehavior_3 [this p_layers p_behavior p_defaults]
  (let [ l_layers p_layers l_behavior p_behavior l_defaults p_defaults l_variables (volatile! nil) l_initialized (volatile! nil) l_layer (volatile! nil) l_parameters (volatile! nil) l_i (volatile! nil)]
        (vreset! l_variables (JR/fget (JR/fget (JR/scall 'GDSceneGlobals :jm_current_0) :instructions) :variables))
        (vreset! l_initialized (str (JR/s (str (JR/s "__behavior.") (JR/s l_behavior))) (JR/s ".__initialized")))
        (do (vreset! l_i 0)
            (JR/jfor false true (< @l_i (JR/invoke l_layers :jm_size_0)) (do (JR/vinc l_i 1 :int false))
            (vreset! l_layer (JR/invoke l_layers :jm_get_1 @l_i))
            (if (JR/invoke @l_variables :jm_has_2 (JR/fget @l_layer :gdObject) @l_initialized)
                (do
                (JR/jcontinue)))
            (vreset! l_parameters (JR/afrom "Object" 1 [l_defaults @l_layer l_behavior]))
            (GDExtensionExpression/jm_processExtensionParams_4 this @l_parameters (JR/anew "INT" 1 3) (JR/anew "LONG" 1 3) (JR/anew "FLOAT" 1 3))
            (JR/invoke @l_variables :jm_set_3 (JR/fget @l_layer :gdObject) @l_initialized true)))))
(JR/signature 'GDExtensionExpression :jm_initializeBehavior_3 "Lorg/allbinary/util/BasicArrayList;Ljava/lang/String;[[Ljava/lang/String;" 'jm_initializeBehavior_3)

    
(defn jm_stepBehavior_3 [this p_layers p_behavior p_defaults]
  (let [ l_layers p_layers l_behavior p_behavior l_defaults p_defaults l_layer (volatile! nil) l_parameters (volatile! nil) l_i (volatile! nil)]
        (do (vreset! l_i 0)
            (JR/jfor false true (< @l_i (JR/invoke l_layers :jm_size_0)) (do (JR/vinc l_i 1 :int false))
            (vreset! l_layer (JR/invoke l_layers :jm_get_1 @l_i))
            (if (not (JR/invoke (JR/fget (JR/scall 'GDSceneGlobals :jm_current_0) :instructions) :jm_enabled_2 @l_layer l_behavior))
                (do
                (JR/jcontinue)))
            (vreset! l_parameters (JR/afrom "Object" 1 [l_defaults @l_layer l_behavior]))
            (GDExtensionExpression/jm_processExtensionParams_4 this @l_parameters (JR/anew "INT" 1 3) (JR/anew "LONG" 1 3) (JR/anew "FLOAT" 1 3))))))
(JR/signature 'GDExtensionExpression :jm_stepBehavior_3 "Lorg/allbinary/util/BasicArrayList;Ljava/lang/String;[[Ljava/lang/String;" 'jm_stepBehavior_3)

    
(defn jm_operatorGetter_0 [this]
  (let []
        ""))

    
(defn jm_numericParameter_1 [this p_position]
  (let [ l_position p_position]
        false))
(JR/signature 'GDExtensionExpression :jm_numericParameter_1 "I" 'jm_numericParameter_1)

    
(defn jm_evaluate_1 [this p_frame]
  (let [ l_frame p_frame]
        (JR/jthrow (JR/jvm-new java.lang.UnsupportedOperationException "Missing expression body"))))
(JR/signature 'GDExtensionExpression :jm_evaluate_1 "Lorg/allbinary/game/canvas/GDExtensionExpression$Frame;" 'jm_evaluate_1)

    
(defn jm_getReturnValue_0 [this]
  (let []
        (JR/fget this :result)))


(ns GDExtensionExpression_Frame)

(JR/register 'GDExtensionExpression_Frame 'GDInstructionOperands '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :groups nil)
  (JR/fdefault this :factories nil)
  (JR/fdefault this :iterationCount 0)
  (JR/fdefault this :result 0.0)
  (JR/fdefault this :returned nil)
  (JR/fdefault this :hasReturn false)
  (JR/fdefault this :receiverDeleted false)
  (JR/fdefault this :registry nil)
  (JR/fdefault this :extension nil)
  (JR/fdefault this :behaviorType nil)
  (JR/fdefault this :opacity 0)
  (JR/fdefault this :outlineOpacity 0)
  (JR/fdefault this :outlineWidth 0)
  (JR/fdefault this :fillColor nil)
  (JR/fdefault this :outlineColor nil)
        (JR/fset this :groups (JR/jvm-new java.util.HashMap))
        (JR/fset this :factories (JR/jvm-new java.util.HashMap))
        (JR/fset this :returned 0)
        (JR/fset this :extension "")
        (JR/fset this :behaviorType "")
        (JR/fset this :opacity 255)
        (JR/fset this :outlineOpacity 255)
        (JR/fset this :fillColor "255;255;255")
        (JR/fset this :outlineColor "0;0;0")
  this)

        
(defn jm_canContinue_0 [this]
  (let []
            (if (> (JR/finc this :iterationCount 1 :int false) 1000000)
                (do
                (JR/jthrow (JR/jvm-new java.lang.IllegalStateException "Extension loop did not finish"))))
            true))

        
(defn jm_repetitions_1 [this p_expression]
  (let [ l_expression p_expression]
            (max 0 (JR/d2i (GDExtensionExpression_Frame/jm_number_1 this l_expression)))))
(JR/signature 'GDExtensionExpression_Frame :jm_repetitions_1 "Ljava/lang/String;" 'jm_repetitions_1)

        
(defn jm_indexedPath_1 [this p_path]
  (let [ l_path p_path l_start (volatile! nil) l_result (volatile! nil) l_end (volatile! nil) l_key (volatile! nil)](JR/method
            (vreset! l_start (JR/invoke l_path :jm_indexOf_1 \[))
            (if (< @l_start 0)
                (do
                (JR/jreturn l_path)))
            (vreset! l_result (JR/jvm-new java.lang.StringBuilder (JR/invoke l_path :jm_substring_2 0 @l_start)))
            (JR/jwhile false false (>= @l_start 0)
                (vreset! l_end (JR/invoke l_path :jm_indexOf_2 \] (unchecked-int (unchecked-add @l_start 1))))
                (if (< @l_end 0)
                    (do
                    (JR/jthrow (JR/jvm-new java.lang.IllegalArgumentException l_path))))
                (vreset! l_key (JR/invoke l_path :jm_substring_2 (unchecked-int (unchecked-add @l_start 1)) @l_end))
                (if (JR/invoke @l_key :jm_contains_1 "GetArgumentAsString(")
                    (do
                    (JR/invoke (JR/invoke @l_result :jm_append_1 \.) :jm_append_1 (GDExtensionExpression_Frame/jm_text_1 this @l_key)))
                    (if (string? (JR/invoke (JR/fget this :arguments) :jm_get_1 @l_key))
                    (do
                    (JR/invoke (JR/invoke @l_result :jm_append_1 \.) :jm_append_1 (JR/invoke (JR/fget this :arguments) :jm_get_1 @l_key)))
                    (do
                    (JR/invoke (JR/invoke @l_result :jm_append_1 \.) :jm_append_1 (JR/d2i (GDExtensionExpression_Frame/jm_number_1 this @l_key))))))
                (vreset! l_start (JR/invoke l_path :jm_indexOf_2 \[ (unchecked-int (unchecked-add @l_end 1))))
                (JR/invoke @l_result :jm_append_3 l_path (unchecked-int (unchecked-add @l_end 1)) (if (< @l_start 0) (JR/slength l_path) @l_start)))
            (JR/to-string-of @l_result))))
(JR/signature 'GDExtensionExpression_Frame :jm_indexedPath_1 "Ljava/lang/String;" 'jm_indexedPath_1)

        
(defn jinit_3 [this p_scene p_game p_registry]
  (let [ l_scene p_scene l_game p_game l_registry p_registry]
            (GDInstructionOperands/jinit_2 this l_scene l_game) (jinitfields this)
            (JR/fset this :registry l_registry))
  this)

(defn jnew_3 [p_scene p_game p_registry ]
  (let [o (JR/alloc 'GDExtensionExpression_Frame)] (jinit_3 o p_scene p_game p_registry) o))

        
(defn jm_bind_2 [this p_name p_value]
  (let [ l_name p_name l_value p_value l_layers (volatile! nil) l_factory (volatile! nil) l_ (volatile! nil) l_layer (volatile! nil) l_group (volatile! nil) l_i (volatile! nil)](JR/method
            (vreset! l_layers (JR/jvm-new java.util.ArrayList))
            (if (JR/instance-of l_value 'GDExtensionObjectList)
                (do
                (vreset! l_factory l_value)
                (JR/invoke (JR/fget this :factories) :jm_put_2 l_name @l_factory)
                (GDExtensionExpression_Frame/jm_bind_2 this l_name (JR/fget @l_factory :instances))
                (JR/jreturn)))
            (if (JR/instance-of l_value 'BasicArrayList)
                (do
                (vreset! l_group l_value)
                (do (vreset! l_i 0)
                    (JR/jfor false false (< @l_i (JR/invoke @l_group :jm_size_0)) (do (JR/vinc l_i 1 :int false))
                    (JR/invoke @l_layers :jm_add_1 (JR/invoke @l_group :jm_get_1 @l_i)))))
                (if (let [ja l_value] (and (some? ja) (.isArray (class ja)) (not (.isPrimitive (.getComponentType (class ja))))))
                (do
                (let [jfe_N109612 (JR/invoke l_value :jm_iterator_0)]
                    (JR/jwhile false false (JR/invoke jfe_N109612 :jm_hasNext_0) (vreset! l_layer (JR/invoke jfe_N109612 :jm_next_0))
                    (if (some? @l_layer)
                        (do
                        (JR/invoke @l_layers :jm_add_1 @l_layer))))))
                (if (JR/instance-of l_value 'GDGameLayer)
                (do
                (JR/invoke @l_layers :jm_add_1 l_value))
                (do
                (JR/invoke (JR/fget this :arguments) :jm_put_2 l_name l_value)
                (JR/jreturn)))))
            (JR/invoke (JR/fget this :groups) :jm_put_2 l_name @l_layers)
            (if (not (JR/invoke @l_layers :jm_isEmpty_0))
                (do
                (GDExtensionExpression_Frame/jm_select_2 this l_name (JR/invoke @l_layers :jm_get_1 0)))))))
(JR/signature 'GDExtensionExpression_Frame :jm_bind_2 "Ljava/lang/String;Ljava/lang/Object;" 'jm_bind_2)

        
(defn jm_layers_1 [this p_name]
  (let [ l_name p_name]
            (if (not (JR/invoke (JR/fget this :groups) :jm_containsKey_1 l_name))
                (do
                (JR/jthrow (JR/jvm-new java.lang.IllegalArgumentException (str (JR/s "No object argument ") (JR/s l_name))))))
            (JR/invoke (JR/fget this :groups) :jm_get_1 l_name)))
(JR/signature 'GDExtensionExpression_Frame :jm_layers_1 "Ljava/lang/String;" 'jm_layers_1)

        
(defn jm_snapshot_1 [this p_name]
  (let [ l_name p_name]
            (JR/jvm-new java.util.ArrayList (GDExtensionExpression_Frame/jm_layers_1 this l_name))))
(JR/signature 'GDExtensionExpression_Frame :jm_snapshot_1 "Ljava/lang/String;" 'jm_snapshot_1)

        
(defn jm_select_2 [this p_name p_layer]
  (let [ l_name p_name l_layer p_layer]
            (JR/invoke (JR/fget this :arguments) :jm_put_2 l_name l_layer)))
(JR/signature 'GDExtensionExpression_Frame :jm_select_2 "Ljava/lang/String;Lorg/allbinary/game/layer/GDGameLayer;" 'jm_select_2)

        
(defn jm_collect_2 [this p_name p_list]
  (let [ l_name p_name l_list p_list]
            (if (JR/invoke (JR/fget this :groups) :jm_containsKey_1 l_name)
                (do
                (JR/invoke l_list :jm_clear_0)
                (if (JR/instance-of (JR/invoke (JR/fget this :arguments) :jm_get_1 l_name) 'GDGameLayer)
                    (do
                    (JR/invoke l_list :jm_add_1 (JR/invoke (JR/fget this :arguments) :jm_get_1 l_name)))))
                (do
                (JR/invoke-super 'GDInstructionOperands this :jm_collect_2 l_name l_list)))))
(JR/signature 'GDExtensionExpression_Frame :jm_collect_2 "Ljava/lang/String;Ljava/util/ArrayList;" 'jm_collect_2)

        
(defn jm_countInstances_2 [this p_name p_picked]
  (let [ l_name p_name l_picked p_picked](JR/method
            (if (JR/invoke (JR/fget this :groups) :jm_containsKey_1 l_name)
                (do
                (JR/jreturn (JR/invoke (JR/invoke (JR/fget this :groups) :jm_get_1 l_name) :jm_size_0))))
            (JR/invoke-super 'GDInstructionOperands this :jm_countInstances_2 l_name l_picked))))
(JR/signature 'GDExtensionExpression_Frame :jm_countInstances_2 "Ljava/lang/String;Z" 'jm_countInstances_2)

        
(defn jm_childKeys_1 [this p_source]
  (let [ l_source p_source l_keys (volatile! nil) l_container (volatile! nil) l_i (volatile! nil) l_ (volatile! nil) l_key (volatile! nil)]
            (vreset! l_keys (JR/jvm-new java.util.ArrayList))
            (vreset! l_container (JR/invoke (JR/fget this :variables) :jm_get_2 (JR/fget this :scene) l_source))
            (if (JR/instance-of @l_container java.util.Map)
                (do
                (let [jfe_N111421 (JR/invoke (JR/invoke @l_container :jm_keySet_0) :jm_iterator_0)]
                    (JR/jwhile false false (JR/invoke jfe_N111421 :jm_hasNext_0) (vreset! l_key (JR/invoke jfe_N111421 :jm_next_0))
                    (JR/invoke @l_keys :jm_add_1 (java.lang.String/valueOf @l_key)))))
                (if (JR/invoke (JR/class-name @l_container) :jm_isArray_0)
                (do
                (do (vreset! l_i 0)
                    (JR/jfor false false (< @l_i (java.lang.reflect.Array/getLength @l_container)) (do (JR/vinc l_i 1 :int false))
                    (JR/invoke @l_keys :jm_add_1 (JR/s @l_i)))))))
            @l_keys))
(JR/signature 'GDExtensionExpression_Frame :jm_childKeys_1 "Ljava/lang/String;" 'jm_childKeys_1)

        
(defn jm_bindChild_4 [this p_source p_key p_keyName p_valueName]
  (let [ l_source p_source l_key p_key l_keyName p_keyName l_valueName p_valueName l_container (volatile! nil) l_child (volatile! nil)]
            (vreset! l_container (JR/invoke (JR/fget this :variables) :jm_get_2 (JR/fget this :scene) l_source))
            (vreset! l_child (if (JR/instance-of @l_container java.util.Map) (JR/invoke @l_container :jm_get_1 l_key) (java.lang.reflect.Array/get @l_container (java.lang.Integer/parseInt l_key))))
            (if (not (JR/invoke l_keyName :jm_isEmpty_0))
                (do
                (JR/invoke (JR/fget this :arguments) :jm_put_2 l_keyName l_key)))
            (if (not (JR/invoke l_valueName :jm_isEmpty_0))
                (do
                (JR/invoke (JR/fget this :arguments) :jm_put_2 l_valueName @l_child)))))
(JR/signature 'GDExtensionExpression_Frame :jm_bindChild_4 "Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;" 'jm_bindChild_4)

        
(defn jm_animateClones_0 [this]
  (let [ l_source (volatile! nil) l_shadows (volatile! nil)](JR/method
            (vreset! l_source (GDExtensionExpression_Frame/jm_target_1 this "Object"))
            (if (JR/invoke @l_source :jm_isDestroyed_0)
                (do
                (JR/jreturn)))
            (vreset! l_shadows (JR/invoke (JR/fget (JR/fget this :state) :shadows) :jm_get_1 @l_source))
            (if (nil? @l_shadows)
                (do
                (vreset! l_shadows (GDShadowClones/jnew_1 @l_source))
                (JR/invoke (JR/fget (JR/fget this :state) :shadows) :jm_put_2 @l_source @l_shadows)))
            (JR/invoke @l_shadows :jm_animate_14 (JR/fget this :state) (JR/invoke (JR/fget this :factories) :jm_get_1 "Clone") (JR/d2i (GDExtensionExpression_Frame/jm_number_1 this "ClonesCount")) (JR/d2i (GDExtensionExpression_Frame/jm_number_1 this "FramesGap")) (GDExtensionExpression_Frame/jm_number_1 this "OpacityStart") (GDExtensionExpression_Frame/jm_number_1 this "OpacityEnd") (GDExtensionExpression_Frame/jm_number_1 this "ScaleEnd") (JR/invoke true :jm_equals_1 (GDExtensionExpression_Frame/jm_behaviorField_1 this "MatchScaleX")) (JR/invoke true :jm_equals_1 (GDExtensionExpression_Frame/jm_behaviorField_1 this "MatchScaleY")) (JR/invoke true :jm_equals_1 (GDExtensionExpression_Frame/jm_behaviorField_1 this "MatchAngle")) (JR/invoke true :jm_equals_1 (GDExtensionExpression_Frame/jm_behaviorField_1 this "MatchAnimation")) (JR/invoke true :jm_equals_1 (GDExtensionExpression_Frame/jm_behaviorField_1 this "MatchAnimationFrame")) (JR/invoke true :jm_equals_1 (GDExtensionExpression_Frame/jm_behaviorField_1 this "MatchHorizontalFlip")) (JR/invoke true :jm_equals_1 (GDExtensionExpression_Frame/jm_behaviorField_1 this "MatchVerticalFlip"))))))

        
(defn jm_snapPointyGrid_0 [this]
  (let [ l_width (volatile! nil) l_height (volatile! nil) l_offsetX (volatile! nil) l_offsetY (volatile! nil) l_z (volatile! nil) l_x (volatile! nil) l_y (volatile! nil) l_column (volatile! nil) l_row (volatile! nil) l_diagonal (volatile! nil) l_dx (volatile! nil) l_dy (volatile! nil) l_dz (volatile! nil) l_px (volatile! nil) l_py (volatile! nil) l_ (volatile! nil) l_layer (volatile! nil)](JR/method
            (vreset! l_width (GDExtensionExpression_Frame/jm_number_1 this "CellWidth"))
            (vreset! l_height (GDExtensionExpression_Frame/jm_number_1 this "CellHeight"))
            (if (or (<= @l_width 0.0) (<= @l_height 0.0))
                (do
                (JR/jreturn)))
            (vreset! l_offsetX (GDExtensionExpression_Frame/jm_number_1 this "OffsetX"))
            (vreset! l_offsetY (GDExtensionExpression_Frame/jm_number_1 this "OffsetY"))
            (let [jfe_N113195 (JR/invoke (GDExtensionExpression_Frame/jm_layers_1 this "Object") :jm_iterator_0)]
                (JR/jwhile false false (JR/invoke jfe_N113195 :jm_hasNext_0) (vreset! l_layer (JR/invoke jfe_N113195 :jm_next_0))
                (vreset! l_z (/ (double (* (- (double (JR/c2i (JR/invoke (JR/fget @l_layer :gdObject) :jm_Y_0))) @l_offsetY) 4.0)) (* 3.0 @l_height)))
                (vreset! l_x (- (/ (double (- (double (JR/c2i (JR/invoke (JR/fget @l_layer :gdObject) :jm_X_0))) @l_offsetX)) @l_width) (* 0.5 @l_z)))
                (vreset! l_y (- (- @l_x) @l_z))
                (vreset! l_column (java.lang.Math/floor (double (JR/add @l_x 0.5))))
                (vreset! l_row (java.lang.Math/floor (double (JR/add @l_z 0.5))))
                (vreset! l_diagonal (java.lang.Math/floor (double (JR/add @l_y 0.5))))
                (vreset! l_dx (abs (- @l_column @l_x)))
                (vreset! l_dy (abs (- @l_diagonal @l_y)))
                (vreset! l_dz (abs (- @l_row @l_z)))
                (if (and (> @l_dx @l_dy) (> @l_dx @l_dz))
                    (do
                    (vreset! l_column (- (- @l_diagonal) @l_row)))
                    (if (<= @l_dy @l_dz)
                    (do
                    (vreset! l_row (- (- @l_column) @l_diagonal)))))
                (vreset! l_px (JR/i32 (java.lang.Math/round (double (JR/add (* (JR/add @l_column (* @l_row 0.5)) @l_width) @l_offsetX)))))
                (vreset! l_py (JR/i32 (java.lang.Math/round (double (JR/add (* (* @l_row 0.75) @l_height) @l_offsetY)))))
                (JR/invoke @l_layer :jm_setPosition_3 @l_px @l_py (JR/invoke @l_layer :jm_getZP_0))
                (JR/invoke @l_layer :jm_updateGDObject_1 0))))))

        
(defn jm_setNoiseFrequency_0 [this]
  (let [ l_name (volatile! nil)]
            (vreset! l_name (str (JR/s (str (JR/s (JR/fget this :extension)) (JR/s "/"))) (JR/s (JR/invoke (JR/fget this :arguments) :jm_get_1 "Name"))))
            (JR/invoke (JR/fget (JR/fget this :state) :noiseFrequencies) :jm_put_2 @l_name (java.lang.Double/parseDouble (JR/s (JR/invoke (JR/fget this :arguments) :jm_get_1 "Frequency"))))))

        
(defn jm_readNoiseFrequency_0 [this]
  (let [ l_name (volatile! nil)]
            (vreset! l_name (str (JR/s (str (JR/s (JR/fget this :extension)) (JR/s "/"))) (JR/s (JR/invoke (JR/fget this :arguments) :jm_get_1 "Name"))))
            (JR/fset this :result (JR/invoke (JR/fget (JR/fget this :state) :noiseFrequencies) :jm_getOrDefault_2 @l_name 0.0))))

        
(defn jm_assign_3 [this p_path p_op p_source]
  (let [ l_path p_path l_op p_op l_source p_source]
            (GDExtensionExpression_Frame/jm_assign_4 this (JR/fget this :scene) (GDExtensionExpression_Frame/jm_indexedPath_1 this l_path) l_op l_source)))
(JR/signature 'GDExtensionExpression_Frame :jm_assign_3 "Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;" 'jm_assign_3)

        
(defn jm_assign_4 [this p_owner p_path p_op p_source]
  (let [ l_owner p_owner l_path p_path l_op p_op l_source p_source l_right (volatile! nil) l_left (volatile! nil)](JR/method
            (vreset! l_right (GDExtensionExpression_Frame/jm_number_1 this l_source))
            (if (JR/sequals "=" l_op)
                (do
                (JR/invoke (JR/fget this :variables) :jm_set_3 l_owner l_path @l_right)
                (JR/jreturn)))
            (vreset! l_left (if (JR/invoke (JR/fget this :variables) :jm_has_2 l_owner l_path) (JR/invoke (JR/invoke (JR/fget this :variables) :jm_get_2 l_owner l_path) :jm_doubleValue_0) 0))
            (let [jswitch l_op]
                (cond
                (or (JR/case-eq jswitch "+")) (do
                    (JR/invoke (JR/fget this :variables) :jm_set_3 l_owner l_path (JR/add @l_left @l_right))
                    nil)
                (or (JR/case-eq jswitch "-")) (do
                    (JR/invoke (JR/fget this :variables) :jm_set_3 l_owner l_path (- @l_left @l_right))
                    nil)
                (or (JR/case-eq jswitch "*")) (do
                    (JR/invoke (JR/fget this :variables) :jm_set_3 l_owner l_path (* @l_left @l_right))
                    nil)
                (or (JR/case-eq jswitch "/")) (do
                    (JR/invoke (JR/fget this :variables) :jm_set_3 l_owner l_path (/ (double @l_left) @l_right))
                    nil)
                :else (do
                    (JR/jthrow (JR/jvm-new java.lang.IllegalArgumentException (str (JR/s "Assignment ") (JR/s l_op))))))))))
(JR/signature 'GDExtensionExpression_Frame :jm_assign_4 "Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;" 'jm_assign_4)

        
(defn jm_firstStep_1 [this p_event]
  (let [ l_event p_event l_layer (volatile! nil) l_key (volatile! nil)](JR/method
            (vreset! l_layer (GDExtensionExpression_Frame/jm_target_1 this "Object"))
            (vreset! l_key (GDExtensionExpression_Frame/jm_propertyPath_2 this (JR/s (JR/invoke (JR/fget this :arguments) :jm_get_1 "Behavior")) (str (JR/s "firstStep") (JR/s l_event))))
            (if (JR/invoke (JR/fget this :variables) :jm_has_2 (JR/fget @l_layer :gdObject) @l_key)
                (do
                (JR/jreturn false)))
            (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/fget @l_layer :gdObject) @l_key true)
            true)))
(JR/signature 'GDExtensionExpression_Frame :jm_firstStep_1 "Ljava/lang/String;" 'jm_firstStep_1)

        
(defn jm_timerSeconds_1 [this p_params]
  (let [ l_params p_params]
            (JR/invoke (JR/fget this :state) :jm_objectSeconds_2 (GDExtensionExpression_Frame/jm_target_1 this (JR/aget* l_params 0)) (GDExtensionExpression_Frame/jm_text_1 this (JR/aget* l_params 1)))))
(JR/signature 'GDExtensionExpression_Frame :jm_timerSeconds_1 "[Ljava/lang/String;" 'jm_timerSeconds_1)

        
(defn jm_dispatch_2 [this p_type p_parameters]
  (let [ l_type p_type l_parameters p_parameters l_function (volatile! nil) l_callerSlot (volatile! nil) l_start (volatile! nil) l_args (volatile! nil) l_token (volatile! nil) l_dot (volatile! nil) l_i (volatile! nil) l_action (volatile! nil) l_getterName (volatile! nil) l_operator (volatile! nil) l_operand (volatile! nil) l_target (volatile! nil) l_value (volatile! nil) l_getter (volatile! nil) l_previous (volatile! nil)]
            (vreset! l_function (JR/invoke (JR/fget this :game) :jm_extensionNode_2 (str (JR/s (JR/invoke l_type :jm_replace_2 "::" "__")) (JR/s "GDNode")) (JR/fget this :registry)))
            (vreset! l_callerSlot (and (and (and (JR/instance-of @l_function 'GDExtensionExpression) (== (JR/invoke l_type :jm_indexOf_1 "::") (JR/invoke l_type :jm_lastIndexOf_1 "::"))) (> (JR/alen l_parameters) (JR/alen (JR/fget @l_function :names)))) (JR/instance-of (JR/invoke (JR/fget this :arguments) :jm_get_1 (JR/aget* l_parameters 0)) 'GDGameLayer)))
            (vreset! l_start (if (and (> (JR/alen l_parameters) 0) (or (JR/invoke (JR/aget* l_parameters 0) :jm_isEmpty_0) @l_callerSlot)) 1 0))
            (vreset! l_args (JR/anew "Object" 1 (unchecked-int (unchecked-add (JR/alen l_parameters) 1))))
            (do (vreset! l_i @l_start)
                (JR/jfor false false (< @l_i (JR/alen l_parameters)) (do (JR/vinc l_i 1 :int false))
                (vreset! l_token (JR/aget* l_parameters @l_i))
                (vreset! l_dot (JR/invoke @l_token :jm_indexOf_1 \.))
                (if (JR/invoke (JR/fget this :factories) :jm_containsKey_1 @l_token)
                    (do
                    (JR/aset* @l_args (unchecked-int (unchecked-add (unchecked-int (unchecked-subtract @l_i @l_start)) 1)) (JR/invoke (JR/fget this :factories) :jm_get_1 @l_token)))
                    (if (and (> @l_dot 0) (JR/instance-of (JR/invoke (JR/fget this :arguments) :jm_get_1 (JR/invoke @l_token :jm_substring_2 0 @l_dot)) java.util.Map))
                    (do
                    (JR/aset* @l_args (unchecked-int (unchecked-add (unchecked-int (unchecked-subtract @l_i @l_start)) 1)) (JR/invoke (JR/fget this :variables) :jm_get_2 (JR/invoke (JR/fget this :arguments) :jm_get_1 (JR/invoke @l_token :jm_substring_2 0 @l_dot)) (JR/invoke @l_token :jm_substring_1 (unchecked-int (unchecked-add @l_dot 1))))))
                    (if (JR/invoke (JR/fget this :arguments) :jm_containsKey_1 @l_token)
                    (do
                    (JR/aset* @l_args (unchecked-int (unchecked-add (unchecked-int (unchecked-subtract @l_i @l_start)) 1)) (JR/invoke (JR/fget this :arguments) :jm_get_1 @l_token)))
                    (if (and (and (JR/instance-of @l_function 'GDExtensionExpression) (JR/invoke @l_function :jm_numericParameter_1 (unchecked-int (unchecked-add (unchecked-int (unchecked-subtract @l_i @l_start)) 1)))) (not (JR/invoke @l_token :jm_isEmpty_0)))
                    (do
                    (JR/aset* @l_args (unchecked-int (unchecked-add (unchecked-int (unchecked-subtract @l_i @l_start)) 1)) (GDExtensionExpression_Frame/jm_number_1 this @l_token)))
                    (if (JR/invoke @l_token :jm_contains_1 "::")
                    (do
                    (JR/aset* @l_args (unchecked-int (unchecked-add (unchecked-int (unchecked-subtract @l_i @l_start)) 1)) (GDExtensionExpression_Frame/jm_property_1 this (JR/invoke @l_token :jm_replace_2 "::this.gdUtil." "::"))))
                    (do
                    (JR/aset* @l_args (unchecked-int (unchecked-add (unchecked-int (unchecked-subtract @l_i @l_start)) 1)) (GDExtensionExpression_Frame/jm_text_1 this @l_token))))))))))
            (if (JR/instance-of @l_function 'GDExtensionExpression)
                (do
                (vreset! l_action @l_function)
                (vreset! l_getterName (JR/invoke @l_action :jm_operatorGetter_0))
                (if (and (and (not (JR/invoke @l_getterName :jm_isEmpty_0)) (> (JR/alen @l_args) 2)) (>= (JR/alen l_parameters) (unchecked-int (unchecked-add @l_start 2))))
                    (do
                    (vreset! l_operator (JR/aget* l_parameters @l_start))
                    (vreset! l_operand (GDExtensionExpression_Frame/jm_number_1 this (JR/aget* l_parameters (unchecked-int (unchecked-add @l_start 1)))))
                    (vreset! l_target (unchecked-int (unchecked-subtract (JR/alen (JR/fget @l_action :names)) 1)))
                    (JR/arraycopy @l_args 3 @l_args 1 (unchecked-int (unchecked-subtract @l_target 1)))
                    (vreset! l_value @l_operand)
                    (if (not (JR/sequals "=" @l_operator))
                        (do
                        (vreset! l_getter (JR/invoke (JR/fget this :game) :jm_extensionNode_2 @l_getterName (JR/fget this :registry)))
                        (JR/invoke @l_getter :jm_processExtensionParams_4 @l_args (JR/anew "INT" 1 (JR/alen @l_args)) (JR/anew "LONG" 1 (JR/alen @l_args)) (JR/anew "FLOAT" 1 (JR/alen @l_args)))
                        (vreset! l_previous (JR/invoke (JR/invoke @l_getter :jm_getReturnValue_0) :jm_doubleValue_0))
                        (let [jswitch @l_operator]
                            (cond
                            (or (JR/case-eq jswitch "+")) (do
                                (vreset! l_value (JR/add @l_previous @l_operand))
                                nil)
                            (or (JR/case-eq jswitch "-")) (do
                                (vreset! l_value (- @l_previous @l_operand))
                                nil)
                            (or (JR/case-eq jswitch "*")) (do
                                (vreset! l_value (* @l_previous @l_operand))
                                nil)
                            (or (JR/case-eq jswitch "/")) (do
                                (vreset! l_value (/ (double @l_previous) @l_operand))
                                nil)
                            :else (do
                                (JR/jthrow (JR/jvm-new java.lang.IllegalArgumentException (str (JR/s "Unsupported operator ") (JR/s @l_operator)))))))))
                    (JR/aset* @l_args @l_target @l_value)))))
            (JR/invoke @l_function :jm_processExtensionParams_4 @l_args (JR/anew "INT" 1 (JR/alen @l_args)) (JR/anew "LONG" 1 (JR/alen @l_args)) (JR/anew "FLOAT" 1 (JR/alen @l_args)))
            (JR/invoke @l_function :jm_getReturnValue_0)))
(JR/signature 'GDExtensionExpression_Frame :jm_dispatch_2 "Ljava/lang/String;[Ljava/lang/String;" 'jm_dispatch_2)

        
(defn jm_condition_3 [this p_type p_inverted p_parameters]
  (let [ l_type p_type l_inverted p_inverted l_parameters p_parameters l_button (volatile! nil) l_layer (volatile! nil) l_path (volatile! nil) l_current (volatile! nil) l_numericText (volatile! nil) l_number (volatile! nil) l_source (volatile! nil) l_argument (volatile! nil) l_dx (volatile! nil) l_dy (volatile! nil) l_flag (volatile! nil) l_position (volatile! nil) l_coordinate (volatile! nil) l_property (volatile! nil) l_name (volatile! nil) l_value (volatile! nil) l_left (volatile! nil) l_instruction (volatile! nil)](JR/method
            (if (JR/fget this :receiverDeleted)
                (do
                (JR/jreturn false)))
            (if (JR/invoke l_type :jm_startsWith_1 "PlayingCard::PlayingCard::Check")
                (do
                (JR/jreturn (not= l_inverted (JR/invoke this :jm_checkCard_4 (GDExtensionExpression_Frame/jm_target_1 this (JR/aget* l_parameters 0)) l_type (JR/s (JR/invoke (JR/fget this :arguments) :jm_getOrDefault_2 (JR/aget* l_parameters 1) (JR/aget* l_parameters 1))) (JR/aget* l_parameters 2))))))
            (if (JR/sequals "GlobalVolume" l_type)
                (do
                (JR/jreturn (not= l_inverted (JR/scall 'GDInstructionOperands :jm_compare_3 (JR/invoke (JR/fget this :game) :jm_masterVolume_0) (JR/aget* l_parameters 1) (GDExtensionExpression_Frame/jm_number_1 this (JR/aget* l_parameters 2)))))))
            (if (or (JR/sequals "SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked" l_type) (JR/sequals "SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked" l_type))
                (do
                (JR/jreturn (not= l_inverted (JR/invoke (JR/fget this :state) :jm_justSwitched_2 (GDExtensionExpression_Frame/jm_target_1 this (JR/aget* l_parameters 0)) (JR/invoke l_type :jm_endsWith_1 "BeenChecked"))))))
            (if (JR/sequals "SpriteToggleSwitch::SpriteToggleSwitch::IsHovered" l_type)
                (do
                (vreset! l_button (GDExtensionExpression_Frame/jm_target_1 this (JR/aget* l_parameters 0)))
                (JR/jreturn (not= l_inverted (and (JR/invoke @l_button :jm_isVisible_0) (JR/invoke (JR/fget this :state) :jm_hovered_3 @l_button (JR/invoke (JR/fget this :util) :jm_MouseX_0) (JR/invoke (JR/fget this :util) :jm_MouseY_0)))))))
            (if (JR/sequals "ObjectTimer" l_type)
                (do
                (JR/jreturn (not= l_inverted (> (GDExtensionExpression_Frame/jm_timerSeconds_1 this l_parameters) (GDExtensionExpression_Frame/jm_number_1 this (JR/aget* l_parameters 2)))))))
            (if (JR/sequals "CompareObjectTimer" l_type)
                (do
                (JR/jreturn (not= l_inverted (JR/scall 'GDInstructionOperands :jm_compare_3 (GDExtensionExpression_Frame/jm_timerSeconds_1 this l_parameters) (JR/aget* l_parameters 2) (GDExtensionExpression_Frame/jm_number_1 this (JR/aget* l_parameters 3)))))))
            (let [jswitch l_type]
                (cond
                (or (JR/case-eq jswitch "VarGlobal")) (do
                    (JR/jreturn (not= l_inverted (JR/scall 'GDInstructionOperands :jm_compare_3 (JR/invoke this :jm_numericVariable_2 (JR/fget this :game) (GDExtensionExpression_Frame/jm_indexedPath_1 this (JR/aget* l_parameters 0))) (JR/aget* l_parameters 1) (GDExtensionExpression_Frame/jm_number_1 this (JR/aget* l_parameters 2))))))
                (or (JR/case-eq jswitch "NumberVariable") (JR/case-eq jswitch "BuiltinCommonInstructions::CompareNumbers")) (do
                    (JR/jreturn (not= l_inverted (JR/scall 'GDInstructionOperands :jm_compare_3 (GDExtensionExpression_Frame/jm_number_1 this (JR/aget* l_parameters 0)) (JR/aget* l_parameters 1) (GDExtensionExpression_Frame/jm_number_1 this (JR/aget* l_parameters 2))))))
                (or (JR/case-eq jswitch "BehaviorActivated")) (do
                    (JR/jreturn (not= l_inverted (JR/invoke (JR/fget this :state) :jm_enabled_2 (GDExtensionExpression_Frame/jm_target_1 this (JR/aget* l_parameters 0)) (JR/s (JR/invoke (JR/fget this :arguments) :jm_getOrDefault_2 (JR/aget* l_parameters 1) (JR/aget* l_parameters 1)))))))
                (or (JR/case-eq jswitch "Speed") (JR/case-eq jswitch "Vitesse")) (do
                    (JR/jreturn (not= l_inverted (JR/scall 'GDInstructionOperands :jm_compare_3 (JR/invoke (JR/fget (JR/fget this :state) :eventForces) :jm_speed_1 (GDExtensionExpression_Frame/jm_target_1 this (JR/aget* l_parameters 0))) (JR/aget* l_parameters 1) (GDExtensionExpression_Frame/jm_number_1 this (JR/aget* l_parameters 2))))))
                (or (JR/case-eq jswitch "MouseButtonPressed")) (do
                    (JR/jreturn (not= l_inverted (JR/invoke (JR/fget this :state) :jm_pointerDown_0))))
                (or (JR/case-eq jswitch "IsCursorOnObject")) (do
                    (JR/jreturn (not= l_inverted (JR/invoke (JR/fget this :state) :jm_hovered_3 (GDExtensionExpression_Frame/jm_target_1 this (JR/aget* l_parameters 0)) (JR/invoke (JR/fget this :util) :jm_MouseX_0) (JR/invoke (JR/fget this :util) :jm_MouseY_0)))))
                (or (JR/case-eq jswitch "CompareObjectText") (JR/case-eq jswitch "TextObject::String")) (do
                    (JR/jreturn (not= l_inverted (JR/scall 'GDInstructionOperands :jm_compare_3 (JR/invoke (JR/invoke (GDExtensionExpression_Frame/jm_target_1 this (JR/aget* l_parameters 0)) :jm_Text_0) :jm_compareTo_1 (GDExtensionExpression_Frame/jm_text_1 this (JR/aget* l_parameters 2))) (JR/aget* l_parameters 1) 0))))
                (or (JR/case-eq jswitch "VarObjet")) (do
                    (vreset! l_layer (GDExtensionExpression_Frame/jm_target_1 this (JR/aget* l_parameters 0)))
                    (vreset! l_path (GDExtensionExpression_Frame/jm_indexedPath_1 this (JR/aget* l_parameters 1)))
                    (vreset! l_current (if (JR/invoke (JR/fget this :variables) :jm_has_2 (JR/fget @l_layer :gdObject) @l_path) (JR/invoke (JR/fget this :variables) :jm_get_2 (JR/fget @l_layer :gdObject) @l_path) 0))
                    (vreset! l_numericText (JR/invoke (java.lang.String/valueOf @l_current) :jm_trim_0))
                    (vreset! l_number (if (JR/invoke @l_numericText :jm_isEmpty_0) 0 (java.lang.Double/parseDouble @l_numericText)))
                    (JR/jreturn (not= l_inverted (JR/scall 'GDInstructionOperands :jm_compare_3 @l_number (JR/aget* l_parameters 2) (GDExtensionExpression_Frame/jm_number_1 this (JR/aget* l_parameters 3))))))
                (or (JR/case-eq jswitch "VariableChildExists2")) (do
                    (if (JR/invoke (JR/fget this :arguments) :jm_containsKey_1 (JR/aget* l_parameters 0))
                        (do
                        (JR/jreturn (not= l_inverted (JR/invoke (JR/fget this :variables) :jm_has_2 (JR/invoke (JR/fget this :arguments) :jm_get_1 (JR/aget* l_parameters 0)) (GDExtensionExpression_Frame/jm_text_1 this (JR/aget* l_parameters 1)))))))
                    nil)
                (or (JR/case-eq jswitch "BooleanVariable")) (do
                    (if (JR/invoke (JR/aget* l_parameters 0) :jm_contains_1 "[")
                        (do
                        (JR/jreturn (not= l_inverted (= (JR/invoke true :jm_equals_1 (JR/invoke (JR/fget this :variables) :jm_get_2 (JR/fget this :scene) (GDExtensionExpression_Frame/jm_indexedPath_1 this (JR/aget* l_parameters 0)))) (GDExtensionExpression_Frame/jm_truth_1 this (JR/aget* l_parameters 1)))))))
                    (if (JR/invoke (JR/fget this :arguments) :jm_containsKey_1 (JR/aget* l_parameters 0))
                        (do
                        (JR/jreturn (not= l_inverted (= (GDExtensionExpression_Frame/jm_truth_1 this (JR/s (JR/invoke (JR/fget this :arguments) :jm_get_1 (JR/aget* l_parameters 0)))) (GDExtensionExpression_Frame/jm_truth_1 this (JR/aget* l_parameters 1)))))))
                    (if (GDExtensionExpression_Frame/jm_hasBehaviorField_1 this (JR/aget* l_parameters 0))
                        (do
                        (JR/jreturn (not= l_inverted (= (JR/invoke true :jm_equals_1 (GDExtensionExpression_Frame/jm_behaviorField_1 this (JR/aget* l_parameters 0))) (GDExtensionExpression_Frame/jm_truth_1 this (JR/aget* l_parameters 1)))))))
                    nil)
                (or (JR/case-eq jswitch "StringVariable")) (do
                    (if (or (JR/invoke (JR/fget this :arguments) :jm_containsKey_1 (JR/aget* l_parameters 0)) (GDExtensionExpression_Frame/jm_hasBehaviorField_1 this (JR/aget* l_parameters 0)))
                        (do
                        (vreset! l_source (if (JR/invoke (JR/fget this :arguments) :jm_containsKey_1 (JR/aget* l_parameters 0)) (JR/invoke (JR/fget this :arguments) :jm_get_1 (JR/aget* l_parameters 0)) (GDExtensionExpression_Frame/jm_behaviorField_1 this (JR/aget* l_parameters 0))))
                        (JR/jreturn (not= l_inverted (JR/scall 'GDInstructionOperands :jm_compare_3 (JR/invoke (java.lang.String/valueOf @l_source) :jm_compareTo_1 (GDExtensionExpression_Frame/jm_text_1 this (JR/aget* l_parameters 2))) (JR/aget* l_parameters 1) 0)))))
                    nil)
                (or (JR/case-eq jswitch "CompareArgumentAsString")) (do
                    (vreset! l_argument (JR/s (JR/invoke (JR/fget this :arguments) :jm_getOrDefault_2 (GDExtensionExpression_Frame/jm_text_1 this (JR/aget* l_parameters 0)) "")))
                    (JR/jreturn (not= l_inverted (JR/scall 'GDInstructionOperands :jm_compare_3 (JR/invoke @l_argument :jm_compareTo_1 (GDExtensionExpression_Frame/jm_text_1 this (JR/aget* l_parameters 2))) (JR/aget* l_parameters 1) 0))))
                (or (JR/case-eq jswitch "TiledSpriteObject::Opacity")) (do
                    (JR/jreturn (not= l_inverted (JR/scall 'GDInstructionOperands :jm_compare_3 (JR/fget (JR/fget (GDExtensionExpression_Frame/jm_target_1 this (JR/aget* l_parameters 0)) :gdObject) :opacity) (JR/aget* l_parameters 1) (GDExtensionExpression_Frame/jm_number_1 this (JR/aget* l_parameters 2))))))
                (or (JR/case-eq jswitch "SceneVariableAsBoolean")) (do
                    (JR/jreturn (not= l_inverted (= (JR/invoke true :jm_equals_1 (JR/invoke (JR/fget this :variables) :jm_get_2 (JR/fget this :scene) (JR/aget* l_parameters 0))) (GDExtensionExpression_Frame/jm_truth_1 this (JR/aget* l_parameters 1))))))
                (or (JR/case-eq jswitch "DepartScene")) (do
                    (JR/jreturn (not= l_inverted (JR/fget (JR/fget this :state) :sceneStarted))))
                (or (JR/case-eq jswitch "KeyFromTextPressed")) (do
                    (JR/jreturn (not= l_inverted (JR/invoke (JR/fget this :state) :jm_held_1 (GDExtensionExpression_Frame/jm_text_1 this (JR/aget* l_parameters 1))))))
                (or (JR/case-eq jswitch "KeyFromTextReleased")) (do
                    (JR/jreturn (not= l_inverted (JR/invoke (JR/fget this :state) :jm_justReleased_1 (GDExtensionExpression_Frame/jm_text_1 this (JR/aget* l_parameters 1))))))
                (or (JR/case-eq jswitch "CollisionNP")) (do
                    (JR/jreturn (not= l_inverted (GDExtensionExpression_Frame/jm_collides_2 this (JR/aget* l_parameters 0) (JR/aget* l_parameters 1)))))
                (or (JR/case-eq jswitch "FlippableCapability::FlippableBehavior::FlippedY") (JR/case-eq jswitch "FlippedY")) (do
                    (JR/jreturn (not= l_inverted (< (JR/fget (JR/fget (GDExtensionExpression_Frame/jm_target_1 this (JR/aget* l_parameters 0)) :gdObject) :scaleY) 0))))
                (or (JR/case-eq jswitch "FlippableCapability::FlippableBehavior::FlippedX") (JR/case-eq jswitch "FlippedX")) (do
                    (JR/jreturn (not= l_inverted (< (JR/fget (JR/fget (GDExtensionExpression_Frame/jm_target_1 this (JR/aget* l_parameters 0)) :gdObject) :scaleX) 0))))
                (or (JR/case-eq jswitch "Distance")) (do
                    (vreset! l_dx (- (GDExtensionExpression_Frame/jm_number_1 this (str (JR/s (JR/aget* l_parameters 0)) (JR/s ".CenterX()"))) (GDExtensionExpression_Frame/jm_number_1 this (str (JR/s (JR/aget* l_parameters 1)) (JR/s ".CenterX()")))))
                    (vreset! l_dy (- (GDExtensionExpression_Frame/jm_number_1 this (str (JR/s (JR/aget* l_parameters 0)) (JR/s ".CenterY()"))) (GDExtensionExpression_Frame/jm_number_1 this (str (JR/s (JR/aget* l_parameters 1)) (JR/s ".CenterY()")))))
                    (JR/jreturn (not= l_inverted (<= (java.lang.Math/hypot (double @l_dx) (double @l_dy)) (GDExtensionExpression_Frame/jm_number_1 this (JR/aget* l_parameters 2))))))
                (or (JR/case-eq jswitch "ObjectVariableAsBoolean")) (do
                    (vreset! l_flag (JR/invoke (JR/fget this :variables) :jm_get_2 (JR/fget (GDExtensionExpression_Frame/jm_target_1 this (JR/aget* l_parameters 0)) :gdObject) (JR/aget* l_parameters 1)))
                    (JR/jreturn (not= l_inverted (= (JR/invoke true :jm_equals_1 @l_flag) (GDExtensionExpression_Frame/jm_truth_1 this (JR/aget* l_parameters 2))))))
                (or (JR/case-eq jswitch "PosX") (JR/case-eq jswitch "PosY")) (do
                    (vreset! l_position (GDExtensionExpression_Frame/jm_number_1 this (str (JR/s (str (JR/s (str (JR/s (JR/aget* l_parameters 0)) (JR/s "."))) (JR/s (JR/invoke l_type :jm_substring_1 3)))) (JR/s "()"))))
                    (JR/jreturn (not= l_inverted (JR/scall 'GDInstructionOperands :jm_compare_3 @l_position (JR/aget* l_parameters 1) (GDExtensionExpression_Frame/jm_number_1 this (JR/aget* l_parameters 2))))))
                (or (JR/case-eq jswitch "BoundingBoxCenterX") (JR/case-eq jswitch "BoundingBoxLeft") (JR/case-eq jswitch "BoundingBoxRight") (JR/case-eq jswitch "BoundingBoxCenterY") (JR/case-eq jswitch "BoundingBoxTop") (JR/case-eq jswitch "BoundingBoxBottom")) (do
                    (JR/jreturn (not= l_inverted (JR/scall 'GDInstructionOperands :jm_compare_3 (JR/scall 'GDInstructionOperands :jm_property_2 (JR/fget (GDExtensionExpression_Frame/jm_target_1 this (JR/aget* l_parameters 0)) :gdObject) l_type) (JR/aget* l_parameters 1) (GDExtensionExpression_Frame/jm_number_1 this (JR/aget* l_parameters 2))))))
                (or (JR/case-eq jswitch "PickedInstancesCount")) (do
                    (JR/jreturn (not= l_inverted (JR/scall 'GDInstructionOperands :jm_compare_3 (JR/invoke (GDExtensionExpression_Frame/jm_layers_1 this (JR/aget* l_parameters 0)) :jm_size_0) (JR/aget* l_parameters 1) (GDExtensionExpression_Frame/jm_number_1 this (JR/aget* l_parameters 2))))))
                (or (JR/case-eq jswitch "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle")) (do
                    (JR/jreturn (not= l_inverted (JR/invoke (JR/fget (JR/fget (JR/fget this :scene) :instructions) :platforms) :jm_moving_1 (GDExtensionExpression_Frame/jm_target_1 this (JR/aget* l_parameters 0))))))
                (or (JR/case-eq jswitch "PlatformBehavior::CanJump")) (do
                    (JR/jreturn (not= l_inverted (JR/invoke (JR/fget (JR/fget this :state) :platforms) :jm_canJump_1 (GDExtensionExpression_Frame/jm_target_1 this (JR/aget* l_parameters 0))))))
                (or (JR/case-eq jswitch "PlatformBehavior::IsJumping")) (do
                    (JR/jreturn (not= l_inverted (JR/invoke (JR/fget (JR/fget this :state) :platforms) :jm_jumping_1 (GDExtensionExpression_Frame/jm_target_1 this (JR/aget* l_parameters 0))))))
                (or (JR/case-eq jswitch "GetArgumentAsBoolean")) (do
                    (JR/jreturn (not= l_inverted (GDExtensionExpression_Frame/jm_truth_1 this (JR/s (JR/invoke (JR/fget this :arguments) :jm_get_1 (JR/scall 'GDInstructionOperands :jm_unquote_1 (JR/aget* l_parameters 0))))))))
                :else (do
                    nil)))
            (if (JR/sequals l_type "LayerVisible")
                (do
                (vreset! l_layer (GDExtensionExpression_Frame/jm_target_1 this "Object"))
                (JR/jreturn (not= l_inverted (and (JR/invoke @l_layer :jm_isVisible_0) (JR/invoke (JR/fget (JR/fget @l_layer :gdObject) :gdLayerName) :jm_equals_1 (GDExtensionExpression_Frame/jm_text_1 this (JR/aget* l_parameters 1))))))))
            (if (JR/sequals l_type "Visible")
                (do
                (JR/jreturn (not= l_inverted (JR/invoke (GDExtensionExpression_Frame/jm_target_1 this (JR/aget* l_parameters 0)) :jm_isVisible_0)))))
            (if (or (JR/sequals l_type "SourisX") (JR/sequals l_type "SourisY"))
                (do
                (vreset! l_layer (GDExtensionExpression_Frame/jm_text_1 this (JR/aget* l_parameters 3)))
                (vreset! l_coordinate (double (JR/c2i (if (JR/sequals l_type "SourisX") (unchecked-int (unchecked-add (JR/invoke (JR/fget this :util) :jm_MouseX_0) (JR/invoke (JR/fget this :state) :jm_cameraLeft_1 @l_layer))) (unchecked-int (unchecked-add (JR/invoke (JR/fget this :util) :jm_MouseY_0) (JR/invoke (JR/fget this :state) :jm_cameraTop_1 @l_layer)))))))
                (JR/jreturn (not= l_inverted (JR/scall 'GDInstructionOperands :jm_compare_3 @l_coordinate (JR/aget* l_parameters 1) (GDExtensionExpression_Frame/jm_number_1 this (JR/aget* l_parameters 2)))))))
            (if (JR/sequals l_type "SourisBouton")
                (do
                (JR/jreturn (not= l_inverted (JR/fget (JR/fget this :state) :touchStarted)))))
            (if (JR/sequals l_type "Egal")
                (do
                (JR/jreturn (not= l_inverted (JR/scall 'GDInstructionOperands :jm_compare_3 (GDExtensionExpression_Frame/jm_number_1 this (JR/aget* l_parameters 0)) (JR/aget* l_parameters 1) (GDExtensionExpression_Frame/jm_number_1 this (JR/aget* l_parameters 2)))))))
            (vreset! l_property (JR/invoke l_type :jm_lastIndexOf_1 "::Property"))
            (if (> @l_property 0)
                (do
                (vreset! l_name (GDExtensionExpression_Frame/jm_propertyPath_2 this (JR/s (JR/invoke (JR/fget this :arguments) :jm_get_1 (JR/aget* l_parameters 1))) (JR/invoke l_type :jm_substring_1 (unchecked-int (unchecked-add @l_property 10)))))
                (vreset! l_value (JR/invoke (JR/fget this :variables) :jm_get_2 (JR/fget (GDExtensionExpression_Frame/jm_target_1 this (JR/aget* l_parameters 0)) :gdObject) @l_name))
                (if (== (JR/alen l_parameters) 2)
                    (do
                    (JR/jreturn (not= l_inverted (JR/invoke true :jm_equals_1 @l_value)))))
                (if (string? @l_value)
                    (do
                    (JR/jreturn (not= l_inverted (JR/scall 'GDInstructionOperands :jm_compare_3 (JR/invoke @l_value :jm_compareTo_1 (GDExtensionExpression_Frame/jm_text_1 this (JR/aget* l_parameters 3))) (JR/aget* l_parameters 2) 0)))))
                (JR/jreturn (not= l_inverted (JR/scall 'GDInstructionOperands :jm_compare_3 (JR/invoke @l_value :jm_doubleValue_0) (JR/aget* l_parameters 2) (GDExtensionExpression_Frame/jm_number_1 this (JR/aget* l_parameters 3)))))))
            (if (JR/invoke l_type :jm_startsWith_1 (str (JR/s (JR/fget this :extension)) (JR/s "::")))
                (do
                (JR/jreturn (not= l_inverted (JR/invoke true :jm_equals_1 (GDExtensionExpression_Frame/jm_dispatch_2 this l_type l_parameters))))))
            (if (JR/sequals "VarScene" l_type)
                (do
                (if (JR/invoke (JR/aget* l_parameters 0) :jm_endsWith_1 "]")
                    (do
                    (JR/jreturn (not= l_inverted (JR/scall 'GDInstructionOperands :jm_compare_3 (GDExtensionExpression_Frame/jm_number_1 this (JR/aget* l_parameters 0)) (JR/aget* l_parameters 1) (GDExtensionExpression_Frame/jm_number_1 this (JR/aget* l_parameters 2)))))))
                (vreset! l_path (GDExtensionExpression_Frame/jm_indexedPath_1 this (JR/aget* l_parameters 0)))
                (vreset! l_left (if (JR/invoke (JR/fget this :variables) :jm_has_2 (JR/fget this :scene) @l_path) (JR/invoke (JR/fget this :variables) :jm_get_2 (JR/fget this :scene) @l_path) 0))
                (JR/jreturn (not= l_inverted (JR/scall 'GDInstructionOperands :jm_compare_3 (JR/invoke @l_left :jm_doubleValue_0) (JR/aget* l_parameters 1) (GDExtensionExpression_Frame/jm_number_1 this (JR/aget* l_parameters 2)))))))
            (if (JR/sequals "Angle" l_type)
                (do
                (vreset! l_layer (JR/invoke (JR/fget this :arguments) :jm_get_1 (JR/aget* l_parameters 0)))
                (JR/jreturn (not= l_inverted (JR/scall 'GDInstructionOperands :jm_compare_3 (JR/invoke (JR/fget @l_layer :gdObject) :jm_Angle_0) (JR/aget* l_parameters 1) (GDExtensionExpression_Frame/jm_number_1 this (JR/aget* l_parameters 2)))))))
            (vreset! l_instruction (GDInstruction/jnew_6 (JR/fget this :scene) (JR/fget this :game) (JR/anew "Object" 1 0) l_type l_inverted l_parameters))
            (JR/invoke (JR/fget @l_instruction :arguments) :jm_putAll_1 (JR/fget this :arguments))
            (JR/invoke @l_instruction :jm_execute_0))))
(JR/signature 'GDExtensionExpression_Frame :jm_condition_3 "Ljava/lang/String;Z[Ljava/lang/String;" 'jm_condition_3)

        
(defn jm_truth_1 [this p_value]
  (let [ l_value p_value]
            (or (or (JR/invoke "true" :jm_equalsIgnoreCase_1 l_value) (JR/invoke "yes" :jm_equalsIgnoreCase_1 l_value)) (JR/sequals "1" l_value))))
(JR/signature 'GDExtensionExpression_Frame :jm_truth_1 "Ljava/lang/String;" 'jm_truth_1)

        
(defn jm_overlap_2 [this p_a p_b]
  (let [ l_a p_a l_b p_b]
            (and (and (and (and (not (JR/eq l_a l_b)) (< (JR/invoke (JR/fget l_a :gdObject) :jm_X_0) (JR/invoke (JR/fget l_b :gdObject) :jm_X2_0))) (> (JR/invoke (JR/fget l_a :gdObject) :jm_X2_0) (JR/invoke (JR/fget l_b :gdObject) :jm_X_0))) (< (JR/invoke (JR/fget l_a :gdObject) :jm_Y_0) (JR/invoke (JR/fget l_b :gdObject) :jm_Y2_0))) (> (JR/invoke (JR/fget l_a :gdObject) :jm_Y2_0) (JR/invoke (JR/fget l_b :gdObject) :jm_Y_0)))))
(JR/signature 'GDExtensionExpression_Frame :jm_overlap_2 "Lorg/allbinary/game/layer/GDGameLayer;Lorg/allbinary/game/layer/GDGameLayer;" 'jm_overlap_2)

        
(defn jm_collides_2 [this p_first p_second]
  (let [ l_first p_first l_second p_second l_a (volatile! nil) l_ (volatile! nil) l_b (volatile! nil)](JR/method
            (if (not (JR/invoke (JR/fget this :arguments) :jm_containsKey_1 l_first))
                (do
                (JR/jreturn false)))
            (vreset! l_a (GDExtensionExpression_Frame/jm_target_1 this l_first))
            (let [jfe_N128758 (JR/invoke (GDExtensionExpression_Frame/jm_layers_1 this l_second) :jm_iterator_0)]
                (JR/jwhile false false (JR/invoke jfe_N128758 :jm_hasNext_0) (vreset! l_b (JR/invoke jfe_N128758 :jm_next_0))
                (if (GDExtensionExpression_Frame/jm_overlap_2 this @l_a @l_b)
                    (do
                    (JR/jreturn true)))))
            false)))
(JR/signature 'GDExtensionExpression_Frame :jm_collides_2 "Ljava/lang/String;Ljava/lang/String;" 'jm_collides_2)

        
(defn jm_separate_2 [this p_a p_b]
  (let [ l_a p_a l_b p_b l_left (volatile! nil) l_right (volatile! nil) l_top (volatile! nil) l_bottom (volatile! nil) l_dx (volatile! nil) l_dy (volatile! nil) l_horizontal (volatile! nil)](JR/method
            (if (not (GDExtensionExpression_Frame/jm_overlap_2 this l_a l_b))
                (do
                (JR/jreturn)))
            (vreset! l_left (unchecked-int (unchecked-subtract (JR/invoke (JR/fget l_b :gdObject) :jm_X_0) (JR/invoke (JR/fget l_a :gdObject) :jm_X2_0))))
            (vreset! l_right (unchecked-int (unchecked-subtract (JR/invoke (JR/fget l_b :gdObject) :jm_X2_0) (JR/invoke (JR/fget l_a :gdObject) :jm_X_0))))
            (vreset! l_top (unchecked-int (unchecked-subtract (JR/invoke (JR/fget l_b :gdObject) :jm_Y_0) (JR/invoke (JR/fget l_a :gdObject) :jm_Y2_0))))
            (vreset! l_bottom (unchecked-int (unchecked-subtract (JR/invoke (JR/fget l_b :gdObject) :jm_Y2_0) (JR/invoke (JR/fget l_a :gdObject) :jm_Y_0))))
            (vreset! l_dx (if (< (abs @l_left) (abs @l_right)) @l_left @l_right))
            (vreset! l_dy (if (< (abs @l_top) (abs @l_bottom)) @l_top @l_bottom))
            (vreset! l_horizontal (< (abs @l_dx) (abs @l_dy)))
            (JR/invoke l_a :jm_setPosition_3 (unchecked-int (unchecked-add (JR/invoke (JR/fget l_a :gdObject) :jm_X_0) (if @l_horizontal @l_dx 0))) (unchecked-int (unchecked-add (JR/invoke (JR/fget l_a :gdObject) :jm_Y_0) (if @l_horizontal 0 @l_dy))) (JR/invoke l_a :jm_getZP_0))
            (JR/invoke l_a :jm_updateGDObject_1 0))))
(JR/signature 'GDExtensionExpression_Frame :jm_separate_2 "Lorg/allbinary/game/layer/GDGameLayer;Lorg/allbinary/game/layer/GDGameLayer;" 'jm_separate_2)

        
(defn jm_target_1 [this p_name]
  (let [ l_name p_name l_value (volatile! nil)]
            (vreset! l_value (JR/invoke (JR/fget this :arguments) :jm_get_1 l_name))
            (if (not (JR/instance-of @l_value 'GDGameLayer))
                (do
                (JR/jthrow (JR/jvm-new java.lang.IllegalArgumentException (str (JR/s "Missing object ") (JR/s l_name))))))
            @l_value))
(JR/signature 'GDExtensionExpression_Frame :jm_target_1 "Ljava/lang/String;" 'jm_target_1)

        
(defn jm_propertyPath_2 [this p_behavior p_property]
  (let [ l_behavior p_behavior l_property p_property]
            (str (JR/s (str (JR/s (str (JR/s "__behavior.") (JR/s l_behavior))) (JR/s "."))) (JR/s l_property))))
(JR/signature 'GDExtensionExpression_Frame :jm_propertyPath_2 "Ljava/lang/String;Ljava/lang/String;" 'jm_propertyPath_2)

        
(defn jm_defaultValue_3 [this p_key p_type p_value]
  (let [ l_key p_key l_type p_type l_value p_value l_path (volatile! nil) l_owner (volatile! nil) l_initial (volatile! nil)]
            (vreset! l_path (GDExtensionExpression_Frame/jm_propertyPath_2 this (JR/s (JR/invoke (JR/fget this :arguments) :jm_get_1 "Behavior")) l_key))
            (vreset! l_owner (GDExtensionExpression_Frame/jm_target_1 this "Object"))
            (if (not (JR/invoke (JR/fget this :variables) :jm_has_2 (JR/fget @l_owner :gdObject) @l_path))
                (do
                (vreset! l_initial nil)
                (if (JR/sequals l_type "Number")
                    (do
                    (vreset! l_initial (if (JR/invoke l_value :jm_isEmpty_0) 0.0 (java.lang.Double/parseDouble (JR/invoke l_value :jm_replace_2 \, \.)))))
                    (if (JR/sequals l_type "Boolean")
                    (do
                    (vreset! l_initial (JR/s l_value)))
                    (do
                    (vreset! l_initial l_value))))
                (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/fget @l_owner :gdObject) @l_path @l_initial)))))
(JR/signature 'GDExtensionExpression_Frame :jm_defaultValue_3 "Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;" 'jm_defaultValue_3)

        
(defn jm_fieldPath_1 [this p_key]
  (let [ l_key p_key]
            (GDExtensionExpression_Frame/jm_propertyPath_2 this (JR/s (JR/invoke (JR/fget this :arguments) :jm_get_1 "Behavior")) l_key)))
(JR/signature 'GDExtensionExpression_Frame :jm_fieldPath_1 "Ljava/lang/String;" 'jm_fieldPath_1)

        
(defn jm_hasBehaviorField_1 [this p_key]
  (let [ l_key p_key]
            (and (and (JR/invoke (JR/fget this :arguments) :jm_containsKey_1 "Behavior") (JR/instance-of (JR/invoke (JR/fget this :arguments) :jm_get_1 "Object") 'GDGameLayer)) (JR/invoke (JR/fget this :variables) :jm_has_2 (JR/fget (GDExtensionExpression_Frame/jm_target_1 this "Object") :gdObject) (GDExtensionExpression_Frame/jm_fieldPath_1 this l_key)))))
(JR/signature 'GDExtensionExpression_Frame :jm_hasBehaviorField_1 "Ljava/lang/String;" 'jm_hasBehaviorField_1)

        
(defn jm_behaviorField_1 [this p_key]
  (let [ l_key p_key]
            (JR/invoke (JR/fget this :variables) :jm_get_2 (JR/fget (GDExtensionExpression_Frame/jm_target_1 this "Object") :gdObject) (GDExtensionExpression_Frame/jm_fieldPath_1 this l_key))))
(JR/signature 'GDExtensionExpression_Frame :jm_behaviorField_1 "Ljava/lang/String;" 'jm_behaviorField_1)

        
(defn jm_text_1 [this p_value]
  (let [ l_value p_value l_expression (volatile! nil) l_field (volatile! nil) l_dot (volatile! nil) l_separator (volatile! nil)](JR/method
            (vreset! l_expression (JR/invoke l_value :jm_trim_0))
            (if (and (not (JR/invoke (JR/fget this :arguments) :jm_containsKey_1 @l_expression)) (GDExtensionExpression_Frame/jm_hasBehaviorField_1 this @l_expression))
                (do
                (vreset! l_field (GDExtensionExpression_Frame/jm_behaviorField_1 this @l_expression))
                (if (string? @l_field)
                    (do
                    (JR/jreturn @l_field)))))
            (vreset! l_dot (JR/invoke @l_expression :jm_indexOf_1 \.))
            (vreset! l_separator (JR/invoke @l_expression :jm_indexOf_1 "::"))
            (if (and (and (and (and (and (and (> @l_dot 0) (> @l_separator @l_dot)) (JR/invoke @l_expression :jm_endsWith_1 "()")) (== (JR/invoke @l_expression :jm_indexOf_1 \() (unchecked-int (unchecked-subtract (JR/slength @l_expression) 2)))) (JR/instance-of (JR/invoke (JR/fget this :arguments) :jm_get_1 (JR/invoke @l_expression :jm_substring_2 0 @l_dot)) 'GDGameLayer)) (< (JR/invoke @l_expression :jm_indexOf_1 \space) 0)) (< (JR/invoke @l_expression :jm_indexOf_1 \+) 0))
                (do
                (JR/jreturn (java.lang.String/valueOf (GDExtensionExpression_Frame/jm_property_1 this (JR/invoke @l_expression :jm_replace_2 "::this.gdUtil." "::"))))))
            (JR/invoke-super 'GDInstructionOperands this :jm_text_1 l_value))))
(JR/signature 'GDExtensionExpression_Frame :jm_text_1 "Ljava/lang/String;" 'jm_text_1)

        
(defn jm_property_1 [this p_expression]
  (let [ l_expression p_expression l_dot (volatile! nil) l_marker (volatile! nil) l_name (volatile! nil) l_behavior (volatile! nil) l_owner (volatile! nil) l_member (volatile! nil) l_type (volatile! nil) l_node (volatile! nil)](JR/method
            (vreset! l_dot (JR/invoke l_expression :jm_indexOf_1 \.))
            (vreset! l_marker (JR/invoke l_expression :jm_indexOf_1 "::"))
            (vreset! l_name (JR/invoke l_expression :jm_substring_2 (unchecked-int (unchecked-add @l_dot 1)) @l_marker))
            (vreset! l_behavior (JR/s (JR/invoke (JR/fget this :arguments) :jm_getOrDefault_2 @l_name @l_name)))
            (vreset! l_owner (GDExtensionExpression_Frame/jm_target_1 this (JR/invoke l_expression :jm_substring_2 0 @l_dot)))
            (vreset! l_member (JR/invoke l_expression :jm_substring_2 (unchecked-int (unchecked-add @l_marker 2)) (unchecked-int (unchecked-subtract (JR/slength l_expression) 2))))
            (if (or (JR/sequals "PlayingCard" @l_behavior) (and (JR/sequals "Behavior" @l_name) (JR/sequals "PlayingCard" (JR/fget this :behaviorType))))
                (do
                (if (or (or (JR/sequals "Value" @l_member) (JR/sequals "SuiteId" @l_member)) (JR/sequals "Id" @l_member))
                    (do
                    (JR/jreturn (JR/scall 'GDInstructionOperands :jm_cardNumber_2 (JR/invoke this :jm_cardId_2 @l_owner @l_behavior) @l_member))))))
            (if (JR/sequals @l_member "MaxSpeed")
                (do
                (JR/jreturn (JR/invoke (JR/fget (JR/fget this :state) :platforms) :jm_maximumSpeed_1 @l_owner))))
            (if (JR/invoke @l_member :jm_startsWith_1 "Property")
                (do
                (JR/jreturn (JR/invoke (JR/fget this :variables) :jm_get_2 (JR/fget @l_owner :gdObject) (GDExtensionExpression_Frame/jm_propertyPath_2 this @l_behavior (JR/invoke @l_member :jm_substring_1 8))))))
            (vreset! l_type (if (and (JR/sequals "Behavior" @l_name) (not (JR/invoke (JR/fget this :behaviorType) :jm_isEmpty_0))) (JR/fget this :behaviorType) @l_behavior))
            (vreset! l_node (JR/invoke (JR/fget this :game) :jm_extensionNode_2 (str (JR/s (str (JR/s (str (JR/s (str (JR/s (str (JR/s (JR/fget this :extension)) (JR/s "__"))) (JR/s @l_type))) (JR/s "__"))) (JR/s @l_member))) (JR/s "GDNode")) (JR/fget this :registry)))
            (JR/invoke @l_node :jm_processExtensionParams_4 (JR/afrom "Object" 1 [this @l_owner @l_behavior]) (JR/anew "INT" 1 3) (JR/anew "LONG" 1 3) (JR/anew "FLOAT" 1 3))
            (JR/invoke @l_node :jm_getReturnValue_0))))
(JR/signature 'GDExtensionExpression_Frame :jm_property_1 "Ljava/lang/String;" 'jm_property_1)

        
(defn jm_number_1 [this p_source]
  (let [ l_source p_source l_expression (volatile! nil) l_args (volatile! nil) l_split (volatile! nil) l_dot (volatile! nil)](JR/method
            (vreset! l_expression (JR/invoke (JR/invoke (JR/invoke l_source :jm_trim_0) :jm_replace_2 "::this.gdUtil." "::") :jm_replace_2 "this.gdUtil." ""))
            (if (JR/invoke @l_expression :jm_startsWith_1 "PlayingCard::")
                (do
                (JR/jreturn (JR/invoke-super 'GDInstructionOperands this :jm_number_1 @l_expression))))
            (if (and (GDExtensionExpression_Frame/jm_hasBehaviorField_1 this @l_expression) (JR/instance-of (GDExtensionExpression_Frame/jm_behaviorField_1 this @l_expression) java.lang.Number))
                (do
                (JR/jreturn (JR/invoke (GDExtensionExpression_Frame/jm_behaviorField_1 this @l_expression) :jm_doubleValue_0))))
            (if (JR/invoke @l_expression :jm_startsWith_1 "Inventories[")
                (do
                (JR/jreturn (JR/invoke-super 'GDInstructionOperands this :jm_number_1 (JR/invoke this :jm_structurePath_1 @l_expression)))))
            (if (and (JR/invoke @l_expression :jm_startsWith_1 "round(") (JR/invoke @l_expression :jm_endsWith_1 ")"))
                (do
                (JR/jreturn (java.lang.Math/round (double (GDExtensionExpression_Frame/jm_number_1 this (JR/invoke @l_expression :jm_substring_2 6 (unchecked-int (unchecked-subtract (JR/slength @l_expression) 1)))))))))
            (if (and (JR/invoke @l_expression :jm_startsWith_1 "RandomFloatInRange(") (JR/invoke @l_expression :jm_endsWith_1 ")"))
                (do
                (vreset! l_args (JR/invoke @l_expression :jm_substring_2 19 (unchecked-int (unchecked-subtract (JR/slength @l_expression) 1))))
                (vreset! l_split (JR/scall 'GDInstructionOperands :jm_operator_2 @l_args ","))
                (JR/jreturn (double (JR/c2i (JR/invoke (JR/fget this :util) :jm_RandomFloatInRange_2 (GDExtensionExpression_Frame/jm_number_1 this (JR/invoke @l_args :jm_substring_2 0 @l_split)) (GDExtensionExpression_Frame/jm_number_1 this (JR/invoke @l_args :jm_substring_1 (unchecked-int (unchecked-add @l_split 1))))))))))
            (if (and (JR/invoke @l_expression :jm_startsWith_1 "max(") (JR/invoke @l_expression :jm_endsWith_1 ")"))
                (do
                (vreset! l_args (JR/invoke @l_expression :jm_substring_2 4 (unchecked-int (unchecked-subtract (JR/slength @l_expression) 1))))
                (vreset! l_split (JR/scall 'GDInstructionOperands :jm_operator_2 @l_args ","))
                (JR/jreturn (max (GDExtensionExpression_Frame/jm_number_1 this (JR/invoke @l_args :jm_substring_2 0 @l_split)) (GDExtensionExpression_Frame/jm_number_1 this (JR/invoke @l_args :jm_substring_1 (unchecked-int (unchecked-add @l_split 1))))))))
            (vreset! l_dot (JR/invoke @l_expression :jm_indexOf_1 \.))
            (if (and (and (and (and (and (and (and (and (> @l_dot 0) (> (JR/invoke @l_expression :jm_indexOf_1 "::") @l_dot)) (JR/instance-of (JR/invoke (JR/fget this :arguments) :jm_get_1 (JR/invoke @l_expression :jm_substring_2 0 @l_dot)) 'GDGameLayer)) (JR/invoke @l_expression :jm_endsWith_1 "()")) (== (JR/invoke @l_expression :jm_indexOf_1 \() (unchecked-int (unchecked-subtract (JR/slength @l_expression) 2)))) (< (JR/invoke @l_expression :jm_indexOf_1 \*) 0)) (< (JR/invoke @l_expression :jm_indexOf_1 \/) 0)) (< (JR/invoke @l_expression :jm_indexOf_1 \+) 0)) (< (JR/invoke @l_expression :jm_indexOf_1 \-) 0))
                (do
                (JR/jreturn (JR/invoke (GDExtensionExpression_Frame/jm_property_1 this @l_expression) :jm_doubleValue_0))))
            (JR/invoke-super 'GDInstructionOperands this :jm_number_1 @l_expression))))
(JR/signature 'GDExtensionExpression_Frame :jm_number_1 "Ljava/lang/String;" 'jm_number_1)

        
(defn jm_paintColor_3 [this p_drawing p_color p_alpha]
  (let [ l_drawing p_drawing l_color p_color l_alpha p_alpha l_first (volatile! nil) l_last (volatile! nil) l_rgb (volatile! nil)]
            (vreset! l_first (JR/invoke l_color :jm_indexOf_1 \;))
            (vreset! l_last (JR/invoke l_color :jm_lastIndexOf_1 \;))
            (vreset! l_rgb (unchecked-int (unchecked-add (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply (java.lang.Integer/parseInt (JR/invoke l_color :jm_substring_2 0 @l_first)) 65536)) (unchecked-int (unchecked-multiply (java.lang.Integer/parseInt (JR/invoke l_color :jm_substring_2 (unchecked-int (unchecked-add @l_first 1)) @l_last)) 256)))) (java.lang.Integer/parseInt (JR/invoke l_color :jm_substring_1 (unchecked-int (unchecked-add @l_last 1)))))))
            (JR/invoke l_drawing :jm_addFillColor_1 (JR/invoke (JR/scall 'BasicColorFactory :jm_getInstance_0) :jm_createInstanceA_2 (JR/ishl l_alpha 24) @l_rgb))))
(JR/signature 'GDExtensionExpression_Frame :jm_paintColor_3 "Lorg/allbinary/game/layer/GDPrimitiveDrawing;Ljava/lang/String;I" 'jm_paintColor_3)

        
(defn jm_draw_2 [this p_kind p_args]
  (let [ l_kind p_kind l_args p_args l_drawing (volatile! nil) l_x (volatile! nil) l_y (volatile! nil) l_right (volatile! nil) l_bottom (volatile! nil) l_border (volatile! nil) l_cx (volatile! nil) l_cy (volatile! nil) l_radius (volatile! nil) l_chord (volatile! nil) l_row (volatile! nil)](JR/method
            (vreset! l_drawing (JR/fget (GDExtensionExpression_Frame/jm_target_1 this (JR/aget* l_args 0)) :primitiveDrawing))
            (let [jswitch l_kind]
                (cond
                (or (JR/case-eq jswitch "FillOpacity")) (do
                    (JR/fset this :opacity (JR/d2i (GDExtensionExpression_Frame/jm_number_1 this (JR/aget* l_args 2))))
                    (JR/jreturn))
                (or (JR/case-eq jswitch "OutlineOpacity")) (do
                    (JR/fset this :outlineOpacity (JR/d2i (GDExtensionExpression_Frame/jm_number_1 this (JR/aget* l_args 2))))
                    (JR/jreturn))
                (or (JR/case-eq jswitch "OutlineSize")) (do
                    (JR/fset this :outlineWidth (JR/d2i (GDExtensionExpression_Frame/jm_number_1 this (JR/aget* l_args 2))))
                    (JR/jreturn))
                (or (JR/case-eq jswitch "FillColor")) (do
                    (JR/fset this :fillColor (GDExtensionExpression_Frame/jm_color_1 this (JR/aget* l_args 1)))
                    (JR/jreturn))
                (or (JR/case-eq jswitch "OutlineColor")) (do
                    (JR/fset this :outlineColor (GDExtensionExpression_Frame/jm_color_1 this (JR/aget* l_args 1)))
                    (JR/jreturn))
                (or (JR/case-eq jswitch "Rectangle")) (do
                    (vreset! l_x (JR/d2i (GDExtensionExpression_Frame/jm_number_1 this (JR/aget* l_args 1))))
                    (vreset! l_y (JR/d2i (GDExtensionExpression_Frame/jm_number_1 this (JR/aget* l_args 2))))
                    (vreset! l_right (JR/d2i (GDExtensionExpression_Frame/jm_number_1 this (JR/aget* l_args 3))))
                    (vreset! l_bottom (JR/d2i (GDExtensionExpression_Frame/jm_number_1 this (JR/aget* l_args 4))))
                    (vreset! l_border (JR/fget this :outlineWidth))
                    (if (> @l_border 0)
                        (do
                        (GDExtensionExpression_Frame/jm_paintColor_3 this @l_drawing (JR/fget this :outlineColor) (JR/fget this :outlineOpacity))
                        (JR/invoke @l_drawing :jm_addFillRectangle_4 @l_x @l_y @l_right @l_bottom)))
                    (GDExtensionExpression_Frame/jm_paintColor_3 this @l_drawing (JR/fget this :fillColor) (JR/fget this :opacity))
                    (JR/invoke @l_drawing :jm_addFillRectangle_4 (unchecked-int (unchecked-add @l_x @l_border)) (unchecked-int (unchecked-add @l_y @l_border)) (unchecked-int (unchecked-subtract @l_right @l_border)) (unchecked-int (unchecked-subtract @l_bottom @l_border)))
                    (JR/jreturn))
                (or (JR/case-eq jswitch "Circle")) (do
                    (vreset! l_cx (JR/d2i (GDExtensionExpression_Frame/jm_number_1 this (JR/aget* l_args 1))))
                    (vreset! l_cy (JR/d2i (GDExtensionExpression_Frame/jm_number_1 this (JR/aget* l_args 2))))
                    (vreset! l_radius (JR/d2i (GDExtensionExpression_Frame/jm_number_1 this (JR/aget* l_args 3))))
                    (GDExtensionExpression_Frame/jm_paintColor_3 this @l_drawing (JR/fget this :fillColor) (JR/fget this :opacity))
                    (do (vreset! l_row (unchecked-int (unchecked-negate (JR/c2i @l_radius))))
                        (JR/jfor false false (<= @l_row @l_radius) (do (JR/vinc l_row 1 :int false))
                        (vreset! l_chord (JR/d2i (java.lang.Math/sqrt (double (- (* (double (JR/c2i @l_radius)) (double (JR/c2i @l_radius))) (* (double (JR/c2i @l_row)) (double (JR/c2i @l_row))))))))
                        (JR/invoke @l_drawing :jm_addFillRectangle_4 (unchecked-int (unchecked-subtract @l_cx @l_chord)) (unchecked-int (unchecked-add @l_cy @l_row)) (unchecked-int (unchecked-add (unchecked-int (unchecked-add @l_cx @l_chord)) 1)) (unchecked-int (unchecked-add (unchecked-int (unchecked-add @l_cy @l_row)) 1)))))
                    (JR/jreturn))
                :else (do
                    (JR/jthrow (JR/jvm-new java.lang.UnsupportedOperationException (str (JR/s "Primitive drawing ") (JR/s l_kind))))))))))
(JR/signature 'GDExtensionExpression_Frame :jm_draw_2 "Ljava/lang/String;[Ljava/lang/String;" 'jm_draw_2)

        
(defn jm_color_1 [this p_arg]
  (let [ l_arg p_arg]
            (if (JR/invoke l_arg :jm_contains_1 "::") (java.lang.String/valueOf (GDExtensionExpression_Frame/jm_property_1 this (JR/invoke l_arg :jm_replace_2 "::this.gdUtil." "::"))) (GDExtensionExpression_Frame/jm_text_1 this l_arg))))
(JR/signature 'GDExtensionExpression_Frame :jm_color_1 "Ljava/lang/String;" 'jm_color_1)

        
(defn jm_action_3 [this p_type p_inverted p_parameters]
  (let [ l_type p_type l_inverted p_inverted l_parameters p_parameters l_outline (volatile! nil) l_shadow (volatile! nil) l_label (volatile! nil) l_content (volatile! nil) l_eventAction (volatile! nil) l_actionArgs (volatile! nil) l_action (volatile! nil) l_turning (volatile! nil) l_difference (volatile! nil) l_speedLimit (volatile! nil) l_maxTurn (volatile! nil) l_rotated (volatile! nil) l_aimed (volatile! nil) l_dx (volatile! nil) l_dy (volatile! nil) l_direction (volatile! nil) l_current (volatile! nil) l_speed (volatile! nil) l_limit (volatile! nil) l_turn (volatile! nil) l_prefix (volatile! nil) l_operation (volatile! nil) l_copyOut (volatile! nil) l_operands (volatile! nil) l_instruction (volatile! nil) l_path (volatile! nil) l_before (volatile! nil) l_effect (volatile! nil) l_name (volatile! nil) l_created (volatile! nil) l_target (volatile! nil) l_size (volatile! nil) l_ (volatile! nil) l_anyType (volatile! nil) l_ (volatile! nil) l_other (volatile! nil) l_ownerLayer (volatile! nil) l_fieldName (volatile! nil) l_separator (volatile! nil) l_member (volatile! nil) l_behavior (volatile! nil) l_owner (volatile! nil) l_node (volatile! nil) l_objects (volatile! nil)](JR/method
            (if (JR/fget this :receiverDeleted)
                (do
                (JR/jreturn)))
            (let [jswitch l_type]
                (cond
                (or (JR/case-eq jswitch "PlayingCard::PlayingCard::SetCardId")) (do
                    (JR/invoke this :jm_setCardId_3 (GDExtensionExpression_Frame/jm_target_1 this (JR/aget* l_parameters 0)) (JR/s (JR/invoke (JR/fget this :arguments) :jm_getOrDefault_2 (JR/aget* l_parameters 1) (JR/aget* l_parameters 1))) (GDExtensionExpression_Frame/jm_number_1 this (JR/aget* l_parameters 2)))
                    (JR/jreturn))
                (or (JR/case-eq jswitch "Tween::TweenBehavior::AddObjectWidthTween2") (JR/case-eq jswitch "Tween::TweenBehavior::AddObjectHeightTween2")) (do
                    (JR/invoke (JR/fget (JR/fget this :state) :tweens) :jm_startSize_8 (GDExtensionExpression_Frame/jm_target_1 this (JR/aget* l_parameters 0)) (GDExtensionExpression_Frame/jm_text_1 this (JR/aget* l_parameters 2)) (JR/invoke l_type :jm_endsWith_1 "WidthTween2") (GDExtensionExpression_Frame/jm_number_1 this (JR/aget* l_parameters 3)) (GDExtensionExpression_Frame/jm_text_1 this (JR/aget* l_parameters 4)) (JR/invoke (JR/fget this :state) :jm_sceneTime_0) (JR/d2l (* 1000.0 (GDExtensionExpression_Frame/jm_number_1 this (JR/aget* l_parameters 5)))) (GDExtensionExpression_Frame/jm_truth_1 this (JR/aget* l_parameters 6)))
                    (JR/jreturn))
                (or (JR/case-eq jswitch "TextObject::ChangeColor")) (do
                    (JR/fset (JR/invoke (GDExtensionExpression_Frame/jm_target_1 this (JR/aget* l_parameters 0)) :jm_textStyle_0) :color (JR/scall 'GDRichText :jm_rgb_1 (GDExtensionExpression_Frame/jm_text_1 this (JR/aget* l_parameters 1))))
                    (JR/jreturn))
                (or (JR/case-eq jswitch "TextObject::ShowShadow")) (do
                    (JR/fset (JR/invoke (GDExtensionExpression_Frame/jm_target_1 this (JR/aget* l_parameters 0)) :jm_textStyle_0) :shadow (or (JR/sequals "yes" (JR/aget* l_parameters 1)) (java.lang.Boolean/parseBoolean (JR/aget* l_parameters 1))))
                    (JR/jreturn))
                (or (JR/case-eq jswitch "TextObject::SetOutline")) (do
                    (vreset! l_outline (JR/invoke (GDExtensionExpression_Frame/jm_target_1 this (JR/aget* l_parameters 0)) :jm_textStyle_0))
                    (JR/fset @l_outline :outline (JR/scall 'GDRichText :jm_rgb_1 (GDExtensionExpression_Frame/jm_text_1 this (JR/aget* l_parameters 1))))
                    (JR/fset @l_outline :outlineWidth (JR/d2i (GDExtensionExpression_Frame/jm_number_1 this (JR/aget* l_parameters 2))))
                    (JR/jreturn))
                (or (JR/case-eq jswitch "TextObject::SetShadow")) (do
                    (vreset! l_shadow (JR/invoke (GDExtensionExpression_Frame/jm_target_1 this (JR/aget* l_parameters 0)) :jm_textStyle_0))
                    (JR/fset @l_shadow :shadowColor (JR/scall 'GDRichText :jm_rgb_1 (GDExtensionExpression_Frame/jm_text_1 this (JR/aget* l_parameters 1))))
                    (JR/fset @l_shadow :distance (JR/d2i (GDExtensionExpression_Frame/jm_number_1 this (JR/aget* l_parameters 3))))
                    (JR/fset @l_shadow :direction (GDExtensionExpression_Frame/jm_number_1 this (JR/aget* l_parameters 4)))
                    (JR/jreturn))
                (or (JR/case-eq jswitch "TextObject::Text::SetFontSize")) (do
                    (JR/fset (JR/invoke (GDExtensionExpression_Frame/jm_target_1 this (JR/aget* l_parameters 0)) :jm_textStyle_0) :size (max 1 (JR/d2i (GDExtensionExpression_Frame/jm_number_1 this (JR/aget* l_parameters 2)))))
                    (JR/jreturn))
                (or (JR/case-eq jswitch "TextObject::String")) (do
                    (vreset! l_label (GDExtensionExpression_Frame/jm_target_1 this (JR/aget* l_parameters 0)))
                    (vreset! l_content (GDExtensionExpression_Frame/jm_text_1 this (JR/aget* l_parameters 2)))
                    (JR/invoke @l_label :jm_setText_1 (if (JR/sequals "+" (JR/aget* l_parameters 1)) (str (JR/s (JR/invoke @l_label :jm_Text_0)) (JR/s @l_content)) @l_content))
                    (JR/jreturn))
                (or (JR/case-eq jswitch "TiledSpriteObject::Opacity") (JR/case-eq jswitch "SetX") (JR/case-eq jswitch "SetY")) (do
                    (vreset! l_eventAction (if (JR/sequals l_type "SetX") "MettreX" (if (JR/sequals l_type "SetY") "MettreY" (if (JR/sequals l_type "TiledSpriteObject::Opacity") "Opacity" l_type))))
                    (vreset! l_actionArgs (java.util.Arrays/copyOf l_parameters (JR/alen l_parameters)))
                    (if (or (JR/sequals l_type "SetX") (JR/sequals l_type "SetY"))
                        (do
                        (JR/aset* @l_actionArgs 2 (JR/s (GDExtensionExpression_Frame/jm_number_1 this (JR/aget* l_parameters 2))))))
                    (vreset! l_action (GDInstruction/jnew_6 (JR/fget this :scene) (JR/fget this :game) (JR/anew "Object" 1 0) @l_eventAction false @l_actionArgs))
                    (JR/invoke (JR/fget @l_action :arguments) :jm_putAll_1 (JR/fget this :arguments))
                    (JR/invoke @l_action :jm_execute_0)
                    (JR/jreturn))
                (or (JR/case-eq jswitch "RotateTowardAngle")) (do
                    (vreset! l_turning (GDExtensionExpression_Frame/jm_target_1 this (JR/aget* l_parameters 0)))
                    (vreset! l_difference (java.lang.Math/IEEEremainder (double (- (GDExtensionExpression_Frame/jm_number_1 this (JR/aget* l_parameters 1)) (double (JR/c2i (JR/invoke (JR/fget @l_turning :gdObject) :jm_Angle_0))))) (double 360.0)))
                    (vreset! l_speedLimit (abs (GDExtensionExpression_Frame/jm_number_1 this (JR/aget* l_parameters 2))))
                    (vreset! l_maxTurn (if (== @l_speedLimit 0.0) 180 (* @l_speedLimit (JR/invoke (JR/fget this :util) :jm_TimeDelta_0))))
                    (JR/invoke (JR/fget (JR/fget this :state) :eventForces) :jm_rotate_2 @l_turning (max (- @l_maxTurn) (min @l_maxTurn @l_difference)))
                    (JR/jreturn))
                (or (JR/case-eq jswitch "SetAngle")) (do
                    (vreset! l_rotated (GDExtensionExpression_Frame/jm_target_1 this (JR/aget* l_parameters 0)))
                    (JR/invoke (JR/fget @l_rotated :gdObject) :jm_setAngle_2 (JR/i16 (java.lang.Math/round (double (GDExtensionExpression_Frame/jm_number_1 this (JR/aget* l_parameters 2))))) @l_rotated)
                    (JR/jreturn))
                (or (JR/case-eq jswitch "AddForceTowardPosition") (JR/case-eq jswitch "RotateTowardPosition")) (do
                    (vreset! l_aimed (GDExtensionExpression_Frame/jm_target_1 this (JR/aget* l_parameters 0)))
                    (vreset! l_dx (- (GDExtensionExpression_Frame/jm_number_1 this (JR/aget* l_parameters 1)) (double (JR/c2i (JR/invoke (JR/fget @l_aimed :gdObject) :jm_CenterX_0)))))
                    (vreset! l_dy (- (GDExtensionExpression_Frame/jm_number_1 this (JR/aget* l_parameters 2)) (double (JR/c2i (JR/invoke (JR/fget @l_aimed :gdObject) :jm_CenterY_0)))))
                    (if (and (== @l_dx 0.0) (== @l_dy 0.0))
                        (do
                        (JR/jreturn)))
                    (vreset! l_direction (java.lang.Math/toDegrees (double (java.lang.Math/atan2 (double @l_dy) (double @l_dx)))))
                    (if (JR/sequals "AddForceTowardPosition" l_type)
                        (do
                        (JR/invoke (JR/fget (JR/fget this :state) :eventForces) :jm_add_3 @l_aimed @l_direction (GDExtensionExpression_Frame/jm_number_1 this (JR/aget* l_parameters 3))))
                        (do
                        (vreset! l_current (double (JR/c2i (JR/invoke (JR/fget @l_aimed :gdObject) :jm_Angle_0))))
                        (vreset! l_speed (abs (GDExtensionExpression_Frame/jm_number_1 this (JR/aget* l_parameters 3))))
                        (vreset! l_limit (if (== @l_speed 0.0) 180 (* @l_speed (JR/invoke (JR/fget this :util) :jm_TimeDelta_0))))
                        (vreset! l_turn (java.lang.Math/IEEEremainder (double (- @l_direction @l_current)) (double 360)))
                        (JR/invoke (JR/fget @l_aimed :gdObject) :jm_setAngle_2 (JR/i16 (java.lang.Math/round (double (JR/add @l_current (max (- @l_limit) (min @l_limit @l_turn)))))) @l_aimed)))
                    (JR/jreturn))
                (or (JR/case-eq jswitch "AddForceAL")) (do
                    (JR/invoke (JR/fget (JR/fget this :state) :eventForces) :jm_add_3 (GDExtensionExpression_Frame/jm_target_1 this (JR/aget* l_parameters 0)) (GDExtensionExpression_Frame/jm_number_1 this (JR/aget* l_parameters 1)) (GDExtensionExpression_Frame/jm_number_1 this (JR/aget* l_parameters 2)))
                    (JR/jreturn))
                (or (JR/case-eq jswitch "ClearForces") (JR/case-eq jswitch "Arreter")) (do
                    (JR/invoke (JR/fget (JR/fget this :state) :eventForces) :jm_stop_1 (GDExtensionExpression_Frame/jm_target_1 this (JR/aget* l_parameters 0)))
                    (JR/jreturn))
                (or (JR/case-eq jswitch "SetNumberVariable")) (do
                    (if (GDExtensionExpression_Frame/jm_hasBehaviorField_1 this (JR/aget* l_parameters 0))
                        (do
                        (GDExtensionExpression_Frame/jm_assign_4 this (JR/fget (GDExtensionExpression_Frame/jm_target_1 this "Object") :gdObject) (GDExtensionExpression_Frame/jm_fieldPath_1 this (JR/aget* l_parameters 0)) (JR/aget* l_parameters 1) (JR/aget* l_parameters 2))
                        (JR/jreturn)))
                    (GDExtensionExpression_Frame/jm_assign_3 this (JR/aget* l_parameters 0) (JR/aget* l_parameters 1) (JR/aget* l_parameters 2))
                    (JR/jreturn))
                (or (JR/case-eq jswitch "SetBooleanVariable")) (do
                    (if (GDExtensionExpression_Frame/jm_hasBehaviorField_1 this (JR/aget* l_parameters 0))
                        (do
                        (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/fget (GDExtensionExpression_Frame/jm_target_1 this "Object") :gdObject) (GDExtensionExpression_Frame/jm_fieldPath_1 this (JR/aget* l_parameters 0)) (GDExtensionExpression_Frame/jm_truth_1 this (JR/aget* l_parameters 1)))
                        (JR/jreturn)))
                    nil)
                (or (JR/case-eq jswitch "SetStringVariable")) (do
                    (if (and (not (GDExtensionExpression_Frame/jm_hasBehaviorField_1 this (JR/aget* l_parameters 0))) (JR/sequals "=" (JR/aget* l_parameters 1)))
                        (do
                        (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/fget this :scene) (GDExtensionExpression_Frame/jm_indexedPath_1 this (JR/aget* l_parameters 0)) (GDExtensionExpression_Frame/jm_text_1 this (JR/aget* l_parameters 2)))
                        (JR/jreturn)))
                    (if (GDExtensionExpression_Frame/jm_hasBehaviorField_1 this (JR/aget* l_parameters 0))
                        (do
                        (vreset! l_prefix (if (JR/sequals "+" (JR/aget* l_parameters 1)) (java.lang.String/valueOf (GDExtensionExpression_Frame/jm_behaviorField_1 this (JR/aget* l_parameters 0))) ""))
                        (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/fget (GDExtensionExpression_Frame/jm_target_1 this "Object") :gdObject) (GDExtensionExpression_Frame/jm_fieldPath_1 this (JR/aget* l_parameters 0)) (str (JR/s @l_prefix) (JR/s (GDExtensionExpression_Frame/jm_text_1 this (JR/aget* l_parameters 2)))))
                        (JR/jreturn)))
                    nil)
                (or (JR/case-eq jswitch "PlaySound")) (do
                    (JR/invoke (JR/fget this :game) :jm_playExtensionSound_1 (JR/aget* l_parameters 1))
                    (JR/jreturn))
                (or (JR/case-eq jswitch "SceneVariablePushNumber") (JR/case-eq jswitch "SceneVariableRemoveAt") (JR/case-eq jswitch "GlobalVariableRemoveAt") (JR/case-eq jswitch "GlobalVariablePushString") (JR/case-eq jswitch "PushStringToObjectVariable") (JR/case-eq jswitch "CopyVariableToArgument") (JR/case-eq jswitch "CopyVariableToArgument2") (JR/case-eq jswitch "CopyArgumentToVariable") (JR/case-eq jswitch "CopyArgumentToVariable2") (JR/case-eq jswitch "SetZOrder") (JR/case-eq jswitch "VariableRemoveChild")) (do
                    (vreset! l_operation (if (JR/sequals "CopyArgumentToVariable" l_type) "CopyArgumentToVariable2" l_type))
                    (vreset! l_copyOut (or (JR/sequals l_type "CopyVariableToArgument") (JR/sequals l_type "CopyVariableToArgument2")))
                    (vreset! l_operands (if @l_copyOut (JR/afrom "String" 1 [(JR/aget* l_parameters 0) (GDExtensionExpression_Frame/jm_indexedPath_1 this (JR/aget* l_parameters 1))]) l_parameters))
                    (vreset! l_instruction (GDInstruction/jnew_6 (JR/fget this :scene) (JR/fget this :game) (JR/anew "Object" 1 0) @l_operation false @l_operands))
                    (JR/invoke (JR/fget @l_instruction :arguments) :jm_putAll_1 (JR/fget this :arguments))
                    (JR/invoke @l_instruction :jm_execute_0)
                    (JR/jreturn))
                (or (JR/case-eq jswitch "ResetTimer")) (do
                    (JR/invoke (JR/fget this :state) :jm_resetTimer_1 (GDExtensionExpression_Frame/jm_text_1 this (JR/aget* l_parameters 1)))
                    (JR/jreturn))
                (or (JR/case-eq jswitch "RemoveTimer")) (do
                    (JR/invoke (JR/fget this :state) :jm_removeTimer_1 (GDExtensionExpression_Frame/jm_text_1 this (JR/aget* l_parameters 1)))
                    (JR/jreturn))
                (or (JR/case-eq jswitch "ModVarGlobal")) (do
                    (GDExtensionExpression_Frame/jm_assign_4 this (JR/fget this :game) (GDExtensionExpression_Frame/jm_indexedPath_1 this (JR/aget* l_parameters 0)) (JR/aget* l_parameters 1) (JR/aget* l_parameters 2))
                    (JR/jreturn))
                (or (JR/case-eq jswitch "ModVarGlobalTxt")) (do
                    (do
                        (vreset! l_path (GDExtensionExpression_Frame/jm_indexedPath_1 this (JR/aget* l_parameters 0)))
                        (vreset! l_before (if (and (JR/sequals "+" (JR/aget* l_parameters 1)) (JR/invoke (JR/fget this :variables) :jm_has_2 (JR/fget this :game) @l_path)) (JR/to-string-of (JR/invoke (JR/fget this :variables) :jm_get_2 (JR/fget this :game) @l_path)) ""))
                        (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/fget this :game) @l_path (str (JR/s @l_before) (JR/s (GDExtensionExpression_Frame/jm_text_1 this (JR/aget* l_parameters 2)))))
                        (JR/jreturn)))
                (or (JR/case-eq jswitch "SetGlobalVariableAsBoolean")) (do
                    (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/fget this :game) (GDExtensionExpression_Frame/jm_indexedPath_1 this (JR/aget* l_parameters 0)) (GDExtensionExpression_Frame/jm_truth_1 this (JR/aget* l_parameters 1)))
                    (JR/jreturn))
                (or (JR/case-eq jswitch "ResetObjectTimer")) (do
                    (JR/invoke (JR/fget this :state) :jm_resetObjectTimer_2 (GDExtensionExpression_Frame/jm_target_1 this (JR/aget* l_parameters 0)) (GDExtensionExpression_Frame/jm_text_1 this (JR/aget* l_parameters 1)))
                    (JR/jreturn))
                (or (JR/case-eq jswitch "RemoveObjectTimer")) (do
                    (JR/invoke (JR/fget this :state) :jm_removeObjectTimer_2 (GDExtensionExpression_Frame/jm_target_1 this (JR/aget* l_parameters 0)) (GDExtensionExpression_Frame/jm_text_1 this (JR/aget* l_parameters 1)))
                    (JR/jreturn))
                (or (JR/case-eq jswitch "SetReturnBoolean")) (do
                    (JR/fset this :returned (GDExtensionExpression_Frame/jm_truth_1 this (JR/aget* l_parameters 0)))
                    (JR/fset this :hasReturn true)
                    (JR/jreturn))
                (or (JR/case-eq jswitch "SetReturnString")) (do
                    (JR/fset this :returned (GDExtensionExpression_Frame/jm_text_1 this (JR/aget* l_parameters 0)))
                    (JR/fset this :hasReturn true)
                    (JR/jreturn))
                (or (JR/case-eq jswitch "EnableEffect") (JR/case-eq jswitch "SetEffectStringParameter")) (do
                    (vreset! l_effect (GDInstruction/jnew_6 (JR/fget this :scene) (JR/fget this :game) (JR/anew "Object" 1 0) l_type false l_parameters))
                    (JR/invoke (JR/fget @l_effect :arguments) :jm_putAll_1 (JR/fget this :arguments))
                    (JR/invoke @l_effect :jm_execute_0)
                    (JR/jreturn))
                (or (JR/case-eq jswitch "SetSceneVariableAsBoolean")) (do
                    (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/fget this :scene) (GDExtensionExpression_Frame/jm_indexedPath_1 this (JR/aget* l_parameters 0)) (GDExtensionExpression_Frame/jm_truth_1 this (JR/aget* l_parameters 1)))
                    (JR/jreturn))
                (or (JR/case-eq jswitch "Create")) (do
                    (vreset! l_name (JR/aget* l_parameters 1))
                    (if (not (JR/invoke (JR/fget this :factories) :jm_containsKey_1 @l_name))
                        (do
                        (JR/jthrow (JR/jvm-new java.lang.IllegalArgumentException (str (JR/s "No creation binding for ") (JR/s @l_name))))))
                    (vreset! l_created (JR/invoke (JR/invoke (JR/fget this :factories) :jm_get_1 @l_name) :jm_create_4 (JR/fget this :state) (JR/d2i (GDExtensionExpression_Frame/jm_number_1 this (JR/aget* l_parameters 2))) (JR/d2i (GDExtensionExpression_Frame/jm_number_1 this (JR/aget* l_parameters 3))) (GDExtensionExpression_Frame/jm_text_1 this (JR/aget* l_parameters 4))))
                    (JR/invoke (GDExtensionExpression_Frame/jm_layers_1 this @l_name) :jm_add_1 @l_created)
                    (GDExtensionExpression_Frame/jm_select_2 this @l_name @l_created)
                    (JR/jreturn))
                (or (JR/case-eq jswitch "ChangeWidth") (JR/case-eq jswitch "ChangeHeight")) (do
                    (vreset! l_target (GDExtensionExpression_Frame/jm_target_1 this (JR/aget* l_parameters 0)))
                    (vreset! l_size (JR/d2i (GDExtensionExpression_Frame/jm_number_1 this (JR/aget* l_parameters 2))))
                    (if (not (JR/sequals "=" (JR/aget* l_parameters 1)))
                        (do
                        (JR/jthrow (JR/jvm-new java.lang.UnsupportedOperationException (str (JR/s (str (JR/s l_type) (JR/s " "))) (JR/s (JR/aget* l_parameters 1)))))))
                    (JR/invoke (JR/fget @l_target :gdObject) :jm_updateSize_2 (if (JR/sequals l_type "ChangeWidth") @l_size (JR/fget (JR/fget @l_target :gdObject) :width)) (if (JR/sequals l_type "ChangeHeight") @l_size (JR/fget (JR/fget @l_target :gdObject) :height)))
                    (JR/invoke @l_target :jm_updateSize_0)
                    (JR/jreturn))
                (or (JR/case-eq jswitch "Delete")) (do
                    (let [jfe_N145947 (JR/invoke (GDExtensionExpression_Frame/jm_layers_1 this (JR/aget* l_parameters 0)) :jm_iterator_0)]
                        (JR/jwhile false false (JR/invoke jfe_N145947 :jm_hasNext_0) (vreset! l_anyType (JR/invoke jfe_N145947 :jm_next_0))
                        (if (not (JR/invoke @l_anyType :jm_isDestroyed_0))
                            (do
                            (JR/invoke @l_anyType :jm_setDestroyed_1 true)))))
                    (JR/invoke (GDExtensionExpression_Frame/jm_layers_1 this (JR/aget* l_parameters 0)) :jm_clear_0)
                    (if (and (JR/sequals "Object" (JR/aget* l_parameters 0)) (JR/invoke (JR/fget this :arguments) :jm_containsKey_1 "Behavior"))
                        (do
                        (JR/fset this :receiverDeleted true)))
                    (JR/invoke (JR/fget this :arguments) :jm_remove_1 (JR/aget* l_parameters 0))
                    (JR/jreturn))
                (or (JR/case-eq jswitch "TopDownMovementBehavior::SimulateLeftKey") (JR/case-eq jswitch "TopDownMovementBehavior::SimulateRightKey") (JR/case-eq jswitch "TopDownMovementBehavior::SimulateUpKey") (JR/case-eq jswitch "TopDownMovementBehavior::SimulateDownKey")) (do
                    (JR/invoke (JR/fget (JR/fget this :state) :topDown) :jm_control_2 (GDExtensionExpression_Frame/jm_target_1 this (JR/aget* l_parameters 0)) (JR/invoke l_type :jm_substring_2 (unchecked-int (unchecked-add (JR/invoke l_type :jm_indexOf_1 "::Simulate") 10)) (unchecked-int (unchecked-subtract (JR/slength l_type) 3))))
                    (JR/jreturn))
                (or (JR/case-eq jswitch "PlatformBehavior::SimulateRightKey") (JR/case-eq jswitch "PlatformBehavior::SimulateLeftKey")) (do
                    (JR/invoke (JR/fget (JR/fget this :state) :platforms) :jm_control_2 (GDExtensionExpression_Frame/jm_target_1 this (JR/aget* l_parameters 0)) (if (JR/invoke l_type :jm_endsWith_1 "RightKey") "Right" "Left"))
                    (JR/jreturn))
                (or (JR/case-eq jswitch "PlatformBehavior::MaxSpeed")) (do
                    (JR/invoke (JR/fget (JR/fget this :state) :platforms) :jm_setMaximumSpeed_2 (GDExtensionExpression_Frame/jm_target_1 this (JR/aget* l_parameters 0)) (GDExtensionExpression_Frame/jm_number_1 this (JR/aget* l_parameters 3)))
                    (JR/jreturn))
                (or (JR/case-eq jswitch "PlatformBehavior::IgnoreDefaultControls")) (do
                    (JR/invoke (JR/fget (JR/fget this :state) :platforms) :jm_ignoreControls_2 (GDExtensionExpression_Frame/jm_target_1 this (JR/aget* l_parameters 0)) (GDExtensionExpression_Frame/jm_truth_1 this (JR/aget* l_parameters 2)))
                    (JR/jreturn))
                (or (JR/case-eq jswitch "PlatformBehavior::ChangePlatformType")) (do
                    (JR/invoke (JR/fget (JR/fget this :state) :platforms) :jm_jumpThrough_2 (GDExtensionExpression_Frame/jm_target_1 this (JR/aget* l_parameters 0)) (JR/sequals "Jumpthru" (GDExtensionExpression_Frame/jm_text_1 this (JR/aget* l_parameters 2))))
                    (JR/jreturn))
                (or (JR/case-eq jswitch "SetBooleanObjectVariable") (JR/case-eq jswitch "SetObjectVariableAsBoolean")) (do
                    (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/fget (GDExtensionExpression_Frame/jm_target_1 this (JR/aget* l_parameters 0)) :gdObject) (JR/aget* l_parameters 1) (GDExtensionExpression_Frame/jm_truth_1 this (JR/aget* l_parameters 2)))
                    (JR/jreturn))
                (or (JR/case-eq jswitch "SeparateFromObjects")) (do
                    (let [jfe_N147102 (JR/invoke (GDExtensionExpression_Frame/jm_layers_1 this (JR/aget* l_parameters 1)) :jm_iterator_0)]
                        (JR/jwhile false false (JR/invoke jfe_N147102 :jm_hasNext_0) (vreset! l_other (JR/invoke jfe_N147102 :jm_next_0))
                        (GDExtensionExpression_Frame/jm_separate_2 this (GDExtensionExpression_Frame/jm_target_1 this (JR/aget* l_parameters 0)) @l_other)))
                    (JR/jreturn))
                (or (JR/case-eq jswitch "SetStringObjectVariable")) (do
                    (vreset! l_ownerLayer (GDExtensionExpression_Frame/jm_target_1 this (JR/aget* l_parameters 0)))
                    (vreset! l_fieldName (GDExtensionExpression_Frame/jm_indexedPath_1 this (JR/aget* l_parameters 1)))
                    (vreset! l_prefix (if (and (JR/sequals "+" (JR/aget* l_parameters 2)) (JR/invoke (JR/fget this :variables) :jm_has_2 (JR/fget @l_ownerLayer :gdObject) @l_fieldName)) (JR/s (JR/invoke (JR/fget this :variables) :jm_get_2 (JR/fget @l_ownerLayer :gdObject) @l_fieldName)) ""))
                    (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/fget @l_ownerLayer :gdObject) @l_fieldName (str (JR/s @l_prefix) (JR/s (GDExtensionExpression_Frame/jm_text_1 this (JR/aget* l_parameters 3)))))
                    (JR/jreturn))
                (or (JR/case-eq jswitch "SetNumberObjectVariable") (JR/case-eq jswitch "ModVarObjet")) (do
                    (GDExtensionExpression_Frame/jm_assign_4 this (JR/fget (GDExtensionExpression_Frame/jm_target_1 this (JR/aget* l_parameters 0)) :gdObject) (JR/aget* l_parameters 1) (JR/aget* l_parameters 2) (JR/aget* l_parameters 3))
                    (JR/jreturn))
                :else (do
                    nil)))
            (if (JR/invoke l_type :jm_startsWith_1 "PrimitiveDrawing::")
                (do
                (GDExtensionExpression_Frame/jm_draw_2 this (JR/invoke l_type :jm_substring_1 (JR/slength "PrimitiveDrawing::")) l_parameters)
                (JR/jreturn)))
            (if (or (or (or (JR/sequals l_type "Montre") (JR/sequals l_type "Cache")) (JR/sequals l_type "Show")) (JR/sequals l_type "Hide"))
                (do
                (JR/invoke (GDExtensionExpression_Frame/jm_target_1 this (JR/aget* l_parameters 0)) :jm_setVisible_1 (or (JR/sequals l_type "Montre") (JR/sequals l_type "Show")))
                (JR/jreturn)))
            (vreset! l_separator (JR/invoke l_type :jm_lastIndexOf_1 "::"))
            (if (> @l_separator 0)
                (do
                (vreset! l_member (JR/invoke l_type :jm_substring_1 (unchecked-int (unchecked-add @l_separator 2))))
                (if (and (JR/invoke @l_member :jm_startsWith_1 "SetProperty") (== (JR/alen l_parameters) 3))
                    (do
                    (vreset! l_behavior (JR/s (JR/invoke (JR/fget this :arguments) :jm_getOrDefault_2 (JR/aget* l_parameters 1) (JR/aget* l_parameters 1))))
                    (vreset! l_path (GDExtensionExpression_Frame/jm_propertyPath_2 this @l_behavior (JR/invoke @l_member :jm_substring_1 (JR/slength "SetProperty"))))
                    (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/fget (GDExtensionExpression_Frame/jm_target_1 this (JR/aget* l_parameters 0)) :gdObject) @l_path (GDExtensionExpression_Frame/jm_truth_1 this (JR/aget* l_parameters 2)))
                    (JR/jreturn)))
                (if (and (JR/invoke @l_member :jm_startsWith_1 "SetProperty") (== (JR/alen l_parameters) 4))
                    (do
                    (vreset! l_behavior (JR/s (JR/invoke (JR/fget this :arguments) :jm_getOrDefault_2 (JR/aget* l_parameters 1) (JR/aget* l_parameters 1))))
                    (vreset! l_path (GDExtensionExpression_Frame/jm_propertyPath_2 this @l_behavior (JR/invoke @l_member :jm_substring_1 (JR/slength "SetProperty"))))
                    (vreset! l_owner (JR/fget (GDExtensionExpression_Frame/jm_target_1 this (JR/aget* l_parameters 0)) :gdObject))
                    (if (string? (JR/invoke (JR/fget this :variables) :jm_get_2 @l_owner @l_path))
                        (do
                        (JR/invoke (JR/fget this :variables) :jm_set_3 @l_owner @l_path (GDExtensionExpression_Frame/jm_text_1 this (JR/aget* l_parameters 3))))
                        (do
                        (GDExtensionExpression_Frame/jm_assign_4 this @l_owner @l_path (JR/aget* l_parameters 2) (JR/aget* l_parameters 3))))
                    (JR/jreturn)))
                (if (and (>= (JR/alen l_parameters) 4) (JR/invoke (JR/aget* l_parameters 2) :jm_equals_1 "="))
                    (do
                    (vreset! l_node (JR/invoke (JR/fget this :game) :jm_extensionNode_2 (str (JR/s (JR/invoke l_type :jm_replace_2 "::" "__")) (JR/s "GDNode")) (JR/fget this :registry)))
                    (vreset! l_objects (JR/afrom "Object" 1 [this (GDExtensionExpression_Frame/jm_target_1 this (JR/aget* l_parameters 0)) (JR/aget* l_parameters 1) (JR/s (GDExtensionExpression_Frame/jm_number_1 this (JR/aget* l_parameters 3)))]))
                    (JR/invoke @l_node :jm_processExtensionParams_4 @l_objects (JR/anew "INT" 1 4) (JR/anew "LONG" 1 4) (JR/anew "FLOAT" 1 4))
                    (JR/jreturn)))))
            (if (JR/invoke l_type :jm_startsWith_1 (str (JR/s (JR/fget this :extension)) (JR/s "::")))
                (do
                (GDExtensionExpression_Frame/jm_dispatch_2 this l_type l_parameters)
                (JR/jreturn)))
            (JR/jthrow (JR/jvm-new java.lang.UnsupportedOperationException (str (JR/s "Extension action ") (JR/s l_type)))))))
(JR/signature 'GDExtensionExpression_Frame :jm_action_3 "Ljava/lang/String;Z[Ljava/lang/String;" 'jm_action_3)

        
(defn jm_setResult_1 [this p_expression]
  (let [ l_expression p_expression]
            (JR/fset this :result (GDExtensionExpression_Frame/jm_number_1 this l_expression))))
(JR/signature 'GDExtensionExpression_Frame :jm_setResult_1 "Ljava/lang/String;" 'jm_setResult_1)



