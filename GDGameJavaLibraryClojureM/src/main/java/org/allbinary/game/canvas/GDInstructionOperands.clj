;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;; Resolve operands against the selected instance and the generated scene and game globals. 
(ns GDInstructionOperands)

(JR/register 'GDInstructionOperands nil '[])

(def jsv_RANKS_PER_SUIT (atom 0))
(def jsv_SUITS (atom 0))
(def jsv_GRID_NEIGHBORS (atom nil))
(def jsv_NO_FILTERS (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_RANKS_PER_SUIT [] (JR/ensure-init jclinit-state jclinit) @jsv_RANKS_PER_SUIT)
(defn jstatic_set_RANKS_PER_SUIT [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_RANKS_PER_SUIT v))
(defn jstatic_SUITS [] (JR/ensure-init jclinit-state jclinit) @jsv_SUITS)
(defn jstatic_set_SUITS [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_SUITS v))
(defn jstatic_GRID_NEIGHBORS [] (JR/ensure-init jclinit-state jclinit) @jsv_GRID_NEIGHBORS)
(defn jstatic_set_GRID_NEIGHBORS [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_GRID_NEIGHBORS v))
(defn jstatic_NO_FILTERS [] (JR/ensure-init jclinit-state jclinit) @jsv_NO_FILTERS)
(defn jstatic_set_NO_FILTERS [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_NO_FILTERS v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_RANKS_PER_SUIT 13)
    (reset! jsv_SUITS 4)
    (reset! jsv_GRID_NEIGHBORS "__Minesweeper.Neighbors")
    (reset! jsv_NO_FILTERS (JR/anew "INT" 1 0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :scene nil)
  (JR/fdefault this :game nil)
  (JR/fdefault this :state nil)
  (JR/fdefault this :variables nil)
  (JR/fdefault this :util nil)
  (JR/fdefault this :arguments nil)
  (JR/fdefault this :selection nil)
  (JR/fdefault this :other nil)
  (JR/fdefault this :context nil)
  (JR/fdefault this :selected 0)
  (JR/fdefault this :nearestNode 0)
  (JR/fdefault this :instanceFilters nil)
  (JR/fdefault this :pointerSource false)
  (JR/fdefault this :pointerSelection nil)
  (JR/fdefault this :countLayers nil)
  (JR/fdefault this :positionFilters nil)
  (JR/fdefault this :pointOffsetX 0)
  (JR/fdefault this :pointOffsetY 0)
    (JR/fset this :util (JR/scall 'GDUtil :jm_getInstance_0))
    (JR/fset this :arguments (JR/jvm-new java.util.HashMap))
    (JR/fset this :selection (JR/jvm-new java.util.ArrayList))
    (JR/fset this :other (JR/jvm-new java.util.ArrayList))
    (JR/fset this :context (JR/anew "Object" 1 0))
    (JR/fset this :nearestNode (unchecked-int (unchecked-negate (JR/c2i 1))))
    (JR/fset this :instanceFilters (GDInstructionOperands/jstatic_NO_FILTERS))
    (JR/fset this :pointerSelection "")
    (JR/fset this :countLayers (JR/jvm-new java.util.ArrayList))
    (JR/fset this :positionFilters (JR/jvm-new java.util.ArrayList))
  this)

    
(defn jm_cardColor_1 [p_id]
  (let [this nil l_id p_id]
        (if (<= l_id (double (JR/c2i (unchecked-int (unchecked-subtract (unchecked-int (unchecked-multiply 2 (GDInstructionOperands/jstatic_RANKS_PER_SUIT))) 1))))) "Red" "Black")))

    
(defn jm_cardId_2 [this p_layer p_behavior]
  (let [ l_layer p_layer l_behavior p_behavior l_path (volatile! nil)](JR/method
        (vreset! l_path (str (JR/s (str (JR/s "__behavior.") (JR/s l_behavior))) (JR/s ".CardId")))
        (if (not (JR/invoke (JR/fget this :variables) :jm_has_2 (JR/fget l_layer :gdObject) @l_path))
            (do
            (JR/jreturn 0.0)))
        (JR/invoke this :jm_numericVariable_2 (JR/fget l_layer :gdObject) @l_path))))
(JR/signature 'GDInstructionOperands :jm_cardId_2 "Lorg/allbinary/game/layer/GDGameLayer;Ljava/lang/String;" 'jm_cardId_2)

    
(defn jm_setCardId_3 [this p_layer p_behavior p_id]
  (let [ l_layer p_layer l_behavior p_behavior l_id p_id]
        (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/fget l_layer :gdObject) (str (JR/s (str (JR/s "__behavior.") (JR/s l_behavior))) (JR/s ".CardId")) l_id)))
(JR/signature 'GDInstructionOperands :jm_setCardId_3 "Lorg/allbinary/game/layer/GDGameLayer;Ljava/lang/String;D" 'jm_setCardId_3)

    
(defn jm_cardNumber_2 [p_id p_member]
  (let [this nil l_id p_id l_member p_member](JR/method
        (if (JR/sequals "Value" l_member)
            (do
            (JR/jreturn (rem l_id (double (JR/c2i (GDInstructionOperands/jstatic_RANKS_PER_SUIT)))))))
        (if (JR/sequals "SuiteId" l_member)
            (do
            (JR/jreturn (java.lang.Math/floor (double (/ (double l_id) (double (JR/c2i (GDInstructionOperands/jstatic_RANKS_PER_SUIT)))))))))
        (if (JR/sequals "Id" l_member)
            (do
            (JR/jreturn l_id)))
        (JR/jthrow (JR/jvm-new java.lang.IllegalArgumentException (str (JR/s "Unknown card property ") (JR/s l_member)))))))

    
(defn jm_checkCard_4 [this p_layer p_type p_behavior p_expression]
  (let [ l_layer p_layer l_type p_type l_behavior p_behavior l_expression p_expression l_id (volatile! nil)](JR/method
        (vreset! l_id (JR/invoke this :jm_cardId_2 l_layer l_behavior))
        (if (JR/invoke l_type :jm_endsWith_1 "::CheckColor")
            (do
            (JR/jreturn (JR/invoke (GDInstructionOperands/jm_cardColor_1 @l_id) :jm_equals_1 (JR/invoke this :jm_text_1 l_expression)))))
        (== (GDInstructionOperands/jm_cardNumber_2 @l_id (JR/invoke l_type :jm_substring_1 (unchecked-int (unchecked-add (JR/invoke l_type :jm_lastIndexOf_1 "::Check") 7)))) (JR/invoke this :jm_number_1 l_expression)))))
(JR/signature 'GDInstructionOperands :jm_checkCard_4 "Lorg/allbinary/game/layer/GDGameLayer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;" 'jm_checkCard_4)

    
(defn jm_sourceLayer_1 [this p_candidates]
  (let [ l_candidates p_candidates l_ (volatile! nil) l_candidate (volatile! nil) l_nearest (volatile! nil) l_ (volatile! nil)](JR/method
        (if (JR/fget this :pointerSource)
            (do
            (let [jfe_N107712 (JR/invoke l_candidates :jm_iterator_0)]
                (JR/jwhile false false (JR/invoke jfe_N107712 :jm_hasNext_0) (vreset! l_candidate (JR/invoke jfe_N107712 :jm_next_0))
                (if (JR/invoke (JR/fget this :state) :jm_overPointer_3 @l_candidate (JR/invoke (JR/fget this :util) :jm_MouseX_0) (JR/invoke (JR/fget this :util) :jm_MouseY_0))
                    (do
                    (JR/jreturn @l_candidate)))))))
        (if (and (>= (JR/fget this :nearestNode) 0) (JR/invoke (JR/fget (JR/fget this :state) :nearestByNode) :jm_containsKey_1 (JR/fget this :nearestNode)))
            (do
            (vreset! l_nearest (JR/invoke (JR/fget (JR/fget this :state) :nearestByNode) :jm_get_1 (JR/fget this :nearestNode)))
            (if (JR/invoke l_candidates :jm_contains_1 @l_nearest)
                (do
                (JR/jreturn @l_nearest)))))
        (if (and (< (JR/fget this :selected) (JR/invoke (JR/fget this :selection) :jm_size_0)) (JR/invoke l_candidates :jm_contains_1 (JR/invoke (JR/fget this :selection) :jm_get_1 (JR/fget this :selected))))
            (do
            (JR/jreturn (JR/invoke (JR/fget this :selection) :jm_get_1 (JR/fget this :selected)))))
        (let [jfe_N108197 (JR/fget this :context) jfi_N108197 (volatile! 0)]
            (JR/jfor false false (< @jfi_N108197 (JR/alen jfe_N108197)) (vswap! jfi_N108197 inc) (vreset! l_candidate (JR/aget* jfe_N108197 @jfi_N108197))
            (if (and (some? @l_candidate) (JR/invoke l_candidates :jm_contains_1 @l_candidate))
                (do
                (JR/jreturn @l_candidate)))))
        (JR/invoke l_candidates :jm_get_1 0))))
(JR/signature 'GDInstructionOperands :jm_sourceLayer_1 "Ljava/util/ArrayList;" 'jm_sourceLayer_1)

    
(defn jm_addPositionFilter_5 [this p_target p_horizontal p_op p_threshold p_inverted]
  (let [ l_target p_target l_horizontal p_horizontal l_op p_op l_threshold p_threshold l_inverted p_inverted]
        (JR/invoke (JR/fget this :positionFilters) :jm_add_1 (GDInstructionOperands_PositionFilter/jnew_5 l_target l_horizontal l_op l_threshold l_inverted))))
(JR/signature 'GDInstructionOperands :jm_addPositionFilter_5 "Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Z" 'jm_addPositionFilter_5)

    
(defn jm_pickedCount_2 [this p_target p_candidates]
  (let [ l_target p_target l_candidates p_candidates l_count (volatile! nil) l_picked (volatile! nil) l_position (volatile! nil) l_ (volatile! nil) l_filter (volatile! nil) l_ (volatile! nil) l_candidate (volatile! nil)](JR/method
        (if (JR/invoke (JR/fget this :positionFilters) :jm_isEmpty_0)
            (do
            (JR/jreturn (JR/invoke l_candidates :jm_size_0))))
        (vreset! l_count 0)
        (let [jfe_N109256 (JR/invoke l_candidates :jm_iterator_0)]
            (JR/jwhile false false (JR/invoke jfe_N109256 :jm_hasNext_0) (vreset! l_candidate (JR/invoke jfe_N109256 :jm_next_0))
            (vreset! l_picked true)
            (let [jfe_N109291 (JR/invoke (JR/fget this :positionFilters) :jm_iterator_0)]
                (JR/jwhile true false (JR/invoke jfe_N109291 :jm_hasNext_0) (vreset! l_filter (JR/invoke jfe_N109291 :jm_next_0))
                (if (JR/invoke (JR/fget @l_filter :target) :jm_equals_1 l_target)
                    (do
                    (vreset! l_position (double (JR/c2i (if (JR/fget @l_filter :horizontal) (JR/invoke (JR/fget @l_candidate :gdObject) :jm_X_0) (JR/invoke (JR/fget @l_candidate :gdObject) :jm_Y_0)))))
                    (if (JR/eq (JR/fget @l_filter :inverted) (GDInstructionOperands/jm_compare_3 @l_position (JR/fget @l_filter :op) (JR/invoke this :jm_number_1 (JR/fget @l_filter :threshold))))
                        (do
                        (vreset! l_picked false)
                        (JR/jbreak)))))))
            (if @l_picked
                (do
                (JR/vinc l_count 1 :int false)))))
        @l_count)))
(JR/signature 'GDInstructionOperands :jm_pickedCount_2 "Ljava/lang/String;Ljava/util/ArrayList;" 'jm_pickedCount_2)

    
(defn jm_countInstances_2 [this p_target p_picked]
  (let [ l_target p_target l_picked p_picked]
        (if l_picked
            (do
            (JR/invoke this :jm_collect_2 l_target (JR/fget this :countLayers)))
            (do
            (JR/invoke this :jm_collectScene_2 l_target (JR/fget this :countLayers))))
        (if l_picked (JR/invoke this :jm_pickedCount_2 l_target (JR/fget this :countLayers)) (JR/invoke (JR/fget this :countLayers) :jm_size_0))))
(JR/signature 'GDInstructionOperands :jm_countInstances_2 "Ljava/lang/String;Z" 'jm_countInstances_2)

    
(defn jinit_2 [this p_scene p_game]
  (let [ l_scene p_scene l_game p_game]
    nil (jinitfields this)
        (JR/fset this :scene l_scene)
        (JR/fset this :game l_game)
        (JR/fset this :state (JR/fget l_scene :instructions))
        (JR/fset this :variables (JR/fget (JR/fget this :state) :variables)))
  this)

(defn jnew_2 [p_scene p_game ]
  (let [o (JR/alloc 'GDInstructionOperands)] (jinit_2 o p_scene p_game) o))

    
(defn jm_collect_2 [this p_name p_list]
  (let [ l_name p_name l_list p_list l_n (volatile! nil) l_ (volatile! nil) l_node (volatile! nil)]
        (JR/invoke this :jm_collectScene_2 l_name l_list)
        (if (and (not (JR/invoke (JR/fget this :pointerSelection) :jm_isEmpty_0)) (JR/sequals (JR/fget this :pointerSelection) l_name))
            (do
            (do (vreset! l_n (unchecked-int (unchecked-subtract (JR/invoke l_list :jm_size_0) 1)))
                (JR/jfor false false (>= @l_n 0) (do (JR/vinc l_n -1 :int false))
                (if (not (JR/invoke (JR/fget this :state) :jm_overPointer_3 (JR/invoke l_list :jm_get_1 @l_n) (JR/invoke (JR/fget this :util) :jm_MouseX_0) (JR/invoke (JR/fget this :util) :jm_MouseY_0)))
                    (do
                    (JR/remove-at l_list (int @l_n))))))))
        (let [jfe_N110568 (JR/fget this :instanceFilters) jfi_N110568 (volatile! 0)]
            (JR/jfor false false (< @jfi_N110568 (JR/alen jfe_N110568)) (vswap! jfi_N110568 inc) (vreset! l_node (JR/aget* jfe_N110568 @jfi_N110568))
            (JR/invoke (JR/invoke (JR/fget this :state) :jm_picks_1 @l_node) :jm_restrict_1 l_list)))))
(JR/signature 'GDInstructionOperands :jm_collect_2 "Ljava/lang/String;Ljava/util/ArrayList;" 'jm_collect_2)

    
(defn jm_copyGridFields_3 [this p_source p_target p_fields]
  (let [ l_source p_source l_target p_target l_fields p_fields l_path (volatile! nil) l_value (volatile! nil) l_ (volatile! nil) l_field (volatile! nil)](JR/method
        (if (or (or (or (nil? l_source) (nil? l_target)) (JR/invoke l_source :jm_isDestroyed_0)) (JR/invoke l_target :jm_isDestroyed_0))
            (do
            (JR/jreturn false)))
        (let [jfe_N110858 l_fields jfi_N110858 (volatile! 0)]
            (JR/jfor false true (< @jfi_N110858 (JR/alen jfe_N110858)) (vswap! jfi_N110858 inc) (vreset! l_field (JR/aget* jfe_N110858 @jfi_N110858))
            (if (not (JR/invoke (JR/fget (JR/fget l_source :gdObject) :name) :jm_equals_1 (JR/aget* @l_field 0)))
                (do
                (JR/jcontinue)))
            (vreset! l_path (JR/aget* @l_field 1))
            (vreset! l_value (if (JR/invoke (JR/fget this :variables) :jm_has_2 (JR/fget l_source :gdObject) @l_path) (JR/invoke (JR/fget this :variables) :jm_get_2 (JR/fget l_source :gdObject) @l_path) (JR/aget* @l_field 2)))
            (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/fget l_target :gdObject) @l_path @l_value)))
        true)))
(JR/signature 'GDInstructionOperands :jm_copyGridFields_3 "Lorg/allbinary/game/layer/GDGameLayer;Lorg/allbinary/game/layer/GDGameLayer;[[Ljava/lang/String;" 'jm_copyGridFields_3)

    
(defn jm_collectScene_2 [this p_name p_list]
  (let [ l_name p_name l_list p_list l_picked (volatile! nil)](JR/method
        (JR/invoke l_list :jm_clear_0)
        (if (JR/invoke (JR/fget (JR/fget this :state) :releasedGroups) :jm_containsKey_1 l_name)
            (do
            (vreset! l_picked (JR/invoke (JR/fget (JR/fget this :state) :releasedGroups) :jm_get_1 l_name))
            (if (not (JR/invoke @l_picked :jm_isDestroyed_0))
                (do
                (JR/invoke l_list :jm_add_1 @l_picked)))
            (JR/jreturn)))
        (JR/invoke (JR/fget this :variables) :jm_collect_3 (JR/fget this :scene) l_name l_list)
        (if (JR/invoke l_list :jm_isEmpty_0)
            (do
            (JR/invoke (JR/fget this :variables) :jm_collect_3 (JR/fget this :game) l_name l_list))))))
(JR/signature 'GDInstructionOperands :jm_collectScene_2 "Ljava/lang/String;Ljava/util/ArrayList;" 'jm_collectScene_2)

    
(defn jm_owner_1 [this p_path]
  (let [ l_path p_path l_dot (volatile! nil) l_bracket (volatile! nil) l_end (volatile! nil) l_root (volatile! nil)](JR/method
        (vreset! l_dot (JR/invoke l_path :jm_indexOf_1 \.))
        (vreset! l_bracket (JR/invoke l_path :jm_indexOf_1 \[))
        (vreset! l_end (if (< @l_bracket 0) @l_dot (if (< @l_dot 0) @l_bracket (min @l_dot @l_bracket))))
        (vreset! l_root (if (< @l_end 0) l_path (JR/invoke l_path :jm_substring_2 0 @l_end)))
        (if (and (not (JR/invoke (JR/fget this :variables) :jm_has_2 (JR/fget this :scene) @l_root)) (JR/invoke (JR/fget this :variables) :jm_has_2 (JR/fget this :game) @l_root))
            (do
            (JR/jreturn (JR/fget this :game))))
        (JR/fget this :scene))))
(JR/signature 'GDInstructionOperands :jm_owner_1 "Ljava/lang/String;" 'jm_owner_1)

    
(defn jm_unquote_1 [p_value]
  (let [this nil l_value p_value l_literal (volatile! nil) l_text (volatile! nil) l_ch (volatile! nil) l_escaped (volatile! nil) l_i (volatile! nil)](JR/method
        (if (and (and (>= (JR/slength l_value) 2) (JR/invoke l_value :jm_startsWith_1 "\"")) (JR/invoke l_value :jm_endsWith_1 "\""))
            (do
            (vreset! l_literal (JR/invoke l_value :jm_substring_2 1 (unchecked-int (unchecked-subtract (JR/slength l_value) 1))))
            (if (< (JR/invoke @l_literal :jm_indexOf_1 \\) 0)
                (do
                (JR/jreturn @l_literal)))
            (vreset! l_text (JR/jvm-new java.lang.StringBuilder))
            (do (vreset! l_i 0)
                (JR/jfor false false (< @l_i (JR/slength @l_literal)) (do (JR/vinc l_i 1 :int false))
                (vreset! l_ch (JR/char-at @l_literal @l_i))
                (if (and (== (JR/c2i @l_ch) (JR/c2i \\)) (< (unchecked-int (unchecked-add @l_i 1)) (JR/slength @l_literal)))
                    (do
                    (vreset! l_escaped (JR/char-at @l_literal (JR/vinc l_i 1 :int false)))
                    (if (and (not (== (JR/c2i @l_escaped) (JR/c2i \\))) (not (== (JR/c2i @l_escaped) (JR/c2i \"))))
                        (do
                        (JR/invoke @l_text :jm_append_1 \\)))
                    (JR/invoke @l_text :jm_append_1 @l_escaped))
                    (do
                    (JR/invoke @l_text :jm_append_1 @l_ch)))))
            (JR/jreturn (JR/to-string-of @l_text))))
        l_value)))

    
(defn jm_compare_3 [p_left p_op p_right]
  (let [this nil l_left p_left l_op p_op l_right p_right](JR/method
        (let [jswitch l_op]
            (cond
            (or (JR/case-eq jswitch "=") (JR/case-eq jswitch "==")) (do
                (JR/jreturn (== l_left l_right)))
            (or (JR/case-eq jswitch "!=") (JR/case-eq jswitch "<>")) (do
                (JR/jreturn (not (== l_left l_right))))
            (or (JR/case-eq jswitch "<")) (do
                (JR/jreturn (< l_left l_right)))
            (or (JR/case-eq jswitch "<=")) (do
                (JR/jreturn (<= l_left l_right)))
            (or (JR/case-eq jswitch ">")) (do
                (JR/jreturn (> l_left l_right)))
            (or (JR/case-eq jswitch ">=")) (do
                (JR/jreturn (>= l_left l_right)))
            :else (do
                (JR/jthrow (JR/jvm-new java.lang.IllegalArgumentException (str (JR/s "Comparison ") (JR/s l_op))))))))))

    
(defn jm_expressionProperty_2 [this p_anyType p_name]
  (let [ l_anyType p_anyType l_name p_name]
        (GDInstructionOperands/jm_property_2 l_anyType l_name)))
(JR/signature 'GDInstructionOperands :jm_expressionProperty_2 "Lorg/allbinary/game/layout/GDObject;Ljava/lang/String;" 'jm_expressionProperty_2)

    
(defn jm_halfExtent_2 [p_anyType p_horizontal]
  (let [this nil l_anyType p_anyType l_horizontal p_horizontal l_width (volatile! nil) l_height (volatile! nil) l_angle (volatile! nil) l_radians (volatile! nil)](JR/method
        (vreset! l_width (double (JR/c2i (if l_horizontal (JR/fget l_anyType :width) (JR/fget l_anyType :height)))))
        (vreset! l_height (double (JR/c2i (if l_horizontal (JR/fget l_anyType :height) (JR/fget l_anyType :width)))))
        (vreset! l_angle (rem (JR/invoke l_anyType :jm_Angle_0) 180))
        (if (== @l_angle 0)
            (do
            (JR/jreturn (* @l_width 0.5))))
        (if (JR/eq (abs @l_angle) 90)
            (do
            (JR/jreturn (* @l_height 0.5))))
        (vreset! l_radians (java.lang.Math/toRadians (double @l_angle)))
        (* (JR/add (* (abs (java.lang.Math/cos (double @l_radians))) @l_width) (* (abs (java.lang.Math/sin (double @l_radians))) @l_height)) 0.5))))

    
(defn jm_edgeCoordinate_2 [p_layer p_side]
  (let [this nil l_layer p_layer l_side p_side l_horizontal (volatile! nil)]
        (vreset! l_horizontal (or (JR/sequals "BoundingBoxLeft" l_side) (JR/sequals "BoundingBoxRight" l_side)))
        (- (GDInstructionOperands/jm_property_2 (JR/fget l_layer :gdObject) l_side) (if @l_horizontal (JR/invoke l_layer :jm_spriteOriginX_0) (JR/invoke l_layer :jm_spriteOriginY_0)))))

    
(defn jm_movingCenter_2 [p_layer p_horizontal]
  (let [this nil l_layer p_layer l_horizontal p_horizontal l_origin (volatile! nil)](JR/method
        (vreset! l_origin (if l_horizontal (JR/invoke l_layer :jm_spriteOriginX_0) (JR/invoke l_layer :jm_spriteOriginY_0)))
        (if (== @l_origin 0)
            (do
            (JR/jreturn (GDInstructionOperands/jm_property_2 (JR/fget l_layer :gdObject) (if l_horizontal "BoundingBoxCenterX" "BoundingBoxCenterY")))))
        (- (if l_horizontal (JR/add (JR/invoke (JR/fget l_layer :gdObject) :jm_X_0) (* (JR/fget (JR/fget l_layer :gdObject) :width) 0.5)) (JR/add (JR/invoke (JR/fget l_layer :gdObject) :jm_Y_0) (* (JR/fget (JR/fget l_layer :gdObject) :height) 0.5))) @l_origin))))

    
(defn jm_distanceToClosestEdge_2 [p_center p_moving]
  (let [this nil l_center p_center l_moving p_moving l_x (volatile! nil) l_y (volatile! nil) l_left (volatile! nil) l_right (volatile! nil) l_top (volatile! nil) l_bottom (volatile! nil)](JR/method
        (vreset! l_x (GDInstructionOperands/jm_movingCenter_2 l_moving true))
        (vreset! l_y (GDInstructionOperands/jm_movingCenter_2 l_moving false))
        (vreset! l_left (GDInstructionOperands/jm_edgeCoordinate_2 l_center "BoundingBoxLeft"))
        (vreset! l_right (GDInstructionOperands/jm_edgeCoordinate_2 l_center "BoundingBoxRight"))
        (vreset! l_top (GDInstructionOperands/jm_edgeCoordinate_2 l_center "BoundingBoxTop"))
        (vreset! l_bottom (GDInstructionOperands/jm_edgeCoordinate_2 l_center "BoundingBoxBottom"))
        (if (and (and (and (>= @l_x @l_left) (<= @l_x @l_right)) (>= @l_y @l_top)) (<= @l_y @l_bottom))
            (do
            (JR/jreturn (min (min (- @l_x @l_left) (- @l_right @l_x)) (min (- @l_y @l_top) (- @l_bottom @l_y))))))
        (java.lang.Math/hypot (double (- @l_x (max @l_left (min @l_right @l_x)))) (double (- @l_y (max @l_top (min @l_bottom @l_y))))))))

    
(defn jm_rectangleObjects_1 [this p_name]
  (let [ l_name p_name]
        (if (JR/instance-of (JR/invoke (JR/fget this :arguments) :jm_get_1 l_name) 'GDGameLayer)
            (do
            (JR/invoke (JR/fget this :other) :jm_clear_0)
            (JR/invoke (JR/fget this :other) :jm_add_1 (JR/invoke (JR/fget this :arguments) :jm_get_1 l_name)))
            (do
            (JR/invoke this :jm_collect_2 l_name (JR/fget this :other))))))
(JR/signature 'GDInstructionOperands :jm_rectangleObjects_1 "Ljava/lang/String;" 'jm_rectangleObjects_1)

    
(defn jm_property_2 [p_anyType p_name]
  (let [this nil l_anyType p_anyType l_name p_name](JR/method
        (let [jswitch l_name]
            (cond
            (or (JR/case-eq jswitch "Opacity")) (do
                (JR/jreturn (double (JR/c2i (JR/fget l_anyType :opacity)))))
            (or (JR/case-eq jswitch "CurrentTime")) (do
                (JR/jreturn (JR/invoke (JR/fget l_anyType :video) :jm_time_0)))
            (or (JR/case-eq jswitch "Duration")) (do
                (JR/jreturn (JR/invoke (JR/fget l_anyType :video) :jm_duration_0)))
            (or (JR/case-eq jswitch "Volume")) (do
                (JR/jreturn (JR/invoke (JR/fget l_anyType :video) :jm_volume_0)))
            (or (JR/case-eq jswitch "PlaybackSpeed")) (do
                (JR/jreturn 1.0))
            (or (JR/case-eq jswitch "Width")) (do
                (JR/jreturn (double (JR/c2i (JR/fget l_anyType :width)))))
            (or (JR/case-eq jswitch "Height")) (do
                (JR/jreturn (double (JR/c2i (JR/fget l_anyType :height)))))
            (or (JR/case-eq jswitch "X")) (do
                (JR/jreturn (double (JR/c2i (JR/invoke l_anyType :jm_X_0)))))
            (or (JR/case-eq jswitch "Y")) (do
                (JR/jreturn (double (JR/c2i (JR/invoke l_anyType :jm_Y_0)))))
            (or (JR/case-eq jswitch "BoundingBoxLeft")) (do
                (JR/jreturn (- (JR/add (double (JR/c2i (JR/invoke l_anyType :jm_X_0))) (* (double (JR/c2i (JR/fget l_anyType :width))) 0.5)) (GDInstructionOperands/jm_halfExtent_2 l_anyType true))))
            (or (JR/case-eq jswitch "BoundingBoxTop")) (do
                (JR/jreturn (- (JR/add (double (JR/c2i (JR/invoke l_anyType :jm_Y_0))) (* (double (JR/c2i (JR/fget l_anyType :height))) 0.5)) (GDInstructionOperands/jm_halfExtent_2 l_anyType false))))
            (or (JR/case-eq jswitch "CenterX") (JR/case-eq jswitch "BoundingBoxCenterX")) (do
                (JR/jreturn (JR/add (double (JR/c2i (JR/invoke l_anyType :jm_X_0))) (* (double (JR/c2i (JR/fget l_anyType :width))) (- 0.5 (JR/fget l_anyType :maskAnchorX))))))
            (or (JR/case-eq jswitch "CenterY") (JR/case-eq jswitch "BoundingBoxCenterY")) (do
                (JR/jreturn (JR/add (double (JR/c2i (JR/invoke l_anyType :jm_Y_0))) (* (double (JR/c2i (JR/fget l_anyType :height))) (- 0.5 (JR/fget l_anyType :maskAnchorY))))))
            (or (JR/case-eq jswitch "BoundingBoxRight")) (do
                (JR/jreturn (JR/add (JR/add (double (JR/c2i (JR/invoke l_anyType :jm_X_0))) (* (double (JR/c2i (JR/fget l_anyType :width))) 0.5)) (GDInstructionOperands/jm_halfExtent_2 l_anyType true))))
            (or (JR/case-eq jswitch "BoundingBoxBottom")) (do
                (JR/jreturn (JR/add (JR/add (double (JR/c2i (JR/invoke l_anyType :jm_Y_0))) (* (double (JR/c2i (JR/fget l_anyType :height))) 0.5)) (GDInstructionOperands/jm_halfExtent_2 l_anyType false))))
            (or (JR/case-eq jswitch "Animation")) (do
                (JR/jreturn (double (JR/c2i (JR/fget l_anyType :animation)))))
            (or (JR/case-eq jswitch "AnimationSpeedScale")) (do
                (JR/jreturn (double (JR/c2i (JR/fget l_anyType :timeScale)))))
            (or (JR/case-eq jswitch "SpineObject::Animation") (JR/case-eq jswitch "SpineObject::SpineObject::Animation")) (do
                (JR/jreturn (double (JR/c2i (JR/fget l_anyType :animationMixingDuration)))))
            (or (JR/case-eq jswitch "ZOrder")) (do
                (JR/jreturn (double (JR/c2i (unchecked-int (unchecked-subtract (JR/fget l_anyType :zOrder) (JR/fget l_anyType :placementDepthBase)))))))
            (or (JR/case-eq jswitch "Direction")) (do
                (JR/jreturn (double (JR/c2i (JR/invoke l_anyType :jm_directionOrAngle_0)))))
            (or (JR/case-eq jswitch "ScaleX")) (do
                (JR/jreturn (double (JR/c2i (JR/fget l_anyType :scaleX)))))
            (or (JR/case-eq jswitch "ScaleY")) (do
                (JR/jreturn (double (JR/c2i (JR/fget l_anyType :scaleY)))))
            (or (JR/case-eq jswitch "Angle")) (do
                (JR/jreturn (double (JR/c2i (JR/invoke l_anyType :jm_Angle_0)))))
            :else (do
                (JR/jthrow (JR/jvm-new java.lang.IllegalArgumentException (str (JR/s "Object property ") (JR/s l_name))))))))))

    
(defn jm_operator_2 [p_expression p_operators]
  (let [this nil l_expression p_expression l_operators p_operators l_depth (volatile! nil) l_last (volatile! nil) l_quoted (volatile! nil) l_ch (volatile! nil) l_previous (volatile! nil) l_i (volatile! nil)]
        (vreset! l_depth 0)
        (vreset! l_last (unchecked-int (unchecked-negate (JR/c2i 1))))
        (vreset! l_quoted false)
        (do (vreset! l_i 0)
            (JR/jfor false true (< @l_i (JR/slength l_expression)) (do (JR/vinc l_i 1 :int false))
            (vreset! l_ch (JR/char-at l_expression @l_i))
            (if (and @l_quoted (== (JR/c2i @l_ch) (JR/c2i \\)))
                (do
                (JR/vinc l_i 1 :int false)
                (JR/jcontinue)))
            (if (== (JR/c2i @l_ch) (JR/c2i \"))
                (do
                (vreset! l_quoted (not @l_quoted))))
            (if @l_quoted
                (do
                (JR/jcontinue)))
            (if (or (== (JR/c2i @l_ch) (JR/c2i \()) (== (JR/c2i @l_ch) (JR/c2i \[)))
                (do
                (JR/vinc l_depth 1 :int false)))
            (if (or (== (JR/c2i @l_ch) (JR/c2i \))) (== (JR/c2i @l_ch) (JR/c2i \])))
                (do
                (JR/vinc l_depth -1 :int false)))
            (if (< @l_depth 0)
                (do
                (JR/jthrow (JR/jvm-new java.lang.IllegalArgumentException (str (JR/s "Unbalanced expression ") (JR/s l_expression))))))
            (if (and (== @l_depth 0) (>= (JR/invoke l_operators :jm_indexOf_1 @l_ch) 0))
                (do
                (vreset! l_previous (unchecked-int (unchecked-subtract @l_i 1)))
                (JR/jwhile false false (and (>= @l_previous 0) (java.lang.Character/isWhitespace (JR/char-at l_expression @l_previous)))
                    (JR/vinc l_previous -1 :int false))
                (if (or (< @l_previous 0) (>= (JR/invoke "+-*/(" :jm_indexOf_1 (JR/char-at l_expression @l_previous)) 0))
                    (do
                    (JR/jcontinue)))
                (if (and (and (and (> @l_previous 0) (>= (JR/invoke "eE" :jm_indexOf_1 (JR/char-at l_expression @l_previous)) 0)) (java.lang.Character/isDigit (JR/char-at l_expression (unchecked-int (unchecked-subtract @l_previous 1))))) (or (== (JR/c2i @l_ch) (JR/c2i \+)) (== (JR/c2i @l_ch) (JR/c2i \-))))
                    (do
                    (JR/jcontinue)))
                (vreset! l_last @l_i)))))
        (if (or (not (== @l_depth 0)) @l_quoted)
            (do
            (JR/jthrow (JR/jvm-new java.lang.IllegalArgumentException (str (JR/s "Unbalanced expression ") (JR/s l_expression))))))
        @l_last))

    
(defn jm_term_1 [p_value]
  (let [this nil l_value p_value l_term (volatile! nil)](JR/method
        (vreset! l_term (JR/invoke l_value :jm_trim_0))
        (if (JR/invoke @l_term :jm_startsWith_1 "this.gdUtil.")
            (do
            (JR/jreturn (JR/invoke @l_term :jm_substring_1 (JR/slength "this.gdUtil.")))))
        (if (JR/invoke @l_term :jm_startsWith_1 "gdUtil.")
            (do
            (JR/jreturn (JR/invoke @l_term :jm_substring_1 (JR/slength "gdUtil.")))))
        @l_term)))

    
(defn jm_path_1 [p_value]
  (let [this nil l_value p_value l_name (volatile! nil)](JR/method
        (vreset! l_name (JR/invoke l_value :jm_trim_0))
        (if (JR/invoke @l_name :jm_startsWith_1 "this.globals.")
            (do
            (JR/jreturn (JR/invoke @l_name :jm_substring_1 (JR/slength "this.globals.")))))
        (if (JR/invoke @l_name :jm_startsWith_1 "this.gameGlobals.")
            (do
            (JR/jreturn (JR/invoke @l_name :jm_substring_1 (JR/slength "this.gameGlobals.")))))
        (if (JR/invoke @l_name :jm_startsWith_1 "globals.")
            (do
            (JR/jreturn (JR/invoke @l_name :jm_substring_1 (JR/slength "globals.")))))
        (if (JR/invoke @l_name :jm_startsWith_1 "gameGlobals.")
            (do
            (JR/jreturn (JR/invoke @l_name :jm_substring_1 (JR/slength "gameGlobals.")))))
        (if (JR/invoke @l_name :jm_startsWith_1 "this.")
            (do
            (JR/jreturn (JR/invoke @l_name :jm_substring_1 (JR/slength "this.")))))
        @l_name)))

    
(defn jm_scope_1 [this p_expression]
  (let [ l_expression p_expression](JR/method
        (if (or (JR/invoke l_expression :jm_startsWith_1 "this.gameGlobals.") (JR/invoke l_expression :jm_startsWith_1 "gameGlobals."))
            (do
            (JR/jreturn (JR/fget this :game))))
        (if (or (JR/invoke l_expression :jm_startsWith_1 "this.") (JR/invoke l_expression :jm_startsWith_1 "globals."))
            (do
            (JR/jreturn (JR/fget this :scene))))
        (JR/invoke this :jm_owner_1 l_expression))))
(JR/signature 'GDInstructionOperands :jm_scope_1 "Ljava/lang/String;" 'jm_scope_1)

    
(defn jm_stringValue_1 [p_value]
  (let [this nil l_value p_value l_number (volatile! nil)](JR/method
        (if (JR/instance-of l_value java.lang.Number)
            (do
            (vreset! l_number l_value)
            (if (== (JR/invoke @l_number :jm_doubleValue_0) (double (JR/c2i (JR/invoke @l_number :jm_longValue_0))))
                (do
                (JR/jreturn (JR/s (JR/invoke @l_number :jm_longValue_0)))))))
        (java.lang.String/valueOf l_value))))

    
(defn jm_variableText_2 [this p_owner p_path]
  (let [ l_owner p_owner l_path p_path l_open (volatile! nil) l_base (volatile! nil) l_array (volatile! nil) l_index (volatile! nil)](JR/method
        (vreset! l_open (JR/invoke l_path :jm_indexOf_1 \[))
        (if (and (and (> @l_open 0) (JR/invoke l_path :jm_endsWith_1 "]")) (not (JR/invoke l_path :jm_contains_1 "][")))
            (do
            (vreset! l_base (JR/invoke l_path :jm_substring_2 0 @l_open))
            (if (JR/invoke (JR/fget this :variables) :jm_has_2 l_owner @l_base)
                (do
                (vreset! l_array (JR/invoke (JR/fget this :variables) :jm_get_2 l_owner @l_base))
                (if (JR/invoke (JR/class-name @l_array) :jm_isArray_0)
                    (do
                    (vreset! l_index (JR/d2i (JR/invoke this :jm_number_1 (JR/invoke l_path :jm_substring_2 (unchecked-int (unchecked-add @l_open 1)) (unchecked-int (unchecked-subtract (JR/slength l_path) 1))))))
                    (if (or (< @l_index 0) (>= @l_index (java.lang.reflect.Array/getLength @l_array)))
                        (do
                        (JR/jreturn "")))
                    (JR/jreturn (GDInstructionOperands/jm_stringValue_1 (java.lang.reflect.Array/get @l_array @l_index)))))))))
        (if (not (JR/invoke (JR/fget this :variables) :jm_has_2 l_owner l_path))
            (do
            (JR/jreturn "")))
        (GDInstructionOperands/jm_stringValue_1 (JR/invoke (JR/fget this :variables) :jm_get_2 l_owner l_path)))))
(JR/signature 'GDInstructionOperands :jm_variableText_2 "Ljava/lang/Object;Ljava/lang/String;" 'jm_variableText_2)

    
(defn jm_channel_4 [p_hue p_saturation p_lightness p_offset]
  (let [this nil l_hue p_hue l_saturation p_saturation l_lightness p_lightness l_offset p_offset l_k (volatile! nil) l_amplitude (volatile! nil) l_factor (volatile! nil)]
        (vreset! l_k (rem (JR/add (double (JR/c2i l_offset)) (/ (double l_hue) 30.0)) 12.0))
        (vreset! l_amplitude (* l_saturation (min l_lightness (- 1.0 l_lightness))))
        (vreset! l_factor (max (unchecked-int (unchecked-negate (JR/c2i 1))) (min 1 (min (- @l_k 3.0) (- 9.0 @l_k)))))
        (JR/i32 (java.lang.Math/round (double (* 255.0 (- l_lightness (* @l_amplitude @l_factor))))))))

    
(defn jm_rgbMean_1 [this p_arguments]
  (let [ l_arguments p_arguments l_last (volatile! nil) l_first (volatile! nil) l_low (volatile! nil) l_high (volatile! nil) l_ratio (volatile! nil) l_color (volatile! nil) l_a (volatile! nil) l_b (volatile! nil) l_shift (volatile! nil)]
        (vreset! l_last (GDInstructionOperands/jm_operator_2 l_arguments ","))
        (vreset! l_first (GDInstructionOperands/jm_operator_2 (JR/invoke l_arguments :jm_substring_2 0 @l_last) ","))
        (vreset! l_low (JR/scall 'GDRichText :jm_rgb_1 (JR/invoke this :jm_text_1 (JR/invoke l_arguments :jm_substring_2 0 @l_first))))
        (vreset! l_high (JR/scall 'GDRichText :jm_rgb_1 (JR/invoke this :jm_text_1 (JR/invoke l_arguments :jm_substring_2 (unchecked-int (unchecked-add @l_first 1)) @l_last))))
        (vreset! l_ratio (JR/invoke this :jm_number_1 (JR/invoke l_arguments :jm_substring_1 (unchecked-int (unchecked-add @l_last 1)))))
        (vreset! l_color (JR/jvm-new java.lang.StringBuilder))
        (do (vreset! l_shift 16)
            (JR/jfor false false (>= @l_shift 0) (do (vreset! l_shift (unchecked-int (unchecked-subtract @l_shift 8))))
            (if (< @l_shift 16)
                (do
                (JR/invoke @l_color :jm_append_1 \;)))
            (vreset! l_a (bit-and (JR/urshift @l_low @l_shift) 255))
            (vreset! l_b (bit-and (JR/urshift @l_high @l_shift) 255))
            (JR/invoke @l_color :jm_append_1 (max 0 (min 255 (JR/i32 (java.lang.Math/round (double (JR/add (double (JR/c2i @l_a)) (* @l_ratio (double (JR/c2i (unchecked-int (unchecked-subtract @l_b @l_a))))))))))))))
        (JR/to-string-of @l_color)))
(JR/signature 'GDInstructionOperands :jm_rgbMean_1 "Ljava/lang/String;" 'jm_rgbMean_1)

    
(defn jm_hslToRgb_1 [this p_arguments]
  (let [ l_arguments p_arguments l_last (volatile! nil) l_first (volatile! nil) l_hue (volatile! nil) l_saturation (volatile! nil) l_lightness (volatile! nil)]
        (vreset! l_last (GDInstructionOperands/jm_operator_2 l_arguments ","))
        (if (<= @l_last 0)
            (do
            (JR/jthrow (JR/jvm-new java.lang.IllegalArgumentException "Expected HSL components"))))
        (vreset! l_first (GDInstructionOperands/jm_operator_2 (JR/invoke l_arguments :jm_substring_2 0 @l_last) ","))
        (if (or (<= @l_first 0) (>= (GDInstructionOperands/jm_operator_2 (JR/invoke l_arguments :jm_substring_2 0 @l_first) ",") 0))
            (do
            (JR/jthrow (JR/jvm-new java.lang.IllegalArgumentException "Expected three HSL components"))))
        (vreset! l_hue (rem (JR/add (rem (JR/invoke this :jm_number_1 (JR/invoke l_arguments :jm_substring_2 0 @l_first)) 360.0) 360.0) 360.0))
        (vreset! l_saturation (JR/div (max 0 (min 100 (JR/invoke this :jm_number_1 (JR/invoke l_arguments :jm_substring_2 (unchecked-int (unchecked-add @l_first 1)) @l_last)))) 100))
        (vreset! l_lightness (JR/div (max 0 (min 100 (JR/invoke this :jm_number_1 (JR/invoke l_arguments :jm_substring_1 (unchecked-int (unchecked-add @l_last 1)))))) 100))
        (str (JR/s (str (JR/s (str (JR/s (str (JR/s (GDInstructionOperands/jm_channel_4 @l_hue @l_saturation @l_lightness 0)) (JR/s ";"))) (JR/s (GDInstructionOperands/jm_channel_4 @l_hue @l_saturation @l_lightness 8)))) (JR/s ";"))) (JR/s (GDInstructionOperands/jm_channel_4 @l_hue @l_saturation @l_lightness 4)))))
(JR/signature 'GDInstructionOperands :jm_hslToRgb_1 "Ljava/lang/String;" 'jm_hslToRgb_1)

    
(defn jm_cameraLayer_1 [this p_arguments]
  (let [ l_arguments p_arguments l_comma (volatile! nil)]
        (vreset! l_comma (GDInstructionOperands/jm_operator_2 l_arguments ","))
        (JR/invoke this :jm_text_1 (if (< @l_comma 0) l_arguments (JR/invoke l_arguments :jm_substring_2 0 @l_comma)))))
(JR/signature 'GDInstructionOperands :jm_cameraLayer_1 "Ljava/lang/String;" 'jm_cameraLayer_1)

    
(defn jm_structurePath_1 [this p_raw]
  (let [ l_raw p_raw l_path (volatile! nil) l_result (volatile! nil) l_start (volatile! nil) l_open (volatile! nil) l_end (volatile! nil) l_identifier (volatile! nil) l_base (volatile! nil) l_arrayOwner (volatile! nil)](JR/method
        (vreset! l_path (GDInstructionOperands/jm_path_1 l_raw))
        (vreset! l_result (JR/jvm-new java.lang.StringBuilder))
        (vreset! l_start 0)
        (vreset! l_open (JR/invoke @l_path :jm_indexOf_1 \[))
        (JR/jwhile false false (>= @l_open 0)
            (vreset! l_end (JR/invoke @l_path :jm_indexOf_2 \] @l_open))
            (if (== @l_end (unchecked-int (unchecked-negate (JR/c2i 1))))
                (do
                (JR/jreturn @l_path)))
            (vreset! l_identifier (JR/invoke @l_path :jm_substring_2 (unchecked-int (unchecked-add @l_open 1)) @l_end))
            (vreset! l_base (JR/invoke @l_path :jm_substring_2 0 @l_open))
            (vreset! l_arrayOwner (JR/invoke this :jm_owner_1 @l_base))
            (if (and (and (== @l_start 0) (JR/invoke (JR/fget this :variables) :jm_has_2 @l_arrayOwner @l_base)) (JR/invoke (JR/class-name (JR/invoke (JR/fget this :variables) :jm_get_2 @l_arrayOwner @l_base)) :jm_isArray_0))
                (do
                (JR/invoke (JR/invoke (JR/invoke @l_result :jm_append_1 @l_base) :jm_append_1 \.) :jm_append_1 (JR/d2i (JR/invoke this :jm_number_1 @l_identifier))))
                (if (and (> (JR/invoke @l_identifier :jm_indexOf_1 \.) 0) (not (JR/invoke @l_identifier :jm_startsWith_1 "\"")))
                (do
                (JR/invoke (JR/invoke (JR/invoke @l_result :jm_append_3 @l_path @l_start @l_open) :jm_append_1 \.) :jm_append_1 (JR/invoke this :jm_text_1 @l_identifier)))
                (if (JR/invoke (JR/fget this :arguments) :jm_containsKey_1 @l_identifier)
                (do
                (JR/invoke (JR/invoke (JR/invoke @l_result :jm_append_3 @l_path @l_start @l_open) :jm_append_1 \.) :jm_append_1 (JR/invoke (JR/fget this :arguments) :jm_get_1 @l_identifier)))
                (if (or (JR/invoke @l_identifier :jm_startsWith_1 "\"") (JR/invoke @l_identifier :jm_endsWith_1 ")"))
                (do
                (JR/invoke (JR/invoke (JR/invoke @l_result :jm_append_3 @l_path @l_start @l_open) :jm_append_1 \.) :jm_append_1 (JR/invoke this :jm_text_1 @l_identifier)))
                (do
                (JR/invoke (JR/invoke (JR/invoke @l_result :jm_append_3 @l_path @l_start @l_open) :jm_append_1 \.) :jm_append_1 @l_identifier))))))
            (vreset! l_start (unchecked-int (unchecked-add @l_end 1)))
            (vreset! l_open (JR/invoke @l_path :jm_indexOf_2 \[ @l_start)))
        (JR/to-string-of (JR/invoke @l_result :jm_append_1 (JR/invoke @l_path :jm_substring_1 @l_start))))))
(JR/signature 'GDInstructionOperands :jm_structurePath_1 "Ljava/lang/String;" 'jm_structurePath_1)

    
(defn jm_objectText_2 [this p_name p_field]
  (let [ l_name p_name l_field p_field l_owner (volatile! nil)](JR/method
        (JR/invoke this :jm_collect_2 l_name (JR/fget this :other))
        (if (JR/invoke (JR/fget this :other) :jm_isEmpty_0)
            (do
            (JR/jreturn "")))
        (vreset! l_owner (JR/fget (JR/invoke this :jm_sourceLayer_1 (JR/fget this :other)) :gdObject))
        (if (JR/invoke (JR/fget this :variables) :jm_has_2 @l_owner l_field) (GDInstructionOperands/jm_variableText_2 this @l_owner l_field) ""))))
(JR/signature 'GDInstructionOperands :jm_objectText_2 "Ljava/lang/String;Ljava/lang/String;" 'jm_objectText_2)

    
(defn jm_choose_1 [this p_argument]
  (let [ l_argument p_argument l_choices (volatile! nil)]
        (vreset! l_choices (JR/invoke (JR/invoke this :jm_text_1 l_argument) :jm_split_2 "," (unchecked-int (unchecked-negate (JR/c2i 1)))))
        (JR/aget* @l_choices (JR/invoke (JR/fget this :util) :jm_Random_1 (unchecked-int (unchecked-subtract (JR/alen @l_choices) 1))))))
(JR/signature 'GDInstructionOperands :jm_choose_1 "Ljava/lang/String;" 'jm_choose_1)

    
(defn jm_parseChoice_1 [p_raw]
  (let [this nil l_raw p_raw l_value (volatile! nil) l_index (volatile! nil) l_start (volatile! nil) l_digits (volatile! nil) l_exp (volatile! nil) l_after (volatile! nil)](JR/method
        (vreset! l_value (JR/invoke l_raw :jm_trim_0))
        (vreset! l_index (if (or (JR/invoke @l_value :jm_startsWith_1 "+") (JR/invoke @l_value :jm_startsWith_1 "-")) 1 0))
        (vreset! l_start @l_index)
        (JR/jwhile false false (and (and (< @l_index (JR/slength @l_value)) (>= (JR/c2i (JR/char-at @l_value @l_index)) (JR/c2i \0))) (<= (JR/c2i (JR/char-at @l_value @l_index)) (JR/c2i \9)))
            (JR/vinc l_index 1 :int false))
        (vreset! l_digits (unchecked-int (unchecked-subtract @l_index @l_start)))
        (if (and (< @l_index (JR/slength @l_value)) (== (JR/c2i (JR/char-at @l_value @l_index)) (JR/c2i \.)))
            (do
            (JR/vinc l_index 1 :int false)
            (JR/jwhile false false (and (and (< @l_index (JR/slength @l_value)) (>= (JR/c2i (JR/char-at @l_value @l_index)) (JR/c2i \0))) (<= (JR/c2i (JR/char-at @l_value @l_index)) (JR/c2i \9)))
                (JR/vinc l_index 1 :int false)
                (JR/vinc l_digits 1 :int false))))
        (if (== @l_digits 0)
            (do
            (JR/jreturn java.lang.Double/NaN)))
        (if (and (< @l_index (JR/slength @l_value)) (or (== (JR/c2i (JR/char-at @l_value @l_index)) (JR/c2i \E)) (== (JR/c2i (JR/char-at @l_value @l_index)) (JR/c2i \e))))
            (do
            (vreset! l_exp (JR/vinc l_index 1 :int true))
            (if (and (< @l_index (JR/slength @l_value)) (or (== (JR/c2i (JR/char-at @l_value @l_index)) (JR/c2i \-)) (== (JR/c2i (JR/char-at @l_value @l_index)) (JR/c2i \+))))
                (do
                (JR/vinc l_index 1 :int false)))
            (vreset! l_after @l_index)
            (JR/jwhile false false (and (and (< @l_index (JR/slength @l_value)) (>= (JR/c2i (JR/char-at @l_value @l_index)) (JR/c2i \0))) (<= (JR/c2i (JR/char-at @l_value @l_index)) (JR/c2i \9)))
                (JR/vinc l_index 1 :int false))
            (if (== @l_index @l_after)
                (do
                (vreset! l_index @l_exp)))))
        (java.lang.Double/parseDouble (JR/invoke @l_value :jm_substring_2 0 @l_index)))))

    
(defn jm_digits_2 [this p_value p_size]
  (let [ l_value p_value l_size p_size l_text (volatile! nil)]
        (vreset! l_text (JR/s l_value))
        (if (< (JR/slength @l_text) l_size) (str (JR/s (JR/invoke "000" :jm_substring_2 0 (unchecked-int (unchecked-subtract l_size (JR/slength @l_text))))) (JR/s @l_text)) @l_text)))
(JR/signature 'GDInstructionOperands :jm_digits_2 "JI" 'jm_digits_2)

    
(defn jm_text_1 [this p_value]
  (let [ l_value p_value l_expression (volatile! nil) l_plus (volatile! nil) l_objectName (volatile! nil) l_open (volatile! nil) l_function (volatile! nil) l_arg (volatile! nil) l_operation (volatile! nil) l_box (volatile! nil) l_owner (volatile! nil) l_shop (volatile! nil) l_globalTextPath (volatile! nil) l_comma (volatile! nil) l_source (volatile! nil) l_values (volatile! nil) l_last (volatile! nil) l_first (volatile! nil) l_whole (volatile! nil) l_find (volatile! nil) l_replacement (volatile! nil) l_found (volatile! nil) l_end (volatile! nil) l_split (volatile! nil) l_original (volatile! nil) l_begin (volatile! nil) l_length (volatile! nil) l_layoutComma (volatile! nil) l_seconds (volatile! nil) l_partial (volatile! nil) l_millis (volatile! nil) l_clock (volatile! nil) l_anyType (volatile! nil) l_animated (volatile! nil) l_name (volatile! nil) l_separator (volatile! nil) l_data (volatile! nil) l_property (volatile! nil) l_arrayStart (volatile! nil) l_bracket (volatile! nil) l_close (volatile! nil) l_index (volatile! nil) l_field (volatile! nil) l_childPath (volatile! nil) l_childOwner (volatile! nil) l_scope (volatile! nil)](JR/method
        (vreset! l_expression (GDInstructionOperands/jm_term_1 l_value))
        (if (or (JR/invoke @l_expression :jm_isEmpty_0) (JR/sequals @l_expression "EMPTY_STRING"))
            (do
            (JR/jreturn "")))
        (vreset! l_plus (GDInstructionOperands/jm_operator_2 @l_expression "+"))
        (if (> @l_plus 0)
            (do
            (JR/jreturn (JR/add (JR/invoke this :jm_text_1 (JR/invoke @l_expression :jm_substring_2 0 @l_plus)) (JR/invoke this :jm_text_1 (JR/invoke @l_expression :jm_substring_1 (unchecked-int (unchecked-add @l_plus 1))))))))
        (if (JR/invoke @l_expression :jm_startsWith_1 "\"")
            (do
            (JR/jreturn (GDInstructionOperands/jm_unquote_1 @l_expression))))
        (if (JR/invoke @l_expression :jm_endsWith_1 ".ClickedButtonId()")
            (do
            (vreset! l_objectName (GDInstructionOperands/jm_path_1 (JR/invoke @l_expression :jm_substring_2 0 (JR/invoke @l_expression :jm_indexOf_1 ".ClickedButtonId()"))))
            (JR/jreturn (JR/invoke (JR/fget (JR/fget this :state) :titleClicks) :jm_getOrDefault_2 @l_objectName ""))))
        (vreset! l_open (JR/invoke @l_expression :jm_indexOf_1 \())
        (if (and (>= @l_open 0) (JR/invoke @l_expression :jm_endsWith_1 ")"))
            (do
            (vreset! l_function (JR/invoke @l_expression :jm_substring_2 0 @l_open))
            (vreset! l_arg (JR/invoke (JR/invoke @l_expression :jm_substring_2 (unchecked-int (unchecked-add @l_open 1)) (unchecked-int (unchecked-subtract (JR/slength @l_expression) 1))) :jm_trim_0))
            (if (JR/invoke @l_function :jm_startsWith_1 "DialogueTree::")
                (do
                (vreset! l_operation (GDInstructionOperands/jm_term_1 (JR/invoke @l_function :jm_substring_1 (JR/slength "DialogueTree::"))))
                (if (JR/sequals "Option" @l_operation)
                    (do
                    (JR/jreturn (JR/invoke (JR/fget (JR/fget this :state) :dialogue) :jm_option_1 (JR/d2i (JR/invoke this :jm_number_1 @l_arg))))))
                (if (JR/sequals "OptionsCount" @l_operation)
                    (do
                    (JR/jreturn (JR/s (JR/invoke (JR/fget (JR/fget this :state) :dialogue) :jm_optionCount_0)))))
                (JR/jreturn (JR/invoke (JR/fget (JR/fget this :state) :dialogue) :jm_expression_2 @l_operation (GDInstructionOperands/jm_unquote_1 @l_arg)))))
            (if (or (or (or (JR/invoke @l_function :jm_endsWith_1 ".PickedChoice") (JR/invoke @l_function :jm_endsWith_1 ".FocusedChoice")) (JR/invoke @l_function :jm_endsWith_1 ".Speaker")) (JR/invoke @l_function :jm_endsWith_1 ".Portrait"))
                (do
                (JR/invoke this :jm_collect_2 (JR/invoke @l_function :jm_substring_2 0 (JR/invoke @l_function :jm_indexOf_1 \.)) (JR/fget this :other))
                (if (not (JR/invoke (JR/fget this :other) :jm_isEmpty_0))
                    (do
                    (vreset! l_box (JR/fget (JR/invoke this :jm_sourceLayer_1 (JR/fget this :other)) :dialogueBox))
                    (if (not (JR/eq @l_box (JR/sget 'GDDialogueBox "EMPTY")))
                        (do
                        (if (JR/invoke @l_function :jm_endsWith_1 ".PickedChoice")
                            (do
                            (JR/jreturn (JR/invoke @l_box :jm_picked_1 (JR/invoke (JR/fget this :state) :jm_frameIndex_0)))))
                        (if (JR/invoke @l_function :jm_endsWith_1 ".FocusedChoice")
                            (do
                            (JR/jreturn (JR/invoke @l_box :jm_focusedChoice_0))))
                        (if (JR/invoke @l_function :jm_endsWith_1 ".Speaker")
                            (do
                            (JR/jreturn (JR/invoke @l_box :jm_speaker_0))))
                        (JR/jreturn (JR/invoke @l_box :jm_portrait_0))))))))
            (if (or (or (JR/invoke @l_function :jm_endsWith_1 ".SelectedItem") (JR/invoke @l_function :jm_endsWith_1 ".LockedItemChoice")) (JR/invoke @l_function :jm_endsWith_1 ".FocusedItem"))
                (do
                (JR/invoke this :jm_collect_2 (JR/invoke @l_function :jm_substring_2 0 (JR/invoke @l_function :jm_indexOf_1 \.)) (JR/fget this :other))
                (if (JR/invoke (JR/fget this :other) :jm_isEmpty_0)
                    (do
                    (JR/jreturn "")))
                (vreset! l_owner (JR/invoke this :jm_sourceLayer_1 (JR/fget this :other)))
                (if (not (JR/eq (JR/fget @l_owner :characterSelector) (JR/sget 'GDCharacterSelector "EMPTY")))
                    (do
                    (if (JR/invoke @l_function :jm_endsWith_1 ".LockedItemChoice")
                        (do
                        (JR/jreturn (JR/invoke (JR/fget @l_owner :characterSelector) :jm_lockedChoice_0))))
                    (if (JR/invoke @l_function :jm_endsWith_1 ".FocusedItem")
                        (do
                        (JR/jreturn (JR/invoke (JR/fget @l_owner :characterSelector) :jm_focused_0))))
                    (JR/jreturn (JR/invoke (JR/fget @l_owner :characterSelector) :jm_selected_0))))
                (JR/jreturn (GDInstructionOperands/jm_variableText_2 this (JR/fget @l_owner :gdObject) "SelectedItemId"))))
            (if (or (or (JR/invoke @l_function :jm_endsWith_1 ".ItemIcon") (JR/invoke @l_function :jm_endsWith_1 ".EquippedItem")) (JR/invoke @l_function :jm_endsWith_1 ".FailureReason"))
                (do
                (JR/invoke this :jm_collect_2 (JR/invoke @l_function :jm_substring_2 0 (JR/invoke @l_function :jm_indexOf_1 \.)) (JR/fget this :other))
                (if (JR/invoke (JR/fget this :other) :jm_isEmpty_0)
                    (do
                    (JR/jreturn "")))
                (vreset! l_shop (JR/fget (JR/invoke (JR/fget this :other) :jm_get_1 0) :shop))
                (if (JR/invoke @l_function :jm_endsWith_1 ".FailureReason")
                    (do
                    (JR/jreturn (JR/invoke @l_shop :jm_failure_0))))
                (JR/jreturn (if (JR/invoke @l_function :jm_endsWith_1 ".ItemIcon") (JR/invoke @l_shop :jm_image_1 (JR/invoke this :jm_text_1 @l_arg)) (JR/invoke @l_shop :jm_equipped_1 (JR/invoke this :jm_text_1 @l_arg))))))
            (if (or (JR/sequals @l_function "SettingsDialog::ChoiceValue") (JR/sequals @l_function "SettingsDialog::this.gdUtil.ChoiceValue"))
                (do
                (JR/jreturn (JR/invoke (JR/fget (JR/fget this :state) :dialogs) :jm_label_1 (JR/invoke this :jm_text_1 @l_arg)))))
            (if (and (JR/invoke @l_function :jm_contains_1 ".Swipe::") (JR/invoke @l_function :jm_endsWith_1 "Average4Direction"))
                (do
                (JR/jreturn (JR/invoke (JR/fget (JR/fget this :state) :objectSwipe) :jm_average_1 false))))
            (if (and (JR/invoke @l_function :jm_contains_1 ".Swipe::") (JR/invoke @l_function :jm_endsWith_1 "Average8Direction"))
                (do
                (JR/jreturn (JR/invoke (JR/fget (JR/fget this :state) :objectSwipe) :jm_average_1 true))))
            (let [jswitch @l_function]
                (cond
                (or (JR/case-eq jswitch "")) (do
                    (JR/jreturn (JR/invoke this :jm_text_1 @l_arg)))
                (or (JR/case-eq jswitch "FileSystem.DesktopPath") (JR/case-eq jswitch "FileSystem::DesktopPath") (JR/case-eq jswitch "FileSystem::this.gdUtil.DesktopPath")) (do
                    (JR/jreturn (JR/invoke (JR/scall 'GDDirectories :jm_getInstance_0) :jm_desktopPath_0)))
                (or (JR/case-eq jswitch "FileSystem.DocumentsPath") (JR/case-eq jswitch "FileSystem::DocumentsPath") (JR/case-eq jswitch "FileSystem::this.gdUtil.DocumentsPath")) (do
                    (JR/jreturn (JR/invoke (JR/scall 'GDDirectories :jm_getInstance_0) :jm_documentsPath_0)))
                (or (JR/case-eq jswitch "FileSystem.PathDelimiter") (JR/case-eq jswitch "FileSystem::PathDelimiter") (JR/case-eq jswitch "FileSystem::this.gdUtil.PathDelimiter")) (do
                    (JR/jreturn (JR/cs (JR/scall 'FileSystem :jm_PathDelimiter_0))))
                (or (JR/case-eq jswitch "FileSystem.UserHomePath") (JR/case-eq jswitch "FileSystem::UserHomePath") (JR/case-eq jswitch "FileSystem::this.gdUtil.UserHomePath")) (do
                    (JR/jreturn (JR/scall 'FileSystem :jm_UserHomePath_0)))
                (or (JR/case-eq jswitch "FileSystem.DirectoryName") (JR/case-eq jswitch "FileSystem::DirectoryName") (JR/case-eq jswitch "FileSystem::this.gdUtil.DirectoryName")) (do
                    (JR/jreturn (JR/scall 'FileSystem :jm_DirectoryName_1 (JR/invoke this :jm_text_1 @l_arg))))
                (or (JR/case-eq jswitch "FileSystem.ExtensionName") (JR/case-eq jswitch "FileSystem::ExtensionName") (JR/case-eq jswitch "FileSystem::this.gdUtil.ExtensionName")) (do
                    (JR/jreturn (JR/scall 'FileSystem :jm_ExtensionName_1 (JR/invoke this :jm_text_1 @l_arg))))
                (or (JR/case-eq jswitch "LastPressedKey")) (do
                    (JR/jreturn (JR/invoke (JR/fget this :state) :jm_lastPressedKey_0)))
                (or (JR/case-eq jswitch "Toolbar::SelectedTool") (JR/case-eq jswitch "Toolbar::this.gdUtil.SelectedTool")) (do
                    (JR/jreturn (JR/fget (JR/fget this :state) :selectedTool)))
                (or (JR/case-eq jswitch "NewLine")) (do
                    (JR/jreturn "\n"))
                (or (JR/case-eq jswitch "GetArgumentAsString")) (do
                    (JR/jreturn (GDInstructionOperands/jm_stringValue_1 (JR/invoke (JR/fget this :arguments) :jm_getOrDefault_2 (GDInstructionOperands/jm_unquote_1 @l_arg) ""))))
                (or (JR/case-eq jswitch "VariableString")) (do
                    (JR/jreturn (GDInstructionOperands/jm_variableText_2 this (GDInstructionOperands/jm_scope_1 this @l_arg) (if (JR/invoke @l_arg :jm_contains_1 "[") (JR/invoke this :jm_structurePath_1 @l_arg) (GDInstructionOperands/jm_path_1 @l_arg)))))
                (or (JR/case-eq jswitch "GlobalVariableString")) (do
                    (vreset! l_globalTextPath (if (or (JR/invoke @l_arg :jm_contains_1 "][") (JR/invoke @l_arg :jm_contains_1 ".")) (JR/invoke this :jm_structurePath_1 @l_arg) (GDInstructionOperands/jm_path_1 @l_arg)))
                    (if (JR/invoke (JR/fget (JR/fget this :game) :implicitStructureStrings) :jm_containsKey_1 @l_globalTextPath)
                        (do
                        (JR/jreturn (JR/invoke (JR/fget (JR/fget this :game) :implicitStructureStrings) :jm_get_1 @l_globalTextPath))))
                    (JR/jreturn (GDInstructionOperands/jm_variableText_2 this (JR/fget this :game) @l_globalTextPath)))
                (or (JR/case-eq jswitch "Choose::RandomString") (JR/case-eq jswitch "Choose::this.gdUtil.RandomString")) (do
                    (JR/jreturn (GDInstructionOperands/jm_choose_1 this @l_arg)))
                (or (JR/case-eq jswitch "ArrayTools::Join") (JR/case-eq jswitch "ArrayTools::this.gdUtil.Join")) (do
                    (vreset! l_comma (GDInstructionOperands/jm_operator_2 @l_arg ","))
                    (vreset! l_source (JR/invoke (JR/invoke @l_arg :jm_substring_2 0 @l_comma) :jm_trim_0))
                    (vreset! l_values (JR/invoke (JR/fget this :variables) :jm_get_2 (GDInstructionOperands/jm_scope_1 this @l_source) (GDInstructionOperands/jm_path_1 @l_source)))
                    (if (not (let [ja @l_values] (and (some? ja) (.isArray (class ja)) (not (.isPrimitive (.getComponentType (class ja)))))))
                        (do
                        (JR/jreturn "")))
                    (JR/jreturn (java.lang.String/join (JR/invoke this :jm_text_1 (JR/invoke @l_arg :jm_substring_1 (unchecked-int (unchecked-add @l_comma 1)))) @l_values)))
                (or (JR/case-eq jswitch "StrReplaceAll") (JR/case-eq jswitch "StrReplaceOne")) (do
                    (vreset! l_last (GDInstructionOperands/jm_operator_2 @l_arg ","))
                    (vreset! l_first (GDInstructionOperands/jm_operator_2 (JR/invoke @l_arg :jm_substring_2 0 @l_last) ","))
                    (vreset! l_whole (JR/invoke this :jm_text_1 (JR/invoke @l_arg :jm_substring_2 0 @l_first)))
                    (vreset! l_find (JR/invoke this :jm_text_1 (JR/invoke @l_arg :jm_substring_2 (unchecked-int (unchecked-add @l_first 1)) @l_last)))
                    (vreset! l_replacement (JR/invoke this :jm_text_1 (JR/invoke @l_arg :jm_substring_1 (unchecked-int (unchecked-add @l_last 1)))))
                    (if (JR/sequals @l_function "StrReplaceAll")
                        (do
                        (JR/jreturn (JR/invoke @l_whole :jm_replace_2 @l_find @l_replacement))))
                    (vreset! l_found (JR/invoke @l_whole :jm_indexOf_1 @l_find))
                    (JR/jreturn (if (< @l_found 0) @l_whole (str (JR/s (str (JR/s (JR/invoke @l_whole :jm_substring_2 0 @l_found)) (JR/s @l_replacement))) (JR/s (JR/invoke @l_whole :jm_substring_1 (unchecked-int (unchecked-add @l_found (JR/slength @l_find)))))))))
                (or (JR/case-eq jswitch "SubStr")) (do
                    (vreset! l_end (GDInstructionOperands/jm_operator_2 @l_arg ","))
                    (vreset! l_split (GDInstructionOperands/jm_operator_2 (JR/invoke @l_arg :jm_substring_2 0 @l_end) ","))
                    (vreset! l_original (JR/invoke this :jm_text_1 (JR/invoke @l_arg :jm_substring_2 0 @l_split)))
                    (vreset! l_begin (min (JR/slength @l_original) (max 0 (JR/d2i (JR/invoke this :jm_number_1 (JR/invoke @l_arg :jm_substring_2 (unchecked-int (unchecked-add @l_split 1)) @l_end))))))
                    (vreset! l_length (max 0 (JR/d2i (JR/invoke this :jm_number_1 (JR/invoke @l_arg :jm_substring_1 (unchecked-int (unchecked-add @l_end 1)))))))
                    (JR/jreturn (JR/invoke @l_original :jm_substring_2 @l_begin (JR/add @l_begin (min @l_length (unchecked-int (unchecked-subtract (JR/slength @l_original) @l_begin)))))))
                (or (JR/case-eq jswitch "VoiceRecognition::RetrieveStatus") (JR/case-eq jswitch "VoiceRecognition::this.gdUtil.RetrieveStatus")) (do
                    (JR/jreturn (JR/invoke (JR/fget (JR/fget this :state) :voiceRecognition) :jm_status_0)))
                (or (JR/case-eq jswitch "VoiceRecognition::RetrieveError") (JR/case-eq jswitch "VoiceRecognition::this.gdUtil.RetrieveError")) (do
                    (JR/jreturn (JR/invoke (JR/fget (JR/fget this :state) :voiceRecognition) :jm_error_0)))
                (or (JR/case-eq jswitch "VoiceRecognition::RetrievetResultText") (JR/case-eq jswitch "VoiceRecognition::this.gdUtil.RetrievetResultText")) (do
                    (JR/jreturn (JR/invoke (JR/fget (JR/fget this :state) :voiceRecognition) :jm_result_0)))
                (or (JR/case-eq jswitch "Gamepads::this.gdUtil.GamepadType")) (do
                    (JR/jreturn (JR/invoke (JR/fget this :state) :jm_gamepadType_1 (JR/d2i (JR/invoke this :jm_number_1 @l_arg)))))
                (or (JR/case-eq jswitch "Gamepads::this.gdUtil.LastButtonString")) (do
                    (vreset! l_layoutComma (GDInstructionOperands/jm_operator_2 @l_arg ","))
                    (JR/jreturn (JR/invoke (JR/fget this :state) :jm_lastGamepadButton_2 (JR/d2i (JR/invoke this :jm_number_1 (JR/invoke @l_arg :jm_substring_2 0 @l_layoutComma))) (JR/invoke this :jm_text_1 (JR/invoke @l_arg :jm_substring_1 (unchecked-int (unchecked-add @l_layoutComma 1)))))))
                (or (JR/case-eq jswitch "CommonUtils::this.gdUtil.ToLocaleString")) (do
                    (JR/jreturn (JR/invoke (java.text.NumberFormat/getNumberInstance) :jm_format_1 (JR/invoke this :jm_number_1 @l_arg))))
                (or (JR/case-eq jswitch "TimeFormatter::ClipTime") (JR/case-eq jswitch "TimeFormatter::this.gdUtil.ClipTime")) (do
                    (do
                        (vreset! l_seconds (max 0 (java.lang.Math/round (double (JR/invoke this :jm_number_1 @l_arg)))))
                        (vreset! l_partial (str (JR/s (str (JR/s (GDInstructionOperands/jm_digits_2 this (rem (JR/ldiv @l_seconds 60) 60) 2)) (JR/s ":"))) (JR/s (GDInstructionOperands/jm_digits_2 this (rem @l_seconds 60) 2))))
                        (JR/jreturn (if (< @l_seconds 3600) @l_partial (str (JR/s (str (JR/s (GDInstructionOperands/jm_digits_2 this (JR/ldiv @l_seconds 3600) 2)) (JR/s ":"))) (JR/s @l_partial))))))
                (or (JR/case-eq jswitch "TimeFormatter::this.gdUtil.SecondsToHHMMSS000")) (do
                    (vreset! l_millis (java.lang.Math/floorMod (double (JR/d2l (* (JR/invoke this :jm_number_1 @l_arg) 1000.0))) (double 86400000)))
                    (vreset! l_clock (str (JR/s (str (JR/s (str (JR/s (str (JR/s (str (JR/s (str (JR/s (GDInstructionOperands/jm_digits_2 this (JR/ldiv @l_millis 3600000) 2)) (JR/s ":"))) (JR/s (GDInstructionOperands/jm_digits_2 this (rem (JR/ldiv @l_millis 60000) 60) 2)))) (JR/s ":"))) (JR/s (GDInstructionOperands/jm_digits_2 this (rem (JR/ldiv @l_millis 1000) 60) 2)))) (JR/s "."))) (JR/s (GDInstructionOperands/jm_digits_2 this (rem @l_millis 1000) 3))))
                    (JR/jreturn (if (< @l_millis 3600000) (JR/invoke @l_clock :jm_substring_1 3) @l_clock)))
                (or (JR/case-eq jswitch "PlayerAuthentication::this.gdUtil.Username")) (do
                    (JR/jreturn ""))
                (or (JR/case-eq jswitch "SwipeGesture::Layer") (JR/case-eq jswitch "SwipeGesture::this.gdUtil.Layer")) (do
                    (JR/jreturn (JR/fget (JR/fget (JR/fget this :state) :swipe) :layer)))
                (or (JR/case-eq jswitch "LargeNumberToString") (JR/case-eq jswitch "ToString")) (do
                    (JR/jreturn (GDInstructionOperands/jm_stringValue_1 (JR/invoke this :jm_number_1 @l_arg))))
                (or (JR/case-eq jswitch "PlayingCard::Color") (JR/case-eq jswitch "PlayingCard::this.gdUtil.Color")) (do
                    (JR/jreturn (GDInstructionOperands/jm_cardColor_1 (JR/invoke this :jm_number_1 @l_arg))))
                (or (JR/case-eq jswitch "ColorConversion::HslToRgb") (JR/case-eq jswitch "ColorConversion::this.gdUtil.HslToRgb")) (do
                    (JR/jreturn (GDInstructionOperands/jm_hslToRgb_1 this @l_arg)))
                (or (JR/case-eq jswitch "ColorConversion::RgbMean") (JR/case-eq jswitch "ColorConversion::this.gdUtil.RgbMean")) (do
                    (JR/jreturn (GDInstructionOperands/jm_rgbMean_1 this @l_arg)))
                :else (do
                    (if (and (JR/invoke @l_function :jm_endsWith_1 ".VariableString") (< (JR/fget this :selected) (JR/invoke (JR/fget this :selection) :jm_size_0)))
                        (do
                        (vreset! l_anyType (JR/fget (JR/invoke (JR/fget this :selection) :jm_get_1 (JR/fget this :selected)) :gdObject))
                        (if (JR/sequals @l_function (str (JR/s (JR/fget @l_anyType :name)) (JR/s ".VariableString")))
                            (do
                            (JR/jreturn (GDInstructionOperands/jm_variableText_2 this @l_anyType (GDInstructionOperands/jm_path_1 @l_arg)))))))
                    (if (JR/invoke @l_function :jm_endsWith_1 ".AnimationName")
                        (do
                        (JR/invoke this :jm_collect_2 (JR/invoke @l_function :jm_substring_2 0 (unchecked-int (unchecked-subtract (JR/slength @l_function) (JR/slength ".AnimationName")))) (JR/fget this :other))
                        (if (JR/invoke (JR/fget this :other) :jm_isEmpty_0)
                            (do
                            (JR/jreturn "")))
                        (vreset! l_anyType (JR/fget (JR/invoke this :jm_sourceLayer_1 (JR/fget this :other)) :gdObject))
                        (JR/jreturn (JR/invoke @l_anyType :jm_getAnimationFromIndex_1 (JR/fget @l_anyType :animation)))))
                    (if (JR/invoke @l_function :jm_endsWith_1 ".ObjectName")
                        (do
                        (JR/invoke this :jm_collect_2 (JR/invoke @l_function :jm_substring_2 0 (unchecked-int (unchecked-subtract (JR/slength @l_function) (JR/slength ".ObjectName")))) (JR/fget this :other))
                        (JR/jreturn (if (JR/invoke (JR/fget this :other) :jm_isEmpty_0) "" (JR/fget (JR/fget (JR/invoke (JR/fget this :other) :jm_get_1 0) :gdObject) :name)))))
                    (if (JR/invoke @l_function :jm_endsWith_1 ".String")
                        (do
                        (JR/invoke this :jm_collect_2 (JR/invoke @l_function :jm_substring_2 0 (unchecked-int (unchecked-subtract (JR/slength @l_function) (JR/slength ".String")))) (JR/fget this :other))
                        (JR/jreturn (if (JR/invoke (JR/fget this :other) :jm_isEmpty_0) "" (JR/invoke (JR/invoke (JR/fget this :other) :jm_get_1 0) :jm_Text_0)))))
                    (if (JR/invoke @l_function :jm_endsWith_1 "GDGameLayer.Text")
                        (do
                        (JR/invoke this :jm_collect_2 (JR/invoke @l_function :jm_substring_2 0 (unchecked-int (unchecked-subtract (JR/slength @l_function) (JR/slength "GDGameLayer.Text")))) (JR/fget this :other))
                        (JR/jreturn (if (JR/invoke (JR/fget this :other) :jm_isEmpty_0) "" (JR/invoke (JR/invoke this :jm_sourceLayer_1 (JR/fget this :other)) :jm_Text_0)))))
                    (if (JR/invoke @l_function :jm_endsWith_1 ".VariableString")
                        (do
                        (JR/jreturn (GDInstructionOperands/jm_objectText_2 this (JR/invoke @l_function :jm_substring_2 0 (JR/invoke @l_function :jm_indexOf_1 \.)) @l_arg))))
                    (if (or (JR/invoke @l_function :jm_endsWith_1 ".Animation::Name") (JR/invoke @l_function :jm_endsWith_1 ".Animation::this.gdUtil.Name"))
                        (do
                        (JR/invoke this :jm_collect_2 (JR/invoke @l_function :jm_substring_2 0 (JR/invoke @l_function :jm_indexOf_1 \.)) (JR/fget this :other))
                        (if (JR/invoke (JR/fget this :other) :jm_isEmpty_0)
                            (do
                            (JR/jreturn "")))
                        (vreset! l_animated (JR/fget (JR/invoke this :jm_sourceLayer_1 (JR/fget this :other)) :gdObject))
                        (JR/jreturn (JR/invoke @l_animated :jm_getAnimationFromIndex_1 (JR/fget @l_animated :animation)))))
                    (if (JR/invoke @l_function :jm_endsWith_1 ".AnimationName")
                        (do
                        (JR/invoke this :jm_collect_2 (JR/invoke @l_function :jm_substring_2 0 (unchecked-int (unchecked-subtract (JR/slength @l_function) (JR/slength ".AnimationName")))) (JR/fget this :other))
                        (if (JR/invoke (JR/fget this :other) :jm_isEmpty_0)
                            (do
                            (JR/jreturn "")))
                        (vreset! l_anyType (JR/fget (JR/invoke this :jm_sourceLayer_1 (JR/fget this :other)) :gdObject))
                        (JR/jreturn (JR/invoke @l_anyType :jm_getAnimationFromIndex_1 (JR/fget @l_anyType :animation)))))
                    (if (JR/invoke @l_function :jm_endsWith_1 ".ObjectName")
                        (do
                        (if (not (JR/invoke (JR/fget (JR/fget this :state) :clickedObject) :jm_isEmpty_0))
                            (do
                            (JR/jreturn (JR/fget (JR/fget this :state) :clickedObject))))
                        (JR/invoke this :jm_collect_2 (JR/invoke @l_function :jm_substring_2 0 (unchecked-int (unchecked-subtract (JR/slength @l_function) 11))) (JR/fget this :other))
                        (JR/jreturn (if (JR/invoke (JR/fget this :other) :jm_isEmpty_0) "" (JR/fget (JR/fget (JR/invoke (JR/fget this :other) :jm_get_1 0) :gdObject) :name)))))
                    (if (JR/invoke @l_function :jm_endsWith_1 ".Layer")
                        (do
                        (vreset! l_name (JR/invoke @l_function :jm_substring_2 0 (unchecked-int (unchecked-subtract (JR/slength @l_function) 6))))
                        (if (JR/instance-of (JR/invoke (JR/fget this :arguments) :jm_get_1 @l_name) 'GDGameLayer)
                            (do
                            (JR/jreturn (JR/fget (JR/fget (JR/invoke (JR/fget this :arguments) :jm_get_1 @l_name) :gdObject) :gdLayerName))))
                        (if (and (< (JR/fget this :selected) (JR/invoke (JR/fget this :selection) :jm_size_0)) (JR/sequals @l_name (JR/fget (JR/fget (JR/invoke (JR/fget this :selection) :jm_get_1 (JR/fget this :selected)) :gdObject) :name)))
                            (do
                            (JR/jreturn (JR/fget (JR/fget (JR/invoke (JR/fget this :selection) :jm_get_1 (JR/fget this :selected)) :gdObject) :gdLayerName))))
                        (JR/invoke this :jm_collect_2 @l_name (JR/fget this :other))
                        (JR/jreturn (if (JR/invoke (JR/fget this :other) :jm_isEmpty_0) "" (JR/fget (JR/fget (JR/invoke (JR/fget this :other) :jm_get_1 0) :gdObject) :gdLayerName)))))
                    (JR/jreturn (GDInstructionOperands/jm_stringValue_1 (JR/invoke this :jm_number_1 @l_expression))))))))
        (if (JR/invoke (JR/fget (JR/fget this :state) :eventNumbers) :jm_containsKey_1 @l_expression)
            (do
            (JR/jreturn (GDInstructionOperands/jm_stringValue_1 (JR/invoke (JR/fget (JR/fget this :state) :eventNumbers) :jm_get_1 @l_expression)))))
        (if (JR/invoke (JR/fget this :arguments) :jm_containsKey_1 @l_expression)
            (do
            (JR/jreturn (GDInstructionOperands/jm_stringValue_1 (JR/invoke (JR/fget this :arguments) :jm_get_1 @l_expression)))))
        (vreset! l_name (GDInstructionOperands/jm_path_1 @l_expression))
        (vreset! l_separator (JR/invoke @l_expression :jm_indexOf_1 \.))
        (if (and (and (and (> @l_separator 0) (not (JR/invoke @l_expression :jm_startsWith_1 "this."))) (not (JR/invoke @l_expression :jm_startsWith_1 "globals."))) (not (JR/invoke @l_expression :jm_startsWith_1 "gameGlobals.")))
            (do
            (JR/invoke this :jm_collect_2 (JR/invoke @l_expression :jm_substring_2 0 @l_separator) (JR/fget this :other))
            (if (not (JR/invoke (JR/fget this :other) :jm_isEmpty_0))
                (do
                (vreset! l_data (JR/fget (JR/invoke this :jm_sourceLayer_1 (JR/fget this :other)) :gdObject))
                (vreset! l_property (JR/invoke @l_expression :jm_substring_1 (unchecked-int (unchecked-add @l_separator 1))))
                (vreset! l_arrayStart (JR/invoke @l_property :jm_indexOf_1 \[))
                (if (and (and (> @l_arrayStart 0) (JR/invoke @l_property :jm_endsWith_1 "]")) (JR/invoke (JR/fget this :variables) :jm_has_2 @l_data (JR/invoke @l_property :jm_substring_2 0 @l_arrayStart)))
                    (do
                    (JR/jreturn (GDInstructionOperands/jm_variableText_2 this @l_data @l_property))))
                (if (JR/invoke (JR/fget this :variables) :jm_has_2 @l_data @l_property)
                    (do
                    (JR/jreturn (GDInstructionOperands/jm_variableText_2 this @l_data @l_property))))))))
        (vreset! l_bracket (JR/invoke @l_name :jm_indexOf_1 \[))
        (if (and (and (> @l_bracket 0) (JR/invoke @l_name :jm_endsWith_1 "]")) (JR/invoke (JR/fget this :variables) :jm_has_2 (JR/invoke this :jm_owner_1 @l_name) (JR/invoke @l_name :jm_substring_2 0 @l_bracket)))
            (do
            (JR/jreturn (GDInstructionOperands/jm_variableText_2 this (JR/invoke this :jm_owner_1 @l_name) @l_name))))
        (vreset! l_close (JR/invoke @l_name :jm_indexOf_2 "]." (unchecked-int (unchecked-add @l_bracket 1))))
        (if (and (> @l_bracket 0) (> @l_close @l_bracket))
            (do
            (vreset! l_index (JR/d2i (JR/invoke this :jm_number_1 (JR/invoke @l_name :jm_substring_2 (unchecked-int (unchecked-add @l_bracket 1)) @l_close))))
            (vreset! l_field (str (JR/s (str (JR/s (JR/invoke @l_name :jm_substring_2 0 (unchecked-int (unchecked-add @l_bracket 1)))) (JR/s @l_index))) (JR/s (JR/invoke @l_name :jm_substring_1 @l_close))))
            (if (JR/invoke (JR/fget (JR/fget this :state) :structureStrings) :jm_containsKey_1 @l_field)
                (do
                (JR/jreturn (JR/invoke (JR/fget (JR/fget this :state) :structureStrings) :jm_get_1 @l_field))))
            (vreset! l_childPath (JR/invoke this :jm_structurePath_1 @l_field))
            (vreset! l_childOwner (GDInstructionOperands/jm_scope_1 this @l_expression))
            (if (JR/invoke (JR/fget this :variables) :jm_has_2 @l_childOwner @l_childPath)
                (do
                (JR/jreturn (GDInstructionOperands/jm_variableText_2 this @l_childOwner @l_childPath))))))
        (vreset! l_scope (GDInstructionOperands/jm_scope_1 this @l_expression))
        (if (JR/invoke (JR/fget this :variables) :jm_has_2 @l_scope @l_name)
            (do
            (JR/jreturn (GDInstructionOperands/jm_variableText_2 this @l_scope @l_name))))
        (vreset! l_field (JR/invoke @l_expression :jm_indexOf_1 \.))
        (if (and (> @l_field 0) (java.lang.Character/isJavaIdentifierStart (JR/char-at @l_expression 0)))
            (do
            (JR/jreturn (GDInstructionOperands/jm_objectText_2 this (JR/invoke @l_expression :jm_substring_2 0 @l_field) (JR/invoke @l_expression :jm_substring_1 (JR/add @l_field 1))))))
        @l_expression)))
(JR/signature 'GDInstructionOperands :jm_text_1 "Ljava/lang/String;" 'jm_text_1)

    
(defn jm_numericVariable_2 [this p_scope p_path]
  (let [ l_scope p_scope l_path p_path l_value (volatile! nil) l_literal (volatile! nil)](JR/method
        (if (and (JR/eq l_scope (JR/fget this :scene)) (JR/invoke (JR/fget (JR/fget this :state) :sliderNumbers) :jm_containsKey_1 l_path))
            (do
            (JR/jreturn (JR/invoke (JR/fget (JR/fget this :state) :sliderNumbers) :jm_get_1 l_path))))
        (if (not (JR/invoke (JR/fget this :variables) :jm_has_2 l_scope l_path))
            (do
            (JR/jreturn 0.0)))
        (vreset! l_value (JR/invoke (JR/fget this :variables) :jm_get_2 l_scope l_path))
        (if (JR/instance-of @l_value java.lang.Number)
            (do
            (JR/jreturn (JR/invoke @l_value :jm_doubleValue_0))))
        (if (JR/instance-of @l_value java.lang.Boolean)
            (do
            (JR/jreturn (double (JR/c2i (if (JR/invoke true :jm_equals_1 @l_value) 1 0))))))
        (vreset! l_literal (JR/invoke (JR/to-string-of @l_value) :jm_trim_0))
        (if (JR/invoke @l_literal :jm_isEmpty_0)
            (do
            (JR/jreturn 0.0)))
        (java.lang.Double/parseDouble @l_literal))))
(JR/signature 'GDInstructionOperands :jm_numericVariable_2 "Ljava/lang/Object;Ljava/lang/String;" 'jm_numericVariable_2)

    
(defn jm_behaviorValue_3 [this p_layer p_function p_argument]
  (let [ l_layer p_layer l_function p_function l_argument p_argument l_method (volatile! nil) l_path (volatile! nil) l_field (volatile! nil)](JR/method
        (vreset! l_method (JR/invoke l_function :jm_replace_2 "::this.gdUtil." "::"))
        (if (JR/invoke @l_method :jm_contains_1 ".PlayingCard::")
            (do
            (JR/jreturn (GDInstructionOperands/jm_cardNumber_2 (JR/invoke this :jm_cardId_2 l_layer "PlayingCard") (JR/invoke @l_method :jm_substring_1 (unchecked-int (unchecked-add (JR/invoke @l_method :jm_lastIndexOf_1 "::") 2)))))))
        (if (JR/invoke @l_method :jm_endsWith_1 "::AimingAngle")
            (do
            (JR/jreturn (JR/invoke (JR/invoke (JR/fget l_layer :gdObject) :jm_turret_1 (JR/invoke @l_method :jm_substring_2 (unchecked-int (unchecked-add (JR/invoke @l_method :jm_indexOf_1 \.) 1)) (JR/invoke @l_method :jm_indexOf_1 "::"))) :jm_angle_0))))
        (if (or (JR/invoke @l_method :jm_endsWith_1 ".PathPainter::IntersectionX") (JR/invoke @l_method :jm_endsWith_1 ".PathPainter::IntersectionY"))
            (do
            (if (JR/invoke (JR/fget (JR/fget this :state) :fieldPaths) :jm_containsKey_1 l_layer)
                (do
                (vreset! l_path (JR/invoke (JR/fget (JR/fget this :state) :fieldPaths) :jm_get_1 l_layer))
                (JR/jreturn (if (JR/invoke @l_method :jm_endsWith_1 "IntersectionX") (JR/fget @l_path :hitX) (JR/fget @l_path :hitY)))))
            (vreset! l_field (str (JR/s "__behavior.PathPainter.MarchingSquare") (JR/s (JR/invoke @l_method :jm_substring_1 (unchecked-int (unchecked-add (JR/invoke @l_method :jm_indexOf_1 "::") 2))))))
            (if (JR/invoke (JR/fget this :variables) :jm_has_2 (JR/fget l_layer :gdObject) @l_field)
                (do
                (JR/jreturn (JR/invoke this :jm_numericVariable_2 (JR/fget l_layer :gdObject) @l_field))))))
        (JR/jthrow (JR/jvm-new java.lang.IllegalArgumentException (str (JR/s "Unknown behavior expression ") (JR/s l_function)))))))
(JR/signature 'GDInstructionOperands :jm_behaviorValue_3 "Lorg/allbinary/game/layer/GDGameLayer;Ljava/lang/String;Ljava/lang/String;" 'jm_behaviorValue_3)

    
(defn jm_groupCenter_2 [this p_group p_horizontal]
  (let [ l_group p_group l_horizontal p_horizontal l_layers (volatile! nil) l_min (volatile! nil) l_max (volatile! nil) l_ (volatile! nil) l_layer (volatile! nil)]
        (vreset! l_layers (JR/jvm-new java.util.ArrayList))
        (JR/invoke this :jm_collect_2 (JR/invoke l_group :jm_trim_0) @l_layers)
        (vreset! l_min java.lang.Double/POSITIVE_INFINITY)
        (vreset! l_max java.lang.Double/NEGATIVE_INFINITY)
        (let [jfe_N140976 (JR/invoke @l_layers :jm_iterator_0)]
            (JR/jwhile false true (JR/invoke jfe_N140976 :jm_hasNext_0) (vreset! l_layer (JR/invoke jfe_N140976 :jm_next_0))
            (if (JR/invoke @l_layer :jm_isDestroyed_0)
                (do
                (JR/jcontinue)))
            (vreset! l_min (min @l_min (GDInstructionOperands/jm_property_2 (JR/fget @l_layer :gdObject) (if l_horizontal "BoundingBoxLeft" "BoundingBoxTop"))))
            (vreset! l_max (max @l_max (GDInstructionOperands/jm_property_2 (JR/fget @l_layer :gdObject) (if l_horizontal "BoundingBoxRight" "BoundingBoxBottom"))))))
        (if (<= @l_min @l_max) (* (JR/add @l_min @l_max) 0.5) 0)))
(JR/signature 'GDInstructionOperands :jm_groupCenter_2 "Ljava/lang/String;Z" 'jm_groupCenter_2)

    
(defn jm_betweenPositions_2 [this p_coordinates p_distance]
  (let [ l_coordinates p_coordinates l_distance p_distance l_third (volatile! nil) l_second (volatile! nil) l_first (volatile! nil) l_x1 (volatile! nil) l_y1 (volatile! nil) l_x2 (volatile! nil) l_y2 (volatile! nil)](JR/method
        (vreset! l_third (GDInstructionOperands/jm_operator_2 l_coordinates ","))
        (vreset! l_second (GDInstructionOperands/jm_operator_2 (JR/invoke l_coordinates :jm_substring_2 0 @l_third) ","))
        (vreset! l_first (GDInstructionOperands/jm_operator_2 (JR/invoke l_coordinates :jm_substring_2 0 @l_second) ","))
        (vreset! l_x1 (JR/invoke this :jm_number_1 (JR/invoke l_coordinates :jm_substring_2 0 @l_first)))
        (vreset! l_y1 (JR/invoke this :jm_number_1 (JR/invoke l_coordinates :jm_substring_2 (unchecked-int (unchecked-add @l_first 1)) @l_second)))
        (vreset! l_x2 (JR/invoke this :jm_number_1 (JR/invoke l_coordinates :jm_substring_2 (unchecked-int (unchecked-add @l_second 1)) @l_third)))
        (vreset! l_y2 (JR/invoke this :jm_number_1 (JR/invoke l_coordinates :jm_substring_1 (unchecked-int (unchecked-add @l_third 1)))))
        (if l_distance
            (do
            (JR/jreturn (java.lang.Math/hypot (double (- @l_x2 @l_x1)) (double (- @l_y2 @l_y1))))))
        (java.lang.Math/toDegrees (double (java.lang.Math/atan2 (double (- @l_y2 @l_y1)) (double (- @l_x2 @l_x1))))))))
(JR/signature 'GDInstructionOperands :jm_betweenPositions_2 "Ljava/lang/String;Z" 'jm_betweenPositions_2)

    
(defn jm_number_1 [this p_value]
  (let [ l_value p_value l_expression (volatile! nil) l_notLiteral (volatile! nil) l_split (volatile! nil) l_left (volatile! nil) l_right (volatile! nil) l_open (volatile! nil) l_function (volatile! nil) l_arg (volatile! nil) l_separator (volatile! nil) l_stickComma (volatile! nil) l_lastComma (volatile! nil) l_firstComma (volatile! nil) l_searched (volatile! nil) l_axes (volatile! nil) l_horizontal (volatile! nil) l_min (volatile! nil) l_max (volatile! nil) l_ (volatile! nil) l_item (volatile! nil) l_argument (volatile! nil) l_centerX (volatile! nil) l_mouseLayerX (volatile! nil) l_centerY (volatile! nil) l_mouseLayerY (volatile! nil) l_divider (volatile! nil) l_lhs (volatile! nil) l_rhs (volatile! nil) l_weight (volatile! nil) l_boundary (volatile! nil) l_from (volatile! nil) l_last (volatile! nil) l_first (volatile! nil) l_idExpression (volatile! nil) l_touchSeparator (volatile! nil) l_touchId (volatile! nil) l_invalid (volatile! nil) l_moduloComma (volatile! nil) l_divisor (volatile! nil) l_powerComma (volatile! nil) l_pixelComma (volatile! nil) l_px (volatile! nil) l_py (volatile! nil) l_roundSeparator (volatile! nil) l_precision (volatile! nil) l_edgeSeparator (volatile! nil) l_center (volatile! nil) l_splitAt (volatile! nil) l_radians (volatile! nil) l_distance (volatile! nil) l_stepSeparator (volatile! nil) l_limitSeparator (volatile! nil) l_noiseSeparator (volatile! nil) l_noiseSecondComma (volatile! nil) l_noiseFirstComma (volatile! nil) l_generator (volatile! nil) l_numbers (volatile! nil) l_end (volatile! nil) l_start (volatile! nil) l_index (volatile! nil) l_floatComma (volatile! nil) l_comma (volatile! nil) l_angleSeparator (volatile! nil) l_axis (volatile! nil) l_volumeChannel (volatile! nil) l_music (volatile! nil) l_sourceName (volatile! nil) l_items (volatile! nil) l_sought (volatile! nil) l_at (volatile! nil) l_inventoryName (volatile! nil) l_itemName (volatile! nil) l_dot (volatile! nil) l_name (volatile! nil) l_method (volatile! nil) l_layer (volatile! nil) l_behaviorSeparator (volatile! nil) l_stat (volatile! nil) l_behavior (volatile! nil) l_property (volatile! nil) l_setting (volatile! nil) l_measurement (volatile! nil) l_jumpSeparator (volatile! nil) l_fieldMethod (volatile! nil) l_normalSeparator (volatile! nil) l_pointComma (volatile! nil) l_angleSeparatorForPoint (volatile! nil) l_distanceComma (volatile! nil) l_target (volatile! nil) l_point (volatile! nil) l_coordinate (volatile! nil) l_scale (volatile! nil) l_offset (volatile! nil) l_dimension (volatile! nil) l_arrayStart (volatile! nil) l_arrayEnd (volatile! nil) l_arrayName (volatile! nil) l_key (volatile! nil) l_valueText (volatile! nil) l_owner (volatile! nil) l_path (volatile! nil) l_bracket (volatile! nil) l_fieldName (volatile! nil) l_array (volatile! nil) l_bracketStart (volatile! nil) l_container (volatile! nil) l_parent (volatile! nil) l_field (volatile! nil) l_values (volatile! nil) l_nested (volatile! nil) l_row (volatile! nil) l_col (volatile! nil) l_rows (volatile! nil) l_entry (volatile! nil)](JR/method
        (vreset! l_expression (GDInstructionOperands/jm_term_1 l_value))
        (if (JR/invoke @l_expression :jm_isEmpty_0)
            (do
            (JR/jreturn 0.0)))
        (if (or (JR/sequals @l_expression "gameTickTimeDelayHelper.startTime") (JR/sequals @l_expression "this.gameTickTimeDelayHelper.startTime"))
            (do
            (JR/jreturn (double (JR/c2i (JR/fget (JR/fget (JR/fget this :util) :globalsGameTickTimeDelayHelper) :startTime))))))
        (try (do
            (JR/jreturn (java.lang.Double/parseDouble @l_expression)))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.NumberFormatException) (do (vreset! l_notLiteral je)
            nil) :else (throw jt)))))
        (vreset! l_split (GDInstructionOperands/jm_operator_2 @l_expression "+-"))
        (if (< @l_split 0)
            (do
            (vreset! l_split (GDInstructionOperands/jm_operator_2 @l_expression "*/"))))
        (if (> @l_split 0)
            (do
            (vreset! l_left (JR/invoke this :jm_number_1 (JR/invoke @l_expression :jm_substring_2 0 @l_split)))
            (vreset! l_right (JR/invoke this :jm_number_1 (JR/invoke @l_expression :jm_substring_1 (unchecked-int (unchecked-add @l_split 1)))))
            (let [jswitch (JR/char-at @l_expression @l_split)]
                (cond
                (or (JR/case-eq jswitch \+)) (do
                    (JR/jreturn (JR/add @l_left @l_right)))
                (or (JR/case-eq jswitch \-)) (do
                    (JR/jreturn (- @l_left @l_right)))
                (or (JR/case-eq jswitch \*)) (do
                    (JR/jreturn (* @l_left @l_right)))
                :else (do
                    (JR/jreturn (/ (double @l_left) @l_right)))))))
        (if (JR/invoke @l_expression :jm_startsWith_1 "-")
            (do
            (JR/jreturn (- (JR/invoke this :jm_number_1 (JR/invoke @l_expression :jm_substring_1 1))))))
        (vreset! l_open (JR/invoke @l_expression :jm_indexOf_1 \())
        (if (and (>= @l_open 0) (JR/invoke @l_expression :jm_endsWith_1 ")"))
            (do
            (vreset! l_function (JR/invoke @l_expression :jm_substring_2 0 @l_open))
            (vreset! l_arg (JR/invoke @l_expression :jm_substring_2 (unchecked-int (unchecked-add @l_open 1)) (unchecked-int (unchecked-subtract (JR/slength @l_expression) 1))))
            (if (JR/invoke @l_function :jm_contains_1 ".Swipe::")
                (do
                (JR/jreturn (JR/invoke (JR/fget (JR/fget this :state) :objectSwipe) :jm_measure_1 @l_function))))
            (if (JR/invoke @l_function :jm_startsWith_1 "SwipeGesture::")
                (do
                (JR/jreturn (JR/invoke (JR/fget (JR/fget this :state) :swipe) :jm_value_2 @l_function (JR/invoke (JR/fget this :state) :jm_sceneTime_0)))))
            (let [jswitch @l_function jstart (cond (or (JR/case-eq jswitch "Gamepads::GamepadCount")) 0 (or (JR/case-eq jswitch "Gamepads::this.gdUtil.GamepadCount")) 1 (or (JR/case-eq jswitch "SpriteMultitouchJoystick::StickAngle")) 2 (or (JR/case-eq jswitch "SpriteMultitouchJoystick::this.gdUtil.StickAngle")) 3 (or (JR/case-eq jswitch "SpriteMultitouchJoystick::StickForce")) 4 (or (JR/case-eq jswitch "SpriteMultitouchJoystick::this.gdUtil.StickForce")) 5 (or (JR/case-eq jswitch "Gamepads::StickAngle")) 6 (or (JR/case-eq jswitch "Gamepads::this.gdUtil.StickAngle")) 7 (or (JR/case-eq jswitch "Gamepads::StickForce")) 8 (or (JR/case-eq jswitch "Gamepads::this.gdUtil.StickForce")) 9 (or (JR/case-eq jswitch "Gamepads::LastButtonID")) 10 (or (JR/case-eq jswitch "Gamepads::this.gdUtil.LastButtonID")) 11 (or (JR/case-eq jswitch "Gamepads::AxisValue")) 12 (or (JR/case-eq jswitch "Gamepads::this.gdUtil.AxisValue")) 13 (or (JR/case-eq jswitch "SettingsDialog::NumberValue")) 14 (or (JR/case-eq jswitch "SettingsDialog::this.gdUtil.NumberValue")) 15 (or (JR/case-eq jswitch "StrFind")) 16 (or (JR/case-eq jswitch "StrLength")) 17 (or (JR/case-eq jswitch "DistanceBetweenPositions")) 18 (or (JR/case-eq jswitch "DeviceSensors::OrientationAlpha")) 19 (or (JR/case-eq jswitch "DeviceSensors::this.gdUtil.OrientationAlpha")) 20 (or (JR/case-eq jswitch "DeviceSensors::OrientationBeta")) 21 (or (JR/case-eq jswitch "DeviceSensors::this.gdUtil.OrientationBeta")) 22 (or (JR/case-eq jswitch "DeviceSensors::OrientationGamma")) 23 (or (JR/case-eq jswitch "DeviceSensors::this.gdUtil.OrientationGamma")) 24 (or (JR/case-eq jswitch "SaveState::TimeSinceLastSave")) 25 (or (JR/case-eq jswitch "SaveState::this.gdUtil.TimeSinceLastSave")) 26 (or (JR/case-eq jswitch "SaveState::TimeSinceLastLoad")) 27 (or (JR/case-eq jswitch "SaveState::this.gdUtil.TimeSinceLastLoad")) 28 (or (JR/case-eq jswitch "ToRad")) 29 (or (JR/case-eq jswitch "ToDeg")) 30 (or (JR/case-eq jswitch "cos")) 31 (or (JR/case-eq jswitch "sign")) 32 (or (JR/case-eq jswitch "sin")) 33 (or (JR/case-eq jswitch "atan2")) 34 (or (JR/case-eq jswitch "AngleBetweenPositions")) 35 (or (JR/case-eq jswitch "FindCenterOfObjects::CenterOfObjectsX")) 36 (or (JR/case-eq jswitch "FindCenterOfObjects::this.gdUtil.CenterOfObjectsX")) 37 (or (JR/case-eq jswitch "FindCenterOfObjects::CenterOfObjectsY")) 38 (or (JR/case-eq jswitch "FindCenterOfObjects::this.gdUtil.CenterOfObjectsY")) 39 (or (JR/case-eq jswitch "DungeonGenerator::RoomID")) 40 (or (JR/case-eq jswitch "DungeonGenerator::this.gdUtil.RoomID")) 41 (or (JR/case-eq jswitch "DungeonGenerator::NeighborCount")) 42 (or (JR/case-eq jswitch "DungeonGenerator::this.gdUtil.NeighborCount")) 43 (or (JR/case-eq jswitch "MinesweeperFunctions::NeighborCount")) 44 (or (JR/case-eq jswitch "MinesweeperFunctions::this.gdUtil.NeighborCount")) 45 (or (JR/case-eq jswitch "Count")) 46 (or (JR/case-eq jswitch "")) 47 (or (JR/case-eq jswitch "Variable")) 48 (or (JR/case-eq jswitch "VariableNumber")) 49 (or (JR/case-eq jswitch "GlobalVariable")) 50 (or (JR/case-eq jswitch "GetArgumentAsNumber")) 51 (or (JR/case-eq jswitch "SceneWindowWidth")) 52 (or (JR/case-eq jswitch "CameraWidth")) 53 (or (JR/case-eq jswitch "ScreenHeight")) 54 (or (JR/case-eq jswitch "SceneWindowHeight")) 55 (or (JR/case-eq jswitch "CameraHeight")) 56 (or (JR/case-eq jswitch "MouseX")) 57 (or (JR/case-eq jswitch "CursorX")) 58 (or (JR/case-eq jswitch "MouseY")) 59 (or (JR/case-eq jswitch "CursorY")) 60 (or (JR/case-eq jswitch "min")) 61 (or (JR/case-eq jswitch "max")) 62 (or (JR/case-eq jswitch "lerp")) 63 (or (JR/case-eq jswitch "clamp")) 64 (or (JR/case-eq jswitch "PinchGesture::CurrentCenterX")) 65 (or (JR/case-eq jswitch "PinchGesture::this.gdUtil.CurrentCenterX")) 66 (or (JR/case-eq jswitch "PinchGesture::CurrentCenterY")) 67 (or (JR/case-eq jswitch "PinchGesture::this.gdUtil.CurrentCenterY")) 68 (or (JR/case-eq jswitch "StartedTouchOrMouseCount")) 69 (or (JR/case-eq jswitch "StartedTouchCount")) 70 (or (JR/case-eq jswitch "StartedTouchOrMouseId")) 71 (or (JR/case-eq jswitch "StartedTouchId")) 72 (or (JR/case-eq jswitch "TouchX")) 73 (or (JR/case-eq jswitch "TouchY")) 74 (or (JR/case-eq jswitch "ToNumber")) 75 (or (JR/case-eq jswitch "sqrt")) 76 (or (JR/case-eq jswitch "mod")) 77 (or (JR/case-eq jswitch "pow")) 78 (or (JR/case-eq jswitch "floor")) 79 (or (JR/case-eq jswitch "ReadPixels::this.gdUtil.ReadPixelRed")) 80 (or (JR/case-eq jswitch "ReadPixels::this.gdUtil.ReadPixelGreen")) 81 (or (JR/case-eq jswitch "ReadPixels::this.gdUtil.ReadPixelBlue")) 82 (or (JR/case-eq jswitch "ReadPixels::this.gdUtil.ReadPixelAlpha")) 83 (or (JR/case-eq jswitch "ReadPixels::ReadPixelRed")) 84 (or (JR/case-eq jswitch "ReadPixels::ReadPixelGreen")) 85 (or (JR/case-eq jswitch "ReadPixels::ReadPixelBlue")) 86 (or (JR/case-eq jswitch "ReadPixels::ReadPixelAlpha")) 87 (or (JR/case-eq jswitch "roundTo")) 88 (or (JR/case-eq jswitch "round")) 89 (or (JR/case-eq jswitch "ceil")) 90 (or (JR/case-eq jswitch "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsX")) 91 (or (JR/case-eq jswitch "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsY")) 92 (or (JR/case-eq jswitch "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsX")) 93 (or (JR/case-eq jswitch "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsY")) 94 (or (JR/case-eq jswitch "PlayingCard::Value")) 95 (or (JR/case-eq jswitch "PlayingCard::this.gdUtil.Value")) 96 (or (JR/case-eq jswitch "PlayingCard::SuiteId")) 97 (or (JR/case-eq jswitch "PlayingCard::this.gdUtil.SuiteId")) 98 (or (JR/case-eq jswitch "PlayingCard::Count")) 99 (or (JR/case-eq jswitch "PlayingCard::this.gdUtil.Count")) 100 (or (JR/case-eq jswitch "RectangleMovement::DistanceToClosestEdge")) 101 (or (JR/case-eq jswitch "RectangleMovement::this.gdUtil.DistanceToClosestEdge")) 102 (or (JR/case-eq jswitch "PlayingCard::MaxValue")) 103 (or (JR/case-eq jswitch "PlayingCard::this.gdUtil.MaxValue")) 104 (or (JR/case-eq jswitch "CurvedMovement::PathEndX")) 105 (or (JR/case-eq jswitch "CurvedMovement::PathEndY")) 106 (or (JR/case-eq jswitch "CurvedMovement::this.gdUtil.PathEndX")) 107 (or (JR/case-eq jswitch "CurvedMovement::this.gdUtil.PathEndY")) 108 (or (JR/case-eq jswitch "XFromAngleAndDistance")) 109 (or (JR/case-eq jswitch "YFromAngleAndDistance")) 110 (or (JR/case-eq jswitch "Choose::RandomNumber")) 111 (or (JR/case-eq jswitch "Choose::this.gdUtil.RandomNumber")) 112 (or (JR/case-eq jswitch "RandomWithStep")) 113 (or (JR/case-eq jswitch "Noise::Seed")) 114 (or (JR/case-eq jswitch "Noise::this.gdUtil.Seed")) 115 (or (JR/case-eq jswitch "Noise::Simplex2")) 116 (or (JR/case-eq jswitch "Noise::this.gdUtil.Simplex2")) 117 (or (JR/case-eq jswitch "Noise::Noise2d")) 118 (or (JR/case-eq jswitch "Noise::this.gdUtil.Noise2d")) 119 (or (JR/case-eq jswitch "ExtendedMath::Map")) 120 (or (JR/case-eq jswitch "ExtendedMath::this.gdUtil.Map")) 121 (or (JR/case-eq jswitch "RandomFloat")) 122 (or (JR/case-eq jswitch "RandomFloatInRange")) 123 (or (JR/case-eq jswitch "RandomInRange")) 124 (or (JR/case-eq jswitch "Random")) 125 (or (JR/case-eq jswitch "DialogueTree::OptionsCount")) 126 (or (JR/case-eq jswitch "DialogueTree::this.gdUtil.OptionsCount")) 127 (or (JR/case-eq jswitch "AngleDifference")) 128 (or (JR/case-eq jswitch "exp")) 129 (or (JR/case-eq jswitch "abs")) 130 (or (JR/case-eq jswitch "MousePointerLock::MovementX")) 131 (or (JR/case-eq jswitch "MousePointerLock::this.gdUtil.MovementX")) 132 (or (JR/case-eq jswitch "MousePointerLock::MovementY")) 133 (or (JR/case-eq jswitch "MousePointerLock::this.gdUtil.MovementY")) 134 (or (JR/case-eq jswitch "MousePointerLock::TouchSpeedFactor")) 135 (or (JR/case-eq jswitch "MousePointerLock::this.gdUtil.TouchSpeedFactor")) 136 (or (JR/case-eq jswitch "MousePointerLock::TouchX")) 137 (or (JR/case-eq jswitch "MousePointerLock::this.gdUtil.TouchX")) 138 (or (JR/case-eq jswitch "MousePointerLock::TouchY")) 139 (or (JR/case-eq jswitch "MousePointerLock::this.gdUtil.TouchY")) 140 (or (JR/case-eq jswitch "WithThreeJS::this.gdUtil.CameraAngle")) 141 (or (JR/case-eq jswitch "TimerElapsedTime")) 142 (or (JR/case-eq jswitch "Raycaster3D::IntersectionX")) 143 (or (JR/case-eq jswitch "Raycaster3D::this.gdUtil.IntersectionX")) 144 (or (JR/case-eq jswitch "Raycaster3D::IntersectionY")) 145 (or (JR/case-eq jswitch "Raycaster3D::this.gdUtil.IntersectionY")) 146 (or (JR/case-eq jswitch "ColorConversion::Hue")) 147 (or (JR/case-eq jswitch "ColorConversion::this.gdUtil.Hue")) 148 (or (JR/case-eq jswitch "ColorConversion::Saturation")) 149 (or (JR/case-eq jswitch "ColorConversion::this.gdUtil.Saturation")) 150 (or (JR/case-eq jswitch "ColorConversion::Lightness")) 151 (or (JR/case-eq jswitch "ColorConversion::this.gdUtil.Lightness")) 152 (or (JR/case-eq jswitch "LinkTools::CostSum")) 153 (or (JR/case-eq jswitch "LinkTools::this.gdUtil.CostSum")) 154 (or (JR/case-eq jswitch "FPS::FPS")) 155 (or (JR/case-eq jswitch "FPS::PreciseFPS")) 156 (or (JR/case-eq jswitch "TimeDelta")) 157 (or (JR/case-eq jswitch "SoundChannelVolume")) 158 (or (JR/case-eq jswitch "MusicChannelVolume")) 159 (or (JR/case-eq jswitch "MusicChannelPlayingOffset")) 160 (or (JR/case-eq jswitch "TimeFromStart")) 161 (or (JR/case-eq jswitch "TimeScale")) 162 (or (JR/case-eq jswitch "LayerTimeScale")) 163 (or (JR/case-eq jswitch "Time")) 164 (or (JR/case-eq jswitch "CameraZoom")) 165 (or (JR/case-eq jswitch "CameraX")) 166 (or (JR/case-eq jswitch "CameraCenterX")) 167 (or (JR/case-eq jswitch "CameraY")) 168 (or (JR/case-eq jswitch "CameraCenterY")) 169 (or (JR/case-eq jswitch "CameraRotation")) 170 (or (JR/case-eq jswitch "VueRotation")) 171 (or (JR/case-eq jswitch "CameraAngle")) 172 (or (JR/case-eq jswitch "CameraBorderLeft")) 173 (or (JR/case-eq jswitch "CameraBorderTop")) 174 (or (JR/case-eq jswitch "CameraBorderRight")) 175 (or (JR/case-eq jswitch "CameraBorderBottom")) 176 (or (JR/case-eq jswitch "ArrayTools::IndexOf")) 177 (or (JR/case-eq jswitch "ArrayTools::this.gdUtil.IndexOf")) 178 (or (JR/case-eq jswitch "Inventory::Count")) 179 (or (JR/case-eq jswitch "Inventories::ItemCount")) 180 (or (JR/case-eq jswitch "Inventories::this.gdUtil.ItemCount")) 181 (or (JR/case-eq jswitch "Inventories::ItemCapacity")) 182 (or (JR/case-eq jswitch "Inventories::this.gdUtil.ItemCapacity")) 183 (or (JR/case-eq jswitch "SceneInstancesCount")) 184 (or (JR/case-eq jswitch "PickedInstancesCount")) 185 (or (JR/case-eq jswitch "VariableChildCount")) 186 (or (JR/case-eq jswitch "GlobalVariableChildCount")) 187 :else 188)]
                (JR/catching JR/break-signal (do
                (when (<= jstart 1) (do
                    (JR/jreturn (double (JR/c2i (JR/invoke (JR/fget this :state) :jm_gamepadCount_0))))))
                (when (<= jstart 5) (do
                    (do
                        (vreset! l_separator (GDInstructionOperands/jm_operator_2 @l_arg ","))
                        (if (< @l_separator 0)
                            (do
                            (JR/jreturn 0.0)))
                        (JR/jreturn (JR/invoke (JR/fget this :state) :jm_touchStick_3 (JR/d2i (JR/invoke this :jm_number_1 (JR/invoke @l_arg :jm_substring_2 0 @l_separator))) (JR/invoke this :jm_text_1 (JR/invoke @l_arg :jm_substring_1 (unchecked-int (unchecked-add @l_separator 1)))) (JR/invoke @l_function :jm_endsWith_1 "StickAngle"))))))
                (when (<= jstart 9) (do
                    (do
                        (vreset! l_stickComma (GDInstructionOperands/jm_operator_2 @l_arg ","))
                        (JR/jreturn (JR/invoke (JR/fget this :state) :jm_stick_3 (JR/d2i (JR/invoke this :jm_number_1 (JR/invoke @l_arg :jm_substring_2 0 @l_stickComma))) (JR/invoke this :jm_text_1 (JR/invoke @l_arg :jm_substring_1 (unchecked-int (unchecked-add @l_stickComma 1)))) (JR/invoke @l_function :jm_endsWith_1 "StickAngle"))))))
                (when (<= jstart 11) (do
                    (JR/jreturn (double (JR/c2i (JR/invoke (JR/fget this :state) :jm_lastButtonId_1 (JR/d2i (JR/invoke this :jm_number_1 @l_arg))))))))
                (when (<= jstart 13) (do
                    (do
                        (vreset! l_lastComma (GDInstructionOperands/jm_operator_2 @l_arg ","))
                        (vreset! l_firstComma (GDInstructionOperands/jm_operator_2 (JR/invoke @l_arg :jm_substring_2 0 @l_lastComma) ","))
                        (JR/jreturn (double (JR/c2i (JR/invoke (JR/fget this :state) :jm_axisValue_3 (JR/d2i (JR/invoke this :jm_number_1 (JR/invoke @l_arg :jm_substring_2 0 @l_firstComma))) (JR/invoke this :jm_text_1 (JR/invoke @l_arg :jm_substring_2 (unchecked-int (unchecked-add @l_firstComma 1)) @l_lastComma)) (JR/invoke this :jm_text_1 (JR/invoke @l_arg :jm_substring_1 (unchecked-int (unchecked-add @l_lastComma 1)))))))))))
                (when (<= jstart 15) (do
                    (JR/jreturn (JR/invoke (JR/fget (JR/fget this :state) :dialogs) :jm_number_1 (JR/invoke this :jm_text_1 @l_arg)))))
                (when (<= jstart 16) (do
                    (do
                        (vreset! l_separator (GDInstructionOperands/jm_operator_2 @l_arg ","))
                        (if (< @l_separator 0)
                            (do
                            (JR/jreturn (double (JR/c2i (unchecked-int (unchecked-negate (JR/c2i 1))))))))
                        (vreset! l_searched (JR/invoke this :jm_text_1 (JR/invoke @l_arg :jm_substring_2 0 @l_separator)))
                        (JR/jreturn (double (JR/c2i (JR/invoke @l_searched :jm_indexOf_1 (JR/invoke this :jm_text_1 (JR/invoke @l_arg :jm_substring_1 (unchecked-int (unchecked-add @l_separator 1)))))))))))
                (when (<= jstart 17) (do
                    (JR/jreturn (double (JR/c2i (JR/slength (JR/invoke this :jm_text_1 @l_arg)))))))
                (when (<= jstart 18) (do
                    (JR/jreturn (GDInstructionOperands/jm_betweenPositions_2 this @l_arg true))))
                (when (<= jstart 20) (do
                    (JR/jreturn (JR/invoke (JR/fget this :state) :jm_orientationAlpha_0))))
                (when (<= jstart 22) (do
                    (JR/jreturn (JR/invoke (JR/fget this :state) :jm_orientationBeta_0))))
                (when (<= jstart 24) (do
                    (JR/jreturn (JR/invoke (JR/fget this :state) :jm_orientationGamma_0))))
                (when (<= jstart 26) (do
                    (JR/jreturn (JR/invoke (JR/fget (JR/fget this :state) :saves) :jm_elapsed_2 true (JR/invoke (JR/fget this :state) :jm_sceneTime_0)))))
                (when (<= jstart 28) (do
                    (JR/jreturn (JR/invoke (JR/fget (JR/fget this :state) :saves) :jm_elapsed_2 false (JR/invoke (JR/fget this :state) :jm_sceneTime_0)))))
                (when (<= jstart 29) (do
                    (JR/jreturn (java.lang.Math/toRadians (double (JR/invoke this :jm_number_1 @l_arg))))))
                (when (<= jstart 30) (do
                    (JR/jreturn (java.lang.Math/toDegrees (double (JR/invoke this :jm_number_1 @l_arg))))))
                (when (<= jstart 31) (do
                    (JR/jreturn (java.lang.Math/cos (double (JR/invoke this :jm_number_1 @l_arg))))))
                (when (<= jstart 32) (do
                    (JR/jreturn (java.lang.Math/signum (double (JR/invoke this :jm_number_1 @l_arg))))))
                (when (<= jstart 33) (do
                    (JR/jreturn (java.lang.Math/sin (double (JR/invoke this :jm_number_1 @l_arg))))))
                (when (<= jstart 34) (do
                    (vreset! l_axes (GDInstructionOperands/jm_operator_2 @l_arg ","))
                    (JR/jreturn (java.lang.Math/atan2 (double (JR/invoke this :jm_number_1 (JR/invoke @l_arg :jm_substring_2 0 @l_axes))) (double (JR/invoke this :jm_number_1 (JR/invoke @l_arg :jm_substring_1 (unchecked-int (unchecked-add @l_axes 1)))))))))
                (when (<= jstart 35) (do
                    (JR/jreturn (GDInstructionOperands/jm_betweenPositions_2 this @l_arg false))))
                (when (<= jstart 39) (do
                    (do
                        (JR/invoke this :jm_collect_2 (GDInstructionOperands/jm_path_1 @l_arg) (JR/fget this :other))
                        (vreset! l_horizontal (JR/invoke @l_function :jm_endsWith_1 "X"))
                        (vreset! l_min java.lang.Integer/MAX_VALUE)
                        (vreset! l_max java.lang.Integer/MIN_VALUE)
                        (let [jfe_N146183 (JR/invoke (JR/fget this :other) :jm_iterator_0)]
                            (JR/jwhile false false (JR/invoke jfe_N146183 :jm_hasNext_0) (vreset! l_item (JR/invoke jfe_N146183 :jm_next_0))
                            (if (not (JR/invoke @l_item :jm_isDestroyed_0))
                                (do
                                (vreset! l_min (min @l_min (if @l_horizontal (JR/invoke @l_item :jm_getXP_0) (JR/invoke @l_item :jm_getYP_0))))
                                (vreset! l_max (max @l_max (if @l_horizontal (JR/invoke @l_item :jm_getX2_0) (JR/invoke @l_item :jm_getY2_0))))))))
                        (if (< @l_max @l_min)
                            (do
                            (JR/jreturn (double (JR/c2i (if @l_horizontal (unchecked-int (unchecked-add (JR/invoke (JR/fget this :state) :jm_cameraLeft_1 "") (JR/idiv (JR/invoke (JR/fget this :util) :jm_SceneWindowWidth_0) 2))) (unchecked-int (unchecked-add (JR/invoke (JR/fget this :state) :jm_cameraTop_1 "") (JR/idiv (JR/invoke (JR/fget this :util) :jm_SceneWindowHeight_0) 2)))))))))
                        (JR/jreturn (/ (double (JR/add (double (JR/c2i @l_max)) (double (JR/c2i @l_min)))) 2.0)))))
                (when (<= jstart 43) (do
                    (JR/invoke this :jm_collect_2 (GDInstructionOperands/jm_path_1 @l_arg) (JR/fget this :other))
                    (JR/jreturn (if (JR/invoke (JR/fget this :other) :jm_isEmpty_0) 0 (JR/invoke this :jm_numericVariable_2 (JR/fget (JR/invoke this :jm_sourceLayer_1 (JR/fget this :other)) :gdObject) (if (JR/invoke @l_function :jm_endsWith_1 "RoomID") "__DungeonGenerator.RoomID" "__DungeonGenerator.Neighbors"))))))
                (when (<= jstart 45) (do
                    (JR/invoke this :jm_collect_2 (GDInstructionOperands/jm_path_1 @l_arg) (JR/fget this :other))
                    (JR/jreturn (if (JR/invoke (JR/fget this :other) :jm_isEmpty_0) 0 (JR/invoke this :jm_numericVariable_2 (JR/fget (JR/invoke this :jm_sourceLayer_1 (JR/fget this :other)) :gdObject) (GDInstructionOperands/jstatic_GRID_NEIGHBORS))))))
                (when (<= jstart 46) (do
                    (JR/jreturn (double (JR/c2i (JR/invoke this :jm_countInstances_2 (GDInstructionOperands/jm_path_1 @l_arg) true))))))
                (when (<= jstart 49) (do
                    (if (or (or (or (JR/invoke @l_arg :jm_contains_1 "][") (JR/invoke @l_arg :jm_contains_1 "].")) (JR/invoke @l_arg :jm_contains_1 ".VariableString(")) (JR/invoke @l_arg :jm_contains_1 "[\""))
                        (do
                        (JR/jreturn (JR/invoke this :jm_numericVariable_2 (GDInstructionOperands/jm_scope_1 this @l_arg) (JR/invoke this :jm_structurePath_1 @l_arg)))))
                    (JR/jreturn (JR/invoke this :jm_number_1 @l_arg))))
                (when (<= jstart 50) (do
                    (JR/jreturn (JR/invoke this :jm_numericVariable_2 (JR/fget this :game) (GDInstructionOperands/jm_path_1 @l_arg)))))
                (when (<= jstart 51) (do
                    (do
                        (vreset! l_argument (JR/invoke (JR/to-string-of (JR/invoke (JR/fget this :arguments) :jm_getOrDefault_2 (GDInstructionOperands/jm_unquote_1 @l_arg) 0)) :jm_trim_0))
                        (JR/jreturn (if (JR/invoke @l_argument :jm_isEmpty_0) 0.0 (java.lang.Double/parseDouble @l_argument))))))
                (when (<= jstart 53) (do
                    (JR/jreturn (double (JR/c2i (JR/invoke (JR/fget this :util) :jm_SceneWindowWidth_0))))))
                (when (<= jstart 56) (do
                    (JR/jreturn (double (JR/c2i (JR/invoke (JR/fget this :util) :jm_SceneWindowHeight_0))))))
                (when (<= jstart 58) (do
                    (vreset! l_centerX (/ (double (double (JR/c2i (JR/invoke (JR/fget this :util) :jm_SceneWindowWidth_0)))) 2.0))
                    (vreset! l_mouseLayerX (GDInstructionOperands/jm_cameraLayer_1 this @l_arg))
                    (JR/jreturn (JR/add (JR/add (double (JR/c2i (JR/invoke (JR/fget this :state) :jm_projectedOrigin_2 @l_mouseLayerX true))) @l_centerX) (/ (double (- (double (JR/c2i (JR/invoke (JR/fget this :util) :jm_MouseX_0))) @l_centerX)) (JR/invoke (JR/fget this :state) :jm_cameraZoom_1 @l_mouseLayerX))))))
                (when (<= jstart 60) (do
                    (vreset! l_centerY (/ (double (double (JR/c2i (JR/invoke (JR/fget this :util) :jm_SceneWindowHeight_0)))) 2.0))
                    (vreset! l_mouseLayerY (GDInstructionOperands/jm_cameraLayer_1 this @l_arg))
                    (JR/jreturn (JR/add (JR/add (double (JR/c2i (JR/invoke (JR/fget this :state) :jm_projectedOrigin_2 @l_mouseLayerY false))) @l_centerY) (/ (double (- (double (JR/c2i (JR/invoke (JR/fget this :util) :jm_MouseY_0))) @l_centerY)) (JR/invoke (JR/fget this :state) :jm_cameraZoom_1 @l_mouseLayerY))))))
                (when (<= jstart 62) (do
                    (vreset! l_divider (GDInstructionOperands/jm_operator_2 @l_arg ","))
                    (vreset! l_lhs (JR/invoke this :jm_number_1 (JR/invoke @l_arg :jm_substring_2 0 @l_divider)))
                    (vreset! l_rhs (JR/invoke this :jm_number_1 (JR/invoke @l_arg :jm_substring_1 (unchecked-int (unchecked-add @l_divider 1)))))
                    (JR/jreturn (if (JR/sequals "min" @l_function) (min @l_lhs @l_rhs) (max @l_lhs @l_rhs)))))
                (when (<= jstart 63) (do
                    (vreset! l_weight (GDInstructionOperands/jm_operator_2 @l_arg ","))
                    (vreset! l_boundary (GDInstructionOperands/jm_operator_2 (JR/invoke @l_arg :jm_substring_2 0 @l_weight) ","))
                    (vreset! l_from (JR/invoke this :jm_number_1 (JR/invoke @l_arg :jm_substring_2 0 @l_boundary)))
                    (JR/jreturn (JR/add @l_from (* (- (JR/invoke this :jm_number_1 (JR/invoke @l_arg :jm_substring_2 (unchecked-int (unchecked-add @l_boundary 1)) @l_weight)) @l_from) (JR/invoke this :jm_number_1 (JR/invoke @l_arg :jm_substring_1 (unchecked-int (unchecked-add @l_weight 1)))))))))
                (when (<= jstart 64) (do
                    (vreset! l_last (GDInstructionOperands/jm_operator_2 @l_arg ","))
                    (vreset! l_first (GDInstructionOperands/jm_operator_2 (JR/invoke @l_arg :jm_substring_2 0 @l_last) ","))
                    (JR/jreturn (max (JR/invoke this :jm_number_1 (JR/invoke @l_arg :jm_substring_2 (unchecked-int (unchecked-add @l_first 1)) @l_last)) (min (JR/invoke this :jm_number_1 (JR/invoke @l_arg :jm_substring_1 (unchecked-int (unchecked-add @l_last 1)))) (JR/invoke this :jm_number_1 (JR/invoke @l_arg :jm_substring_2 0 @l_first)))))))
                (when (<= jstart 66) (do
                    (JR/jreturn (JR/invoke (JR/fget this :state) :jm_pinchCenter_2 true (JR/invoke this :jm_text_1 @l_arg)))))
                (when (<= jstart 68) (do
                    (JR/jreturn (JR/invoke (JR/fget this :state) :jm_pinchCenter_2 false (JR/invoke this :jm_text_1 @l_arg)))))
                (when (<= jstart 70) (do
                    (JR/jreturn (double (JR/c2i (JR/invoke (JR/fget this :state) :jm_startedTouches_0))))))
                (when (<= jstart 72) (do
                    (JR/jreturn (double (JR/c2i (JR/invoke (JR/fget this :state) :jm_startedId_1 (JR/d2i (JR/invoke this :jm_number_1 @l_arg))))))))
                (when (<= jstart 74) (do
                    (vreset! l_idExpression @l_arg)
                    (vreset! l_touchSeparator (GDInstructionOperands/jm_operator_2 @l_idExpression ","))
                    (JR/jwhile false false (>= @l_touchSeparator 0)
                        (vreset! l_idExpression (JR/invoke @l_idExpression :jm_substring_2 0 @l_touchSeparator))
                        (vreset! l_touchSeparator (GDInstructionOperands/jm_operator_2 @l_idExpression ",")))
                    (vreset! l_touchId (JR/d2i (JR/invoke this :jm_number_1 @l_idExpression)))
                    (JR/jreturn (double (JR/c2i (JR/invoke (JR/fget this :state) :jm_touchCoordinate_2 @l_touchId (JR/sequals "TouchX" @l_function)))))))
                (when (<= jstart 75) (do
                    (try (do
                        (JR/jreturn (java.lang.Double/parseDouble (JR/invoke this :jm_text_1 @l_arg))))
                        (catch Throwable jt (let [je (JR/caught jt)] (cond
                            (JR/instance-of je java.lang.NumberFormatException) (do (vreset! l_invalid je)
                        (JR/jreturn 0.0)) :else (throw jt)))))))
                (when (<= jstart 76) (do
                    (JR/jreturn (java.lang.Math/sqrt (double (JR/invoke this :jm_number_1 @l_arg))))))
                (when (<= jstart 77) (do
                    (vreset! l_moduloComma (GDInstructionOperands/jm_operator_2 @l_arg ","))
                    (vreset! l_divisor (JR/invoke this :jm_number_1 (JR/invoke @l_arg :jm_substring_1 (unchecked-int (unchecked-add @l_moduloComma 1)))))
                    (JR/jreturn (if (== @l_divisor 0.0) 0 (rem (JR/invoke this :jm_number_1 (JR/invoke @l_arg :jm_substring_2 0 @l_moduloComma)) @l_divisor)))))
                (when (<= jstart 78) (do
                    (vreset! l_powerComma (GDInstructionOperands/jm_operator_2 @l_arg ","))
                    (JR/jreturn (java.lang.Math/pow (double (JR/invoke this :jm_number_1 (JR/invoke @l_arg :jm_substring_2 0 @l_powerComma))) (double (JR/invoke this :jm_number_1 (JR/invoke @l_arg :jm_substring_1 (unchecked-int (unchecked-add @l_powerComma 1)))))))))
                (when (<= jstart 79) (do
                    (JR/jreturn (java.lang.Math/floor (double (JR/invoke this :jm_number_1 @l_arg))))))
                (when (<= jstart 87) (do
                    (vreset! l_pixelComma (GDInstructionOperands/jm_operator_2 @l_arg ","))
                    (vreset! l_px (JR/d2i (JR/invoke this :jm_number_1 (JR/invoke @l_arg :jm_substring_2 0 @l_pixelComma))))
                    (vreset! l_py (JR/d2i (JR/invoke this :jm_number_1 (JR/invoke @l_arg :jm_substring_1 (unchecked-int (unchecked-add @l_pixelComma 1))))))
                    (JR/jreturn (JR/invoke (JR/fget this :state) :jm_channel_3 @l_function @l_px @l_py))))
                (when (<= jstart 88) (do
                    (vreset! l_roundSeparator (GDInstructionOperands/jm_operator_2 @l_arg ","))
                    (vreset! l_precision (java.lang.Math/pow (double 10) (double (JR/invoke this :jm_number_1 (JR/invoke @l_arg :jm_substring_1 (unchecked-int (unchecked-add @l_roundSeparator 1)))))))
                    (JR/jreturn (/ (double (java.lang.Math/floor (double (JR/add (* (JR/invoke this :jm_number_1 (JR/invoke @l_arg :jm_substring_2 0 @l_roundSeparator)) @l_precision) 0.5)))) @l_precision))))
                (when (<= jstart 89) (do
                    (JR/jreturn (java.lang.Math/floor (double (JR/add (JR/invoke this :jm_number_1 @l_arg) 0.5))))))
                (when (<= jstart 90) (do
                    (JR/jreturn (java.lang.Math/ceil (double (JR/invoke this :jm_number_1 @l_arg))))))
                (when (<= jstart 94) (do
                    (JR/jreturn (GDInstructionOperands/jm_groupCenter_2 this @l_arg (JR/invoke @l_function :jm_endsWith_1 "X")))))
                (when (<= jstart 98) (do
                    (JR/jreturn (GDInstructionOperands/jm_cardNumber_2 (JR/invoke this :jm_number_1 @l_arg) (JR/invoke (JR/invoke @l_function :jm_substring_1 (unchecked-int (unchecked-add (JR/invoke @l_function :jm_lastIndexOf_1 "::") 2))) :jm_replace_2 "this.gdUtil." "")))))
                (when (<= jstart 100) (do
                    (JR/jreturn (double (JR/c2i (unchecked-int (unchecked-multiply (GDInstructionOperands/jstatic_RANKS_PER_SUIT) (GDInstructionOperands/jstatic_SUITS))))))))
                (when (<= jstart 102) (do
                    (do
                        (vreset! l_edgeSeparator (GDInstructionOperands/jm_operator_2 @l_arg ","))
                        (if (< @l_edgeSeparator 0)
                            (do
                            (JR/jreturn 0.0)))
                        (GDInstructionOperands/jm_rectangleObjects_1 this (JR/invoke (JR/invoke @l_arg :jm_substring_2 0 @l_edgeSeparator) :jm_trim_0))
                        (if (JR/invoke (JR/fget this :other) :jm_isEmpty_0)
                            (do
                            (JR/jreturn 0.0)))
                        (vreset! l_center (JR/invoke this :jm_sourceLayer_1 (JR/fget this :other)))
                        (GDInstructionOperands/jm_rectangleObjects_1 this (JR/invoke (JR/invoke @l_arg :jm_substring_1 (unchecked-int (unchecked-add @l_edgeSeparator 1))) :jm_trim_0))
                        (if (JR/invoke (JR/fget this :other) :jm_isEmpty_0)
                            (do
                            (JR/jreturn 0.0)))
                        (JR/jreturn (GDInstructionOperands/jm_distanceToClosestEdge_2 @l_center (JR/invoke this :jm_sourceLayer_1 (JR/fget this :other)))))))
                (when (<= jstart 104) (do
                    (JR/jreturn (double (JR/c2i (unchecked-int (unchecked-subtract (GDInstructionOperands/jstatic_RANKS_PER_SUIT) 1)))))))
                (when (<= jstart 108) (do
                    (JR/jreturn (JR/invoke (JR/fget (JR/fget this :state) :curves) :jm_endpoint_2 (JR/invoke this :jm_text_1 @l_arg) (JR/invoke @l_function :jm_endsWith_1 "X")))))
                (when (<= jstart 110) (do
                    (do
                        (vreset! l_splitAt (GDInstructionOperands/jm_operator_2 @l_arg ","))
                        (if (< @l_splitAt 0)
                            (do
                            (JR/jthrow (JR/jvm-new java.lang.IllegalArgumentException "Expected angle and distance"))))
                        (vreset! l_radians (java.lang.Math/toRadians (double (JR/invoke this :jm_number_1 (JR/invoke @l_arg :jm_substring_2 0 @l_splitAt)))))
                        (vreset! l_distance (JR/invoke this :jm_number_1 (JR/invoke @l_arg :jm_substring_1 (unchecked-int (unchecked-add @l_splitAt 1)))))
                        (JR/jreturn (* @l_distance (if (JR/invoke @l_function :jm_startsWith_1 "X") (java.lang.Math/cos (double @l_radians)) (java.lang.Math/sin (double @l_radians))))))))
                (when (<= jstart 112) (do
                    (JR/jreturn (GDInstructionOperands/jm_parseChoice_1 (GDInstructionOperands/jm_choose_1 this @l_arg)))))
                (when (<= jstart 113) (do
                    (vreset! l_stepSeparator (GDInstructionOperands/jm_operator_2 @l_arg ","))
                    (vreset! l_limitSeparator (GDInstructionOperands/jm_operator_2 (JR/invoke @l_arg :jm_substring_2 0 @l_stepSeparator) ","))
                    (JR/jreturn (JR/invoke (JR/fget this :util) :jm_RandomWithStep_3 (JR/d2i (JR/invoke this :jm_number_1 (JR/invoke @l_arg :jm_substring_2 0 @l_limitSeparator))) (JR/d2i (JR/invoke this :jm_number_1 (JR/invoke @l_arg :jm_substring_2 (unchecked-int (unchecked-add @l_limitSeparator 1)) @l_stepSeparator))) (JR/d2i (JR/invoke this :jm_number_1 (JR/invoke @l_arg :jm_substring_1 (unchecked-int (unchecked-add @l_stepSeparator 1)))))))))
                (when (<= jstart 115) (do
                    (JR/jreturn (double (JR/c2i (JR/invoke (JR/fget (JR/fget this :state) :noise) :jm_seed_0))))))
                (when (<= jstart 117) (do
                    (do
                        (vreset! l_noiseSeparator (GDInstructionOperands/jm_operator_2 @l_arg ","))
                        (JR/jreturn (JR/invoke (JR/fget this :state) :jm_noise2d_3 "" (JR/invoke this :jm_number_1 (JR/invoke @l_arg :jm_substring_2 0 @l_noiseSeparator)) (JR/invoke this :jm_number_1 (JR/invoke @l_arg :jm_substring_1 (unchecked-int (unchecked-add @l_noiseSeparator 1)))))))))
                (when (<= jstart 119) (do
                    (do
                        (vreset! l_noiseSecondComma (GDInstructionOperands/jm_operator_2 @l_arg ","))
                        (vreset! l_noiseFirstComma (GDInstructionOperands/jm_operator_2 (JR/invoke @l_arg :jm_substring_2 0 @l_noiseSecondComma) ","))
                        (vreset! l_generator (JR/invoke this :jm_text_1 (JR/invoke @l_arg :jm_substring_2 0 @l_noiseFirstComma)))
                        (JR/jreturn (JR/invoke (JR/fget this :state) :jm_noise2d_3 @l_generator (JR/invoke this :jm_number_1 (JR/invoke @l_arg :jm_substring_2 (unchecked-int (unchecked-add @l_noiseFirstComma 1)) @l_noiseSecondComma)) (JR/invoke this :jm_number_1 (JR/invoke @l_arg :jm_substring_1 (unchecked-int (unchecked-add @l_noiseSecondComma 1)))))))))
                (when (<= jstart 121) (do
                    (do
                        (vreset! l_numbers (JR/anew "DOUBLE" 1 5))
                        (vreset! l_end (JR/slength @l_arg))
                        (do (vreset! l_index 4)
                            (JR/jfor false false (>= @l_index 0) (do (JR/vinc l_index -1 :int false))
                            (vreset! l_start (GDInstructionOperands/jm_operator_2 (JR/invoke @l_arg :jm_substring_2 0 @l_end) ","))
                            (JR/aset* @l_numbers @l_index (JR/invoke this :jm_number_1 (JR/invoke @l_arg :jm_substring_2 (unchecked-int (unchecked-add @l_start 1)) @l_end)))
                            (vreset! l_end @l_start)))
                        (if (== (JR/aget* @l_numbers 2) (JR/aget* @l_numbers 1))
                            (do
                            (JR/jreturn (JR/aget* @l_numbers 3))))
                        (JR/jreturn (JR/add (JR/aget* @l_numbers 3) (/ (double (* (- (JR/aget* @l_numbers 0) (JR/aget* @l_numbers 1)) (- (JR/aget* @l_numbers 4) (JR/aget* @l_numbers 3)))) (- (JR/aget* @l_numbers 2) (JR/aget* @l_numbers 1))))))))
                (when (<= jstart 122) (do
                    (JR/jreturn (double (JR/c2i (JR/invoke (JR/fget this :util) :jm_RandomFloat_1 (JR/invoke this :jm_number_1 @l_arg)))))))
                (when (<= jstart 123) (do
                    (vreset! l_floatComma (GDInstructionOperands/jm_operator_2 @l_arg ","))
                    (JR/jreturn (double (JR/c2i (JR/invoke (JR/fget this :util) :jm_RandomFloatInRange_2 (JR/invoke this :jm_number_1 (JR/invoke @l_arg :jm_substring_2 0 @l_floatComma)) (JR/invoke this :jm_number_1 (JR/invoke @l_arg :jm_substring_1 (unchecked-int (unchecked-add @l_floatComma 1))))))))))
                (when (<= jstart 124) (do
                    (vreset! l_comma (GDInstructionOperands/jm_operator_2 @l_arg ","))
                    (JR/jreturn (double (JR/c2i (JR/invoke (JR/fget this :util) :jm_RandomInRange_2 (JR/d2i (JR/invoke this :jm_number_1 (JR/invoke @l_arg :jm_substring_2 0 @l_comma))) (JR/d2i (JR/invoke this :jm_number_1 (JR/invoke @l_arg :jm_substring_1 (unchecked-int (unchecked-add @l_comma 1)))))))))))
                (when (<= jstart 125) (do
                    (JR/jreturn (JR/invoke (JR/fget this :util) :jm_Random_1 (JR/d2i (JR/invoke this :jm_number_1 @l_arg))))))
                (when (<= jstart 127) (do
                    (JR/jreturn (double (JR/c2i (JR/invoke (JR/fget (JR/fget this :state) :dialogue) :jm_optionCount_0))))))
                (when (<= jstart 128) (do
                    (vreset! l_angleSeparator (GDInstructionOperands/jm_operator_2 @l_arg ","))
                    (JR/jreturn (java.lang.Math/IEEEremainder (double (- (JR/invoke this :jm_number_1 (JR/invoke @l_arg :jm_substring_2 0 @l_angleSeparator)) (JR/invoke this :jm_number_1 (JR/invoke @l_arg :jm_substring_1 (unchecked-int (unchecked-add @l_angleSeparator 1)))))) (double 360.0)))))
                (when (<= jstart 129) (do
                    (JR/jreturn (java.lang.Math/exp (double (JR/invoke this :jm_number_1 @l_arg))))))
                (when (<= jstart 130) (do
                    (JR/jreturn (abs (JR/invoke this :jm_number_1 @l_arg)))))
                (when (<= jstart 134) (do
                    (JR/invoke (JR/fget (JR/fget this :state) :relativePointer) :jm_hover_2 (JR/invoke (JR/fget this :util) :jm_MouseX_0) (JR/invoke (JR/fget this :util) :jm_MouseY_0))
                    (JR/jreturn (if (JR/invoke @l_function :jm_endsWith_1 "MovementX") (JR/fget (JR/fget (JR/fget this :state) :relativePointer) :dx) (JR/fget (JR/fget (JR/fget this :state) :relativePointer) :dy)))))
                (when (<= jstart 136) (do
                    (JR/jreturn (JR/fget (JR/fget (JR/fget this :state) :relativePointer) :touchSpeed))))
                (when (<= jstart 140) (do
                    (JR/jreturn (double (JR/c2i (JR/invoke (JR/fget this :state) :jm_touchCoordinate_2 (JR/d2i (JR/invoke this :jm_number_1 @l_arg)) (JR/invoke @l_function :jm_endsWith_1 "TouchX")))))))
                (when (<= jstart 141) (do
                    (vreset! l_axis (JR/invoke this :jm_text_1 @l_arg))
                    (if (JR/sequals "X" @l_axis)
                        (do
                        (JR/jreturn (- (java.lang.Math/IEEEremainder (double (JR/fget (JR/fget this :state) :cameraPitch)) (double 360))))))
                    (if (JR/sequals "Y" @l_axis)
                        (do
                        (JR/jreturn (java.lang.Math/IEEEremainder (double (JR/fget (JR/fget this :state) :cameraYaw)) (double 360)))))
                    (JR/jthrow (JR/jvm-new java.lang.UnsupportedOperationException (str (JR/s "Camera axis ") (JR/s @l_axis))))))
                (when (<= jstart 142) (do
                    (JR/jreturn (JR/invoke (JR/fget this :state) :jm_timerSeconds_1 (JR/invoke this :jm_text_1 @l_arg)))))
                (when (<= jstart 144) (do
                    (JR/jreturn (JR/fget (JR/fget this :state) :intersectionX))))
                (when (<= jstart 146) (do
                    (JR/jreturn (JR/fget (JR/fget this :state) :intersectionY))))
                (when (<= jstart 148) (do
                    (JR/jreturn (* (JR/fget (GDRecolorizer_Hsl/jnew_1 (JR/scall 'GDInstruction :jm_tintColor_1 (JR/invoke this :jm_text_1 @l_arg))) :hue) 360.0))))
                (when (<= jstart 150) (do
                    (JR/jreturn (* (JR/fget (GDRecolorizer_Hsl/jnew_1 (JR/scall 'GDInstruction :jm_tintColor_1 (JR/invoke this :jm_text_1 @l_arg))) :saturation) 100.0))))
                (when (<= jstart 152) (do
                    (JR/jreturn (* (JR/fget (GDRecolorizer_Hsl/jnew_1 (JR/scall 'GDInstruction :jm_tintColor_1 (JR/invoke this :jm_text_1 @l_arg))) :lightness) 100.0))))
                (when (<= jstart 154) (do
                    (JR/invoke this :jm_collect_2 (JR/invoke @l_arg :jm_trim_0) (JR/fget this :other))
                    (if (JR/invoke (JR/fget this :other) :jm_isEmpty_0)
                        (do
                        (JR/jreturn 0.0)))
                    (JR/jreturn (JR/invoke this :jm_numericVariable_2 (JR/fget (JR/invoke this :jm_sourceLayer_1 (JR/fget this :other)) :gdObject) (JR/sget 'GDLinkedGrid "DISTANCE")))))
                (when (<= jstart 156) (do
                    (JR/jreturn (JR/invoke (JR/fget this :state) :jm_frameRate_0))))
                (when (<= jstart 157) (do
                    (JR/jreturn (JR/invoke (JR/fget this :util) :jm_TimeDelta_0))))
                (when (<= jstart 159) (do
                    (do
                        (vreset! l_volumeChannel (JR/invoke (if (JR/sequals "SoundChannelVolume" @l_function) (JR/fget (JR/fget this :game) :soundChannels) (JR/fget (JR/fget this :game) :musicChannels)) :jm_get_1 (JR/d2i (JR/invoke this :jm_number_1 @l_arg))))
                        (JR/jreturn (if (nil? @l_volumeChannel) 0 (JR/add (double (JR/c2i (JR/fget @l_volumeChannel :volume))) (JR/fget @l_volumeChannel :volumeFraction)))))))
                (when (<= jstart 160) (do
                    (vreset! l_music (JR/invoke (JR/fget (JR/fget this :game) :musicChannels) :jm_get_1 (JR/d2i (JR/invoke this :jm_number_1 @l_arg))))
                    (JR/jreturn (if (nil? @l_music) 0 (/ (double (double (JR/c2i (JR/invoke (JR/fget @l_music :player) :jm_getMediaTime_0)))) 1000000.0)))))
                (when (<= jstart 161) (do
                    (JR/jreturn (* (double (JR/c2i (JR/invoke (JR/fget this :state) :jm_sceneTime_0))) 0.001))))
                (when (<= jstart 162) (do
                    (JR/jreturn (JR/fget (JR/fget this :state) :timeScale))))
                (when (<= jstart 163) (do
                    (JR/jreturn (JR/invoke (JR/fget (JR/fget this :state) :layerTimeScale) :jm_getOrDefault_2 (JR/invoke this :jm_text_1 @l_arg) 1.0))))
                (when (<= jstart 164) (do
                    (JR/jreturn (double (JR/c2i (JR/invoke (JR/fget this :util) :jm_Time_1 (JR/invoke this :jm_text_1 @l_arg)))))))
                (when (<= jstart 165) (do
                    (JR/jreturn (JR/invoke (JR/fget this :state) :jm_cameraZoom_1 (GDInstructionOperands/jm_cameraLayer_1 this @l_arg)))))
                (when (<= jstart 167) (do
                    (JR/jreturn (JR/add (double (JR/c2i (JR/invoke (JR/fget this :state) :jm_cameraLeft_1 (GDInstructionOperands/jm_cameraLayer_1 this @l_arg)))) (/ (double (double (JR/c2i (JR/invoke (JR/fget this :util) :jm_SceneWindowWidth_0)))) 2.0)))))
                (when (<= jstart 169) (do
                    (JR/jreturn (JR/add (double (JR/c2i (JR/invoke (JR/fget this :state) :jm_cameraTop_1 (GDInstructionOperands/jm_cameraLayer_1 this @l_arg)))) (/ (double (double (JR/c2i (JR/invoke (JR/fget this :util) :jm_SceneWindowHeight_0)))) 2.0)))))
                (when (<= jstart 172) (do
                    (JR/jreturn (JR/invoke (JR/fget (JR/fget this :state) :cameraAngles) :jm_getOrDefault_2 (GDInstructionOperands/jm_cameraLayer_1 this @l_arg) 0.0))))
                (when (<= jstart 173) (do
                    (JR/jreturn (double (JR/c2i (JR/invoke (JR/fget this :state) :jm_cameraLeft_1 (GDInstructionOperands/jm_cameraLayer_1 this @l_arg)))))))
                (when (<= jstart 174) (do
                    (JR/jreturn (double (JR/c2i (JR/invoke (JR/fget this :state) :jm_cameraTop_1 (GDInstructionOperands/jm_cameraLayer_1 this @l_arg)))))))
                (when (<= jstart 175) (do
                    (JR/jreturn (double (JR/c2i (unchecked-int (unchecked-add (JR/invoke (JR/fget this :state) :jm_cameraLeft_1 (GDInstructionOperands/jm_cameraLayer_1 this @l_arg)) (JR/invoke (JR/fget this :util) :jm_SceneWindowWidth_0))))))))
                (when (<= jstart 176) (do
                    (JR/jreturn (double (JR/c2i (unchecked-int (unchecked-add (JR/invoke (JR/fget this :state) :jm_cameraTop_1 (GDInstructionOperands/jm_cameraLayer_1 this @l_arg)) (JR/invoke (JR/fget this :util) :jm_SceneWindowHeight_0))))))))
                (when (<= jstart 178) (do
                    (vreset! l_splitAt (GDInstructionOperands/jm_operator_2 @l_arg ","))
                    (if (< @l_splitAt 0)
                        (do
                        (JR/jreturn (double (JR/c2i (unchecked-int (unchecked-negate (JR/c2i 1))))))))
                    (vreset! l_sourceName (GDInstructionOperands/jm_path_1 (JR/invoke (JR/invoke @l_arg :jm_substring_2 0 @l_splitAt) :jm_trim_0)))
                    (vreset! l_items (JR/invoke (JR/fget this :variables) :jm_get_2 (GDInstructionOperands/jm_scope_1 this @l_sourceName) @l_sourceName))
                    (if (not (JR/invoke (JR/class-name @l_items) :jm_isArray_0))
                        (do
                        (JR/jreturn (double (JR/c2i (unchecked-int (unchecked-negate (JR/c2i 1))))))))
                    (vreset! l_sought (JR/invoke this :jm_number_1 (JR/invoke @l_arg :jm_substring_1 (unchecked-int (unchecked-add @l_splitAt 1)))))
                    (do (vreset! l_at 0)
                        (JR/jfor false false (< @l_at (java.lang.reflect.Array/getLength @l_items)) (do (JR/vinc l_at 1 :int false))
                        (vreset! l_item (java.lang.reflect.Array/get @l_items @l_at))
                        (if (and (JR/instance-of @l_item java.lang.Number) (== (JR/invoke @l_item :jm_doubleValue_0) @l_sought))
                            (do
                            (JR/jreturn (double (JR/c2i @l_at)))))))
                    (JR/jreturn (double (JR/c2i (unchecked-int (unchecked-negate (JR/c2i 1))))))))
                (when (<= jstart 183) (do
                    (vreset! l_separator (GDInstructionOperands/jm_operator_2 @l_arg ","))
                    (if (< @l_separator 0)
                        (do
                        (JR/jreturn 0.0)))
                    (vreset! l_inventoryName (JR/invoke this :jm_text_1 (JR/invoke @l_arg :jm_substring_2 0 @l_separator)))
                    (vreset! l_itemName (JR/invoke this :jm_text_1 (JR/invoke @l_arg :jm_substring_1 (unchecked-int (unchecked-add @l_separator 1)))))
                    (if (JR/invoke @l_itemName :jm_isEmpty_0)
                        (do
                        (JR/jreturn 0.0)))
                    (JR/jreturn (JR/invoke this :jm_numericVariable_2 (JR/fget this :scene) (str (JR/s (str (JR/s (str (JR/s (str (JR/s "Inventories.") (JR/s @l_inventoryName))) (JR/s "."))) (JR/s @l_itemName))) (JR/s (if (JR/invoke @l_function :jm_endsWith_1 "ItemCapacity") ".Capacity" ".Count")))))))
                (when (<= jstart 184) (do
                    (JR/jreturn (double (JR/c2i (JR/invoke this :jm_countInstances_2 (GDInstructionOperands/jm_path_1 @l_arg) false))))))
                (when (<= jstart 185) (do
                    (JR/jreturn (double (JR/c2i (JR/invoke this :jm_countInstances_2 (GDInstructionOperands/jm_path_1 @l_arg) true))))))
                (when (<= jstart 186) (do
                    (JR/jreturn (double (JR/c2i (JR/invoke (JR/fget this :variables) :jm_count_2 (GDInstructionOperands/jm_scope_1 this @l_arg) (if (JR/invoke @l_arg :jm_contains_1 "][") (JR/invoke this :jm_structurePath_1 @l_arg) (GDInstructionOperands/jm_path_1 @l_arg))))))))
                (when (<= jstart 187) (do
                    (JR/jreturn (double (JR/c2i (JR/invoke (JR/fget this :variables) :jm_count_2 (JR/fget this :game) (GDInstructionOperands/jm_path_1 @l_arg)))))))
                (when (<= jstart 188) (do
                    (vreset! l_dot (JR/invoke @l_function :jm_indexOf_1 \.))
                    (if (> @l_dot 0)
                        (do
                        (vreset! l_name (JR/invoke @l_function :jm_substring_2 0 @l_dot))
                        (vreset! l_method (JR/invoke @l_function :jm_substring_1 (unchecked-int (unchecked-add @l_dot 1))))
                        (vreset! l_layer nil)
                        (if (and (< (JR/fget this :selected) (JR/invoke (JR/fget this :selection) :jm_size_0)) (JR/sequals @l_name (JR/fget (JR/fget (JR/invoke (JR/fget this :selection) :jm_get_1 (JR/fget this :selected)) :gdObject) :name)))
                            (do
                            (vreset! l_layer (JR/invoke (JR/fget this :selection) :jm_get_1 (JR/fget this :selected))))
                            (do
                            (JR/invoke this :jm_collect_2 @l_name (JR/fget this :other))
                            (if (JR/invoke (JR/fget this :other) :jm_isEmpty_0)
                                (do
                                (JR/jreturn 0.0)))
                            (vreset! l_layer (JR/invoke this :jm_sourceLayer_1 (JR/fget this :other)))))
                        (vreset! l_behaviorSeparator (JR/invoke @l_method :jm_indexOf_1 "::"))
                        (if (not (JR/eq (JR/fget @l_layer :dialogueBox) (JR/sget 'GDDialogueBox "EMPTY")))
                            (do
                            (if (JR/sequals @l_method "LineCount")
                                (do
                                (JR/jreturn (double (JR/c2i (JR/invoke (JR/fget @l_layer :dialogueBox) :jm_lineCount_0))))))
                            (if (JR/sequals @l_method "CurrentLineIndex")
                                (do
                                (JR/jreturn (double (JR/c2i (JR/invoke (JR/fget @l_layer :dialogueBox) :jm_lineIndex_0))))))))
                        (if (and (not (JR/eq (JR/fget @l_layer :weaponHud) (JR/sget 'GDWeaponHud "EMPTY"))) (JR/sequals @l_method "ActiveSlot"))
                            (do
                            (JR/jreturn (JR/invoke (JR/fget @l_layer :weaponHud) :jm_selected_0))))
                        (if (JR/invoke @l_method :jm_startsWith_1 "FireBullet::")
                            (do
                            (vreset! l_stat (GDInstructionOperands/jm_term_1 (JR/invoke @l_method :jm_substring_1 (JR/slength "FireBullet::"))))
                            (if (JR/sequals @l_stat "ReloadTimeLeft")
                                (do
                                (JR/jreturn (max 0 (- (JR/invoke this :jm_numericVariable_2 (JR/fget @l_layer :gdObject) "__behavior.FireBullet.ReloadDuration") (JR/invoke (JR/fget this :state) :jm_readObjectTimer_2 @l_layer "__FireBullet.ReloadingTimer"))))))
                            (if (or (or (or (JR/sequals @l_stat "ShotsPerReload") (JR/sequals @l_stat "ShotsBeforeNextReload")) (JR/sequals @l_stat "AmmoQuantity")) (JR/sequals @l_stat "ReloadDuration"))
                                (do
                                (JR/jreturn (JR/invoke this :jm_numericVariable_2 (JR/fget @l_layer :gdObject) (str (JR/s "__behavior.FireBullet.") (JR/s @l_stat))))))))
                        (if (not (JR/eq (JR/fget @l_layer :upgradePicker) (JR/sget 'GDUpgradePicker "EMPTY")))
                            (do
                            (if (or (JR/sequals @l_method "RerollCount") (JR/sequals @l_method "this.gdUtil.RerollCount"))
                                (do
                                (JR/jreturn (double (JR/c2i (JR/fget (JR/fget @l_layer :upgradePicker) :rerolls))))))
                            (if (or (JR/sequals @l_method "CardCount") (JR/sequals @l_method "this.gdUtil.CardCount"))
                                (do
                                (JR/jreturn (double (JR/c2i (JR/invoke (JR/fget @l_layer :upgradePicker) :jm_count_0))))))))
                        (if (JR/invoke @l_method :jm_startsWith_1 "PlayingCard::")
                            (do
                            (JR/jreturn (JR/invoke this :jm_behaviorValue_3 @l_layer @l_function @l_arg))))
                        (if (and (and (> @l_behaviorSeparator 0) (JR/invoke @l_method :jm_endsWith_1 "Id")) (JR/invoke @l_arg :jm_isEmpty_0))
                            (do
                            (vreset! l_behavior (JR/invoke @l_method :jm_substring_2 0 (unchecked-int (unchecked-add @l_behaviorSeparator 2))))
                            (vreset! l_property (GDInstructionOperands/jm_term_1 (JR/invoke @l_method :jm_substring_1 (unchecked-int (unchecked-add @l_behaviorSeparator 2)))))
                            (JR/jreturn (JR/invoke this :jm_numericVariable_2 (JR/fget @l_layer :gdObject) (str (JR/s @l_behavior) (JR/s @l_property))))))
                        (if (or (JR/sequals @l_method "TweenBehavior::Progress") (JR/sequals @l_method "TweenBehavior::this.gdUtil.Progress"))
                            (do
                            (JR/jreturn (JR/invoke (JR/fget (JR/fget this :state) :tweens) :jm_progress_3 @l_layer (JR/invoke this :jm_text_1 @l_arg) (JR/invoke (JR/fget this :state) :jm_sceneTime_0)))))
                        (if (or (or (JR/sequals "JoystickAngle" @l_method) (JR/sequals "JoystickForce" @l_method)) (JR/sequals "StickAngle" @l_method))
                            (do
                            (JR/jreturn (JR/invoke (JR/fget this :state) :jm_joystick_2 @l_layer (not (JR/sequals "JoystickForce" @l_method))))))
                        (if (and (JR/sequals "StickForce" @l_method) (JR/instance-of (JR/fget @l_layer :gdObject) 'SoftJoystickInterface))
                            (do
                            (JR/jreturn (JR/invoke (JR/fget this :state) :jm_joystick_2 @l_layer false))))
                        (if (or (JR/sequals @l_method "PlatformerObject::MaxSpeed") (JR/sequals @l_method "PlatformerObject::this.gdUtil.MaxSpeed"))
                            (do
                            (JR/jreturn (JR/invoke (JR/fget (JR/fget this :state) :platforms) :jm_maximumSpeed_1 @l_layer))))
                        (if (JR/invoke @l_method :jm_startsWith_1 "PlatformerObject::")
                            (do
                            (vreset! l_setting (JR/invoke (JR/invoke @l_method :jm_substring_1 (unchecked-int (unchecked-add @l_behaviorSeparator 2))) :jm_replace_2 "this.gdUtil." ""))
                            (let [jswitch @l_setting]
                                (cond
                                (or (JR/case-eq jswitch "Gravity")) (do
                                    (JR/jreturn (JR/invoke (JR/fget (JR/fget this :state) :platforms) :jm_gravity_1 @l_layer)))
                                (or (JR/case-eq jswitch "MaxFallingSpeed")) (do
                                    (JR/jreturn (JR/invoke (JR/fget (JR/fget this :state) :platforms) :jm_maxFall_1 @l_layer)))
                                (or (JR/case-eq jswitch "JumpSustainTime")) (do
                                    (JR/jreturn (JR/invoke (JR/fget (JR/fget this :state) :platforms) :jm_sustain_1 @l_layer)))
                                (or (JR/case-eq jswitch "JumpSpeed")) (do
                                    (JR/jreturn (JR/invoke (JR/fget (JR/fget this :state) :platforms) :jm_jumpSpeed_1 @l_layer)))))))
                        (if (JR/invoke @l_method :jm_startsWith_1 "PlatformerEvaluator::")
                            (do
                            (vreset! l_measurement (JR/invoke (JR/invoke @l_method :jm_substring_1 (unchecked-int (unchecked-add @l_behaviorSeparator 2))) :jm_replace_2 "this.gdUtil." ""))
                            (vreset! l_jumpSeparator (GDInstructionOperands/jm_operator_2 @l_arg ","))
                            (if (or (JR/sequals @l_measurement "JumpPeakY") (JR/sequals @l_measurement "JumpPeakTime"))
                                (do
                                (JR/jreturn (JR/invoke (JR/fget (JR/fget this :state) :platforms) :jm_evaluateJump_4 @l_layer @l_measurement 0 (JR/invoke this :jm_number_1 @l_arg)))))
                            (if (and (>= @l_jumpSeparator 0) (or (or (JR/sequals @l_measurement "JumpY") (JR/sequals @l_measurement "JumpUpTime")) (JR/sequals @l_measurement "JumpDownTime")))
                                (do
                                (JR/jreturn (JR/invoke (JR/fget (JR/fget this :state) :platforms) :jm_evaluateJump_4 @l_layer @l_measurement (JR/invoke this :jm_number_1 (JR/invoke @l_arg :jm_substring_2 0 @l_jumpSeparator)) (JR/invoke this :jm_number_1 (JR/invoke @l_arg :jm_substring_1 (unchecked-int (unchecked-add @l_jumpSeparator 1))))))))))
                        (if (or (JR/invoke @l_method :jm_endsWith_1 "::CurrentSpeed") (JR/invoke @l_method :jm_endsWith_1 "::this.gdUtil.CurrentSpeed"))
                            (do
                            (JR/jreturn (JR/invoke (JR/fget (JR/fget this :state) :platforms) :jm_horizontalSpeed_1 @l_layer))))
                        (if (or (JR/invoke @l_method :jm_startsWith_1 "Physics2::") (JR/invoke @l_method :jm_startsWith_1 "Physics2Behavior::"))
                            (do
                            (vreset! l_property (JR/invoke (JR/invoke @l_method :jm_substring_1 (unchecked-int (unchecked-add (JR/invoke @l_method :jm_indexOf_1 "::") 2))) :jm_replace_2 "this.gdUtil." ""))
                            (if (JR/sequals @l_property "TimeScale")
                                (do
                                (JR/jreturn (JR/invoke (JR/invoke (JR/fget this :state) :jm_physics_0) :jm_timeScale_0))))
                            (if (and (JR/invoke @l_property :jm_contains_1 "Joint") (not (JR/sequals @l_property "JointReactionForce")))
                                (do
                                (JR/jreturn (JR/invoke (JR/invoke (JR/fget this :state) :jm_physics_0) :jm_jointValue_2 @l_property (JR/d2i (JR/invoke this :jm_number_1 @l_arg))))))
                            (if (JR/sequals @l_property "Mass")
                                (do
                                (JR/jreturn (JR/invoke (JR/invoke (JR/fget this :state) :jm_physics_0) :jm_mass_1 @l_layer))))
                            (if (JR/sequals @l_property "MassCenterX")
                                (do
                                (JR/jreturn (JR/invoke (JR/invoke (JR/fget this :state) :jm_physics_0) :jm_massCenter_2 @l_layer true))))
                            (if (JR/sequals @l_property "MassCenterY")
                                (do
                                (JR/jreturn (JR/invoke (JR/invoke (JR/fget this :state) :jm_physics_0) :jm_massCenter_2 @l_layer false))))
                            (if (JR/sequals @l_property "LinearVelocityAngle")
                                (do
                                (if (not (JR/invoke (JR/invoke (JR/fget this :state) :jm_physics_0) :jm_ready_0))
                                    (do
                                    (JR/jreturn 0.0)))
                                (JR/jreturn (java.lang.Math/toDegrees (double (java.lang.Math/atan2 (double (JR/invoke (JR/invoke (JR/fget this :state) :jm_physics_0) :jm_velocity_2 @l_layer false)) (double (JR/invoke (JR/invoke (JR/fget this :state) :jm_physics_0) :jm_velocity_2 @l_layer true))))))))
                            (if (or (JR/sequals @l_property "LinearVelocity") (JR/sequals @l_property "LinearVelocityLength"))
                                (do
                                (if (not (JR/invoke (JR/invoke (JR/fget this :state) :jm_physics_0) :jm_ready_0))
                                    (do
                                    (JR/jreturn 0.0)))
                                (JR/jreturn (java.lang.Math/hypot (double (JR/invoke (JR/invoke (JR/fget this :state) :jm_physics_0) :jm_velocity_2 @l_layer true)) (double (JR/invoke (JR/invoke (JR/fget this :state) :jm_physics_0) :jm_velocity_2 @l_layer false))))))
                            (if (or (JR/sequals @l_property "LinearVelocityX") (JR/sequals @l_property "LinearVelocityY"))
                                (do
                                (if (JR/invoke (JR/invoke (JR/fget this :state) :jm_physics_0) :jm_ready_0)
                                    (do
                                    (JR/jreturn (JR/invoke (JR/invoke (JR/fget this :state) :jm_physics_0) :jm_velocity_2 @l_layer (JR/invoke @l_property :jm_endsWith_1 "X")))))))))
                        (if (or (JR/invoke @l_method :jm_endsWith_1 "::JointReactionForce") (JR/invoke @l_method :jm_endsWith_1 "::this.gdUtil.JointReactionForce"))
                            (do
                            (JR/jreturn (JR/invoke (JR/invoke (JR/fget this :state) :jm_physics_0) :jm_reactionForce_1 (JR/d2i (JR/invoke this :jm_number_1 @l_arg))))))
                        (if (JR/invoke @l_method :jm_startsWith_1 "RectangleMovement::")
                            (do
                            (JR/jreturn (JR/invoke (JR/fget @l_layer :rectanglePath) :jm_value_1 (JR/invoke (JR/invoke @l_method :jm_substring_1 (unchecked-int (unchecked-add (JR/invoke @l_method :jm_lastIndexOf_1 \:) 1))) :jm_replace_2 "this.gdUtil." "")))))
                        (if (and (JR/invoke @l_method :jm_startsWith_1 "SpeedPathMovement::") (JR/invoke @l_method :jm_endsWith_1 "MovementAngle"))
                            (do
                            (JR/jreturn (JR/invoke (JR/fget (JR/fget this :state) :curves) :jm_angle_1 @l_layer))))
                        (if (and (JR/invoke @l_method :jm_startsWith_1 "SpeedPathMovement::") (JR/invoke @l_method :jm_endsWith_1 "Speed"))
                            (do
                            (JR/jreturn (JR/invoke (JR/fget (JR/fget this :state) :curves) :jm_speed_1 @l_layer))))
                        (if (or (JR/sequals "TopDownMovement::Angle" @l_method) (JR/sequals "TopDownMovement::this.gdUtil.Angle" @l_method))
                            (do
                            (JR/jreturn (JR/invoke (JR/fget (JR/fget this :state) :topDown) :jm_angle_1 @l_layer))))
                        (if (or (JR/sequals @l_method "Territory::Completion") (JR/sequals @l_method "Territory::this.gdUtil.Completion"))
                            (do
                            (JR/jreturn (double (JR/c2i (JR/invoke (JR/fget @l_layer :field) :jm_completion_0))))))
                        (if (JR/invoke @l_method :jm_startsWith_1 "MarchingSquaresBehavior::")
                            (do
                            (vreset! l_fieldMethod (GDInstructionOperands/jm_term_1 (JR/invoke @l_method :jm_substring_1 (unchecked-int (unchecked-add (JR/invoke @l_method :jm_indexOf_1 "::") 2)))))
                            (if (JR/sequals "CellWidth" @l_fieldMethod)
                                (do
                                (JR/jreturn (JR/invoke (JR/fget @l_layer :field) :jm_cellWidth_0))))
                            (if (JR/sequals "CellHeight" @l_fieldMethod)
                                (do
                                (JR/jreturn (JR/invoke (JR/fget @l_layer :field) :jm_cellHeight_0))))
                            (if (JR/sequals "ContourThreshold" @l_fieldMethod)
                                (do
                                (JR/jreturn (JR/invoke (JR/fget @l_layer :field) :jm_threshold_0))))
                            (if (JR/sequals "DimensionX" @l_fieldMethod)
                                (do
                                (JR/jreturn (double (JR/c2i (JR/invoke (JR/fget @l_layer :field) :jm_columns_0))))))
                            (if (JR/sequals "DimensionY" @l_fieldMethod)
                                (do
                                (JR/jreturn (double (JR/c2i (JR/invoke (JR/fget @l_layer :field) :jm_rows_0))))))
                            (if (or (JR/sequals "AreaLeft" @l_fieldMethod) (JR/sequals "AreaTop" @l_fieldMethod))
                                (do
                                (JR/jreturn 0.0)))
                            (if (JR/sequals "AreaRight" @l_fieldMethod)
                                (do
                                (JR/jreturn (double (JR/c2i (JR/invoke (JR/fget @l_layer :field) :jm_width_0))))))
                            (if (JR/sequals "AreaBottom" @l_fieldMethod)
                                (do
                                (JR/jreturn (double (JR/c2i (JR/invoke (JR/fget @l_layer :field) :jm_height_0))))))
                            (if (or (or (JR/sequals "NormalX" @l_fieldMethod) (JR/sequals "NormalY" @l_fieldMethod)) (JR/sequals "NormalZ" @l_fieldMethod))
                                (do
                                (vreset! l_normalSeparator (GDInstructionOperands/jm_operator_2 @l_arg ","))
                                (JR/jreturn (JR/invoke (JR/fget @l_layer :field) :jm_normal_3 (JR/invoke this :jm_number_1 (JR/invoke @l_arg :jm_substring_2 0 @l_normalSeparator)) (JR/invoke this :jm_number_1 (JR/invoke @l_arg :jm_substring_1 (unchecked-int (unchecked-add @l_normalSeparator 1)))) (unchecked-int (unchecked-subtract (JR/c2i (JR/char-at @l_fieldMethod 6)) (JR/c2i \X)))))))
                            (if (JR/sequals "FieldValue" @l_fieldMethod)
                                (do
                                (vreset! l_pointComma (GDInstructionOperands/jm_operator_2 @l_arg ","))
                                (JR/jreturn (JR/invoke (JR/fget @l_layer :field) :jm_valueAt_2 (JR/invoke this :jm_number_1 (JR/invoke @l_arg :jm_substring_2 0 @l_pointComma)) (JR/invoke this :jm_number_1 (JR/invoke @l_arg :jm_substring_1 (unchecked-int (unchecked-add @l_pointComma 1))))))))))
                        (if (and (and (JR/invoke @l_method :jm_contains_1 "::") (not (JR/invoke @l_method :jm_startsWith_1 "DraggableSliderControl::"))) (not (JR/invoke @l_method :jm_startsWith_1 "Physics2::this.gdUtil.LinearVelocity")))
                            (do
                            (JR/jreturn (JR/invoke this :jm_behaviorValue_3 @l_layer @l_function @l_arg))))
                        (if (or (JR/sequals @l_method "Charges") (JR/sequals @l_method "this.gdUtil.Charges"))
                            (do
                            (JR/jreturn (double (JR/c2i (JR/invoke (JR/fget @l_layer :abilities) :jm_charges_1 (JR/invoke this :jm_text_1 @l_arg)))))))
                        (if (JR/sequals @l_method "ForceLength")
                            (do
                            (JR/jreturn (JR/invoke (JR/fget (JR/fget this :state) :eventForces) :jm_speed_1 @l_layer))))
                        (if (or (JR/sequals @l_method "ForceX") (JR/sequals @l_method "ForceY"))
                            (do
                            (JR/jreturn (JR/invoke (JR/fget (JR/fget this :state) :eventForces) :jm_component_3 @l_layer (JR/sequals @l_method "ForceX") (JR/invoke (JR/fget this :state) :jm_frameIndex_0)))))
                        (if (JR/sequals @l_method "ForceAngle")
                            (do
                            (JR/jreturn (JR/invoke (JR/fget (JR/fget this :state) :eventForces) :jm_angle_1 @l_layer))))
                        (if (JR/sequals @l_method "ObjectTimerElapsedTime")
                            (do
                            (JR/jreturn (JR/invoke (JR/fget this :state) :jm_readObjectTimer_2 @l_layer (JR/invoke this :jm_text_1 @l_arg)))))
                        (if (JR/sequals @l_method "AngleToObject")
                            (do
                            (JR/invoke this :jm_collect_2 (JR/invoke @l_arg :jm_trim_0) (JR/fget this :other))
                            (if (JR/invoke (JR/fget this :other) :jm_isEmpty_0)
                                (do
                                (JR/jreturn 0.0)))
                            (vreset! l_center (JR/fget (JR/invoke this :jm_sourceLayer_1 (JR/fget this :other)) :gdObject))
                            (JR/jreturn (java.lang.Math/toDegrees (double (java.lang.Math/atan2 (double (unchecked-int (unchecked-subtract (JR/invoke @l_center :jm_CenterY_0) (JR/invoke (JR/fget @l_layer :gdObject) :jm_CenterY_0)))) (double (unchecked-int (unchecked-subtract (JR/invoke @l_center :jm_CenterX_0) (JR/invoke (JR/fget @l_layer :gdObject) :jm_CenterX_0))))))))))
                        (if (JR/sequals @l_method "AngleToPosition")
                            (do
                            (vreset! l_angleSeparatorForPoint (GDInstructionOperands/jm_operator_2 @l_arg ","))
                            (JR/jreturn (java.lang.Math/toDegrees (double (java.lang.Math/atan2 (double (- (JR/invoke this :jm_number_1 (JR/invoke @l_arg :jm_substring_1 (unchecked-int (unchecked-add @l_angleSeparatorForPoint 1)))) (double (JR/c2i (JR/invoke (JR/fget @l_layer :gdObject) :jm_CenterY_0))))) (double (- (JR/invoke this :jm_number_1 (JR/invoke @l_arg :jm_substring_2 0 @l_angleSeparatorForPoint)) (double (JR/c2i (JR/invoke (JR/fget @l_layer :gdObject) :jm_CenterX_0)))))))))))
                        (if (JR/sequals @l_method "VariableChildCount")
                            (do
                            (JR/jreturn (double (JR/c2i (JR/invoke (JR/fget this :variables) :jm_count_2 (JR/fget @l_layer :gdObject) (GDInstructionOperands/jm_path_1 @l_arg)))))))
                        (if (JR/sequals @l_method "Sprite")
                            (do
                            (JR/jreturn (JR/invoke (JR/invoke @l_layer :jm_getIndexedAnimationInterface_0) :jm_getFrame_0))))
                        (if (JR/sequals @l_method "XOffset")
                            (do
                            (JR/jreturn (JR/fget @l_layer :textureOffsetX))))
                        (if (JR/sequals @l_method "YOffset")
                            (do
                            (JR/jreturn (JR/fget @l_layer :textureOffsetY))))
                        (if (JR/sequals @l_method "ClaimedReward")
                            (do
                            (JR/jreturn (JR/invoke this :jm_numericVariable_2 (JR/fget @l_layer :gdObject) "ClaimedAmount"))))
                        (if (JR/sequals @l_method "ActiveSlot")
                            (do
                            (JR/jreturn (JR/invoke this :jm_numericVariable_2 (JR/fget @l_layer :gdObject) "ActiveSlotNum"))))
                        (if (JR/sequals @l_method "Variable")
                            (do
                            (JR/jreturn (JR/invoke this :jm_numericVariable_2 (JR/fget @l_layer :gdObject) @l_arg))))
                        (if (JR/sequals "Physics2::this.gdUtil.LinearVelocityX" @l_method)
                            (do
                            (JR/jreturn (double (JR/c2i (JR/invoke @l_layer :jm_isMovingX_0))))))
                        (if (JR/sequals "Physics2::this.gdUtil.LinearVelocityY" @l_method)
                            (do
                            (JR/jreturn (double (JR/c2i (JR/invoke @l_layer :jm_isMovingY_0))))))
                        (if (JR/sequals "DistanceToPosition" @l_method)
                            (do
                            (vreset! l_distanceComma (GDInstructionOperands/jm_operator_2 @l_arg ","))
                            (JR/jreturn (java.lang.Math/hypot (double (- (JR/invoke this :jm_number_1 (JR/invoke @l_arg :jm_substring_2 0 @l_distanceComma)) (double (JR/c2i (JR/invoke (JR/fget @l_layer :gdObject) :jm_CenterX_0))))) (double (- (JR/invoke this :jm_number_1 (JR/invoke @l_arg :jm_substring_1 (unchecked-int (unchecked-add @l_distanceComma 1)))) (double (JR/c2i (JR/invoke (JR/fget @l_layer :gdObject) :jm_CenterY_0)))))))))
                        (if (JR/sequals "Distance" @l_method)
                            (do
                            (JR/invoke this :jm_collect_2 @l_arg (JR/fget this :other))
                            (if (JR/invoke (JR/fget this :other) :jm_isEmpty_0)
                                (do
                                (JR/jreturn 0.0)))
                            (vreset! l_target (JR/fget (JR/invoke (JR/fget this :other) :jm_get_1 0) :gdObject))
                            (JR/jreturn (java.lang.Math/hypot (double (unchecked-int (unchecked-subtract (JR/invoke @l_target :jm_CenterX_0) (JR/invoke (JR/fget @l_layer :gdObject) :jm_CenterX_0)))) (double (unchecked-int (unchecked-subtract (JR/invoke @l_target :jm_CenterY_0) (JR/invoke (JR/fget @l_layer :gdObject) :jm_CenterY_0))))))))
                        (if (JR/sequals "ChosenLevel" @l_method)
                            (do
                            (JR/jreturn (double (JR/c2i (JR/fget (JR/fget @l_layer :selector) :chosen))))))
                        (if (JR/sequals "ItemLevel" @l_method)
                            (do
                            (JR/jreturn (double (JR/c2i (JR/invoke (JR/fget @l_layer :shop) :jm_level_1 (JR/invoke this :jm_text_1 @l_arg)))))))
                        (if (JR/sequals "Money" @l_method)
                            (do
                            (JR/jreturn (double (JR/c2i (JR/invoke (JR/fget @l_layer :shop) :jm_money_1 (JR/invoke this :jm_text_1 @l_arg)))))))
                        (if (or (JR/sequals "Scale::Value" @l_method) (JR/sequals "Scale::this.gdUtil.Value" @l_method))
                            (do
                            (JR/jreturn (JR/fget (JR/fget @l_layer :gdObject) :scaleX))))
                        (if (or (JR/sequals "Value" @l_method) (JR/sequals "this.gdUtil.Value" @l_method))
                            (do
                            (JR/jreturn (JR/invoke (JR/fget (JR/fget this :state) :panelControls) :jm_get_1 @l_layer))))
                        (if (or (JR/sequals "DraggableSliderControl::this.gdUtil.Value" @l_method) (JR/sequals "DraggableSliderControl::Value" @l_method))
                            (do
                            (JR/jreturn (JR/invoke (JR/fget (JR/fget this :state) :sliderValues) :jm_getOrDefault_2 @l_layer 0.0))))
                        (if (and (and (or (JR/sequals "PointX" @l_method) (JR/sequals "PointY" @l_method)) (JR/invoke (JR/fget this :state) :jm_hasPhysics_0)) (JR/invoke (JR/invoke (JR/fget this :state) :jm_physics_0) :jm_hasAnchor_2 @l_layer (GDInstructionOperands/jm_path_1 (GDInstructionOperands/jm_unquote_1 @l_arg))))
                            (do
                            (JR/jreturn (JR/invoke (JR/invoke (JR/fget this :state) :jm_physics_0) :jm_anchorValue_3 @l_layer (GDInstructionOperands/jm_path_1 (GDInstructionOperands/jm_unquote_1 @l_arg)) (JR/sequals "PointX" @l_method)))))
                        (if (or (JR/sequals "PointX" @l_method) (JR/sequals "PointY" @l_method))
                            (do
                            (vreset! l_horizontal (JR/sequals "PointX" @l_method))
                            (vreset! l_point (GDInstructionOperands/jm_path_1 (GDInstructionOperands/jm_unquote_1 @l_arg)))
                            (if (and (JR/invoke (JR/fget this :state) :jm_hasOffsetOrigin_2 (JR/fget @l_layer :gdObject) @l_point) (not (JR/invoke (JR/fget (JR/fget this :state) :platforms) :jm_usesLayerBounds_1 @l_layer)))
                                (do
                                (JR/jreturn (double (JR/c2i (JR/invoke (JR/fget this :state) :jm_spriteWorldPoint_3 (JR/fget @l_layer :gdObject) @l_point @l_horizontal))))))
                            (vreset! l_coordinate (JR/invoke (JR/fget this :state) :jm_pointOffset_4 @l_layer @l_point (if @l_horizontal 0 1) (if @l_horizontal (JR/fget this :pointOffsetX) (JR/fget this :pointOffsetY))))
                            (vreset! l_scale (if @l_horizontal (JR/fget (JR/fget @l_layer :gdObject) :scaleX) (JR/fget (JR/fget @l_layer :gdObject) :scaleY)))
                            (vreset! l_offset (java.lang.Math/round (double (* (abs @l_scale) @l_coordinate))))
                            (vreset! l_dimension (if @l_horizontal (JR/fget (JR/fget @l_layer :gdObject) :width) (JR/fget (JR/fget @l_layer :gdObject) :height)))
                            (JR/jreturn (double (JR/c2i (unchecked-int (unchecked-add (if @l_horizontal (JR/invoke @l_layer :jm_getXP_0) (JR/invoke @l_layer :jm_getYP_0)) (if (< @l_scale 0.0) (unchecked-int (unchecked-subtract @l_dimension @l_offset)) @l_offset))))))))
                        (JR/jreturn (JR/invoke this :jm_expressionProperty_2 (JR/fget @l_layer :gdObject) @l_method)))))) nil)))
            (JR/jthrow (JR/jvm-new java.lang.IllegalArgumentException (str (JR/s "Unsupported numeric expression ") (JR/s @l_expression))))))
        (if (JR/invoke (JR/fget this :arguments) :jm_containsKey_1 @l_expression)
            (do
            (JR/jreturn (java.lang.Double/parseDouble (JR/to-string-of (JR/invoke (JR/fget this :arguments) :jm_get_1 @l_expression))))))
        (if (JR/invoke (JR/fget (JR/fget this :state) :eventNumbers) :jm_containsKey_1 @l_expression)
            (do
            (JR/jreturn (JR/invoke (JR/fget (JR/fget this :state) :eventNumbers) :jm_get_1 @l_expression))))
        (vreset! l_arrayStart (JR/invoke @l_expression :jm_indexOf_1 \[))
        (vreset! l_arrayEnd (JR/invoke @l_expression :jm_indexOf_2 "]." (unchecked-int (unchecked-add @l_arrayStart 1))))
        (if (and (and (> @l_arrayStart 0) (> @l_arrayEnd @l_arrayStart)) (not (JR/invoke (JR/fget (JR/fget this :state) :structureStrings) :jm_isEmpty_0)))
            (do
            (vreset! l_arrayName (GDInstructionOperands/jm_path_1 (JR/invoke @l_expression :jm_substring_2 0 @l_arrayStart)))
            (vreset! l_item (JR/d2i (JR/invoke this :jm_number_1 (JR/invoke @l_expression :jm_substring_2 (unchecked-int (unchecked-add @l_arrayStart 1)) @l_arrayEnd))))
            (vreset! l_key (str (JR/s (str (JR/s (str (JR/s @l_arrayName) (JR/cs \[))) (JR/s @l_item))) (JR/s (JR/invoke @l_expression :jm_substring_1 @l_arrayEnd))))
            (if (JR/invoke (JR/fget (JR/fget this :state) :structureStrings) :jm_containsKey_1 @l_key)
                (do
                (vreset! l_valueText (JR/invoke (JR/fget (JR/fget this :state) :structureStrings) :jm_get_1 @l_key))
                (JR/jreturn (if (JR/invoke @l_valueText :jm_isEmpty_0) 0 (java.lang.Double/parseDouble @l_valueText)))))))
        (vreset! l_dot (JR/invoke @l_expression :jm_indexOf_1 \.))
        (if (and (> @l_dot 0) (not (JR/invoke @l_expression :jm_startsWith_1 "this.")))
            (do
            (JR/invoke this :jm_collect_2 (JR/invoke @l_expression :jm_substring_2 0 @l_dot) (JR/fget this :other))
            (if (not (JR/invoke (JR/fget this :other) :jm_isEmpty_0))
                (do
                (vreset! l_owner (JR/fget (JR/invoke this :jm_sourceLayer_1 (JR/fget this :other)) :gdObject))
                (vreset! l_path (JR/invoke @l_expression :jm_substring_1 (unchecked-int (unchecked-add @l_dot 1))))
                (vreset! l_bracket (JR/invoke @l_path :jm_indexOf_1 \[))
                (if (and (> @l_bracket 0) (JR/invoke @l_path :jm_endsWith_1 "]"))
                    (do
                    (vreset! l_fieldName (JR/invoke @l_path :jm_substring_2 0 @l_bracket))
                    (if (not (JR/invoke (JR/fget this :variables) :jm_has_2 @l_owner @l_fieldName))
                        (do
                        (JR/jreturn 0.0)))
                    (vreset! l_array (JR/invoke (JR/fget this :variables) :jm_get_2 @l_owner @l_fieldName))
                    (vreset! l_index (JR/d2i (JR/invoke this :jm_number_1 (JR/invoke @l_path :jm_substring_2 (unchecked-int (unchecked-add @l_bracket 1)) (unchecked-int (unchecked-subtract (JR/slength @l_path) 1))))))
                    (if (or (or (not (JR/invoke (JR/class-name @l_array) :jm_isArray_0)) (< @l_index 0)) (>= @l_index (java.lang.reflect.Array/getLength @l_array)))
                        (do
                        (JR/jreturn 0.0)))
                    (JR/jreturn (java.lang.Double/parseDouble (JR/to-string-of (java.lang.reflect.Array/get @l_array @l_index))))))
                (JR/jreturn (JR/invoke this :jm_numericVariable_2 @l_owner @l_path))))))
        (vreset! l_bracketStart (JR/invoke @l_expression :jm_indexOf_1 \[))
        (if (and (> @l_bracketStart 0) (JR/invoke @l_expression :jm_endsWith_1 "]"))
            (do
            (vreset! l_container (JR/invoke @l_expression :jm_substring_2 0 @l_bracketStart))
            (vreset! l_parent (GDInstructionOperands/jm_scope_1 this @l_container))
            (vreset! l_field (GDInstructionOperands/jm_path_1 @l_container))
            (if (not (JR/invoke (JR/fget this :variables) :jm_has_2 @l_parent @l_field))
                (do
                (JR/jreturn 0.0)))
            (vreset! l_values (JR/invoke (JR/fget this :variables) :jm_get_2 @l_parent @l_field))
            (if (and (not (JR/invoke (JR/class-name @l_values) :jm_isArray_0)) (JR/invoke (JR/invoke @l_expression :jm_substring_1 @l_bracketStart) :jm_contains_1 "."))
                (do
                (JR/jreturn (JR/invoke this :jm_numericVariable_2 @l_parent (JR/invoke this :jm_structurePath_1 @l_expression)))))
            (vreset! l_nested (JR/invoke @l_expression :jm_indexOf_2 "][" (unchecked-int (unchecked-add @l_bracketStart 1))))
            (if (and (> @l_nested 0) (let [ja @l_values] (and (some? ja) (.isArray (class ja)) (not (.isPrimitive (.getComponentType (class ja)))))))
                (do
                (vreset! l_row (JR/d2i (JR/invoke this :jm_number_1 (JR/invoke @l_expression :jm_substring_2 (unchecked-int (unchecked-add @l_bracketStart 1)) @l_nested))))
                (vreset! l_col (JR/d2i (JR/invoke this :jm_number_1 (JR/invoke @l_expression :jm_substring_2 (unchecked-int (unchecked-add @l_nested 2)) (unchecked-int (unchecked-subtract (JR/slength @l_expression) 1))))))
                (vreset! l_rows @l_values)
                (if (or (or (or (< @l_row 0) (>= @l_row (JR/alen @l_rows))) (< @l_col 0)) (>= @l_col (JR/alen (JR/aget* @l_rows @l_row))))
                    (do
                    (JR/jreturn 0.0)))
                (JR/jreturn (java.lang.Double/parseDouble (JR/aget* (JR/aget* @l_rows @l_row) @l_col)))))
            (vreset! l_index (JR/d2i (JR/invoke this :jm_number_1 (JR/invoke @l_expression :jm_substring_2 (unchecked-int (unchecked-add @l_bracketStart 1)) (unchecked-int (unchecked-subtract (JR/slength @l_expression) 1))))))
            (if (or (or (not (JR/invoke (JR/class-name @l_values) :jm_isArray_0)) (< @l_index 0)) (>= @l_index (java.lang.reflect.Array/getLength @l_values)))
                (do
                (JR/jreturn 0.0)))
            (vreset! l_entry (java.lang.reflect.Array/get @l_values @l_index))
            (if (nil? @l_entry)
                (do
                (JR/jreturn 0.0)))
            (if (JR/instance-of @l_entry java.lang.Number)
                (do
                (JR/jreturn (JR/invoke @l_entry :jm_doubleValue_0))))
            (JR/jreturn (java.lang.Double/parseDouble (JR/to-string-of @l_entry)))))
        (JR/invoke this :jm_numericVariable_2 (GDInstructionOperands/jm_scope_1 this @l_expression) (GDInstructionOperands/jm_path_1 @l_expression)))))
(JR/signature 'GDInstructionOperands :jm_number_1 "Ljava/lang/String;" 'jm_number_1)


(ns GDInstructionOperands_PositionFilter)

(JR/register 'GDInstructionOperands_PositionFilter nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :target nil)
  (JR/fdefault this :horizontal false)
  (JR/fdefault this :op nil)
  (JR/fdefault this :threshold nil)
  (JR/fdefault this :inverted false)
  this)

        
(defn jinit_5 [this p_target p_horizontal p_op p_threshold p_inverted]
  (let [ l_target p_target l_horizontal p_horizontal l_op p_op l_threshold p_threshold l_inverted p_inverted]
    nil (jinitfields this)
            (JR/fset this :target l_target)
            (JR/fset this :horizontal l_horizontal)
            (JR/fset this :op l_op)
            (JR/fset this :threshold l_threshold)
            (JR/fset this :inverted l_inverted))
  this)

(defn jnew_5 [p_target p_horizontal p_op p_threshold p_inverted ]
  (let [o (JR/alloc 'GDInstructionOperands_PositionFilter)] (jinit_5 o p_target p_horizontal p_op p_threshold p_inverted) o))



