;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;; LinkTools searches expand from the targets through the caller's eligible objects. 
(ns GDLinkedGrid)

(JR/register 'GDLinkedGrid nil '[])

(def jsv_DISTANCE (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_DISTANCE [] (JR/ensure-init jclinit-state jclinit) @jsv_DISTANCE)
(defn jstatic_set_DISTANCE [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_DISTANCE v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_DISTANCE "__linkTools.weightSum")
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

    
(defn jinit_0 [this]
  (let []
    nil (jinitfields this)
        nil)
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GDLinkedGrid)] (jinit_0 o) o))

    
(defn jm_enqueue_2 [p_open p_node]
  (let [this nil l_open p_open l_node p_node l_left (volatile! nil) l_right (volatile! nil) l_middle (volatile! nil) l_current (volatile! nil)]
        (vreset! l_left 0)
        (vreset! l_right (JR/invoke l_open :jm_size_0))
        (JR/jwhile false false (< @l_left @l_right)
            (vreset! l_middle (JR/idiv (unchecked-int (unchecked-add @l_left @l_right)) 2))
            (vreset! l_current (JR/invoke l_open :jm_get_1 @l_middle))
            (if (or (< (JR/fget @l_current :cost) (JR/fget l_node :cost)) (and (JR/eq (JR/fget @l_current :cost) (JR/fget l_node :cost)) (< (JR/fget @l_current :depth) (JR/fget l_node :depth))))
                (do
                (vreset! l_right @l_middle))
                (do
                (vreset! l_left (unchecked-int (unchecked-add @l_middle 1))))))
        (JR/invoke l_open :jm_add_2 @l_left l_node)))

    
(defn jm_pathAction_2 [p_data p_operation]
  (let [this nil l_data p_data l_operation p_operation l_terrain (volatile! nil) l_destinations (volatile! nil) l_result (volatile! nil) l_actor (volatile! nil) l_motion (volatile! nil)]
        (JR/invoke l_data :jm_collect_2 (JR/invoke l_data :jm_p_1 0) (JR/fget l_data :selection))
        (vreset! l_terrain (JR/jvm-new java.util.ArrayList))
        (vreset! l_destinations (JR/jvm-new java.util.ArrayList))
        (if (JR/sequals l_operation "MoveTo")
            (do
            (JR/invoke l_data :jm_collect_2 (JR/invoke l_data :jm_p_1 2) @l_terrain)
            (JR/invoke l_data :jm_collect_2 (JR/invoke l_data :jm_p_1 3) @l_destinations)))
        (vreset! l_result false)
        (do (JR/fset l_data :selected 0)
            (JR/jfor false true (< (JR/fget l_data :selected) (JR/invoke (JR/fget l_data :selection) :jm_size_0)) (do (JR/finc l_data :selected 1 :any false))
            (vreset! l_actor (JR/invoke (JR/fget l_data :selection) :jm_get_1 (JR/fget l_data :selected)))
            (if (JR/invoke @l_actor :jm_isDestroyed_0)
                (do
                (JR/jcontinue)))
            (if (JR/sequals l_operation "MoveTo")
                (do
                (vreset! l_motion (GDLinkedGrid_Motion/jnew_0))
                (if (JR/invoke @l_motion :jm_route_5 l_data @l_actor @l_terrain @l_destinations (JR/invoke l_data :jm_text_1 (JR/invoke l_data :jm_p_1 4)))
                    (do
                    (JR/invoke (JR/fget (JR/fget l_data :state) :linkMotion) :jm_put_2 @l_actor @l_motion)
                    (vreset! l_result true))
                    (do
                    (JR/invoke (JR/fget (JR/fget l_data :state) :linkMotion) :jm_remove_1 @l_actor)))
                (JR/jcontinue)))
            (vreset! l_motion (JR/invoke (JR/fget (JR/fget l_data :state) :linkMotion) :jm_get_1 @l_actor))
            (if (nil? @l_motion)
                (do
                (JR/jcontinue)))
            (if (JR/sequals l_operation "ForgetPath")
                (do
                (JR/invoke (JR/fget (JR/fget l_data :state) :linkMotion) :jm_remove_1 @l_actor)
                (vreset! l_result true))
                (if (or (or (and (JR/sequals l_operation "HasReachedNode") (JR/fget @l_motion :atNode)) (and (JR/sequals l_operation "HasReachedDestination") (JR/invoke @l_motion :jm_arrived_0))) (and (JR/sequals l_operation "IsMoving") (JR/invoke @l_motion :jm_moving_0)))
                (do
                (vreset! l_result true))))))
        @l_result))

    
(defn jm_reach_3 [p_data p_node p_weighted]
  (let [this nil l_data p_data l_node p_node l_weighted p_weighted l_matches (volatile! nil) l_candidates (volatile! nil) l_ (volatile! nil) l_layer (volatile! nil) l_available (volatile! nil) l_ (volatile! nil) l_targets (volatile! nil) l_initial (volatile! nil) l_limit (volatile! nil) l_costClass (volatile! nil) l_maxDepth (volatile! nil) l_skipFirst (volatile! nil) l_path (volatile! nil) l_open (volatile! nil) l_start (volatile! nil) l_ (volatile! nil) l_target (volatile! nil) l_found (volatile! nil) l_current (volatile! nil) l_links (volatile! nil) l_next (volatile! nil) l_terrain (volatile! nil) l_cost (volatile! nil) l_sum (volatile! nil) l_i (volatile! nil)](JR/method
        (vreset! l_matches (JR/invoke (JR/fget l_data :state) :jm_picks_1 l_node))
        (JR/invoke @l_matches :jm_reset_0)
        (vreset! l_candidates (JR/jvm-new java.util.ArrayList))
        (JR/invoke l_data :jm_collectScene_2 (JR/invoke l_data :jm_p_1 1) @l_candidates)
        (let [jfe_N93808 (JR/invoke @l_candidates :jm_iterator_0)]
            (JR/jwhile false false (JR/invoke jfe_N93808 :jm_hasNext_0) (vreset! l_layer (JR/invoke jfe_N93808 :jm_next_0))
            (JR/invoke @l_matches :jm_consider_1 @l_layer)))
        (JR/invoke l_data :jm_collect_2 (JR/invoke l_data :jm_p_1 1) @l_candidates)
        (vreset! l_available (JR/jvm-new java.util.IdentityHashMap))
        (let [jfe_N94009 (JR/invoke @l_candidates :jm_iterator_0)]
            (JR/jwhile false false (JR/invoke jfe_N94009 :jm_hasNext_0) (vreset! l_layer (JR/invoke jfe_N94009 :jm_next_0))
            (if (not (JR/invoke @l_layer :jm_isDestroyed_0))
                (do
                (JR/invoke @l_available :jm_put_2 @l_layer true)))))
        (vreset! l_targets (JR/jvm-new java.util.ArrayList))
        (JR/invoke l_data :jm_collect_2 (JR/invoke l_data :jm_p_1 2) @l_targets)
        (if (or (JR/invoke @l_targets :jm_isEmpty_0) (JR/invoke @l_available :jm_isEmpty_0))
            (do
            (JR/jreturn false)))
        (vreset! l_initial (if l_weighted (JR/invoke l_data :jm_text_1 (JR/invoke l_data :jm_p_1 3)) ""))
        (vreset! l_limit (JR/invoke l_data :jm_n_1 (if l_weighted 4 3)))
        (vreset! l_costClass (JR/invoke l_data :jm_text_1 (JR/invoke l_data :jm_p_1 (if l_weighted 5 4))))
        (vreset! l_maxDepth (if l_weighted (JR/invoke l_data :jm_n_1 6) java.lang.Integer/MAX_VALUE))
        (vreset! l_skipFirst (and l_weighted (or (JR/invoke "yes" :jm_equalsIgnoreCase_1 (JR/invoke l_data :jm_p_1 7)) (JR/invoke "true" :jm_equalsIgnoreCase_1 (JR/invoke l_data :jm_p_1 7)))))
        (vreset! l_path (str (JR/s "linktools_Cost.") (JR/s @l_costClass)))
        (vreset! l_open (JR/jvm-new java.util.ArrayList))
        (let [jfe_N94878 (JR/invoke @l_targets :jm_iterator_0)]
            (JR/jwhile false true (JR/invoke jfe_N94878 :jm_hasNext_0) (vreset! l_target (JR/invoke jfe_N94878 :jm_next_0))
            (if (JR/invoke @l_target :jm_isDestroyed_0)
                (do
                (JR/jcontinue)))
            (vreset! l_start (if (JR/invoke @l_initial :jm_isEmpty_0) 0 (JR/invoke l_data :jm_numericVariable_2 (JR/fget @l_target :gdObject) @l_initial)))
            (JR/invoke (JR/fget l_data :variables) :jm_set_3 (JR/fget @l_target :gdObject) (GDLinkedGrid/jstatic_DISTANCE) @l_start)
            (GDLinkedGrid/jm_enqueue_2 @l_open (GDLinkedGrid_Node/jnew_3 @l_target @l_start 0))))
        (vreset! l_found false)
        (JR/jwhile false true (not (JR/invoke @l_open :jm_isEmpty_0))
            (vreset! l_current (JR/remove-at @l_open (int (unchecked-int (unchecked-subtract (JR/invoke @l_open :jm_size_0) 1)))))
            (if (>= (JR/fget @l_current :depth) @l_maxDepth)
                (do
                (JR/jcontinue)))
            (vreset! l_links (JR/fget (JR/fget @l_current :layer) :linkedGDGameLayerList))
            (do (vreset! l_i 0)
                (JR/jfor false true (< @l_i (JR/invoke @l_links :jm_size_0)) (do (JR/vinc l_i 1 :int false))
                (vreset! l_next (JR/invoke @l_links :jm_get_1 @l_i))
                (if (not (JR/invoke @l_available :jm_containsKey_1 @l_next))
                    (do
                    (JR/jcontinue)))
                (if (and (not (JR/invoke @l_costClass :jm_isEmpty_0)) (not (JR/invoke (JR/fget l_data :variables) :jm_has_2 (JR/fget @l_next :gdObject) @l_path)))
                    (do
                    (JR/jcontinue)))
                (vreset! l_terrain (if (JR/invoke @l_costClass :jm_isEmpty_0) 1 (JR/invoke l_data :jm_numericVariable_2 (JR/fget @l_next :gdObject) @l_path)))
                (vreset! l_cost (if (or (== @l_terrain 0.0) l_weighted) @l_terrain 1))
                (if (> (JR/add (JR/fget @l_current :cost) @l_cost) @l_limit)
                    (do
                    (JR/jcontinue)))
                (vreset! l_sum (if (and @l_skipFirst (JR/eq (JR/fget @l_current :depth) 0)) (JR/fget @l_current :cost) (JR/add (JR/fget @l_current :cost) @l_cost)))
                (JR/invoke @l_available :jm_remove_1 @l_next)
                (JR/invoke @l_matches :jm_include_1 @l_next)
                (vreset! l_found true)
                (JR/invoke (JR/fget l_data :variables) :jm_set_3 (JR/fget @l_next :gdObject) (GDLinkedGrid/jstatic_DISTANCE) @l_sum)
                (GDLinkedGrid/jm_enqueue_2 @l_open (GDLinkedGrid_Node/jnew_3 @l_next @l_sum (JR/add (JR/fget @l_current :depth) 1))))))
        @l_found)))

    
(defn jm_snap_1 [p_data]
  (let [this nil l_data p_data l_width (volatile! nil) l_height (volatile! nil) l_offsetX (volatile! nil) l_offsetY (volatile! nil) l_x (volatile! nil) l_y (volatile! nil) l_col (volatile! nil) l_row (volatile! nil) l_dx (volatile! nil) l_dy (volatile! nil) l_ (volatile! nil) l_layer (volatile! nil)](JR/method
        (vreset! l_width (JR/invoke l_data :jm_n_1 2))
        (vreset! l_height (JR/invoke l_data :jm_n_1 3))
        (if (not (and (> @l_width 0.0) (> @l_height 0.0)))
            (do
            (JR/jreturn false)))
        (vreset! l_offsetX (JR/invoke l_data :jm_n_1 4))
        (vreset! l_offsetY (JR/invoke l_data :jm_n_1 5))
        (JR/invoke l_data :jm_collect_2 (JR/invoke l_data :jm_p_1 1) (JR/fget l_data :selection))
        (let [jfe_N96774 (JR/invoke (JR/fget l_data :selection) :jm_iterator_0)]
            (JR/jwhile false true (JR/invoke jfe_N96774 :jm_hasNext_0) (vreset! l_layer (JR/invoke jfe_N96774 :jm_next_0))
            (if (JR/invoke @l_layer :jm_isDestroyed_0)
                (do
                (JR/jcontinue)))
            (vreset! l_x (/ (double (- (double (JR/c2i (JR/invoke (JR/fget @l_layer :gdObject) :jm_X_0))) @l_offsetX)) @l_width))
            (vreset! l_y (/ (double (- (double (JR/c2i (JR/invoke (JR/fget @l_layer :gdObject) :jm_Y_0))) @l_offsetY)) @l_height))
            (vreset! l_col (java.lang.Math/round (double (* 2.0 @l_x))))
            (vreset! l_row (java.lang.Math/round (double (* 2.0 @l_y))))
            (if (not (== (rem (unchecked-add @l_col @l_row) 2) 0))
                (do
                (vreset! l_dx (- @l_x (* (double (JR/c2i @l_col)) 0.5)))
                (vreset! l_dy (- @l_y (* (double (JR/c2i @l_row)) 0.5)))
                (if (> (abs @l_dx) (abs @l_dy))
                    (do
                    (vreset! l_col (unchecked-add @l_col (if (> @l_dx 0.0) 1 (unchecked-int (unchecked-negate (JR/c2i 1)))))))
                    (do
                    (vreset! l_row (unchecked-add @l_row (if (> @l_dy 0.0) 1 (unchecked-int (unchecked-negate (JR/c2i 1))))))))))
            (JR/invoke @l_layer :jm_setPosition_3 (JR/i32 (java.lang.Math/round (double (JR/add @l_offsetX (* (* (double (JR/c2i @l_col)) 0.5) @l_width))))) (JR/i32 (java.lang.Math/round (double (JR/add @l_offsetY (* (* (double (JR/c2i @l_row)) 0.5) @l_height))))) (JR/invoke @l_layer :jm_getZP_0))
            (JR/invoke @l_layer :jm_updateGDObject_1 0)))
        true)))

    
(defn jm_linkIsometric_1 [p_data]
  (let [this nil l_data p_data l_width (volatile! nil) l_height (volatile! nil) l_diagonal (volatile! nil) l_neighbors (volatile! nil) l_x (volatile! nil) l_y (volatile! nil) l_ (volatile! nil) l_neighbor (volatile! nil) l_ (volatile! nil) l_source (volatile! nil)](JR/method
        (vreset! l_width (JR/invoke l_data :jm_n_1 3))
        (vreset! l_height (JR/invoke l_data :jm_n_1 4))
        (if (not (and (> @l_width 0.0) (> @l_height 0.0)))
            (do
            (JR/jreturn false)))
        (vreset! l_diagonal (or (JR/invoke "yes" :jm_equalsIgnoreCase_1 (JR/invoke l_data :jm_p_1 5)) (JR/invoke "true" :jm_equalsIgnoreCase_1 (JR/invoke l_data :jm_p_1 5))))
        (vreset! l_neighbors (JR/jvm-new java.util.ArrayList))
        (JR/invoke l_data :jm_collect_2 (JR/invoke l_data :jm_p_1 1) (JR/fget l_data :selection))
        (JR/invoke l_data :jm_collect_2 (JR/invoke l_data :jm_p_1 2) @l_neighbors)
        (let [jfe_N98237 (JR/invoke (JR/fget l_data :selection) :jm_iterator_0)]
            (JR/jwhile false true (JR/invoke jfe_N98237 :jm_hasNext_0) (vreset! l_source (JR/invoke jfe_N98237 :jm_next_0))
            (if (JR/invoke @l_source :jm_isDestroyed_0)
                (do
                (JR/jcontinue)))
            (let [jfe_N98275 (JR/invoke @l_neighbors :jm_iterator_0)]
                (JR/jwhile false true (JR/invoke jfe_N98275 :jm_hasNext_0) (vreset! l_neighbor (JR/invoke jfe_N98275 :jm_next_0))
                (if (or (JR/eq @l_source @l_neighbor) (JR/invoke @l_neighbor :jm_isDestroyed_0))
                    (do
                    (JR/jcontinue)))
                (vreset! l_x (abs (unchecked-int (unchecked-subtract (JR/invoke (JR/fget @l_source :gdObject) :jm_X_0) (JR/invoke (JR/fget @l_neighbor :gdObject) :jm_X_0)))))
                (vreset! l_y (abs (unchecked-int (unchecked-subtract (JR/invoke (JR/fget @l_source :gdObject) :jm_Y_0) (JR/invoke (JR/fget @l_neighbor :gdObject) :jm_Y_0)))))
                (if (or (GDLinkedGrid/jm_inCell_4 (- @l_x (* @l_width 0.5)) (- @l_y (* @l_height 0.5)) @l_width @l_height) (and @l_diagonal (or (GDLinkedGrid/jm_inCell_4 (- @l_x @l_width) @l_y @l_width @l_height) (GDLinkedGrid/jm_inCell_4 @l_x (- @l_y @l_height) @l_width @l_height))))
                    (do
                    (JR/scall 'GDInstruction :jm_link_2 @l_source @l_neighbor)))))))
        true)))

    
(defn jm_inCell_4 [p_x p_y p_width p_height]
  (let [this nil l_x p_x l_y p_y l_width p_width l_height p_height]
        (< (JR/add (/ (double (abs l_x)) l_width) (/ (double (abs l_y)) l_height)) 0.5)))


(ns GDLinkedGrid_Node)

(JR/register 'GDLinkedGrid_Node nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :layer nil)
  (JR/fdefault this :cost 0.0)
  (JR/fdefault this :depth 0)
  this)

        
(defn jinit_3 [this p_layer p_cost p_depth]
  (let [ l_layer p_layer l_cost p_cost l_depth p_depth]
    nil (jinitfields this)
            (JR/fset this :layer l_layer)
            (JR/fset this :cost l_cost)
            (JR/fset this :depth l_depth))
  this)

(defn jnew_3 [p_layer p_cost p_depth ]
  (let [o (JR/alloc 'GDLinkedGrid_Node)] (jinit_3 o p_layer p_cost p_depth) o))


(ns GDLinkedGrid_Motion)

(JR/register 'GDLinkedGrid_Motion nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :path nil)
  (JR/fdefault this :next 0)
  (JR/fdefault this :x 0.0)
  (JR/fdefault this :y 0.0)
  (JR/fdefault this :speed 0.0)
  (JR/fdefault this :atNode false)
        (JR/fset this :path (JR/jvm-new java.util.ArrayList))
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDLinkedGrid_Motion)] (jinit_0 o) o))

        
(defn jm_moving_0 [this]
  (let []
            (< (JR/fget this :next) (JR/invoke (JR/fget this :path) :jm_size_0))))

        
(defn jm_arrived_0 [this]
  (let []
            (and (JR/fget this :atNode) (not (GDLinkedGrid_Motion/jm_moving_0 this)))))

        
(defn jm_route_5 [this p_data p_actor p_terrain p_destinations p_costClass]
  (let [ l_data p_data l_actor p_actor l_terrain p_terrain l_destinations p_destinations l_costClass p_costClass l_toward (volatile! nil) l_available (volatile! nil) l_ (volatile! nil) l_cell (volatile! nil) l_open (volatile! nil) l_ (volatile! nil) l_destination (volatile! nil) l_field (volatile! nil) l_current (volatile! nil) l_linked (volatile! nil) l_adjacent (volatile! nil) l_weight (volatile! nil) l_i (volatile! nil) l_step (volatile! nil)]
            (JR/invoke (JR/fget this :path) :jm_clear_0)
            (JR/fset this :next 0)
            (JR/fset this :atNode false)
            (JR/fset this :speed 0.0)
            (JR/fset this :x (double (JR/c2i (JR/invoke (JR/fget l_actor :gdObject) :jm_X_0))))
            (JR/fset this :y (double (JR/c2i (JR/invoke (JR/fget l_actor :gdObject) :jm_Y_0))))
            (vreset! l_toward (JR/jvm-new java.util.IdentityHashMap))
            (vreset! l_available (JR/jvm-new java.util.IdentityHashMap))
            (let [jfe_N88868 (JR/invoke l_terrain :jm_iterator_0)]
                (JR/jwhile false false (JR/invoke jfe_N88868 :jm_hasNext_0) (vreset! l_cell (JR/invoke jfe_N88868 :jm_next_0))
                (if (not (JR/invoke @l_cell :jm_isDestroyed_0))
                    (do
                    (JR/invoke @l_available :jm_put_2 @l_cell true)))))
            (vreset! l_open (JR/jvm-new java.util.ArrayList))
            (let [jfe_N89055 (JR/invoke l_destinations :jm_iterator_0)]
                (JR/jwhile false false (JR/invoke jfe_N89055 :jm_hasNext_0) (vreset! l_destination (JR/invoke jfe_N89055 :jm_next_0))
                (if (not (JR/invoke @l_destination :jm_isDestroyed_0))
                    (do
                    (JR/invoke @l_open :jm_add_1 (GDLinkedGrid_Node/jnew_3 @l_destination 0 0))
                    (JR/invoke @l_available :jm_remove_1 @l_destination)))))
            (vreset! l_field (str (JR/s "linktools_Cost.") (JR/s l_costClass)))
            (JR/jwhile false false (and (not (JR/invoke @l_open :jm_isEmpty_0)) (not (JR/invoke @l_toward :jm_containsKey_1 l_actor)))
                (vreset! l_current (JR/remove-at @l_open (int (unchecked-int (unchecked-subtract (JR/invoke @l_open :jm_size_0) 1)))))
                (vreset! l_linked (JR/fget (JR/fget @l_current :layer) :linkedGDGameLayerList))
                (do (vreset! l_i 0)
                    (JR/jfor true true (< @l_i (JR/invoke @l_linked :jm_size_0)) (do (JR/vinc l_i 1 :int false))
                    (vreset! l_adjacent (JR/invoke @l_linked :jm_get_1 @l_i))
                    (if (JR/eq @l_adjacent l_actor)
                        (do
                        (JR/invoke @l_toward :jm_put_2 l_actor (JR/fget @l_current :layer))
                        (JR/jbreak)))
                    (if (nil? (JR/invoke @l_available :jm_remove_1 @l_adjacent))
                        (do
                        (JR/jcontinue)))
                    (if (and (not (JR/invoke l_costClass :jm_isEmpty_0)) (not (JR/invoke (JR/fget l_data :variables) :jm_has_2 (JR/fget @l_adjacent :gdObject) @l_field)))
                        (do
                        (JR/jcontinue)))
                    (vreset! l_weight (if (JR/invoke l_costClass :jm_isEmpty_0) 1 (JR/invoke l_data :jm_numericVariable_2 (JR/fget @l_adjacent :gdObject) @l_field)))
                    (JR/invoke @l_toward :jm_put_2 @l_adjacent (JR/fget @l_current :layer))
                    (GDLinkedGrid/jm_enqueue_2 @l_open (GDLinkedGrid_Node/jnew_3 @l_adjacent (JR/add (JR/fget @l_current :cost) @l_weight) (JR/add (JR/fget @l_current :depth) 1))))))
            (vreset! l_step l_actor)
            (JR/jwhile false false (JR/invoke @l_toward :jm_containsKey_1 @l_step)
                (vreset! l_destination (JR/invoke @l_toward :jm_get_1 @l_step))
                (if (or (not (== (JR/invoke (JR/fget @l_destination :gdObject) :jm_X_0) (JR/invoke (JR/fget @l_step :gdObject) :jm_X_0))) (not (== (JR/invoke (JR/fget @l_destination :gdObject) :jm_Y_0) (JR/invoke (JR/fget @l_step :gdObject) :jm_Y_0))))
                    (do
                    (JR/invoke (JR/fget this :path) :jm_add_1 (JR/afrom "INT" 1 [(JR/invoke (JR/fget @l_destination :gdObject) :jm_X_0) (JR/invoke (JR/fget @l_destination :gdObject) :jm_Y_0)]))))
                (vreset! l_step @l_destination))
            (GDLinkedGrid_Motion/jm_moving_0 this)))
(JR/signature 'GDLinkedGrid_Motion :jm_route_5 "Lorg/allbinary/game/canvas/GDInstruction;Lorg/allbinary/game/layer/GDGameLayer;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/lang/String;" 'jm_route_5)

        
(defn jm_step_7 [this p_actor p_millis p_acceleration p_maximum p_rotate p_rotationSpeed p_offset]
  (let [ l_actor p_actor l_millis p_millis l_acceleration p_acceleration l_maximum p_maximum l_rotate p_rotate l_rotationSpeed p_rotationSpeed l_offset p_offset l_dt (volatile! nil) l_target (volatile! nil) l_dx (volatile! nil) l_dy (volatile! nil) l_remaining (volatile! nil) l_travel (volatile! nil) l_heading (volatile! nil) l_angle (volatile! nil) l_turn (volatile! nil) l_maxTurn (volatile! nil)](JR/method
            (if (not (GDLinkedGrid_Motion/jm_moving_0 this))
                (do
                (JR/jreturn)))
            (vreset! l_dt (/ (double (double (JR/c2i l_millis))) 1000.0))
            (JR/fset this :speed (min l_maximum (JR/add (JR/fget this :speed) (* l_acceleration @l_dt))))
            (vreset! l_target (JR/invoke (JR/fget this :path) :jm_get_1 (JR/fget this :next)))
            (vreset! l_dx (- (double (JR/c2i (JR/aget* @l_target 0))) (JR/fget this :x)))
            (vreset! l_dy (- (double (JR/c2i (JR/aget* @l_target 1))) (JR/fget this :y)))
            (vreset! l_remaining (java.lang.Math/hypot (double @l_dx) (double @l_dy)))
            (vreset! l_travel (* (JR/fget this :speed) @l_dt))
            (JR/fset this :atNode (<= @l_remaining @l_travel))
            (if (JR/fget this :atNode)
                (do
                (JR/fset this :x (double (JR/c2i (JR/aget* @l_target 0))))
                (JR/fset this :y (double (JR/c2i (JR/aget* @l_target 1))))
                (JR/finc this :next 1 :int false)
                (if (not (GDLinkedGrid_Motion/jm_moving_0 this))
                    (do
                    (JR/fset this :speed 0.0))))
                (do
                (JR/fset this :x (JR/add (JR/fget this :x) (/ (double (* @l_dx @l_travel)) @l_remaining)))
                (JR/fset this :y (JR/add (JR/fget this :y) (/ (double (* @l_dy @l_travel)) @l_remaining)))))
            (if l_rotate
                (do
                (vreset! l_heading (JR/add (java.lang.Math/toDegrees (double (java.lang.Math/atan2 (double @l_dy) (double @l_dx)))) l_offset))
                (vreset! l_angle (double (JR/c2i (JR/invoke (JR/fget l_actor :gdObject) :jm_Angle_0))))
                (vreset! l_turn (java.lang.Math/IEEEremainder (double (- @l_heading @l_angle)) (double 360)))
                (vreset! l_maxTurn (* l_rotationSpeed @l_dt))
                (JR/invoke (JR/fget l_actor :gdObject) :jm_setAngle_2 (JR/i16 (java.lang.Math/round (double (JR/add @l_angle (max (- @l_maxTurn) (min @l_maxTurn @l_turn)))))) l_actor)))
            (JR/invoke l_actor :jm_setPosition_3 (JR/i32 (java.lang.Math/round (double (JR/fget this :x)))) (JR/i32 (java.lang.Math/round (double (JR/fget this :y)))) (JR/invoke l_actor :jm_getZP_0))
            (JR/invoke l_actor :jm_updateGDObject_1 0))))
(JR/signature 'GDLinkedGrid_Motion :jm_step_7 "Lorg/allbinary/game/layer/GDGameLayer;JDDZDD" 'jm_step_7)



