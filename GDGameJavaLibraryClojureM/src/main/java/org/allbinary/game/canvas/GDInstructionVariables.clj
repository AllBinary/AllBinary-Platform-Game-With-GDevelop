;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(ns GDInstructionVariables)

(JR/register 'GDInstructionVariables nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :dynamic nil)
  (JR/fdefault this :fields nil)
  (JR/fdefault this :removed nil)
    (JR/fset this :dynamic (JR/jvm-new java.util.WeakHashMap))
    (JR/fset this :fields (JR/jvm-new java.util.HashMap))
    (JR/fset this :removed (JR/jvm-new java.lang.Object))
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDInstructionVariables)] (jinit_0 o) o))

    
(defn jm_reset_0 [this]
  (let []
        (JR/invoke (JR/fget this :dynamic) :jm_clear_0)))

    
(defn jm_field_2 [this p_owner p_key]
  (let [ l_owner p_owner l_key p_key l_type (volatile! nil) l_names (volatile! nil) l_previous (volatile! nil) l_ (volatile! nil) l_field (volatile! nil)](JR/method
        (vreset! l_type (JR/class-name l_owner))
        (if (not (JR/invoke (JR/fget this :fields) :jm_containsKey_1 @l_type))
            (do
            (vreset! l_names (JR/jvm-new java.util.HashMap))
            (let [jfe_N87824 (JR/invoke @l_type :jm_getFields_0) jfi_N87824 (volatile! 0)]
                (JR/jfor false false (< @jfi_N87824 (JR/alen jfe_N87824)) (vswap! jfi_N87824 inc) (vreset! l_field (JR/aget* jfe_N87824 @jfi_N87824))
                (if (not (java.lang.reflect.Modifier/isStatic (JR/invoke @l_field :jm_getModifiers_0)))
                    (do
                    (vreset! l_previous (JR/invoke @l_names :jm_get_1 (JR/invoke @l_field :jm_getName_0)))
                    (if (or (nil? @l_previous) (JR/invoke (JR/invoke @l_previous :jm_getDeclaringClass_0) :jm_isAssignableFrom_1 (JR/invoke @l_field :jm_getDeclaringClass_0)))
                        (do
                        (JR/invoke @l_names :jm_put_2 (JR/invoke @l_field :jm_getName_0) @l_field)))))))
            (JR/invoke (JR/fget this :fields) :jm_put_2 @l_type @l_names)))
        (if (and (not (JR/invoke l_key :jm_isEmpty_0)) (java.lang.Character/isDigit (JR/char-at l_key 0)))
            (do
            (JR/jreturn (JR/invoke (JR/invoke (JR/fget this :fields) :jm_get_1 @l_type) :jm_get_1 (str (JR/s "_") (JR/s l_key))))))
        (JR/invoke (JR/invoke (JR/fget this :fields) :jm_get_1 @l_type) :jm_get_1 l_key))))
(JR/signature 'GDInstructionVariables :jm_field_2 "Ljava/lang/Object;Ljava/lang/String;" 'jm_field_2)

    
(defn jm_get_2 [this p_owner p_path]
  (let [ l_owner p_owner l_path p_path l_dot (volatile! nil) l_index (volatile! nil) l_list (volatile! nil) l_field (volatile! nil) l_value (volatile! nil)](JR/method
        (if (or (nil? l_owner) (JR/eq l_owner (JR/fget this :removed)))
            (do
            (JR/jreturn (JR/fget this :removed))))
        (vreset! l_dot (JR/invoke l_path :jm_indexOf_1 \.))
        (if (> @l_dot 0)
            (do
            (JR/jreturn (GDInstructionVariables/jm_get_2 this (GDInstructionVariables/jm_get_2 this l_owner (JR/invoke l_path :jm_substring_2 0 @l_dot)) (JR/invoke l_path :jm_substring_1 (unchecked-int (unchecked-add @l_dot 1)))))))
        (if (and (and (JR/invoke (JR/class-name l_owner) :jm_isArray_0) (not (JR/invoke l_path :jm_isEmpty_0))) (java.lang.Character/isDigit (JR/char-at l_path 0)))
            (do
            (vreset! l_index (java.lang.Integer/parseInt l_path))
            (if (and (>= @l_index 0) (< @l_index (java.lang.reflect.Array/getLength l_owner)))
                (do
                (JR/jreturn (java.lang.reflect.Array/get l_owner @l_index))))))
        (if (and (and (or (JR/instance-of l_owner java.util.ArrayList) (JR/instance-of l_owner 'BasicArrayList)) (not (JR/invoke l_path :jm_isEmpty_0))) (java.lang.Character/isDigit (JR/char-at l_path 0)))
            (do
            (vreset! l_index (java.lang.Integer/parseInt l_path))
            (if (JR/instance-of l_owner java.util.ArrayList)
                (do
                (vreset! l_list l_owner)
                (JR/jreturn (if (< @l_index (JR/invoke @l_list :jm_size_0)) (JR/invoke @l_list :jm_get_1 @l_index) (JR/fget this :removed)))))
            (vreset! l_list l_owner)
            (JR/jreturn (if (< @l_index (JR/invoke @l_list :jm_size_0)) (JR/invoke @l_list :jm_get_1 @l_index) (JR/fget this :removed)))))
        (if (JR/instance-of l_owner java.util.Map)
            (do
            (JR/jreturn (JR/invoke l_owner :jm_get_1 l_path))))
        (if (and (JR/invoke (JR/fget this :dynamic) :jm_containsKey_1 l_owner) (JR/invoke (JR/invoke (JR/fget this :dynamic) :jm_get_1 l_owner) :jm_containsKey_1 l_path))
            (do
            (JR/jreturn (JR/invoke (JR/invoke (JR/fget this :dynamic) :jm_get_1 l_owner) :jm_get_1 l_path))))
        (vreset! l_field (GDInstructionVariables/jm_field_2 this l_owner l_path))
        (if (nil? @l_field)
            (do
            (if (JR/instance-of l_owner 'GDVariableNames)
                (do
                (vreset! l_value (JR/invoke l_owner :jm_getVariableByName_1 l_path))
                (if (not (JR/eq @l_value (JR/fget (JR/scall 'GDVariableNameUtil :jm_getInstance_0) :NOT_FOUND)))
                    (do
                    (JR/jreturn @l_value)))))
            (JR/jreturn (JR/fget this :removed))))
        (JR/invoke @l_field :jm_get_1 l_owner))))
(JR/signature 'GDInstructionVariables :jm_get_2 "Ljava/lang/Object;Ljava/lang/String;" 'jm_get_2)

    
(defn jm_has_2 [this p_owner p_path]
  (let [ l_owner p_owner l_path p_path l_dot (volatile! nil) l_value (volatile! nil)](JR/method
        (if (> (JR/invoke l_path :jm_indexOf_1 \.) 0)
            (do
            (vreset! l_dot (JR/invoke l_path :jm_indexOf_1 \.))
            (JR/jreturn (and (GDInstructionVariables/jm_has_2 this l_owner (JR/invoke l_path :jm_substring_2 0 @l_dot)) (GDInstructionVariables/jm_has_2 this (GDInstructionVariables/jm_get_2 this l_owner (JR/invoke l_path :jm_substring_2 0 @l_dot)) (JR/invoke l_path :jm_substring_1 (unchecked-int (unchecked-add @l_dot 1))))))))
        (vreset! l_value (GDInstructionVariables/jm_get_2 this l_owner l_path))
        (and (not (JR/eq @l_value (JR/fget this :removed))) (some? @l_value)))))
(JR/signature 'GDInstructionVariables :jm_has_2 "Ljava/lang/Object;Ljava/lang/String;" 'jm_has_2)

    
(defn jm_convert_2 [p_type p_value]
  (let [this nil l_type p_type l_value p_value l_number (volatile! nil)](JR/method
        (if (JR/eq l_type "String")
            (do
            (JR/jreturn (JR/to-string-of l_value))))
        (if (JR/instance-of l_value java.lang.Number)
            (do
            (vreset! l_number l_value)
            (if (JR/eq l_type java.lang.Integer/TYPE)
                (do
                (JR/jreturn (JR/invoke @l_number :jm_intValue_0))))
            (if (JR/eq l_type java.lang.Long/TYPE)
                (do
                (JR/jreturn (JR/invoke @l_number :jm_longValue_0))))
            (if (JR/eq l_type java.lang.Float/TYPE)
                (do
                (JR/jreturn (JR/invoke @l_number :jm_floatValue_0))))
            (if (JR/eq l_type java.lang.Double/TYPE)
                (do
                (JR/jreturn (JR/invoke @l_number :jm_doubleValue_0))))
            (if (JR/eq l_type java.lang.Short/TYPE)
                (do
                (JR/jreturn (JR/invoke @l_number :jm_shortValue_0))))))
        l_value)))

    
(defn jm_set_3 [this p_owner p_path p_value]
  (let [ l_owner p_owner l_path p_path l_value p_value l_dot (volatile! nil) l_name (volatile! nil) l_index (volatile! nil) l_values (volatile! nil) l_field (volatile! nil)](JR/method
        (if (JR/invoke l_path :jm_isEmpty_0)
            (do
            (JR/jreturn)))
        (vreset! l_dot (JR/invoke l_path :jm_indexOf_1 \.))
        (if (> @l_dot 0)
            (do
            (vreset! l_name (JR/invoke l_path :jm_substring_2 0 @l_dot))
            (if (not (GDInstructionVariables/jm_has_2 this l_owner @l_name))
                (do
                (GDInstructionVariables/jm_set_3 this l_owner @l_name (JR/jvm-new java.util.HashMap))))
            (GDInstructionVariables/jm_set_3 this (GDInstructionVariables/jm_get_2 this l_owner @l_name) (JR/invoke l_path :jm_substring_1 (unchecked-int (unchecked-add @l_dot 1))) l_value)
            (JR/jreturn)))
        (if (and (and (JR/invoke (JR/class-name l_owner) :jm_isArray_0) (java.lang.Character/isDigit (JR/char-at l_path 0))) (not (JR/eq l_value (JR/fget this :removed))))
            (do
            (vreset! l_index (java.lang.Integer/parseInt l_path))
            (if (and (>= @l_index 0) (< @l_index (java.lang.reflect.Array/getLength l_owner)))
                (do
                (java.lang.reflect.Array/set l_owner @l_index (GDInstructionVariables/jm_convert_2 (JR/invoke (JR/class-name l_owner) :jm_getComponentType_0) l_value))
                (JR/jreturn)))))
        (if (JR/instance-of l_owner java.util.Map)
            (do
            (vreset! l_values l_owner)
            (if (JR/eq l_value (JR/fget this :removed))
                (do
                (JR/invoke @l_values :jm_remove_1 l_path))
                (do
                (JR/invoke @l_values :jm_put_2 l_path l_value)))
            (JR/jreturn)))
        (vreset! l_field (GDInstructionVariables/jm_field_2 this l_owner l_path))
        (if (and (and (and (nil? @l_field) (not (JR/eq l_value (JR/fget this :removed)))) (JR/instance-of l_owner 'GDVariableNames)) (JR/invoke l_owner :jm_setVariableByName_2 l_path l_value))
            (do
            (JR/jreturn)))
        (if (and (and (and (and (some? @l_field) (not (JR/eq l_value (JR/fget this :removed)))) (not (java.lang.reflect.Modifier/isFinal (JR/invoke @l_field :jm_getModifiers_0)))) (or (not (JR/invoke (JR/invoke @l_field :jm_getType_0) :jm_isPrimitive_0)) (not (string? l_value)))) (or (not (JR/invoke (JR/class-name l_value) :jm_isArray_0)) (JR/invoke (JR/invoke @l_field :jm_getType_0) :jm_isAssignableFrom_1 (JR/class-name l_value))))
            (do
            (JR/invoke @l_field :jm_set_2 l_owner (GDInstructionVariables/jm_convert_2 (JR/invoke @l_field :jm_getType_0) l_value))
            (if (JR/invoke (JR/fget this :dynamic) :jm_containsKey_1 l_owner)
                (do
                (JR/invoke (JR/invoke (JR/fget this :dynamic) :jm_get_1 l_owner) :jm_remove_1 l_path))))
            (do
            (GDInstructionVariables/jm_putDynamic_3 this l_owner l_path l_value))))))
(JR/signature 'GDInstructionVariables :jm_set_3 "Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;" 'jm_set_3)

    
(defn jm_putDynamic_3 [this p_owner p_path p_value]
  (let [ l_owner p_owner l_path p_path l_value p_value]
        (if (not (JR/invoke (JR/fget this :dynamic) :jm_containsKey_1 l_owner))
            (do
            (JR/invoke (JR/fget this :dynamic) :jm_put_2 l_owner (JR/jvm-new java.util.HashMap))))
        (JR/invoke (JR/invoke (JR/fget this :dynamic) :jm_get_1 l_owner) :jm_put_2 l_path l_value)))
(JR/signature 'GDInstructionVariables :jm_putDynamic_3 "Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;" 'jm_putDynamic_3)

    
(defn jm_appendAll_3 [this p_owner p_source p_name]
  (let [ l_owner p_owner l_source p_source l_name p_name l_array (volatile! nil) l_target (volatile! nil) l_rows (volatile! nil) l_previous (volatile! nil) l_joined (volatile! nil) l_index (volatile! nil) l_start (volatile! nil) l_size (volatile! nil) l_result (volatile! nil) l_value (volatile! nil) l_i (volatile! nil)](JR/method
        (vreset! l_array (GDInstructionVariables/jm_get_2 this l_owner l_source))
        (vreset! l_target (GDInstructionVariables/jm_get_2 this l_owner l_name))
        (if (and (let [ja @l_array] (and (some? ja) (.isArray (class ja)) (not (.isPrimitive (.getComponentType (class ja)))))) (let [ja @l_target] (and (some? ja) (.isArray (class ja)) (not (.isPrimitive (.getComponentType (class ja)))))))
            (do
            (vreset! l_rows @l_array)
            (vreset! l_previous @l_target)
            (vreset! l_joined (JR/anew "String" 2 (unchecked-int (unchecked-add (JR/alen @l_previous) (JR/alen @l_rows)))))
            (JR/arraycopy @l_previous 0 @l_joined 0 (JR/alen @l_previous))
            (do (vreset! l_index 0)
                (JR/jfor false false (< @l_index (JR/alen @l_rows)) (do (JR/vinc l_index 1 :int false))
                (JR/aset* @l_joined (unchecked-int (unchecked-add (JR/alen @l_previous) @l_index)) (java.util.Arrays/copyOf (JR/aget* @l_rows @l_index) (JR/alen (JR/aget* @l_rows @l_index))))))
            (GDInstructionVariables/jm_set_3 this l_owner l_name @l_joined)
            (JR/jreturn)))
        (vreset! l_start (java.lang.reflect.Array/getLength @l_target))
        (vreset! l_size (java.lang.reflect.Array/getLength @l_array))
        (vreset! l_result (java.lang.reflect.Array/newInstance (JR/invoke (JR/class-name @l_target) :jm_getComponentType_0) (unchecked-int (unchecked-add @l_start @l_size))))
        (JR/arraycopy @l_target 0 @l_result 0 @l_start)
        (do (vreset! l_i 0)
            (JR/jfor false false (< @l_i @l_size) (do (JR/vinc l_i 1 :int false))
            (vreset! l_value (java.lang.reflect.Array/get @l_array @l_i))
            (if (let [ja @l_value] (and (some? ja) (.isArray (class ja)) (not (.isPrimitive (.getComponentType (class ja))))))
                (do
                (java.lang.reflect.Array/set @l_result (unchecked-int (unchecked-add @l_start @l_i)) (java.util.Arrays/copyOf @l_value (JR/alen @l_value))))
                (do
                (java.lang.reflect.Array/set @l_result (unchecked-int (unchecked-add @l_start @l_i)) @l_value)))))
        (GDInstructionVariables/jm_set_3 this l_owner l_name @l_result))))
(JR/signature 'GDInstructionVariables :jm_appendAll_3 "Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;" 'jm_appendAll_3)

    
(defn jm_reorder_3 [this p_owner p_name p_shuffle]
  (let [ l_owner p_owner l_name p_name l_shuffle p_shuffle l_array (volatile! nil) l_minimum (volatile! nil) l_j (volatile! nil) l_value (volatile! nil) l_pick (volatile! nil) l_i (volatile! nil)]
        (vreset! l_array (GDInstructionVariables/jm_get_2 this l_owner l_name))
        (do (vreset! l_i (- (java.lang.reflect.Array/getLength @l_array) 1))
            (JR/jfor false false (> @l_i 0) (do (JR/vinc l_i -1 :int false))
            (if l_shuffle
                (do
                (vreset! l_pick (JR/d2i (* (java.lang.Math/random) (double (JR/c2i (unchecked-int (unchecked-add @l_i 1)))))))
                (vreset! l_value (java.lang.reflect.Array/get @l_array @l_i))
                (java.lang.reflect.Array/set @l_array @l_i (java.lang.reflect.Array/get @l_array @l_pick))
                (java.lang.reflect.Array/set @l_array @l_pick @l_value))
                (do
                (vreset! l_minimum @l_i)
                (do (vreset! l_j 0)
                    (JR/jfor false false (< @l_j @l_i) (do (JR/vinc l_j 1 :int false))
                    (if (< (java.lang.Double/parseDouble (JR/to-string-of (java.lang.reflect.Array/get @l_array @l_j))) (java.lang.Double/parseDouble (JR/to-string-of (java.lang.reflect.Array/get @l_array @l_minimum))))
                        (do
                        (vreset! l_minimum @l_j)))))
                (vreset! l_value (java.lang.reflect.Array/get @l_array @l_i))
                (java.lang.reflect.Array/set @l_array @l_i (java.lang.reflect.Array/get @l_array @l_minimum))
                (java.lang.reflect.Array/set @l_array @l_minimum @l_value)))))))
(JR/signature 'GDInstructionVariables :jm_reorder_3 "Ljava/lang/Object;Ljava/lang/String;Z" 'jm_reorder_3)

    
(defn jm_pushString_3 [this p_owner p_path p_value]
  (let [ l_owner p_owner l_path p_path l_value p_value l_current (volatile! nil) l_size (volatile! nil) l_result (volatile! nil) l_index (volatile! nil)]
        (vreset! l_current (GDInstructionVariables/jm_get_2 this l_owner l_path))
        (vreset! l_size (if (and (some? @l_current) (JR/invoke (JR/class-name @l_current) :jm_isArray_0)) (java.lang.reflect.Array/getLength @l_current) 0))
        (vreset! l_result (JR/anew "String" 1 (unchecked-int (unchecked-add @l_size 1))))
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (JR/aset* @l_result @l_index (JR/s (java.lang.reflect.Array/get @l_current @l_index)))))
        (JR/aset* @l_result @l_size l_value)
        (GDInstructionVariables/jm_set_3 this l_owner l_path @l_result)))
(JR/signature 'GDInstructionVariables :jm_pushString_3 "Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;" 'jm_pushString_3)

    
(defn jm_removeChild_3 [this p_owner p_path p_child]
  (let [ l_owner p_owner l_path p_path l_child p_child]
        (if (GDInstructionVariables/jm_has_2 this l_owner l_path)
            (do
            (GDInstructionVariables/jm_set_3 this (GDInstructionVariables/jm_get_2 this l_owner l_path) l_child (JR/fget this :removed))))))
(JR/signature 'GDInstructionVariables :jm_removeChild_3 "Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;" 'jm_removeChild_3)

    
(defn jm_childKeys_2 [this p_owner p_path]
  (let [ l_owner p_owner l_path p_path l_value (volatile! nil) l_names (volatile! nil) l_ (volatile! nil) l_key (volatile! nil) l_indices (volatile! nil) l_index (volatile! nil) l_ (volatile! nil) l_field (volatile! nil)](JR/method
        (if (not (GDInstructionVariables/jm_has_2 this l_owner l_path))
            (do
            (JR/jreturn (JR/anew "String" 1 0))))
        (vreset! l_value (GDInstructionVariables/jm_get_2 this l_owner l_path))
        (if (JR/instance-of @l_value java.util.Map)
            (do
            (vreset! l_names (JR/jvm-new java.util.ArrayList))
            (let [jfe_N96725 (JR/invoke (JR/invoke @l_value :jm_keySet_0) :jm_iterator_0)]
                (JR/jwhile false false (JR/invoke jfe_N96725 :jm_hasNext_0) (vreset! l_key (JR/invoke jfe_N96725 :jm_next_0))
                (JR/invoke @l_names :jm_add_1 (java.lang.String/valueOf @l_key))))
            (JR/jreturn (JR/invoke @l_names :jm_toArray_1 (JR/anew "String" 1 0)))))
        (if (or (or (JR/invoke (JR/class-name @l_value) :jm_isArray_0) (JR/instance-of @l_value java.util.ArrayList)) (JR/instance-of @l_value 'BasicArrayList))
            (do
            (vreset! l_indices (JR/anew "String" 1 (GDInstructionVariables/jm_count_2 this l_owner l_path)))
            (do (vreset! l_index 0)
                (JR/jfor false false (< @l_index (JR/alen @l_indices)) (do (JR/vinc l_index 1 :int false))
                (JR/aset* @l_indices @l_index (JR/s @l_index))))
            (JR/jreturn @l_indices)))
        (if (or (or (string? @l_value) (JR/instance-of @l_value java.lang.Boolean)) (JR/instance-of @l_value java.lang.Number))
            (do
            (JR/jreturn (JR/anew "String" 1 0))))
        (vreset! l_names (JR/jvm-new java.util.ArrayList))
        (let [jfe_N97396 (JR/invoke (JR/class-name @l_value) :jm_getFields_0) jfi_N97396 (volatile! 0)]
            (JR/jfor false false (< @jfi_N97396 (JR/alen jfe_N97396)) (vswap! jfi_N97396 inc) (vreset! l_field (JR/aget* jfe_N97396 @jfi_N97396))
            (if (not (java.lang.reflect.Modifier/isStatic (JR/invoke @l_field :jm_getModifiers_0)))
                (do
                (JR/invoke @l_names :jm_add_1 (JR/invoke @l_field :jm_getName_0))))))
        (GDInstructionVariables/jm_structureKeys_2 this @l_value (JR/invoke @l_names :jm_toArray_1 (JR/anew "String" 1 0))))))
(JR/signature 'GDInstructionVariables :jm_childKeys_2 "Ljava/lang/Object;Ljava/lang/String;" 'jm_childKeys_2)

    
(defn jm_structureKeys_2 [this p_structure p_declared]
  (let [ l_structure p_structure l_declared p_declared l_names (volatile! nil) l_ (volatile! nil) l_name (volatile! nil) l_ (volatile! nil)]
        (vreset! l_names (JR/jvm-new java.util.ArrayList))
        (let [jfe_N97768 l_declared jfi_N97768 (volatile! 0)]
            (JR/jfor false false (< @jfi_N97768 (JR/alen jfe_N97768)) (vswap! jfi_N97768 inc) (vreset! l_name (JR/aget* jfe_N97768 @jfi_N97768))
            (if (GDInstructionVariables/jm_has_2 this l_structure @l_name)
                (do
                (JR/invoke @l_names :jm_add_1 @l_name)))))
        (if (JR/invoke (JR/fget this :dynamic) :jm_containsKey_1 l_structure)
            (do
            (let [jfe_N97927 (JR/invoke (JR/invoke (JR/invoke (JR/fget this :dynamic) :jm_get_1 l_structure) :jm_keySet_0) :jm_iterator_0)]
                (JR/jwhile false false (JR/invoke jfe_N97927 :jm_hasNext_0) (vreset! l_name (JR/invoke jfe_N97927 :jm_next_0))
                (if (and (not (JR/invoke @l_names :jm_contains_1 @l_name)) (GDInstructionVariables/jm_has_2 this l_structure @l_name))
                    (do
                    (JR/invoke @l_names :jm_add_1 @l_name)))))))
        (JR/invoke @l_names :jm_toArray_1 (JR/anew "String" 1 0))))
(JR/signature 'GDInstructionVariables :jm_structureKeys_2 "Ljava/lang/Object;[Ljava/lang/String;" 'jm_structureKeys_2)

    
(defn jm_count_2 [this p_owner p_name]
  (let [ l_owner p_owner l_name p_name l_value (volatile! nil) l_count (volatile! nil) l_ (volatile! nil) l_field (volatile! nil)](JR/method
        (if (not (GDInstructionVariables/jm_has_2 this l_owner l_name))
            (do
            (JR/jreturn 0)))
        (vreset! l_value (GDInstructionVariables/jm_get_2 this l_owner l_name))
        (if (JR/invoke (JR/class-name @l_value) :jm_isArray_0)
            (do
            (JR/jreturn (java.lang.reflect.Array/getLength @l_value))))
        (if (JR/instance-of @l_value java.util.Map)
            (do
            (JR/jreturn (JR/invoke @l_value :jm_size_0))))
        (if (JR/instance-of @l_value java.util.ArrayList)
            (do
            (JR/jreturn (JR/invoke @l_value :jm_size_0))))
        (if (JR/instance-of @l_value 'BasicArrayList)
            (do
            (JR/jreturn (JR/invoke @l_value :jm_size_0))))
        (if (or (or (JR/instance-of @l_value java.lang.Number) (string? @l_value)) (JR/instance-of @l_value java.lang.Boolean))
            (do
            (JR/jreturn 0)))
        (vreset! l_count 0)
        (let [jfe_N98775 (JR/invoke (JR/class-name @l_value) :jm_getDeclaredFields_0) jfi_N98775 (volatile! 0)]
            (JR/jfor false false (< @jfi_N98775 (JR/alen jfe_N98775)) (vswap! jfi_N98775 inc) (vreset! l_field (JR/aget* jfe_N98775 @jfi_N98775))
            (if (and (and (java.lang.reflect.Modifier/isPublic (JR/invoke @l_field :jm_getModifiers_0)) (not (java.lang.reflect.Modifier/isStatic (JR/invoke @l_field :jm_getModifiers_0)))) (GDInstructionVariables/jm_has_2 this @l_value (JR/invoke @l_field :jm_getName_0)))
                (do
                (JR/vinc l_count 1 :int false)))))
        @l_count)))
(JR/signature 'GDInstructionVariables :jm_count_2 "Ljava/lang/Object;Ljava/lang/String;" 'jm_count_2)

    
(defn jm_removeAt_3 [this p_owner p_path p_index]
  (let [ l_owner p_owner l_path p_path l_index p_index l_current (volatile! nil) l_size (volatile! nil) l_position (volatile! nil)](JR/method
        (if (not (GDInstructionVariables/jm_has_2 this l_owner l_path))
            (do
            (JR/jreturn)))
        (vreset! l_current (GDInstructionVariables/jm_get_2 this l_owner l_path))
        (if (and (and (not (JR/invoke (JR/class-name @l_current) :jm_isArray_0)) (not (JR/instance-of @l_current 'BasicArrayList))) (not (JR/instance-of @l_current java.util.ArrayList)))
            (do
            (JR/jreturn)))
        (vreset! l_size (GDInstructionVariables/jm_count_2 this l_owner l_path))
        (vreset! l_position (if (< l_index 0) (max 0 (unchecked-int (unchecked-add @l_size l_index))) l_index))
        (if (>= @l_position @l_size)
            (do
            (JR/jreturn)))
        (if (JR/instance-of @l_current java.util.ArrayList)
            (do
            (JR/remove-at @l_current (int @l_position))
            (JR/jreturn)))
        (GDInstructionVariables/jm_resize_5 this l_owner l_path @l_position 0 false))))
(JR/signature 'GDInstructionVariables :jm_removeAt_3 "Ljava/lang/Object;Ljava/lang/String;I" 'jm_removeAt_3)

    
(defn jm_resize_5 [this p_owner p_name p_index p_number p_push]
  (let [ l_owner p_owner l_name p_name l_index p_index l_number p_number l_push p_push l_array (volatile! nil) l_size (volatile! nil) l_list (volatile! nil) l_type (volatile! nil) l_result (volatile! nil)](JR/method
        (if (not (GDInstructionVariables/jm_has_2 this l_owner l_name))
            (do
            (if l_push
                (do
                (GDInstructionVariables/jm_set_3 this l_owner l_name (JR/afrom "DOUBLE" 1 [l_number]))))
            (JR/jreturn)))
        (vreset! l_array (GDInstructionVariables/jm_get_2 this l_owner l_name))
        (vreset! l_size (GDInstructionVariables/jm_count_2 this l_owner l_name))
        (if (and (not l_push) (or (< l_index 0) (>= l_index @l_size)))
            (do
            (JR/jreturn)))
        (if (JR/instance-of @l_array 'BasicArrayList)
            (do
            (vreset! l_list @l_array)
            (if l_push
                (do
                (JR/invoke @l_list :jm_add_1 (JR/s l_number)))
                (do
                (JR/invoke @l_list :jm_remove_1 l_index)))
            (JR/jreturn)))
        (vreset! l_type (JR/invoke (JR/class-name @l_array) :jm_getComponentType_0))
        (if (nil? @l_type)
            (do
            (JR/jthrow (JR/jvm-new java.lang.IllegalArgumentException (str (JR/s "Expected array ") (JR/s l_name))))))
        (vreset! l_result (java.lang.reflect.Array/newInstance @l_type (if l_push (unchecked-int (unchecked-add @l_size 1)) (unchecked-int (unchecked-subtract @l_size 1)))))
        (if l_push
            (do
            (JR/arraycopy @l_array 0 @l_result 0 @l_size)
            (java.lang.reflect.Array/set @l_result @l_size (GDInstructionVariables/jm_convert_2 @l_type l_number)))
            (do
            (JR/arraycopy @l_array 0 @l_result 0 l_index)
            (JR/arraycopy @l_array (unchecked-int (unchecked-add l_index 1)) @l_result l_index (unchecked-int (unchecked-subtract (unchecked-int (unchecked-subtract @l_size l_index)) 1)))))
        (GDInstructionVariables/jm_set_3 this l_owner l_name @l_result))))
(JR/signature 'GDInstructionVariables :jm_resize_5 "Ljava/lang/Object;Ljava/lang/String;IDZ" 'jm_resize_5)

    
(defn jm_collect_3 [this p_owner p_anyType p_layers]
  (let [ l_owner p_owner l_anyType p_anyType l_layers p_layers l_list (volatile! nil) l_state (volatile! nil)]
        (vreset! l_list (str (JR/s l_anyType) (JR/s "GDGameLayerList")))
        (if (GDInstructionVariables/jm_has_2 this l_owner @l_list)
            (do
            (GDInstructionVariables/jm_collectList_2 this (GDInstructionVariables/jm_get_2 this l_owner @l_list) l_layers))
            (if (GDInstructionVariables/jm_has_2 this l_owner (str (JR/s @l_list) (JR/s "OfList")))
            (do
            (GDInstructionVariables/jm_collectList_2 this (GDInstructionVariables/jm_get_2 this l_owner (str (JR/s @l_list) (JR/s "OfList"))) l_layers))
            (if (JR/instance-of l_owner 'GDSceneGlobals)
            (do
            (vreset! l_state (JR/fget l_owner :instructions))
            (if (JR/invoke (JR/fget @l_state :layerListMap) :jm_containsKey_1 l_anyType)
                (do
                (GDInstructionVariables/jm_collectList_2 this (JR/invoke (JR/fget @l_state :layerListMap) :jm_get_1 l_anyType) l_layers)))))))))
(JR/signature 'GDInstructionVariables :jm_collect_3 "Ljava/lang/Object;Ljava/lang/String;Ljava/util/ArrayList;" 'jm_collect_3)

    
(defn jm_collectList_2 [this p_list p_layers]
  (let [ l_list p_list l_layers p_layers l_element (volatile! nil) l_index (volatile! nil)]
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index (JR/invoke l_list :jm_size_0)) (do (JR/vinc l_index 1 :int false))
            (vreset! l_element (JR/invoke l_list :jm_get_1 @l_index))
            (if (JR/instance-of @l_element 'GDGameLayer)
                (do
                (JR/invoke l_layers :jm_add_1 @l_element))
                (if (JR/instance-of @l_element 'BasicArrayList)
                (do
                (GDInstructionVariables/jm_collectList_2 this @l_element l_layers))))))))
(JR/signature 'GDInstructionVariables :jm_collectList_2 "Lorg/allbinary/util/BasicArrayList;Ljava/util/ArrayList;" 'jm_collectList_2)



