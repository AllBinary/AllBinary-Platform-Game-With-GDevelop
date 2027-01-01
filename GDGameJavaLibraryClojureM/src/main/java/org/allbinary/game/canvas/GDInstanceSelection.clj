;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;; Picks are scoped by the generated condition/action IDs, including parent event picks. 
(ns GDInstanceSelection)

(JR/register 'GDInstanceSelection nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :members nil)
    (JR/fset this :members (JR/jvm-new java.util.IdentityHashMap))
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDInstanceSelection)] (jinit_0 o) o))

    
(defn jm_reset_0 [this]
  (let []
        (JR/invoke (JR/fget this :members) :jm_clear_0)))

    
(defn jm_include_1 [this p_layer]
  (let [ l_layer p_layer]
        (JR/invoke (JR/fget this :members) :jm_put_2 l_layer true)))
(JR/signature 'GDInstanceSelection :jm_include_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_include_1)

    
(defn jm_includes_1 [this p_layer]
  (let [ l_layer p_layer]
        (JR/invoke true :jm_equals_1 (JR/invoke (JR/fget this :members) :jm_get_1 l_layer))))
(JR/signature 'GDInstanceSelection :jm_includes_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_includes_1)

    
(defn jm_consider_1 [this p_layer]
  (let [ l_layer p_layer]
        (if (not (JR/invoke (JR/fget this :members) :jm_containsKey_1 l_layer))
            (do
            (JR/invoke (JR/fget this :members) :jm_put_2 l_layer false)))))
(JR/signature 'GDInstanceSelection :jm_consider_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_consider_1)

    
(defn jm_restrict_1 [this p_layers]
  (let [ l_layers p_layers l_layer (volatile! nil) l_i (volatile! nil)]
        (do (vreset! l_i (unchecked-int (unchecked-subtract (JR/invoke l_layers :jm_size_0) 1)))
            (JR/jfor false false (>= @l_i 0) (do (JR/vinc l_i -1 :int false))
            (vreset! l_layer (JR/invoke l_layers :jm_get_1 @l_i))
            (if (JR/invoke false :jm_equals_1 (JR/invoke (JR/fget this :members) :jm_get_1 @l_layer))
                (do
                (JR/remove-at l_layers (int @l_i))))))))
(JR/signature 'GDInstanceSelection :jm_restrict_1 "Ljava/util/ArrayList;" 'jm_restrict_1)

    
(defn jm_choose_2 [this p_layers p_random]
  (let [ l_layers p_layers l_random p_random l_live (volatile! nil) l_ (volatile! nil) l_layer (volatile! nil) l_index (volatile! nil) l_ (volatile! nil)](JR/method
        (vreset! l_live 0)
        (let [jfe_N81650 (JR/invoke l_layers :jm_iterator_0)]
            (JR/jwhile false false (JR/invoke jfe_N81650 :jm_hasNext_0) (vreset! l_layer (JR/invoke jfe_N81650 :jm_next_0))
            (GDInstanceSelection/jm_consider_1 this @l_layer)
            (if (not (JR/invoke @l_layer :jm_isDestroyed_0))
                (do
                (JR/vinc l_live 1 :int false)))))
        (if (== @l_live 0)
            (do
            (JR/jreturn false)))
        (vreset! l_index (JR/invoke l_random :jm_nextInt_1 @l_live))
        (let [jfe_N81860 (JR/invoke l_layers :jm_iterator_0)]
            (JR/jwhile false false (JR/invoke jfe_N81860 :jm_hasNext_0) (vreset! l_layer (JR/invoke jfe_N81860 :jm_next_0))
            (if (and (not (JR/invoke @l_layer :jm_isDestroyed_0)) (== (JR/vinc l_index -1 :int true) 0))
                (do
                (GDInstanceSelection/jm_include_1 this @l_layer)
                (JR/jreturn true)))))
        false)))
(JR/signature 'GDInstanceSelection :jm_choose_2 "Ljava/util/ArrayList;Ljava/util/Random;" 'jm_choose_2)

    
(defn jm_facing_4 [this p_subjects p_targets p_tolerance p_inverted]
  (let [ l_subjects p_subjects l_targets p_targets l_tolerance p_tolerance l_inverted p_inverted l_matched (volatile! nil) l_ (volatile! nil) l_layer (volatile! nil) l_subject (volatile! nil) l_x (volatile! nil) l_y (volatile! nil) l_any (volatile! nil) l_target (volatile! nil) l_dx (volatile! nil) l_dy (volatile! nil) l_angle (volatile! nil) l_delta (volatile! nil) l_ (volatile! nil) l_second (volatile! nil) l_ (volatile! nil) l_first (volatile! nil)]
        (vreset! l_matched false)
        (if (not l_inverted)
            (do
            (let [jfe_N82150 (JR/invoke l_targets :jm_iterator_0)]
                (JR/jwhile false false (JR/invoke jfe_N82150 :jm_hasNext_0) (vreset! l_layer (JR/invoke jfe_N82150 :jm_next_0))
                (GDInstanceSelection/jm_consider_1 this @l_layer)))))
        (let [jfe_N82228 (JR/invoke l_subjects :jm_iterator_0)]
            (JR/jwhile false true (JR/invoke jfe_N82228 :jm_hasNext_0) (vreset! l_first (JR/invoke jfe_N82228 :jm_next_0))
            (GDInstanceSelection/jm_consider_1 this @l_first)
            (if (JR/invoke @l_first :jm_isDestroyed_0)
                (do
                (JR/jcontinue)))
            (vreset! l_subject (JR/fget @l_first :gdObject))
            (vreset! l_x (JR/add (double (JR/c2i (JR/invoke @l_subject :jm_X_0))) (* (double (JR/c2i (JR/fget @l_subject :width))) 0.5)))
            (vreset! l_y (JR/add (double (JR/c2i (JR/invoke @l_subject :jm_Y_0))) (* (double (JR/c2i (JR/fget @l_subject :height))) 0.5)))
            (vreset! l_any false)
            (let [jfe_N82521 (JR/invoke l_targets :jm_iterator_0)]
                (JR/jwhile false true (JR/invoke jfe_N82521 :jm_hasNext_0) (vreset! l_second (JR/invoke jfe_N82521 :jm_next_0))
                (if (or (JR/eq @l_first @l_second) (JR/invoke @l_second :jm_isDestroyed_0))
                    (do
                    (JR/jcontinue)))
                (vreset! l_target (JR/fget @l_second :gdObject))
                (vreset! l_dx (- (JR/add (double (JR/c2i (JR/invoke @l_target :jm_X_0))) (* (double (JR/c2i (JR/fget @l_target :width))) 0.5)) @l_x))
                (vreset! l_dy (- (JR/add (double (JR/c2i (JR/invoke @l_target :jm_Y_0))) (* (double (JR/c2i (JR/fget @l_target :height))) 0.5)) @l_y))
                (vreset! l_angle (java.lang.Math/toDegrees (double (java.lang.Math/atan2 (double @l_dy) (double @l_dx)))))
                (vreset! l_delta (java.lang.Math/IEEEremainder (double (- (double (JR/c2i (JR/invoke @l_subject :jm_Angle_0))) @l_angle)) (double 360.0)))
                (if (<= (abs @l_delta) (* l_tolerance 0.5))
                    (do
                    (vreset! l_any true)
                    (if (not l_inverted)
                        (do
                        (GDInstanceSelection/jm_include_1 this @l_second)))))))
            (if (not= @l_any l_inverted)
                (do
                (GDInstanceSelection/jm_include_1 this @l_first)
                (vreset! l_matched true)))))
        @l_matched))
(JR/signature 'GDInstanceSelection :jm_facing_4 "Ljava/util/ArrayList;Ljava/util/ArrayList;DZ" 'jm_facing_4)



