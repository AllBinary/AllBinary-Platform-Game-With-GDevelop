;; Generated Code Do Not Modify
;; package org.allbinary.game.layer

;; Render a camera snapshot into the bounds of an existing sprite at its own draw order. 
(ns GDRenderView)

(JR/register 'GDRenderView nil '[])

(def jsv_EMPTY (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_EMPTY [] (JR/ensure-init jclinit-state jclinit) @jsv_EMPTY)
(defn jstatic_set_EMPTY [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_EMPTY v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_EMPTY (GDRenderView/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :layers nil)
  (JR/fdefault this :left 0)
  (JR/fdefault this :top 0)
  (JR/fdefault this :width 0)
  (JR/fdefault this :height 0)
  (JR/fdefault this :excluded nil)
  (JR/fdefault this :projectPart nil)
    (JR/fset this :layers (JR/scall 'AllBinaryGameLayerManager :jm_getNullInstance_0))
    (JR/fset this :excluded "")
    (JR/fset this :projectPart "")
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDRenderView)] (jinit_0 o) o))

    
(defn jm_showProject_3 [this p_part p_width p_height]
  (let [ l_part p_part l_width p_width l_height p_height]
        (JR/fset this :width l_width)
        (JR/fset this :height l_height)
        (JR/fset this :projectPart l_part)))
(JR/signature 'GDRenderView :jm_showProject_3 "Ljava/lang/String;II" 'jm_showProject_3)

    
(defn jm_capture_6 [this p_layers p_left p_top p_width p_height p_excluded]
  (let [ l_layers p_layers l_left p_left l_top p_top l_width p_width l_height p_height l_excluded p_excluded]
        (JR/fset this :layers l_layers)
        (JR/fset this :left l_left)
        (JR/fset this :top l_top)
        (JR/fset this :width l_width)
        (JR/fset this :height l_height)
        (JR/fset this :excluded l_excluded)))
(JR/signature 'GDRenderView :jm_capture_6 "Lorg/allbinary/game/layer/AllBinaryGameLayerManager;IIIILjava/lang/String;" 'jm_capture_6)

    
(defn jm_paint_5 [this p_graphics p_x p_y p_width p_height]
  (let [ l_graphics p_graphics l_x p_x l_y p_y l_width p_width l_height p_height l_color (volatile! nil) l_clipX (volatile! nil) l_clipY (volatile! nil) l_clipW (volatile! nil) l_clipH (volatile! nil) l_projection (volatile! nil) l_saved (volatile! nil) l_mapped (volatile! nil) l_item (volatile! nil) l_i (volatile! nil)](JR/method
        (if (> (JR/slength (JR/fget this :projectPart)) 0)
            (do
            (vreset! l_color (JR/invoke l_graphics :jm_getColor_0))
            (JR/invoke (JR/scall 'GDProjectEditor :jm_getInstance_0) :jm_paintPart_6 l_graphics (JR/fget this :projectPart) l_x l_y (JR/fget this :width) (JR/fget this :height))
            (JR/invoke l_graphics :jm_setColor_1 @l_color)
            (JR/jreturn true)))
        (if (or (or (or (<= (JR/fget this :width) 0) (<= (JR/fget this :height) 0)) (<= l_width 0)) (<= l_height 0))
            (do
            (JR/jreturn false)))
        (vreset! l_clipX (JR/invoke l_graphics :jm_getClipX_0))
        (vreset! l_clipY (JR/invoke l_graphics :jm_getClipY_0))
        (vreset! l_clipW (JR/invoke l_graphics :jm_getClipWidth_0))
        (vreset! l_clipH (JR/invoke l_graphics :jm_getClipHeight_0))
        (if (or (or (or (>= l_x (unchecked-int (unchecked-add @l_clipX @l_clipW))) (>= l_y (unchecked-int (unchecked-add @l_clipY @l_clipH)))) (<= (unchecked-int (unchecked-add l_x l_width)) @l_clipX)) (<= (unchecked-int (unchecked-add l_y l_height)) @l_clipY))
            (do
            (JR/jreturn true)))
        (vreset! l_projection (JR/scall 'GDCameraProjection :jm_getInstance_0))
        (vreset! l_saved (JR/invoke @l_projection :jm_clipViewport_5 l_graphics l_x l_y l_width l_height))
        (vreset! l_mapped false)
        (try (do
            (vreset! l_mapped (JR/invoke @l_projection :jm_viewport_5 l_graphics l_x l_y (/ (double (JR/f32 l_width)) (JR/f32 (JR/fget this :width))) (/ (double (JR/f32 l_height)) (JR/f32 (JR/fget this :height)))))
            (if (not @l_mapped)
                (do
                (JR/jreturn false)))
            (do (vreset! l_i (unchecked-int (unchecked-subtract (JR/invoke (JR/fget this :layers) :jm_getSize_0) 1)))
                (JR/jfor false true (>= @l_i 0) (do (JR/vinc l_i -1 :int false))
                (if (not (JR/instance-of (JR/invoke (JR/fget this :layers) :jm_getLayerAt_1 @l_i) 'GDGameLayer))
                    (do
                    (JR/jcontinue)))
                (vreset! l_item (JR/invoke (JR/fget this :layers) :jm_getLayerAt_1 @l_i))
                (if (or (or (or (not (JR/invoke @l_item :jm_isVisible_0)) (JR/invoke @l_item :jm_isDestroyed_0)) (not (JR/eq (JR/fget @l_item :renderView) (GDRenderView/jstatic_EMPTY)))) (JR/sequals (JR/fget this :excluded) (JR/fget (JR/fget @l_item :gdObject) :name)))
                    (do
                    (JR/jcontinue)))
                (JR/invoke @l_item :jm_paintView_4 l_graphics (JR/fget this :left) (JR/fget this :top) true))))
            (finally
            (if @l_mapped
                (do
                (JR/invoke @l_projection :jm_transform_2 l_graphics 1.0)))
            (JR/invoke @l_projection :jm_restoreViewport_6 l_graphics @l_saved @l_clipX @l_clipY @l_clipW @l_clipH)))
        true)))
(JR/signature 'GDRenderView :jm_paint_5 "Ljavax/microedition/lcdui/Graphics;IIII" 'jm_paint_5)



