;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;; Event extension implemented with tile coordinates. Positive cells are one-based room IDs. 
(ns GDDungeonGenerator)

(JR/register 'GDDungeonGenerator nil '[])

(def jsv_CORRIDOR (atom 0))
(def jsv_FLOOR (atom 0))
(def jsv_MAX_CELLS (atom 0))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_CORRIDOR [] (JR/ensure-init jclinit-state jclinit) @jsv_CORRIDOR)
(defn jstatic_set_CORRIDOR [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_CORRIDOR v))
(defn jstatic_FLOOR [] (JR/ensure-init jclinit-state jclinit) @jsv_FLOOR)
(defn jstatic_set_FLOOR [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_FLOOR v))
(defn jstatic_MAX_CELLS [] (JR/ensure-init jclinit-state jclinit) @jsv_MAX_CELLS)
(defn jstatic_set_MAX_CELLS [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_MAX_CELLS v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_CORRIDOR (unchecked-int (unchecked-negate (JR/c2i 1))))
    (reset! jsv_FLOOR (unchecked-int (unchecked-negate (JR/c2i 2))))
    (reset! jsv_MAX_CELLS 65536)
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :random nil)
  (JR/fdefault this :width 0)
  (JR/fdefault this :height 0)
  (JR/fdefault this :tiles nil)
  (JR/fdefault this :rooms nil)
  (JR/fdefault this :steps 0)
  (JR/fdefault this :restarts 0)
    (JR/fset this :rooms (JR/jvm-new java.util.ArrayList))
  this)

    
(defn jinit_3 [this p_width p_height p_random]
  (let [ l_width p_width l_height p_height l_random p_random]
    nil (jinitfields this)
        (if (or (or (< l_width 3) (< l_height 3)) (> l_width (JR/idiv (GDDungeonGenerator/jstatic_MAX_CELLS) l_height)))
            (do
            (JR/jthrow (JR/jvm-new java.lang.IllegalArgumentException "Invalid dungeon grid"))))
        (JR/fset this :width l_width)
        (JR/fset this :height l_height)
        (JR/fset this :tiles (JR/anew "INT" 1 (unchecked-int (unchecked-multiply l_width l_height))))
        (JR/fset this :random l_random))
  this)

(defn jnew_3 [p_width p_height p_random ]
  (let [o (JR/alloc 'GDDungeonGenerator)] (jinit_3 o p_width p_height p_random) o))

    
(defn jm_range_2 [this p_min p_max]
  (let [ l_min p_min l_max p_max]
        (unchecked-int (unchecked-add l_min (JR/invoke (JR/fget this :random) :jm_nextInt_1 (max 1 (unchecked-int (unchecked-add (unchecked-int (unchecked-subtract l_max l_min)) 1))))))))
(JR/signature 'GDDungeonGenerator :jm_range_2 "II" 'jm_range_2)

    
(defn jm_free_4 [this p_x p_y p_w p_h]
  (let [ l_x p_x l_y p_y l_w p_w l_h p_h l_col (volatile! nil) l_row (volatile! nil)](JR/method
        (do (vreset! l_row (unchecked-int (unchecked-subtract l_y 1)))
            (JR/jfor false false (<= @l_row (unchecked-int (unchecked-add l_y l_h))) (do (JR/vinc l_row 1 :int false))
            (do (vreset! l_col (unchecked-int (unchecked-subtract l_x 1)))
                (JR/jfor false false (<= @l_col (unchecked-int (unchecked-add l_x l_w))) (do (JR/vinc l_col 1 :int false))
                (if (not (== (JR/aget* (JR/fget this :tiles) (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply @l_row (JR/fget this :width))) @l_col))) 0))
                    (do
                    (JR/jreturn false)))))))
        true)))
(JR/signature 'GDDungeonGenerator :jm_free_4 "IIII" 'jm_free_4)

    
(defn jm_rooms_9 [this p_count p_minW p_maxW p_minH p_maxH p_attempts p_thickness p_loop p_extra]
  (let [ l_count p_count l_minW p_minW l_maxW p_maxW l_minH p_minH l_maxH p_maxH l_attempts p_attempts l_thickness p_thickness l_loop p_loop l_extra p_extra l_w (volatile! nil) l_h (volatile! nil) l_x (volatile! nil) l_y (volatile! nil) l_col (volatile! nil) l_row (volatile! nil) l_attempt (volatile! nil) l_size (volatile! nil) l_i (volatile! nil) l_start (volatile! nil)](JR/method
        (if (or (> l_minW (unchecked-int (unchecked-subtract (JR/fget this :width) 2))) (> l_minH (unchecked-int (unchecked-subtract (JR/fget this :height) 2))))
            (do
            (JR/jreturn)))
        (do (vreset! l_attempt 0)
            (JR/jfor false true (and (< @l_attempt l_attempts) (< (JR/invoke (JR/fget this :rooms) :jm_size_0) l_count)) (do (JR/vinc l_attempt 1 :int false))
            (vreset! l_w (GDDungeonGenerator/jm_range_2 this (max 1 l_minW) (min (unchecked-int (unchecked-subtract (JR/fget this :width) 2)) l_maxW)))
            (vreset! l_h (GDDungeonGenerator/jm_range_2 this (max 1 l_minH) (min (unchecked-int (unchecked-subtract (JR/fget this :height) 2)) l_maxH)))
            (vreset! l_x (GDDungeonGenerator/jm_range_2 this 1 (unchecked-int (unchecked-subtract (unchecked-int (unchecked-subtract (JR/fget this :width) @l_w)) 1))))
            (vreset! l_y (GDDungeonGenerator/jm_range_2 this 1 (unchecked-int (unchecked-subtract (unchecked-int (unchecked-subtract (JR/fget this :height) @l_h)) 1))))
            (if (not (GDDungeonGenerator/jm_free_4 this @l_x @l_y @l_w @l_h))
                (do
                (JR/jcontinue)))
            (JR/invoke (JR/fget this :rooms) :jm_add_1 (JR/afrom "INT" 1 [@l_x @l_y @l_w @l_h]))
            (do (vreset! l_row @l_y)
                (JR/jfor false false (< @l_row (unchecked-int (unchecked-add @l_y @l_h))) (do (JR/vinc l_row 1 :int false))
                (do (vreset! l_col @l_x)
                    (JR/jfor false false (< @l_col (unchecked-int (unchecked-add @l_x @l_w))) (do (JR/vinc l_col 1 :int false))
                    (JR/aset* (JR/fget this :tiles) (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply @l_row (JR/fget this :width))) @l_col)) (JR/invoke (JR/fget this :rooms) :jm_size_0))))))))
        (vreset! l_size (JR/invoke (JR/fget this :rooms) :jm_size_0))
        (if (< @l_size 2)
            (do
            (JR/jreturn)))
        (do (vreset! l_i 1)
            (JR/jfor false false (< @l_i @l_size) (do (JR/vinc l_i 1 :int false))
            (GDDungeonGenerator/jm_join_3 this (unchecked-int (unchecked-subtract @l_i 1)) @l_i l_thickness)))
        (if (and l_loop (> @l_size 2))
            (do
            (GDDungeonGenerator/jm_join_3 this (unchecked-int (unchecked-subtract @l_size 1)) 0 l_thickness)))
        (do (vreset! l_i 0)
            (JR/jfor false false (< @l_i l_extra) (do (JR/vinc l_i 1 :int false))
            (vreset! l_start (JR/invoke (JR/fget this :random) :jm_nextInt_1 @l_size))
            (GDDungeonGenerator/jm_join_3 this @l_start (rem (unchecked-int (unchecked-add @l_start (GDDungeonGenerator/jm_range_2 this 1 (unchecked-int (unchecked-subtract @l_size 1))))) @l_size) l_thickness))))))
(JR/signature 'GDDungeonGenerator :jm_rooms_9 "IIIIIIIZI" 'jm_rooms_9)

    
(defn jm_join_3 [this p_from p_to p_thickness]
  (let [ l_from p_from l_to p_to l_thickness p_thickness l_a (volatile! nil) l_b (volatile! nil) l_x (volatile! nil) l_y (volatile! nil) l_targetX (volatile! nil) l_targetY (volatile! nil) l_horizontal (volatile! nil) l_size (volatile! nil) l_cell (volatile! nil) l_col (volatile! nil) l_row (volatile! nil)]
        (vreset! l_a (JR/invoke (JR/fget this :rooms) :jm_get_1 l_from))
        (vreset! l_b (JR/invoke (JR/fget this :rooms) :jm_get_1 l_to))
        (vreset! l_x (unchecked-int (unchecked-add (JR/aget* @l_a 0) (JR/idiv (JR/aget* @l_a 2) 2))))
        (vreset! l_y (unchecked-int (unchecked-add (JR/aget* @l_a 1) (JR/idiv (JR/aget* @l_a 3) 2))))
        (vreset! l_targetX (unchecked-int (unchecked-add (JR/aget* @l_b 0) (JR/idiv (JR/aget* @l_b 2) 2))))
        (vreset! l_targetY (unchecked-int (unchecked-add (JR/aget* @l_b 1) (JR/idiv (JR/aget* @l_b 3) 2))))
        (vreset! l_horizontal (JR/invoke (JR/fget this :random) :jm_nextBoolean_0))
        (vreset! l_size (max 1 (min l_thickness (min (JR/fget this :width) (JR/fget this :height)))))
        (JR/jwhile false false (or (not (== @l_x @l_targetX)) (not (== @l_y @l_targetY)))
            (if (and (not (== @l_x @l_targetX)) (or @l_horizontal (== @l_y @l_targetY)))
                (do
                (vreset! l_x (unchecked-int (unchecked-add @l_x (if (< @l_x @l_targetX) 1 (unchecked-int (unchecked-negate (JR/c2i 1))))))))
                (do
                (vreset! l_y (unchecked-int (unchecked-add @l_y (if (< @l_y @l_targetY) 1 (unchecked-int (unchecked-negate (JR/c2i 1)))))))))
            (do (vreset! l_row (max 1 (unchecked-int (unchecked-subtract @l_y (JR/idiv @l_size 2)))))
                (JR/jfor false false (< @l_row (min (unchecked-int (unchecked-subtract (JR/fget this :height) 1)) (unchecked-int (unchecked-add @l_y (JR/idiv (unchecked-int (unchecked-add @l_size 1)) 2))))) (do (JR/vinc l_row 1 :int false))
                (do (vreset! l_col (max 1 (unchecked-int (unchecked-subtract @l_x (JR/idiv @l_size 2)))))
                    (JR/jfor false false (< @l_col (min (unchecked-int (unchecked-subtract (JR/fget this :width) 1)) (unchecked-int (unchecked-add @l_x (JR/idiv (unchecked-int (unchecked-add @l_size 1)) 2))))) (do (JR/vinc l_col 1 :int false))
                    (vreset! l_cell (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply @l_row (JR/fget this :width))) @l_col)))
                    (if (== (JR/aget* (JR/fget this :tiles) @l_cell) 0)
                        (do
                        (JR/aset* (JR/fget this :tiles) @l_cell (GDDungeonGenerator/jstatic_CORRIDOR))))))))
            (JR/finc this :steps 1 :int false))))
(JR/signature 'GDDungeonGenerator :jm_join_3 "III" 'jm_join_3)

    
(defn jm_cave_3 [this p_fraction p_brush p_border]
  (let [ l_fraction p_fraction l_brush p_brush l_border p_border l_margin (volatile! nil) l_target (volatile! nil) l_frontier (volatile! nil) l_queued (volatile! nil) l_center (volatile! nil) l_head (volatile! nil) l_active (volatile! nil) l_carved (volatile! nil) l_retraced (volatile! nil) l_directions (volatile! nil) l_size (volatile! nil) l_index (volatile! nil) l_previous (volatile! nil) l_x (volatile! nil) l_y (volatile! nil) l_cell (volatile! nil) l_next (volatile! nil) l_nx (volatile! nil) l_ny (volatile! nil) l_ (volatile! nil) l_delta (volatile! nil) l_col (volatile! nil) l_row (volatile! nil)](JR/method
        (vreset! l_margin (max 1 l_border))
        (if (> @l_margin (JR/div (- (min (JR/fget this :width) (JR/fget this :height)) 1) 2))
            (do
            (JR/jreturn)))
        (vreset! l_target (min (unchecked-int (unchecked-multiply (unchecked-int (unchecked-subtract (JR/fget this :width) (unchecked-int (unchecked-multiply 2 @l_margin)))) (unchecked-int (unchecked-subtract (JR/fget this :height) (unchecked-int (unchecked-multiply 2 @l_margin)))))) (JR/i32 (java.lang.Math/round (double (* (min 1 l_fraction) (JR/alen (JR/fget this :tiles))))))))
        (vreset! l_frontier (JR/anew "INT" 1 (JR/alen (JR/fget this :tiles))))
        (vreset! l_queued (JR/anew "BOOLEAN" 1 (JR/alen (JR/fget this :tiles))))
        (vreset! l_center (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply (JR/idiv (JR/fget this :height) 2) (JR/fget this :width))) (JR/idiv (JR/fget this :width) 2))))
        (vreset! l_head @l_center)
        (JR/aset* @l_frontier 0 @l_head)
        (JR/aset* @l_queued @l_head true)
        (vreset! l_active 1)
        (vreset! l_carved 0)
        (vreset! l_retraced 0)
        (vreset! l_directions (JR/afrom "INT" 1 [1 (unchecked-int (unchecked-negate (JR/c2i 1))) (JR/fget this :width) (unchecked-int (unchecked-negate (JR/c2i (JR/fget this :width))))]))
        (vreset! l_size (max 1 (min l_brush (min (JR/fget this :width) (JR/fget this :height)))))
        (JR/jwhile false true (and (< @l_carved @l_target) (> @l_active 0))
            (if (>= @l_retraced (unchecked-int (unchecked-multiply @l_size 4)))
                (do
                (vreset! l_index (JR/invoke (JR/fget this :random) :jm_nextInt_1 @l_active))
                (vreset! l_head (JR/aget* @l_frontier @l_index))
                (JR/aset* @l_frontier @l_index (JR/aget* @l_frontier (JR/vinc l_active -1 :int false)))
                (if (not (== (JR/aget* (JR/fget this :tiles) @l_head) 0))
                    (do
                    (JR/jcontinue)))
                (JR/finc this :restarts 1 :int false)))
            (vreset! l_previous @l_carved)
            (vreset! l_x (rem @l_head (JR/fget this :width)))
            (vreset! l_y (JR/idiv @l_head (JR/fget this :width)))
            (do (vreset! l_row (max @l_margin (unchecked-int (unchecked-subtract @l_y (JR/idiv @l_size 2)))))
                (JR/jfor false false (< @l_row (min (unchecked-int (unchecked-subtract (JR/fget this :height) @l_margin)) (unchecked-int (unchecked-add @l_y (JR/idiv (unchecked-int (unchecked-add @l_size 1)) 2))))) (do (JR/vinc l_row 1 :int false))
                (do (vreset! l_col (max @l_margin (unchecked-int (unchecked-subtract @l_x (JR/idiv @l_size 2)))))
                    (JR/jfor false true (< @l_col (min (unchecked-int (unchecked-subtract (JR/fget this :width) @l_margin)) (unchecked-int (unchecked-add @l_x (JR/idiv (unchecked-int (unchecked-add @l_size 1)) 2))))) (do (JR/vinc l_col 1 :int false))
                    (vreset! l_cell (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply @l_row (JR/fget this :width))) @l_col)))
                    (if (not (== (JR/aget* (JR/fget this :tiles) @l_cell) 0))
                        (do
                        (JR/jcontinue)))
                    (JR/aset* (JR/fget this :tiles) @l_cell (GDDungeonGenerator/jstatic_FLOOR))
                    (JR/vinc l_carved 1 :int false)
                    (let [jfe_N95492 @l_directions jfi_N95492 (volatile! 0)]
                        (JR/jfor false false (< @jfi_N95492 (JR/alen jfe_N95492)) (vswap! jfi_N95492 inc) (vreset! l_delta (JR/aget* jfe_N95492 @jfi_N95492))
                        (vreset! l_next (unchecked-int (unchecked-add @l_cell @l_delta)))
                        (vreset! l_nx (rem @l_next (JR/fget this :width)))
                        (vreset! l_ny (JR/idiv @l_next (JR/fget this :width)))
                        (if (and (and (and (and (and (not (JR/aget* @l_queued @l_next)) (== (JR/aget* (JR/fget this :tiles) @l_next) 0)) (>= @l_nx @l_margin)) (< @l_nx (unchecked-int (unchecked-subtract (JR/fget this :width) @l_margin)))) (>= @l_ny @l_margin)) (< @l_ny (unchecked-int (unchecked-subtract (JR/fget this :height) @l_margin))))
                            (do
                            (JR/aset* @l_frontier (JR/vinc l_active 1 :int true) @l_next)
                            (JR/aset* @l_queued @l_next true)))))))))
            (JR/finc this :steps 1 :int false)
            (vreset! l_retraced (if (== @l_previous @l_carved) (unchecked-int (unchecked-add @l_retraced 1)) 0))
            (vreset! l_next (unchecked-int (unchecked-add @l_head (JR/aget* @l_directions (JR/invoke (JR/fget this :random) :jm_nextInt_1 4)))))
            (if (or (or (or (< (rem @l_next (JR/fget this :width)) @l_margin) (>= (rem @l_next (JR/fget this :width)) (unchecked-int (unchecked-subtract (JR/fget this :width) @l_margin)))) (< (JR/idiv @l_next (JR/fget this :width)) @l_margin)) (>= (JR/idiv @l_next (JR/fget this :width)) (unchecked-int (unchecked-subtract (JR/fget this :height) @l_margin))))
                (do
                (vreset! l_head @l_center)
                (JR/finc this :restarts 1 :int false))
                (do
                (vreset! l_head @l_next)))))))
(JR/signature 'GDDungeonGenerator :jm_cave_3 "DII" 'jm_cave_3)

    
(defn jm_neighbors_1 [this p_cell]
  (let [ l_cell p_cell l_count (volatile! nil) l_x (volatile! nil) l_y (volatile! nil) l_adjacent (volatile! nil) l_dx (volatile! nil) l_dy (volatile! nil)]
        (vreset! l_count 0)
        (do (vreset! l_dy (unchecked-int (unchecked-negate (JR/c2i 1))))
            (JR/jfor false false (<= @l_dy 1) (do (JR/vinc l_dy 1 :int false))
            (do (vreset! l_dx (unchecked-int (unchecked-negate (JR/c2i 1))))
                (JR/jfor false true (<= @l_dx 1) (do (JR/vinc l_dx 1 :int false))
                (vreset! l_x (unchecked-int (unchecked-add (rem l_cell (JR/fget this :width)) @l_dx)))
                (vreset! l_y (unchecked-int (unchecked-add (JR/idiv l_cell (JR/fget this :width)) @l_dy)))
                (if (or (or (or (or (and (== @l_dx 0) (== @l_dy 0)) (< @l_x 0)) (< @l_y 0)) (>= @l_x (JR/fget this :width))) (>= @l_y (JR/fget this :height)))
                    (do
                    (JR/jcontinue)))
                (vreset! l_adjacent (JR/aget* (JR/fget this :tiles) (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply @l_y (JR/fget this :width))) @l_x))))
                (if (not (== @l_adjacent 0))
                    (do
                    (JR/vinc l_count 1 :int false)))))))
        @l_count))
(JR/signature 'GDDungeonGenerator :jm_neighbors_1 "I" 'jm_neighbors_1)

    
(defn jm_entrance_1 [this p_cell]
  (let [ l_cell p_cell]
        (and (== (JR/aget* (JR/fget this :tiles) l_cell) (GDDungeonGenerator/jstatic_CORRIDOR)) (or (or (or (> (JR/aget* (JR/fget this :tiles) (unchecked-int (unchecked-subtract l_cell 1))) 0) (> (JR/aget* (JR/fget this :tiles) (unchecked-int (unchecked-add l_cell 1))) 0)) (> (JR/aget* (JR/fget this :tiles) (unchecked-int (unchecked-subtract l_cell (JR/fget this :width)))) 0)) (> (JR/aget* (JR/fget this :tiles) (unchecked-int (unchecked-add l_cell (JR/fget this :width)))) 0)))))
(JR/signature 'GDDungeonGenerator :jm_entrance_1 "I" 'jm_entrance_1)

    
(defn jm_enabled_1 [p_value]
  (let [this nil l_value p_value]
        (or (or (JR/invoke "yes" :jm_equalsIgnoreCase_1 l_value) (JR/invoke "true" :jm_equalsIgnoreCase_1 l_value)) (JR/sequals "1" l_value))))

    
(defn jm_generate_4 [p_call p_cave p_objects p_images]
  (let [this nil l_call p_call l_cave p_cave l_objects p_objects l_images p_images l_tile (volatile! nil) l_width (volatile! nil) l_height (volatile! nil) l_map (volatile! nil) l_layer (volatile! nil) l_clear (volatile! nil) l_floor (volatile! nil) l_wall (volatile! nil) l_state (volatile! nil) l_preview (volatile! nil) l_bounds (volatile! nil) l_room (volatile! nil) l_i (volatile! nil) l_kind (volatile! nil) l_name (volatile! nil) l_item (volatile! nil) l_cell (volatile! nil)](JR/method
        (vreset! l_tile (JR/d2i (JR/invoke l_call :jm_n_1 1)))
        (vreset! l_width (JR/d2i (JR/invoke l_call :jm_n_1 2)))
        (vreset! l_height (JR/d2i (JR/invoke l_call :jm_n_1 3)))
        (if (or (or (or (or (<= @l_tile 0) (< @l_width 3)) (< @l_height 3)) (> @l_width (JR/idiv (GDDungeonGenerator/jstatic_MAX_CELLS) @l_height))) (> @l_tile (JR/div java.lang.Integer/MAX_VALUE (max @l_width @l_height))))
            (do
            (JR/jreturn false)))
        (vreset! l_map (GDDungeonGenerator/jnew_3 @l_width @l_height (JR/fget (JR/fget l_call :state) :instanceRandom)))
        (vreset! l_layer (JR/scall 'GDInstructionOperands :jm_unquote_1 (JR/invoke l_call :jm_p_1 (if l_cave 6 8))))
        (vreset! l_clear (GDDungeonGenerator/jm_enabled_1 (JR/invoke l_call :jm_p_1 (if l_cave 11 19))))
        (vreset! l_floor (JR/invoke l_call :jm_p_1 5))
        (vreset! l_wall (JR/invoke l_call :jm_p_1 (if l_cave 12 20)))
        (if (or (not (JR/invoke l_objects :jm_containsKey_1 @l_floor)) (and (not l_cave) (not (JR/invoke l_objects :jm_containsKey_1 (JR/invoke l_call :jm_p_1 6)))))
            (do
            (JR/jreturn false)))
        (if l_cave
            (do
            (JR/invoke @l_map :jm_cave_3 (JR/invoke l_call :jm_n_1 8) (JR/d2i (JR/invoke l_call :jm_n_1 9)) (JR/d2i (JR/invoke l_call :jm_n_1 10))))
            (do
            (JR/invoke @l_map :jm_rooms_9 (JR/d2i (JR/invoke l_call :jm_n_1 7)) (JR/d2i (JR/invoke l_call :jm_n_1 9)) (JR/d2i (JR/invoke l_call :jm_n_1 10)) (JR/d2i (JR/invoke l_call :jm_n_1 11)) (JR/d2i (JR/invoke l_call :jm_n_1 12)) (JR/d2i (JR/invoke l_call :jm_n_1 15)) (JR/d2i (JR/invoke l_call :jm_n_1 17)) (GDDungeonGenerator/jm_enabled_1 (JR/invoke l_call :jm_p_1 16)) (JR/d2i (JR/invoke l_call :jm_n_1 18)))))
        (JR/invoke (JR/fget l_call :variables) :jm_set_3 (JR/fget l_call :scene) "__DungeonGenerator.StepsTaken" (JR/fget @l_map :steps))
        (JR/invoke (JR/fget l_call :variables) :jm_set_3 (JR/fget l_call :scene) "__DungeonGenerator.WalkerRestarts" (JR/fget @l_map :restarts))
        (vreset! l_state (JR/fget l_call :state))
        (if (JR/invoke (JR/fget @l_state :dungeonLayers) :jm_add_1 @l_layer)
            (do
            (JR/invoke @l_state :jm_centerWorldView_3 @l_layer (JR/idiv (unchecked-int (unchecked-subtract (unchecked-int (unchecked-multiply @l_width @l_tile)) (JR/invoke (JR/fget l_call :util) :jm_SceneWindowWidth_0))) 2) (JR/idiv (unchecked-int (unchecked-subtract (unchecked-int (unchecked-multiply @l_height @l_tile)) (JR/invoke (JR/fget l_call :util) :jm_SceneWindowHeight_0))) 2))
            (vreset! l_preview (JR/invoke l_call :jm_numericVariable_2 (JR/fget l_call :scene) "ZoomTarget"))
            (if (> @l_preview 0.0)
                (do
                (JR/invoke @l_state :jm_setCameraZoom_2 @l_layer @l_preview)))))
        (do (vreset! l_i 0)
            (JR/jfor false false (< @l_i (JR/invoke (JR/fget @l_map :rooms) :jm_size_0)) (do (JR/vinc l_i 1 :int false))
            (vreset! l_bounds (JR/invoke (JR/fget @l_map :rooms) :jm_get_1 @l_i))
            (vreset! l_room (GDDungeonGenerator/jm_place_8 @l_state (JR/invoke l_objects :jm_get_1 @l_floor) (JR/invoke l_images :jm_get_1 @l_floor) @l_layer (unchecked-int (unchecked-multiply @l_tile (JR/aget* @l_bounds 0))) (unchecked-int (unchecked-multiply @l_tile (JR/aget* @l_bounds 1))) (unchecked-int (unchecked-multiply @l_tile (JR/aget* @l_bounds 2))) (unchecked-int (unchecked-multiply @l_tile (JR/aget* @l_bounds 3)))))
            (JR/invoke (JR/fget @l_state :variables) :jm_set_3 (JR/fget @l_room :gdObject) "__DungeonGenerator.RoomID" (unchecked-int (unchecked-add @l_i 1)))
            (JR/invoke (JR/fget @l_state :variables) :jm_set_3 (JR/fget @l_room :gdObject) "__DungeonGenerator.RoomWidth" (JR/aget* @l_bounds 2))
            (JR/invoke (JR/fget @l_state :variables) :jm_set_3 (JR/fget @l_room :gdObject) "__DungeonGenerator.RoomHeight" (JR/aget* @l_bounds 3))
            (JR/invoke (JR/fget @l_state :variables) :jm_set_3 (JR/fget @l_room :gdObject) "__DungeonGenerator.Visited" true)))
        (do (vreset! l_cell 0)
            (JR/jfor false true (< @l_cell (JR/alen (JR/fget @l_map :tiles))) (do (JR/vinc l_cell 1 :int false))
            (vreset! l_kind (JR/aget* (JR/fget @l_map :tiles) @l_cell))
            (if (> @l_kind 0)
                (do
                (JR/jcontinue)))
            (vreset! l_name nil)
            (if (== @l_kind (GDDungeonGenerator/jstatic_FLOOR))
                (do
                (vreset! l_name @l_floor))
                (if (== @l_kind (GDDungeonGenerator/jstatic_CORRIDOR))
                (do
                (vreset! l_name (JR/invoke l_call :jm_p_1 6)))
                (if (and (JR/invoke l_objects :jm_containsKey_1 @l_wall) (not (== (JR/invoke @l_map :jm_neighbors_1 @l_cell) 0)))
                (do
                (vreset! l_name @l_wall))
                (if (and (not @l_clear) (JR/invoke l_objects :jm_containsKey_1 (JR/invoke l_call :jm_p_1 4)))
                (do
                (vreset! l_name (JR/invoke l_call :jm_p_1 4)))
                (do
                (JR/jcontinue))))))
            (vreset! l_item (GDDungeonGenerator/jm_place_8 @l_state (JR/invoke l_objects :jm_get_1 @l_name) (JR/invoke l_images :jm_get_1 @l_name) @l_layer (unchecked-int (unchecked-multiply @l_tile (rem @l_cell @l_width))) (unchecked-int (unchecked-multiply @l_tile (JR/idiv @l_cell @l_width))) @l_tile @l_tile))
            (if (== @l_kind (GDDungeonGenerator/jstatic_CORRIDOR))
                (do
                (JR/invoke (JR/fget @l_state :variables) :jm_set_3 (JR/fget @l_item :gdObject) "__DungeonGenerator.IsRoomEntrance" (if (JR/invoke @l_map :jm_entrance_1 @l_cell) 1 0)))
                (if (and (== @l_kind (GDDungeonGenerator/jstatic_FLOOR)) (GDDungeonGenerator/jm_enabled_1 (JR/invoke l_call :jm_p_1 13)))
                (do
                (JR/invoke (JR/fget @l_state :variables) :jm_set_3 (JR/fget @l_item :gdObject) "__DungeonGenerator.Neighbors" (JR/invoke @l_map :jm_neighbors_1 @l_cell)))))))
        true)))

    
(defn jm_place_8 [p_state p_factory p_image p_layer p_x p_y p_width p_height]
  (let [this nil l_state p_state l_factory p_factory l_image p_image l_layer p_layer l_x p_x l_y p_y l_width p_width l_height p_height l_item (volatile! nil)]
        (vreset! l_item (JR/invoke l_factory :jm_createSized_7 l_state l_x l_y l_layer l_width l_height (if (JR/invoke l_image :jm_isEmpty_0) (JR/sget 'GDObject "NO_SHARED_FRAME") (JR/invoke l_state :jm_worldImage_1 l_image))))
        (JR/invoke @l_item :jm_setTextGeometry_2 l_width l_height)
        (JR/fset @l_item :viewZoom (JR/invoke l_state :jm_cameraZoom_1 l_layer))
        (JR/fset @l_item :viewOriginX (JR/invoke l_state :jm_cameraLeft_1 l_layer))
        (JR/fset @l_item :viewOriginY (JR/invoke l_state :jm_cameraTop_1 l_layer))
        @l_item))



