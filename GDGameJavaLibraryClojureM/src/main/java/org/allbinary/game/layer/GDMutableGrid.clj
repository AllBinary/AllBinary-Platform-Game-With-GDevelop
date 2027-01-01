;; Generated Code Do Not Modify
;; package org.allbinary.game.layer

;; One editable square-tile layer, with shared visual and platform state. 
(ns GDMutableGrid)

(JR/register 'GDMutableGrid nil '[])

(def jsv_EMPTY (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_EMPTY [] (JR/ensure-init jclinit-state jclinit) @jsv_EMPTY)
(defn jstatic_set_EMPTY [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_EMPTY v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_EMPTY (GDMutableGrid/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :columns 0)
  (JR/fdefault this :rows 0)
  (JR/fdefault this :size 0)
  (JR/fdefault this :stride 0)
  (JR/fdefault this :ids nil)
  (JR/fdefault this :source nil)
  (JR/fdefault this :picture nil)
  (JR/fdefault this :solid nil)
  (JR/fdefault this :bounds nil)
    (JR/fset this :ids (JR/anew "INT" 1 0))
    (JR/fset this :source (JR/anew "INT" 1 0))
    (JR/fset this :picture (JR/anew "INT" 1 0))
    (JR/fset this :solid (JR/anew "BOOLEAN" 1 0))
    (JR/fset this :bounds (JR/anew "INT" 1 0))
  this)

    
(defn jinit_0 [this]
  (let []
    nil (jinitfields this)
        nil)
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GDMutableGrid)] (jinit_0 o) o))

    
(defn jinit_7 [this p_map p_resource p_columns p_rows p_size p_cells p_collision]
  (let [ l_map p_map l_resource p_resource l_columns p_columns l_rows p_rows l_size p_size l_cells p_cells l_collision p_collision l_image (volatile! nil) l_ (volatile! nil) l_token (volatile! nil) l_tokens (volatile! nil) l_i (volatile! nil)]
    nil (jinitfields this)
        (JR/fset this :columns l_columns)
        (JR/fset this :rows l_rows)
        (JR/fset this :size l_size)
        (vreset! l_image (JR/scall 'GDWorldImage :jm_load_1 l_resource))
        (JR/fset this :stride (JR/invoke @l_image :jm_getWidth_0))
        (JR/fset this :source (JR/anew "INT" 1 (unchecked-int (unchecked-multiply (JR/fget this :stride) (JR/invoke @l_image :jm_getHeight_0)))))
        (JR/invoke @l_image :jm_getRGB_7 (JR/fget this :source) 0 (JR/fget this :stride) 0 0 (JR/fget this :stride) (JR/invoke @l_image :jm_getHeight_0))
        (JR/fset this :solid (JR/anew "BOOLEAN" 1 (unchecked-int (unchecked-multiply (JR/idiv (JR/fget this :stride) l_size) (JR/idiv (JR/invoke @l_image :jm_getHeight_0) l_size)))))
        (let [jfe_N83759 (JR/invoke l_collision :jm_split_1 ",") jfi_N83759 (volatile! 0)]
            (JR/jfor false false (< @jfi_N83759 (JR/alen jfe_N83759)) (vswap! jfi_N83759 inc) (vreset! l_token (JR/aget* jfe_N83759 @jfi_N83759))
            (if (not (JR/invoke (JR/invoke @l_token :jm_trim_0) :jm_isEmpty_0))
                (do
                (JR/aset* (JR/fget this :solid) (java.lang.Integer/parseInt (JR/invoke @l_token :jm_trim_0)) true)))))
        (JR/fset this :picture (JR/anew "INT" 1 (unchecked-int (unchecked-multiply (unchecked-int (unchecked-multiply (unchecked-int (unchecked-multiply l_columns l_rows)) l_size)) l_size))))
        (vreset! l_tokens (JR/invoke l_cells :jm_split_1 ","))
        (if (not (== (JR/alen @l_tokens) (unchecked-int (unchecked-multiply l_columns l_rows))))
            (do
            (JR/jthrow (JR/jvm-new java.lang.IllegalArgumentException "Bad grid length"))))
        (JR/fset this :ids (JR/anew "INT" 1 (JR/alen @l_tokens)))
        (do (vreset! l_i 0)
            (JR/jfor false false (< @l_i (JR/alen (JR/fget this :ids))) (do (JR/vinc l_i 1 :int false))
            (JR/aset* (JR/fget this :ids) @l_i (java.lang.Integer/parseInt (JR/aget* @l_tokens @l_i)))
            (GDMutableGrid/jm_copyCell_1 this @l_i)))
        (GDMutableGrid/jm_rebuild_1 this l_map))
  this)

(defn jnew_7 [p_map p_resource p_columns p_rows p_size p_cells p_collision ]
  (let [o (JR/alloc 'GDMutableGrid)] (jinit_7 o p_map p_resource p_columns p_rows p_size p_cells p_collision) o))

    
(defn jm_copyCell_1 [this p_at]
  (let [ l_at p_at l_id (volatile! nil) l_across (volatile! nil) l_from (volatile! nil) l_width (volatile! nil) l_to (volatile! nil) l_y (volatile! nil)]
        (vreset! l_id (JR/aget* (JR/fget this :ids) l_at))
        (vreset! l_across (JR/idiv (JR/fget this :stride) (JR/fget this :size)))
        (vreset! l_from (unchecked-int (unchecked-multiply (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply (JR/idiv @l_id @l_across) (JR/fget this :stride))) (rem @l_id @l_across))) (JR/fget this :size))))
        (vreset! l_width (unchecked-int (unchecked-multiply (JR/fget this :columns) (JR/fget this :size))))
        (vreset! l_to (unchecked-int (unchecked-multiply (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply (JR/idiv l_at (JR/fget this :columns)) @l_width)) (rem l_at (JR/fget this :columns)))) (JR/fget this :size))))
        (do (vreset! l_y 0)
            (JR/jfor false false (< @l_y (JR/fget this :size)) (do (JR/vinc l_y 1 :int false))
            (if (< @l_id 0)
                (do
                (java.util.Arrays/fill (JR/fget this :picture) (unchecked-int (unchecked-add @l_to (unchecked-int (unchecked-multiply @l_y @l_width)))) (unchecked-int (unchecked-add (unchecked-int (unchecked-add @l_to (unchecked-int (unchecked-multiply @l_y @l_width)))) (JR/fget this :size))) 0))
                (do
                (JR/arraycopy (JR/fget this :source) (unchecked-int (unchecked-add @l_from (unchecked-int (unchecked-multiply @l_y (JR/fget this :stride))))) (JR/fget this :picture) (unchecked-int (unchecked-add @l_to (unchecked-int (unchecked-multiply @l_y @l_width)))) (JR/fget this :size))))))))
(JR/signature 'GDMutableGrid :jm_copyCell_1 "I" 'jm_copyCell_1)

    
(defn jm_rebuild_1 [this p_map]
  (let [ l_map p_map l_rectangles (volatile! nil) l_used (volatile! nil) l_id (volatile! nil) l_x (volatile! nil) l_y (volatile! nil) l_left (volatile! nil) l_top (volatile! nil) l_i (volatile! nil) l_r (volatile! nil)]
        (JR/invoke (JR/aget* (JR/fget l_map :worldImage) 0) :jm_setFrame_1 (JR/fget this :picture))
        (vreset! l_rectangles (JR/anew "INT" 1 (unchecked-int (unchecked-multiply (JR/alen (JR/fget this :ids)) 4))))
        (vreset! l_used 0)
        (do (vreset! l_i 0)
            (JR/jfor false true (< @l_i (JR/alen (JR/fget this :ids))) (do (JR/vinc l_i 1 :int false))
            (vreset! l_id (JR/aget* (JR/fget this :ids) @l_i))
            (if (or (< @l_id 0) (not (JR/aget* (JR/fget this :solid) @l_id)))
                (do
                (JR/jcontinue)))
            (vreset! l_x (rem @l_i (JR/fget this :columns)))
            (vreset! l_y (JR/idiv @l_i (JR/fget this :columns)))
            (vreset! l_left (JR/div (* @l_x (JR/fget (JR/fget l_map :gdObject) :width)) (JR/fget this :columns)))
            (vreset! l_top (JR/div (* @l_y (JR/fget (JR/fget l_map :gdObject) :height)) (JR/fget this :rows)))
            (JR/aset* @l_rectangles (JR/vinc l_used 1 :int true) @l_left)
            (JR/aset* @l_rectangles (JR/vinc l_used 1 :int true) @l_top)
            (JR/aset* @l_rectangles (JR/vinc l_used 1 :int true) (- (JR/div (* (unchecked-int (unchecked-add @l_x 1)) (JR/fget (JR/fget l_map :gdObject) :width)) (JR/fget this :columns)) @l_left))
            (JR/aset* @l_rectangles (JR/vinc l_used 1 :int true) (- (JR/div (* (unchecked-int (unchecked-add @l_y 1)) (JR/fget (JR/fget l_map :gdObject) :height)) (JR/fget this :rows)) @l_top))))
        (JR/fset this :bounds (java.util.Arrays/copyOf @l_rectangles @l_used))
        (JR/fset l_map :tileSurfaces (java.util.Arrays/copyOf (JR/fget this :bounds) (JR/alen (JR/fget this :bounds))))
        (do (vreset! l_r 0)
            (JR/jfor false false (< @l_r @l_used) (do (vreset! l_r (unchecked-int (unchecked-add @l_r 4))))
            (JR/aset* (JR/fget l_map :tileSurfaces) (unchecked-int (unchecked-add @l_r 2)) (JR/add (JR/aget* (JR/fget l_map :tileSurfaces) (unchecked-int (unchecked-add @l_r 2))) (JR/aget* (JR/fget l_map :tileSurfaces) @l_r)))
            (JR/aset* (JR/fget l_map :tileSurfaces) (unchecked-int (unchecked-add @l_r 3)) (JR/add (JR/aget* (JR/fget l_map :tileSurfaces) (unchecked-int (unchecked-add @l_r 3))) (JR/aget* (JR/fget l_map :tileSurfaces) (unchecked-int (unchecked-add @l_r 1)))))))))
(JR/signature 'GDMutableGrid :jm_rebuild_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_rebuild_1)

    
(defn jm_at_2 [this p_map p_cursor]
  (let [ l_map p_map l_cursor p_cursor l_x (volatile! nil) l_y (volatile! nil)](JR/method
        (vreset! l_x (unchecked-int (unchecked-subtract (JR/invoke (JR/fget l_cursor :gdObject) :jm_CenterX_0) (JR/invoke (JR/fget l_map :gdObject) :jm_X_0))))
        (vreset! l_y (unchecked-int (unchecked-subtract (JR/invoke (JR/fget l_cursor :gdObject) :jm_CenterY_0) (JR/invoke (JR/fget l_map :gdObject) :jm_Y_0))))
        (if (or (or (or (< @l_x 0) (< @l_y 0)) (>= @l_x (JR/fget (JR/fget l_map :gdObject) :width))) (>= @l_y (JR/fget (JR/fget l_map :gdObject) :height)))
            (do
            (JR/jreturn (unchecked-int (unchecked-negate (JR/c2i 1))))))
        (JR/add (* (JR/div (unchecked-int (unchecked-multiply @l_y (JR/fget this :rows))) (JR/fget (JR/fget l_map :gdObject) :height)) (JR/fget this :columns)) (JR/div (unchecked-int (unchecked-multiply @l_x (JR/fget this :columns))) (JR/fget (JR/fget l_map :gdObject) :width))))))
(JR/signature 'GDMutableGrid :jm_at_2 "Lorg/allbinary/game/layer/GDGameLayer;Lorg/allbinary/game/layer/GDGameLayer;" 'jm_at_2)

    
(defn jm_id_1 [this p_cell]
  (let [ l_cell p_cell]
        (if (or (< l_cell 0) (>= l_cell (JR/alen (JR/fget this :ids)))) (unchecked-int (unchecked-negate (JR/c2i 1))) (JR/aget* (JR/fget this :ids) l_cell))))
(JR/signature 'GDMutableGrid :jm_id_1 "I" 'jm_id_1)

    
(defn jm_set_3 [this p_map p_cell p_value]
  (let [ l_map p_map l_cell p_cell l_value p_value](JR/method
        (if (or (or (or (or (< l_cell 0) (>= l_cell (JR/alen (JR/fget this :ids)))) (< l_value (unchecked-int (unchecked-negate (JR/c2i 1))))) (>= l_value (JR/alen (JR/fget this :solid)))) (== (JR/aget* (JR/fget this :ids) l_cell) l_value))
            (do
            (JR/jreturn)))
        (JR/aset* (JR/fget this :ids) l_cell l_value)
        (GDMutableGrid/jm_copyCell_1 this l_cell)
        (GDMutableGrid/jm_rebuild_1 this l_map))))
(JR/signature 'GDMutableGrid :jm_set_3 "Lorg/allbinary/game/layer/GDGameLayer;II" 'jm_set_3)

    
(defn jm_snap_3 [this p_map p_cursor p_cell]
  (let [ l_map p_map l_cursor p_cursor l_cell p_cell l_x (volatile! nil) l_y (volatile! nil)](JR/method
        (if (< l_cell 0)
            (do
            (JR/jreturn)))
        (vreset! l_x (JR/add (JR/invoke (JR/fget l_map :gdObject) :jm_X_0) (JR/div (* (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply 2 (rem l_cell (JR/fget this :columns)))) 1)) (JR/fget (JR/fget l_map :gdObject) :width)) (unchecked-int (unchecked-multiply 2 (JR/fget this :columns))))))
        (vreset! l_y (JR/add (JR/invoke (JR/fget l_map :gdObject) :jm_Y_0) (JR/div (* (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply 2 (JR/idiv l_cell (JR/fget this :columns)))) 1)) (JR/fget (JR/fget l_map :gdObject) :height)) (unchecked-int (unchecked-multiply 2 (JR/fget this :rows))))))
        (JR/invoke l_cursor :jm_setPosition_3 (- @l_x (JR/div (JR/fget (JR/fget l_cursor :gdObject) :width) 2)) (- @l_y (JR/div (JR/fget (JR/fget l_cursor :gdObject) :height) 2)) (JR/invoke l_cursor :jm_getZP_0))
        (JR/invoke l_cursor :jm_updateGDObject_1 0))))
(JR/signature 'GDMutableGrid :jm_snap_3 "Lorg/allbinary/game/layer/GDGameLayer;Lorg/allbinary/game/layer/GDGameLayer;I" 'jm_snap_3)



