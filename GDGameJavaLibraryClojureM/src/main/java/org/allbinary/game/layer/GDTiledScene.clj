;; Generated Code Do Not Modify
;; package org.allbinary.game.layer

;; Projects the imported Tiled layers and per-cell animation sequences. 
(ns GDTiledScene)

(JR/register 'GDTiledScene nil '[])

(def jsv_EMPTY (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_EMPTY [] (JR/ensure-init jclinit-state jclinit) @jsv_EMPTY)
(defn jstatic_set_EMPTY [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_EMPTY v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_EMPTY (GDTiledScene/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :maps nil)
  (JR/fdefault this :atlas nil)
  (JR/fdefault this :frame nil)
  (JR/fdefault this :stride 0)
  (JR/fdefault this :width 0)
  (JR/fdefault this :height 0)
  (JR/fdefault this :fps 0.0)
  (JR/fdefault this :elapsed 0.0)
  (JR/fdefault this :lastIndex 0)
  (JR/fdefault this :lastMode nil)
  (JR/fdefault this :lastFile nil)
  (JR/fdefault this :lastFrame 0)
  (JR/fdefault this :tick 0)
  (JR/fdefault this :file nil)
  (JR/fdefault this :mode nil)
  (JR/fdefault this :index 0)
  (JR/fdefault this :speed 0.0)
    (JR/fset this :maps (JR/jvm-new java.util.HashMap))
    (JR/fset this :atlas (JR/anew "INT" 1 0))
    (JR/fset this :frame (JR/anew "INT" 1 0))
    (JR/fset this :lastIndex (unchecked-int (unchecked-negate (JR/c2i 1))))
    (JR/fset this :lastMode "")
    (JR/fset this :lastFile "")
    (JR/fset this :lastFrame (unchecked-int (unchecked-negate (JR/c2i 1))))
    (JR/fset this :file "")
    (JR/fset this :mode "")
  this)

    
(defn jinit_0 [this]
  (let []
    nil (jinitfields this)
        nil)
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GDTiledScene)] (jinit_0 o) o))

    
(defn jinit_5 [this p_file p_mode p_index p_fps p_speed]
  (let [ l_file p_file l_mode p_mode l_index p_index l_fps p_fps l_speed p_speed]
    nil (jinitfields this)
        (JR/fset this :file l_file)
        (JR/fset this :mode l_mode)
        (JR/fset this :index l_index)
        (JR/fset this :fps l_fps)
        (JR/fset this :speed l_speed))
  this)

(defn jnew_5 [p_file p_mode p_index p_fps p_speed ]
  (let [o (JR/alloc 'GDTiledScene)] (jinit_5 o p_file p_mode p_index p_fps p_speed) o))

    
(defn jm_add_7 [this p_file p_texture p_w p_h p_tileSize p_animated p_layers]
  (let [ l_file p_file l_texture p_texture l_w p_w l_h p_h l_tileSize p_tileSize l_animated p_animated l_layers p_layers l_source (volatile! nil)]
        (if (== (JR/alen (JR/fget this :atlas)) 0)
            (do
            (vreset! l_source (JR/scall 'GDWorldImage :jm_load_1 l_texture))
            (JR/fset this :stride (JR/invoke @l_source :jm_getWidth_0))
            (JR/fset this :atlas (JR/anew "INT" 1 (unchecked-int (unchecked-multiply (JR/fget this :stride) (JR/invoke @l_source :jm_getHeight_0)))))
            (JR/invoke @l_source :jm_getRGB_7 (JR/fget this :atlas) 0 (JR/fget this :stride) 0 0 (JR/fget this :stride) (JR/invoke @l_source :jm_getHeight_0))
            (JR/fset this :width l_w)
            (JR/fset this :height l_h)
            (JR/fset this :frame (JR/anew "INT" 1 (unchecked-int (unchecked-multiply l_w l_h))))))
        (if (or (not (== (JR/fget this :width) l_w)) (not (== (JR/fget this :height) l_h)))
            (do
            (JR/jthrow (JR/jvm-new java.lang.IllegalArgumentException (str (JR/s "Inconsistent map size ") (JR/s l_file))))))
        (JR/invoke (JR/fget this :maps) :jm_put_2 l_file (GDTiledScene_MapData/jnew_3 l_tileSize l_animated l_layers))))
(JR/signature 'GDTiledScene :jm_add_7 "Ljava/lang/String;Ljava/lang/String;IIIZ[Ljava/lang/String;" 'jm_add_7)

    
(defn jm_update_2 [this p_image p_milliseconds]
  (let [ l_image p_image l_milliseconds p_milliseconds l_map (volatile! nil) l_frames (volatile! nil) l_layer (volatile! nil) l_size (volatile! nil) l_offset (volatile! nil) l_x (volatile! nil) l_y (volatile! nil) l_flags (volatile! nil) l_count (volatile! nil) l_sample (volatile! nil) l_u (volatile! nil) l_v (volatile! nil) l_iy (volatile! nil) l_ix (volatile! nil) l_pixel (volatile! nil) l_dx (volatile! nil) l_dy (volatile! nil) l_i (volatile! nil)](JR/method
        (vreset! l_map (JR/invoke (JR/fget this :maps) :jm_get_1 (JR/fget this :file)))
        (if (nil? @l_map)
            (do
            (JR/jthrow (JR/jvm-new java.lang.IllegalArgumentException (str (JR/s "Unknown Tiled map ") (JR/s (JR/fget this :file)))))))
        (if (and (and (JR/fget @l_map :animated) (> (JR/fget this :speed) 0.0)) (> (JR/fget this :fps) 0.0))
            (do
            (JR/fset this :elapsed (JR/add (JR/fget this :elapsed) (* (* (* (double (JR/c2i l_milliseconds)) 0.001) (JR/fget this :fps)) (JR/fget this :speed))))
            (vreset! l_frames (JR/d2i (JR/fget this :elapsed)))
            (JR/fset this :tick (unchecked-int (unchecked-add (JR/fget this :tick) @l_frames)))
            (JR/fset this :elapsed (- (JR/fget this :elapsed) (double (JR/c2i @l_frames))))))
        (if (and (and (and (== (JR/fget this :tick) (JR/fget this :lastFrame)) (== (JR/fget this :index) (JR/fget this :lastIndex))) (JR/sequals (JR/fget this :mode) (JR/fget this :lastMode))) (JR/sequals (JR/fget this :file) (JR/fget this :lastFile)))
            (do
            (JR/jreturn)))
        (java.util.Arrays/fill (JR/fget this :frame) 0)
        (do (vreset! l_i 0)
            (JR/jfor false true (< @l_i (JR/alen (JR/fget @l_map :layers))) (do (JR/vinc l_i 1 :int false))
            (vreset! l_layer (JR/aget* (JR/fget @l_map :layers) @l_i))
            (if (if (JR/sequals "index" (JR/fget this :mode)) (not (== @l_i (JR/fget this :index))) (and (JR/sequals "visible" (JR/fget this :mode)) (== (JR/aget* @l_layer 0) 0)))
                (do
                (JR/jcontinue)))
            (vreset! l_size (JR/fget @l_map :tileSize))
            (vreset! l_offset 1)
            (JR/jwhile false false (< @l_offset (JR/alen @l_layer))
                (vreset! l_x (JR/aget* @l_layer (JR/vinc l_offset 1 :int true)))
                (vreset! l_y (JR/aget* @l_layer (JR/vinc l_offset 1 :int true)))
                (vreset! l_flags (JR/aget* @l_layer (JR/vinc l_offset 1 :int true)))
                (vreset! l_count (JR/aget* @l_layer (JR/vinc l_offset 1 :int true)))
                (vreset! l_sample (JR/add @l_offset (* (java.lang.Math/floorMod (double (JR/fget this :tick)) (double @l_count)) 2)))
                (vreset! l_u (JR/aget* @l_layer @l_sample))
                (vreset! l_v (JR/aget* @l_layer (unchecked-int (unchecked-add @l_sample 1))))
                (vreset! l_offset (unchecked-int (unchecked-add @l_offset (unchecked-int (unchecked-multiply @l_count 2)))))
                (do (vreset! l_dy 0)
                    (JR/jfor false true (< @l_dy @l_size) (do (JR/vinc l_dy 1 :int false))
                    (if (or (< (unchecked-int (unchecked-add @l_y @l_dy)) 0) (>= (unchecked-int (unchecked-add @l_y @l_dy)) (JR/fget this :height)))
                        (do
                        (JR/jcontinue)))
                    (vreset! l_iy (if (== (bit-and @l_flags 2) 0) @l_dy (unchecked-int (unchecked-subtract (unchecked-int (unchecked-subtract @l_size 1)) @l_dy))))
                    (do (vreset! l_dx 0)
                        (JR/jfor false true (< @l_dx @l_size) (do (JR/vinc l_dx 1 :int false))
                        (if (or (< (unchecked-int (unchecked-add @l_x @l_dx)) 0) (>= (unchecked-int (unchecked-add @l_x @l_dx)) (JR/fget this :width)))
                            (do
                            (JR/jcontinue)))
                        (vreset! l_ix (if (== (bit-and @l_flags 4) 0) @l_dx (unchecked-int (unchecked-subtract (unchecked-int (unchecked-subtract @l_size 1)) @l_dx))))
                        (vreset! l_pixel (if (== (bit-and @l_flags 1) 0) (JR/aget* (JR/fget this :atlas) (unchecked-int (unchecked-add (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply (unchecked-int (unchecked-add @l_v @l_iy)) (JR/fget this :stride))) @l_u)) @l_ix))) (JR/aget* (JR/fget this :atlas) (unchecked-int (unchecked-add (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply (unchecked-int (unchecked-add @l_v @l_ix)) (JR/fget this :stride))) @l_u)) @l_iy)))))
                        (if (not (== (JR/urshift @l_pixel 24) 0))
                            (do
                            (JR/aset* (JR/fget this :frame) (unchecked-int (unchecked-add (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply (unchecked-int (unchecked-add @l_y @l_dy)) (JR/fget this :width))) @l_x)) @l_dx)) @l_pixel))))))))))
        (JR/fset this :lastFrame (JR/fget this :tick))
        (JR/fset this :lastIndex (JR/fget this :index))
        (JR/fset this :lastMode (JR/fget this :mode))
        (JR/fset this :lastFile (JR/fget this :file))
        (JR/invoke l_image :jm_setFrame_1 (JR/fget this :frame)))))
(JR/signature 'GDTiledScene :jm_update_2 "Lorg/allbinary/game/layer/GDWorldImage;J" 'jm_update_2)


(ns GDTiledScene_MapData)

(JR/register 'GDTiledScene_MapData nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :layers nil)
  (JR/fdefault this :animated false)
  (JR/fdefault this :tileSize 0)
  this)

        
(defn jinit_3 [this p_tileSize p_animated p_layers]
  (let [ l_tileSize p_tileSize l_animated p_animated l_layers p_layers l_tokens (volatile! nil) l_k (volatile! nil) l_i (volatile! nil)]
    nil (jinitfields this)
            (JR/fset this :tileSize l_tileSize)
            (JR/fset this :animated l_animated)
            (JR/fset this :layers (JR/anew "INT" 2 (JR/alen l_layers)))
            (do (vreset! l_i 0)
                (JR/jfor false false (< @l_i (JR/alen l_layers)) (do (JR/vinc l_i 1 :int false))
                (vreset! l_tokens (JR/invoke (JR/aget* l_layers @l_i) :jm_split_1 ","))
                (JR/aset* (JR/fget this :layers) @l_i (JR/anew "INT" 1 (JR/alen @l_tokens)))
                (do (vreset! l_k 0)
                    (JR/jfor false false (< @l_k (JR/alen @l_tokens)) (do (JR/vinc l_k 1 :int false))
                    (JR/aset* (JR/aget* (JR/fget this :layers) @l_i) @l_k (java.lang.Integer/parseInt (JR/aget* @l_tokens @l_k))))))))
  this)

(defn jnew_3 [p_tileSize p_animated p_layers ]
  (let [o (JR/alloc 'GDTiledScene_MapData)] (jinit_3 o p_tileSize p_animated p_layers) o))



