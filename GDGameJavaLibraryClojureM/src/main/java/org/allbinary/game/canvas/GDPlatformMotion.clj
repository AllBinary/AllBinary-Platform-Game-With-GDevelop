;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;; Rectangular GDevelop platforms and per-instance motion in scene coordinates. 
(ns GDPlatformMotion)

(JR/register 'GDPlatformMotion nil '[])

(def jsv_WHOLE_OBJECT (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_WHOLE_OBJECT [] (JR/ensure-init jclinit-state jclinit) @jsv_WHOLE_OBJECT)
(defn jstatic_set_WHOLE_OBJECT [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_WHOLE_OBJECT v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_WHOLE_OBJECT (JR/anew "INT" 1 0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :bodies nil)
  (JR/fdefault this :bounds nil)
  (JR/fdefault this :surfaces nil)
  (JR/fdefault this :ladders nil)
    (JR/fset this :bodies (JR/jvm-new java.util.WeakHashMap))
    (JR/fset this :bounds (JR/jvm-new java.util.IdentityHashMap))
    (JR/fset this :surfaces (JR/jvm-new java.util.ArrayList))
    (JR/fset this :ladders (JR/jvm-new java.util.ArrayList))
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDPlatformMotion)] (jinit_0 o) o))

    
(defn jm_body_1 [this p_layer]
  (let [ l_layer p_layer]
        (if (not (JR/invoke (JR/fget this :bodies) :jm_containsKey_1 l_layer))
            (do
            (JR/invoke (JR/fget this :bodies) :jm_put_2 l_layer (GDPlatformMotion_Body/jnew_0))))
        (JR/invoke (JR/fget this :bodies) :jm_get_1 l_layer)))
(JR/signature 'GDPlatformMotion :jm_body_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_body_1)

    
(defn jm_reset_0 [this]
  (let []
        (JR/invoke (JR/fget this :surfaces) :jm_clear_0)
        (JR/invoke (JR/fget this :ladders) :jm_clear_0)
        (JR/invoke (JR/fget this :bodies) :jm_clear_0)
        (JR/invoke (JR/fget this :bounds) :jm_clear_0)))

    
(defn jm_beginFrame_0 [this]
  (let []
        (JR/invoke (JR/fget this :surfaces) :jm_clear_0)
        (JR/invoke (JR/fget this :ladders) :jm_clear_0)))

    
(defn jm_addLadders_1 [this p_platforms]
  (let [ l_platforms p_platforms]
        (JR/invoke (JR/fget this :ladders) :jm_add_1 l_platforms)))
(JR/signature 'GDPlatformMotion :jm_addLadders_1 "Lorg/allbinary/util/BasicArrayList;" 'jm_addLadders_1)

    
(defn jm_addLadders_2 [this p_platforms p_rectangles]
  (let [ l_platforms p_platforms l_rectangles p_rectangles]
        (GDPlatformMotion/jm_addLadders_1 this l_platforms)
        (JR/invoke (JR/fget this :bounds) :jm_put_2 l_platforms l_rectangles)))
(JR/signature 'GDPlatformMotion :jm_addLadders_2 "Lorg/allbinary/util/BasicArrayList;[I" 'jm_addLadders_2)

    
(defn jm_addJumpThroughTiles_2 [this p_platforms p_rectangles]
  (let [ l_platforms p_platforms l_rectangles p_rectangles l_i (volatile! nil)]
        (GDPlatformMotion/jm_addSurfaces_2 this l_platforms l_rectangles)
        (do (vreset! l_i 0)
            (JR/jfor false false (< @l_i (JR/invoke l_platforms :jm_size_0)) (do (JR/vinc l_i 1 :int false))
            (GDPlatformMotion/jm_jumpThrough_2 this (JR/invoke l_platforms :jm_get_1 @l_i) true)))))
(JR/signature 'GDPlatformMotion :jm_addJumpThroughTiles_2 "Lorg/allbinary/util/BasicArrayList;[I" 'jm_addJumpThroughTiles_2)

    
(defn jm_onLadder_1 [this p_layer]
  (let [ l_layer p_layer]
        (JR/fget (GDPlatformMotion/jm_body_1 this l_layer) :climbing)))
(JR/signature 'GDPlatformMotion :jm_onLadder_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_onLadder_1)

    
(defn jm_nearLadder_1 [this p_layer]
  (let [ l_layer p_layer l_mid (volatile! nil) l_ladder (volatile! nil) l_rectangles (volatile! nil) l_left (volatile! nil) l_top (volatile! nil) l_r (volatile! nil) l_i (volatile! nil) l_ (volatile! nil) l_list (volatile! nil)](JR/method
        (vreset! l_mid (JR/add (JR/invoke l_layer :jm_getXP_0) (JR/div (JR/fget (JR/fget l_layer :gdObject) :width) 2)))
        (let [jfe_N91529 (JR/invoke (JR/fget this :ladders) :jm_iterator_0)]
            (JR/jwhile false false (JR/invoke jfe_N91529 :jm_hasNext_0) (vreset! l_list (JR/invoke jfe_N91529 :jm_next_0))
            (do (vreset! l_i 0)
                (JR/jfor false true (< @l_i (JR/invoke @l_list :jm_size_0)) (do (JR/vinc l_i 1 :int false))
                (vreset! l_ladder (JR/invoke @l_list :jm_get_1 @l_i))
                (if (JR/invoke @l_ladder :jm_isDestroyed_0)
                    (do
                    (JR/jcontinue)))
                (if (JR/invoke (JR/fget this :bounds) :jm_containsKey_1 @l_list)
                    (do
                    (vreset! l_rectangles (JR/invoke (JR/fget this :bounds) :jm_get_1 @l_list))
                    (do (vreset! l_r 0)
                        (JR/jfor false false (< @l_r (JR/alen @l_rectangles)) (do (vreset! l_r (unchecked-int (unchecked-add @l_r 4))))
                        (vreset! l_left (unchecked-int (unchecked-add (JR/invoke @l_ladder :jm_getXP_0) (JR/aget* @l_rectangles @l_r))))
                        (vreset! l_top (unchecked-int (unchecked-add (JR/invoke @l_ladder :jm_getYP_0) (JR/aget* @l_rectangles (unchecked-int (unchecked-add @l_r 1))))))
                        (if (and (and (and (>= @l_mid @l_left) (< @l_mid (unchecked-int (unchecked-add @l_left (JR/aget* @l_rectangles (unchecked-int (unchecked-add @l_r 2))))))) (> (JR/invoke l_layer :jm_getY2_0) @l_top)) (< (JR/invoke l_layer :jm_getYP_0) (unchecked-int (unchecked-add @l_top (JR/aget* @l_rectangles (unchecked-int (unchecked-add @l_r 3)))))))
                            (do
                            (JR/jreturn true)))))
                    (JR/jcontinue)))
                (if (and (and (and (>= @l_mid (JR/invoke @l_ladder :jm_getXP_0)) (< @l_mid (JR/invoke @l_ladder :jm_getX2_0))) (> (JR/invoke l_layer :jm_getY2_0) (JR/invoke @l_ladder :jm_getYP_0))) (< (JR/invoke l_layer :jm_getYP_0) (JR/invoke @l_ladder :jm_getY2_0)))
                    (do
                    (JR/jreturn true)))))))
        false)))
(JR/signature 'GDPlatformMotion :jm_nearLadder_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_nearLadder_1)

    
(defn jm_addSurfaces_1 [this p_platforms]
  (let [ l_platforms p_platforms]
        (JR/invoke (JR/fget this :surfaces) :jm_add_1 l_platforms)))
(JR/signature 'GDPlatformMotion :jm_addSurfaces_1 "Lorg/allbinary/util/BasicArrayList;" 'jm_addSurfaces_1)

    
(defn jm_contains_3 [this p_target p_x p_y]
  (let [ l_target p_target l_x p_x l_y p_y l_rectangles (volatile! nil) l_left (volatile! nil) l_top (volatile! nil) l_r (volatile! nil) l_ (volatile! nil) l_list (volatile! nil)](JR/method
        (let [jfe_N92638 (JR/invoke (JR/invoke (JR/fget this :bounds) :jm_keySet_0) :jm_iterator_0)]
            (JR/jwhile false true (JR/invoke jfe_N92638 :jm_hasNext_0) (vreset! l_list (JR/invoke jfe_N92638 :jm_next_0))
            (if (not (JR/invoke @l_list :jm_contains_1 l_target))
                (do
                (JR/jcontinue)))
            (vreset! l_rectangles (JR/invoke (JR/fget this :bounds) :jm_get_1 @l_list))
            (do (vreset! l_r 0)
                (JR/jfor false false (< @l_r (JR/alen @l_rectangles)) (do (vreset! l_r (unchecked-int (unchecked-add @l_r 4))))
                (vreset! l_left (unchecked-int (unchecked-add (JR/invoke l_target :jm_getXP_0) (JR/aget* @l_rectangles @l_r))))
                (vreset! l_top (unchecked-int (unchecked-add (JR/invoke l_target :jm_getYP_0) (JR/aget* @l_rectangles (unchecked-int (unchecked-add @l_r 1))))))
                (if (and (and (and (>= l_x @l_left) (< l_x (unchecked-int (unchecked-add @l_left (JR/aget* @l_rectangles (unchecked-int (unchecked-add @l_r 2))))))) (>= l_y @l_top)) (< l_y (unchecked-int (unchecked-add @l_top (JR/aget* @l_rectangles (unchecked-int (unchecked-add @l_r 3)))))))
                    (do
                    (JR/jreturn true)))))
            (JR/jreturn false)))
        (and (and (and (>= l_x (JR/invoke l_target :jm_getXP_0)) (< l_x (JR/invoke l_target :jm_getX2_0))) (>= l_y (JR/invoke l_target :jm_getYP_0))) (< l_y (JR/invoke l_target :jm_getY2_0))))))
(JR/signature 'GDPlatformMotion :jm_contains_3 "Lorg/allbinary/game/layer/GDGameLayer;II" 'jm_contains_3)

    
(defn jm_addSurfaces_2 [this p_platforms p_rectangles]
  (let [ l_platforms p_platforms l_rectangles p_rectangles]
        (GDPlatformMotion/jm_addSurfaces_1 this l_platforms)
        (JR/invoke (JR/fget this :bounds) :jm_put_2 l_platforms l_rectangles)))
(JR/signature 'GDPlatformMotion :jm_addSurfaces_2 "Lorg/allbinary/util/BasicArrayList;[I" 'jm_addSurfaces_2)

    
(defn jm_falling_1 [this p_layer]
  (let [ l_layer p_layer]
        (> (JR/fget (GDPlatformMotion/jm_body_1 this l_layer) :vy) 0)))
(JR/signature 'GDPlatformMotion :jm_falling_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_falling_1)

    
(defn jm_grounded_1 [this p_layer]
  (let [ l_layer p_layer]
        (JR/fget (GDPlatformMotion/jm_body_1 this l_layer) :grounded)))
(JR/signature 'GDPlatformMotion :jm_grounded_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_grounded_1)

    
(defn jm_markFootOrigin_1 [this p_layer]
  (let [ l_layer p_layer]
        (JR/fset (GDPlatformMotion/jm_body_1 this l_layer) :footOrigin true)))
(JR/signature 'GDPlatformMotion :jm_markFootOrigin_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_markFootOrigin_1)

    
(defn jm_canJump_1 [this p_layer]
  (let [ l_layer p_layer l_body (volatile! nil)]
        (vreset! l_body (GDPlatformMotion/jm_body_1 this l_layer))
        (and (not (JR/fget @l_body :paused)) (or (JR/fget @l_body :canJump) (> (JR/fget @l_body :remainingMillis) 0)))))
(JR/signature 'GDPlatformMotion :jm_canJump_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_canJump_1)

    
(defn jm_allowJump_1 [this p_layer]
  (let [ l_layer p_layer]
        (JR/fset (GDPlatformMotion/jm_body_1 this l_layer) :canJump true)))
(JR/signature 'GDPlatformMotion :jm_allowJump_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_allowJump_1)

    
(defn jm_jumpSpeed_1 [this p_layer]
  (let [ l_layer p_layer]
        (JR/fget (GDPlatformMotion/jm_body_1 this l_layer) :jumpSpeed)))
(JR/signature 'GDPlatformMotion :jm_jumpSpeed_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_jumpSpeed_1)

    
(defn jm_configureEvaluator_6 [this p_characters p_gravity p_maxFall p_maxSpeed p_sustain p_height]
  (let [ l_characters p_characters l_gravity p_gravity l_maxFall p_maxFall l_maxSpeed p_maxSpeed l_sustain p_sustain l_height p_height l_layer (volatile! nil) l_body (volatile! nil) l_index (volatile! nil)]
        (do (vreset! l_index 0)
            (JR/jfor false true (< @l_index (JR/invoke l_characters :jm_size_0)) (do (JR/vinc l_index 1 :int false))
            (vreset! l_layer (JR/invoke l_characters :jm_get_1 @l_index))
            (vreset! l_body (GDPlatformMotion/jm_body_1 this @l_layer))
            (if (JR/fget @l_body :evaluator)
                (do
                (JR/jcontinue)))
            (JR/fset @l_body :evaluator true)
            (JR/fset @l_body :gravity l_gravity)
            (JR/fset @l_body :maxFall l_maxFall)
            (JR/fset @l_body :maxSpeed l_maxSpeed)
            (GDPlatformMotion/jm_setJumpSustain_2 this @l_layer l_sustain)
            (GDPlatformMotion/jm_jumpHeight_2 this @l_layer l_height)))))
(JR/signature 'GDPlatformMotion :jm_configureEvaluator_6 "Lorg/allbinary/util/BasicArrayList;DDDDD" 'jm_configureEvaluator_6)

    
(defn jm_gravity_1 [this p_layer]
  (let [ l_layer p_layer]
        (JR/fget (GDPlatformMotion/jm_body_1 this l_layer) :gravity)))
(JR/signature 'GDPlatformMotion :jm_gravity_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_gravity_1)

    
(defn jm_maxFall_1 [this p_layer]
  (let [ l_layer p_layer]
        (JR/fget (GDPlatformMotion/jm_body_1 this l_layer) :maxFall)))
(JR/signature 'GDPlatformMotion :jm_maxFall_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_maxFall_1)

    
(defn jm_sustain_1 [this p_layer]
  (let [ l_layer p_layer]
        (JR/fget (GDPlatformMotion/jm_body_1 this l_layer) :sustainDuration)))
(JR/signature 'GDPlatformMotion :jm_sustain_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_sustain_1)

    
(defn jm_gravity_2 [this p_layer p_value]
  (let [ l_layer p_layer l_value p_value l_body (volatile! nil)]
        (vreset! l_body (GDPlatformMotion/jm_body_1 this l_layer))
        (JR/fset @l_body :gravity (max 0 l_value))
        (JR/fset @l_body :customGravity true)))
(JR/signature 'GDPlatformMotion :jm_gravity_2 "Lorg/allbinary/game/layer/GDGameLayer;D" 'jm_gravity_2)

    
(defn jm_maxFall_2 [this p_layer p_value]
  (let [ l_layer p_layer l_value p_value l_body (volatile! nil)]
        (vreset! l_body (GDPlatformMotion/jm_body_1 this l_layer))
        (JR/fset @l_body :maxFall (max 0 l_value))
        (JR/fset @l_body :customMaxFall true)))
(JR/signature 'GDPlatformMotion :jm_maxFall_2 "Lorg/allbinary/game/layer/GDGameLayer;D" 'jm_maxFall_2)

    
(defn jm_sustain_2 [this p_layer p_value]
  (let [ l_layer p_layer l_value p_value l_body (volatile! nil)]
        (vreset! l_body (GDPlatformMotion/jm_body_1 this l_layer))
        (JR/fset @l_body :sustainDuration (max 0 l_value))
        (JR/fset @l_body :customSustain true)))
(JR/signature 'GDPlatformMotion :jm_sustain_2 "Lorg/allbinary/game/layer/GDGameLayer;D" 'jm_sustain_2)

    
(defn jm_jumpHeight_2 [this p_layer p_height]
  (let [ l_layer p_layer l_height p_height l_body (volatile! nil)]
        (vreset! l_body (GDPlatformMotion/jm_body_1 this l_layer))
        (GDPlatformMotion/jm_jumpSpeed_2 this l_layer (JR/scall 'GDPlatformerTrajectory :jm_speedForHeight_4 l_height (JR/fget @l_body :sustainDuration) (JR/fget @l_body :gravity) (JR/fget @l_body :maxFall)))))
(JR/signature 'GDPlatformMotion :jm_jumpHeight_2 "Lorg/allbinary/game/layer/GDGameLayer;D" 'jm_jumpHeight_2)

    
(defn jm_drawJump_2 [this p_layer p_painter]
  (let [ l_layer p_layer l_painter p_painter l_body (volatile! nil) l_frequency (volatile! nil) l_samples (volatile! nil) l_x (volatile! nil) l_held (volatile! nil) l_released (volatile! nil) l_speed (volatile! nil) l_time (volatile! nil) l_index (volatile! nil)]
        (vreset! l_body (GDPlatformMotion/jm_body_1 this l_layer))
        (vreset! l_frequency 30)
        (vreset! l_samples (unchecked-int (unchecked-multiply 3 @l_frequency)))
        (vreset! l_x (JR/anew "INT" 1 @l_samples))
        (vreset! l_held (JR/anew "INT" 1 @l_samples))
        (vreset! l_released (JR/anew "INT" 1 @l_samples))
        (vreset! l_speed (GDPlatformMotion/jm_maximumSpeed_1 this l_layer))
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_samples) (do (JR/vinc l_index 1 :int false))
            (vreset! l_time (/ (double (double (JR/c2i @l_index))) (double (JR/c2i @l_frequency))))
            (JR/aset* @l_x @l_index (JR/i32 (java.lang.Math/round (double (* @l_speed @l_time)))))
            (JR/aset* @l_held @l_index (JR/i32 (java.lang.Math/round (double (JR/scall 'GDPlatformerTrajectory :jm_jumpY_5 @l_time (JR/fget @l_body :sustainDuration) (JR/fget @l_body :jumpSpeed) (JR/fget @l_body :gravity) (JR/fget @l_body :maxFall))))))
            (JR/aset* @l_released @l_index (JR/i32 (java.lang.Math/round (double (JR/scall 'GDPlatformerTrajectory :jm_jumpY_5 @l_time 0 (JR/fget @l_body :jumpSpeed) (JR/fget @l_body :gravity) (JR/fget @l_body :maxFall))))))))
        (JR/invoke l_painter :jm_drawBand_3 @l_x @l_held @l_released)))
(JR/signature 'GDPlatformMotion :jm_drawJump_2 "Lorg/allbinary/game/layer/GDGameLayer;Lorg/allbinary/game/layer/GDPrimitiveDrawing;" 'jm_drawJump_2)

    
(defn jm_evaluateJump_4 [this p_layer p_property p_value p_sustain]
  (let [ l_layer p_layer l_property p_property l_value p_value l_sustain p_sustain l_body (volatile! nil) l_speed (volatile! nil) l_peak (volatile! nil)](JR/method
        (vreset! l_body (GDPlatformMotion/jm_body_1 this l_layer))
        (vreset! l_speed (JR/fget @l_body :jumpSpeed))
        (if (JR/sequals l_property "JumpY")
            (do
            (JR/jreturn (JR/scall 'GDPlatformerTrajectory :jm_jumpY_5 l_value l_sustain @l_speed (JR/fget @l_body :gravity) (JR/fget @l_body :maxFall)))))
        (if (or (JR/sequals l_property "JumpPeakTime") (JR/sequals l_property "JumpPeakY"))
            (do
            (vreset! l_peak (JR/scall 'GDPlatformerTrajectory :jm_peakTime_4 l_sustain @l_speed (JR/fget @l_body :gravity) (JR/fget @l_body :maxFall)))
            (JR/jreturn (if (JR/sequals l_property "JumpPeakTime") @l_peak (JR/scall 'GDPlatformerTrajectory :jm_jumpY_5 @l_peak l_sustain @l_speed (JR/fget @l_body :gravity) (JR/fget @l_body :maxFall))))))
        (JR/scall 'GDPlatformerTrajectory :jm_crossingTime_6 l_value (JR/sequals l_property "JumpDownTime") l_sustain @l_speed (JR/fget @l_body :gravity) (JR/fget @l_body :maxFall)))))
(JR/signature 'GDPlatformMotion :jm_evaluateJump_4 "Lorg/allbinary/game/layer/GDGameLayer;Ljava/lang/String;DD" 'jm_evaluateJump_4)

    
(defn jm_jumpSpeed_2 [this p_layer p_value]
  (let [ l_layer p_layer l_value p_value l_body (volatile! nil)]
        (vreset! l_body (GDPlatformMotion/jm_body_1 this l_layer))
        (JR/fset @l_body :jumpSpeed (max 0 l_value))
        (JR/fset @l_body :customJumpSpeed true)))
(JR/signature 'GDPlatformMotion :jm_jumpSpeed_2 "Lorg/allbinary/game/layer/GDGameLayer;D" 'jm_jumpSpeed_2)

    
(defn jm_coyoteTime_2 [this p_layer p_seconds]
  (let [ l_layer p_layer l_seconds p_seconds l_body (volatile! nil)]
        (vreset! l_body (GDPlatformMotion/jm_body_1 this l_layer))
        (if (JR/fget @l_body :initialStep)
            (do
            (JR/fset @l_body :canJump false)))
        (JR/fset @l_body :graceMillis (max 0 (java.lang.Math/round (double (* l_seconds 1000.0)))))))
(JR/signature 'GDPlatformMotion :jm_coyoteTime_2 "Lorg/allbinary/game/layer/GDGameLayer;D" 'jm_coyoteTime_2)

    
(defn jm_canCoyoteJump_1 [this p_layer]
  (let [ l_layer p_layer]
        (> (JR/fget (GDPlatformMotion/jm_body_1 this l_layer) :remainingMillis) 0)))
(JR/signature 'GDPlatformMotion :jm_canCoyoteJump_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_canCoyoteJump_1)

    
(defn jm_jumping_1 [this p_layer]
  (let [ l_layer p_layer]
        (and (not (GDPlatformMotion/jm_onLadder_1 this l_layer)) (< (JR/fget (GDPlatformMotion/jm_body_1 this l_layer) :vy) 0))))
(JR/signature 'GDPlatformMotion :jm_jumping_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_jumping_1)

    
(defn jm_hasBodies_0 [this]
  (let []
        (not (JR/invoke (JR/fget this :bodies) :jm_isEmpty_0))))

    
(defn jm_usesLayerBounds_1 [this p_layer]
  (let [ l_layer p_layer]
        (and (JR/invoke (JR/fget this :bodies) :jm_containsKey_1 l_layer) (> (JR/fget (GDPlatformMotion/jm_body_1 this l_layer) :maxSpeed) 0))))
(JR/signature 'GDPlatformMotion :jm_usesLayerBounds_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_usesLayerBounds_1)

    
(defn jm_horizontalSpeed_1 [this p_layer]
  (let [ l_layer p_layer]
        (JR/fget (GDPlatformMotion/jm_body_1 this l_layer) :vx)))
(JR/signature 'GDPlatformMotion :jm_horizontalSpeed_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_horizontalSpeed_1)

    
(defn jm_moving_1 [this p_layer]
  (let [ l_layer p_layer l_body (volatile! nil)]
        (vreset! l_body (GDPlatformMotion/jm_body_1 this l_layer))
        (or (or (not (JR/eq (JR/fget @l_body :vx) 0)) (not (JR/eq (JR/fget @l_body :vy) 0))) (not (JR/eq (JR/fget @l_body :move) 0)))))
(JR/signature 'GDPlatformMotion :jm_moving_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_moving_1)

    
(defn jm_movingEvenALittle_1 [this p_layer]
  (let [ l_layer p_layer l_body (volatile! nil)]
        (vreset! l_body (GDPlatformMotion/jm_body_1 this l_layer))
        (or (not (JR/eq (JR/fget @l_body :vx) 0)) (not (JR/eq (JR/fget @l_body :vy) 0)))))
(JR/signature 'GDPlatformMotion :jm_movingEvenALittle_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_movingEvenALittle_1)

    
(defn jm_setMaximumSpeed_2 [this p_layer p_value]
  (let [ l_layer p_layer l_value p_value]
        (JR/fset (GDPlatformMotion/jm_body_1 this l_layer) :speedLimit (max 0 l_value))))
(JR/signature 'GDPlatformMotion :jm_setMaximumSpeed_2 "Lorg/allbinary/game/layer/GDGameLayer;D" 'jm_setMaximumSpeed_2)

    
(defn jm_maximumSpeed_1 [this p_layer]
  (let [ l_layer p_layer l_body (volatile! nil)]
        (vreset! l_body (GDPlatformMotion/jm_body_1 this l_layer))
        (if (>= (JR/fget @l_body :speedLimit) 0) (JR/fget @l_body :speedLimit) (JR/fget @l_body :maxSpeed))))
(JR/signature 'GDPlatformMotion :jm_maximumSpeed_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_maximumSpeed_1)

    
(defn jm_ignoreControls_2 [this p_layer p_ignore]
  (let [ l_layer p_layer l_ignore p_ignore]
        (JR/fset (GDPlatformMotion/jm_body_1 this l_layer) :ignoreControls l_ignore)))
(JR/signature 'GDPlatformMotion :jm_ignoreControls_2 "Lorg/allbinary/game/layer/GDGameLayer;Z" 'jm_ignoreControls_2)

    
(defn jm_jumpThrough_2 [this p_layer p_jumpThrough]
  (let [ l_layer p_layer l_jumpThrough p_jumpThrough]
        (JR/fset (GDPlatformMotion/jm_body_1 this l_layer) :jumpThrough l_jumpThrough)))
(JR/signature 'GDPlatformMotion :jm_jumpThrough_2 "Lorg/allbinary/game/layer/GDGameLayer;Z" 'jm_jumpThrough_2)

    
(defn jm_active_2 [this p_layer p_active]
  (let [ l_layer p_layer l_active p_active]
        (JR/fset (GDPlatformMotion/jm_body_1 this l_layer) :paused (not l_active))))
(JR/signature 'GDPlatformMotion :jm_active_2 "Lorg/allbinary/game/layer/GDGameLayer;Z" 'jm_active_2)

    
(defn jm_configureDive_4 [this p_layer p_speed p_gravity p_limit]
  (let [ l_layer p_layer l_speed p_speed l_gravity p_gravity l_limit p_limit l_body (volatile! nil)]
        (vreset! l_body (GDPlatformMotion/jm_body_1 this l_layer))
        (JR/fset @l_body :diveSpeed l_speed)
        (JR/fset @l_body :diveGravity l_gravity)
        (JR/fset @l_body :diveLimit l_limit)))
(JR/signature 'GDPlatformMotion :jm_configureDive_4 "Lorg/allbinary/game/layer/GDGameLayer;DDD" 'jm_configureDive_4)

    
(defn jm_configureDash_7 [this p_layer p_initial p_acceleration p_maximum p_gravity p_minimumTime p_maximumTime]
  (let [ l_layer p_layer l_initial p_initial l_acceleration p_acceleration l_maximum p_maximum l_gravity p_gravity l_minimumTime p_minimumTime l_maximumTime p_maximumTime l_body (volatile! nil)]
        (vreset! l_body (GDPlatformMotion/jm_body_1 this l_layer))
        (JR/fset @l_body :dashInitial l_initial)
        (JR/fset @l_body :dashAcceleration l_acceleration)
        (JR/fset @l_body :dashMax l_maximum)
        (JR/fset @l_body :dashGravity l_gravity)
        (JR/fset @l_body :minDuration l_minimumTime)
        (JR/fset @l_body :maxDuration l_maximumTime)))
(JR/signature 'GDPlatformMotion :jm_configureDash_7 "Lorg/allbinary/game/layer/GDGameLayer;DDDDDD" 'jm_configureDash_7)

    
(defn jm_dash_1 [this p_layer]
  (let [ l_layer p_layer]
        (JR/fset (GDPlatformMotion/jm_body_1 this l_layer) :dashHeld true)))
(JR/signature 'GDPlatformMotion :jm_dash_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_dash_1)

    
(defn jm_dive_1 [this p_layer]
  (let [ l_layer p_layer l_body (volatile! nil)]
        (vreset! l_body (GDPlatformMotion/jm_body_1 this l_layer))
        (if (and (and (and (not (JR/fget @l_body :paused)) (not (JR/fget @l_body :grounded))) (not (JR/fget @l_body :diving))) (not (JR/eq (JR/fget @l_body :vy) 0)))
            (do
            (JR/fset @l_body :requestDive true)))))
(JR/signature 'GDPlatformMotion :jm_dive_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_dive_1)

    
(defn jm_setJumpSustain_2 [this p_layer p_seconds]
  (let [ l_layer p_layer l_seconds p_seconds l_body (volatile! nil)]
        (vreset! l_body (GDPlatformMotion/jm_body_1 this l_layer))
        (if (not (JR/fget @l_body :customSustain))
            (do
            (JR/fset @l_body :sustainDuration (max 0 l_seconds))))))
(JR/signature 'GDPlatformMotion :jm_setJumpSustain_2 "Lorg/allbinary/game/layer/GDGameLayer;D" 'jm_setJumpSustain_2)

    
(defn jm_mapControls_6 [this p_layer p_up p_left p_down p_right p_jump]
  (let [ l_layer p_layer l_up p_up l_left p_left l_down p_down l_right p_right l_jump p_jump]
        (JR/fset (GDPlatformMotion/jm_body_1 this l_layer) :controls (JR/afrom "String" 1 [l_up l_left l_down l_right l_jump]))))
(JR/signature 'GDPlatformMotion :jm_mapControls_6 "Lorg/allbinary/game/layer/GDGameLayer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;" 'jm_mapControls_6)

    
(defn jm_remappedControls_3 [this p_layer p_state p_defaults]
  (let [ l_layer p_layer l_state p_state l_defaults p_defaults l_body (volatile! nil)](JR/method
        (vreset! l_body (GDPlatformMotion/jm_body_1 this l_layer))
        (if (== (JR/alen (JR/fget @l_body :controls)) 0)
            (do
            (if l_defaults
                (do
                (GDPlatformMotion/jm_defaultControls_2 this l_layer l_state)))
            (JR/jreturn)))
        (if (or (JR/fget @l_body :ignoreControls) (JR/fget @l_body :paused))
            (do
            (JR/jreturn)))
        (if (JR/invoke l_state :jm_held_1 (JR/aget* (JR/fget @l_body :controls) 0))
            (do
            (GDPlatformMotion/jm_control_2 this l_layer "Up")))
        (if (JR/invoke l_state :jm_held_1 (JR/aget* (JR/fget @l_body :controls) 1))
            (do
            (GDPlatformMotion/jm_control_2 this l_layer "Left")))
        (if (JR/invoke l_state :jm_held_1 (JR/aget* (JR/fget @l_body :controls) 2))
            (do
            (GDPlatformMotion/jm_control_2 this l_layer "Down")))
        (if (JR/invoke l_state :jm_held_1 (JR/aget* (JR/fget @l_body :controls) 3))
            (do
            (GDPlatformMotion/jm_control_2 this l_layer "Right")))
        (JR/fset @l_body :jumpHeld (JR/invoke l_state :jm_held_1 (JR/aget* (JR/fget @l_body :controls) 4)))
        (if (JR/invoke l_state :jm_justPressed_1 (JR/aget* (JR/fget @l_body :controls) 4))
            (do
            (GDPlatformMotion/jm_control_2 this l_layer "Jump"))))))
(JR/signature 'GDPlatformMotion :jm_remappedControls_3 "Lorg/allbinary/game/layer/GDGameLayer;Lorg/allbinary/game/canvas/GDInstructionState;Z" 'jm_remappedControls_3)

    
(defn jm_defaultControls_2 [this p_layer p_state]
  (let [ l_layer p_layer l_state p_state l_body (volatile! nil)](JR/method
        (vreset! l_body (GDPlatformMotion/jm_body_1 this l_layer))
        (if (or (JR/fget @l_body :ignoreControls) (JR/fget @l_body :paused))
            (do
            (JR/jreturn)))
        (if (not (JR/invoke (JR/fget this :ladders) :jm_isEmpty_0))
            (do
            (if (JR/invoke l_state :jm_held_1 "Up")
                (do
                (GDPlatformMotion/jm_control_2 this l_layer "Up")))
            (if (JR/invoke l_state :jm_held_1 "Down")
                (do
                (GDPlatformMotion/jm_control_2 this l_layer "Down")))))
        (if (JR/invoke l_state :jm_held_1 "Left")
            (do
            (GDPlatformMotion/jm_control_2 this l_layer "Left")))
        (if (JR/invoke l_state :jm_held_1 "Right")
            (do
            (GDPlatformMotion/jm_control_2 this l_layer "Right")))
        (JR/fset @l_body :jumpHeld (or (or (JR/invoke l_state :jm_held_1 "Space") (JR/invoke l_state :jm_held_1 "Up")) (JR/invoke l_state :jm_held_1 "LShift")))
        (if (or (or (JR/invoke l_state :jm_justPressed_1 "Space") (JR/invoke l_state :jm_justPressed_1 "Up")) (JR/invoke l_state :jm_justPressed_1 "LShift"))
            (do
            (GDPlatformMotion/jm_control_2 this l_layer "Jump"))))))
(JR/signature 'GDPlatformMotion :jm_defaultControls_2 "Lorg/allbinary/game/layer/GDGameLayer;Lorg/allbinary/game/canvas/GDInstructionState;" 'jm_defaultControls_2)

    
(defn jm_touchControls_5 [this p_layer p_state p_mapper p_sticks p_buttons]
  (let [ l_layer p_layer l_state p_state l_mapper p_mapper l_sticks p_sticks l_buttons p_buttons l_body (volatile! nil) l_stick (volatile! nil) l_direction (volatile! nil) l_angle (volatile! nil) l_i (volatile! nil) l_pressed (volatile! nil)](JR/method
        (vreset! l_body (GDPlatformMotion/jm_body_1 this l_layer))
        (if (or (JR/fget @l_body :paused) (not (JR/invoke l_state :jm_enabled_2 l_layer l_mapper)))
            (do
            (JR/fset @l_body :touchJumpHeld false)
            (JR/jreturn)))
        (do (vreset! l_i 0)
            (JR/jfor true true (< @l_i (JR/invoke l_sticks :jm_size_0)) (do (JR/vinc l_i 1 :int false))
            (vreset! l_stick (JR/invoke l_sticks :jm_get_1 @l_i))
            (if (<= (JR/invoke l_state :jm_joystick_2 @l_stick false) 0.2)
                (do
                (JR/jcontinue)))
            (vreset! l_direction (JR/invoke l_state :jm_joystick_2 @l_stick true))
            (vreset! l_angle (abs @l_direction))
            (if (< @l_angle 67.5)
                (do
                (GDPlatformMotion/jm_control_2 this l_layer "Right")))
            (if (> @l_angle 112.5)
                (do
                (GDPlatformMotion/jm_control_2 this l_layer "Left")))
            (if (and (and (not (JR/invoke (JR/fget this :ladders) :jm_isEmpty_0)) (> @l_angle 22.5)) (< @l_angle 157.5))
                (do
                (GDPlatformMotion/jm_control_2 this l_layer (if (< @l_direction 0.0) "Up" "Down"))))
            (JR/jbreak)))
        (vreset! l_pressed (JR/invoke l_state :jm_pressingAny_1 l_buttons))
        (if (and @l_pressed (not (JR/fget @l_body :touchJumpHeld)))
            (do
            (GDPlatformMotion/jm_control_2 this l_layer "Jump")))
        (JR/fset @l_body :touchJumpHeld @l_pressed)
        (JR/fset @l_body :jumpHeld (or (JR/fget @l_body :jumpHeld) @l_pressed)))))
(JR/signature 'GDPlatformMotion :jm_touchControls_5 "Lorg/allbinary/game/layer/GDGameLayer;Lorg/allbinary/game/canvas/GDInstructionState;Ljava/lang/String;Lorg/allbinary/util/BasicArrayList;Lorg/allbinary/util/BasicArrayList;" 'jm_touchControls_5)

    
(defn jm_control_2 [this p_layer p_command]
  (let [ l_layer p_layer l_command p_command l_body (volatile! nil)]
        (vreset! l_body (GDPlatformMotion/jm_body_1 this l_layer))
        (if (JR/invoke "Jump" :jm_equalsIgnoreCase_1 l_command)
            (do
            (JR/fset @l_body :jump true)
            (JR/fset @l_body :jumpHeld true)))
        (if (JR/invoke "Ladder" :jm_equalsIgnoreCase_1 l_command)
            (do
            (JR/fset @l_body :grabLadder true)))
        (if (JR/invoke "Up" :jm_equalsIgnoreCase_1 l_command)
            (do
            (JR/fset @l_body :climb (unchecked-int (unchecked-negate (JR/c2i 1))))))
        (if (JR/invoke "Down" :jm_equalsIgnoreCase_1 l_command)
            (do
            (JR/fset @l_body :climb 1)))
        (if (JR/invoke "Right" :jm_equalsIgnoreCase_1 l_command)
            (do
            (JR/finc @l_body :move 1 :any false)))
        (if (JR/invoke "Left" :jm_equalsIgnoreCase_1 l_command)
            (do
            (JR/finc @l_body :move -1 :any false)))))
(JR/signature 'GDPlatformMotion :jm_control_2 "Lorg/allbinary/game/layer/GDGameLayer;Ljava/lang/String;" 'jm_control_2)

    
(defn jm_step_8 [this p_layer p_elapsed p_gravity p_maxFall p_jump p_maxSpeed p_acceleration p_deceleration]
  (let [ l_layer p_layer l_elapsed p_elapsed l_gravity p_gravity l_maxFall p_maxFall l_jump p_jump l_maxSpeed p_maxSpeed l_acceleration p_acceleration l_deceleration p_deceleration l_body (volatile! nil) l_limit (volatile! nil) l_seconds (volatile! nil) l_ladder (volatile! nil) l_takingOff (volatile! nil) l_sustained (volatile! nil) l_before (volatile! nil) l_after (volatile! nil) l_dx (volatile! nil) l_dy (volatile! nil) l_x (volatile! nil) l_y (volatile! nil) l_height (volatile! nil) l_wasGrounded (volatile! nil) l_fixed (volatile! nil) l_platform (volatile! nil) l_field (volatile! nil) l_grid (volatile! nil) l_rectangles (volatile! nil) l_whole (volatile! nil) l_left (volatile! nil) l_right (volatile! nil) l_top (volatile! nil) l_bottom (volatile! nil) l_footAtTop (volatile! nil) l_startsOnFloor (volatile! nil) l_r (volatile! nil) l_i (volatile! nil) l_ (volatile! nil) l_platforms (volatile! nil)](JR/method
        (if (or (<= l_elapsed 0) (JR/invoke l_layer :jm_isDestroyed_0))
            (do
            (JR/jreturn)))
        (vreset! l_body (GDPlatformMotion/jm_body_1 this l_layer))
        (if (not (JR/fget @l_body :customJumpSpeed))
            (do
            (JR/fset @l_body :jumpSpeed l_jump)))
        (if (not (JR/fget @l_body :customGravity))
            (do
            (JR/fset @l_body :gravity l_gravity)))
        (if (not (JR/fget @l_body :customMaxFall))
            (do
            (JR/fset @l_body :maxFall l_maxFall)))
        (if (JR/fget @l_body :paused)
            (do
            (JR/jreturn)))
        (JR/fset @l_body :maxSpeed l_maxSpeed)
        (vreset! l_limit (GDPlatformMotion/jm_maximumSpeed_1 this l_layer))
        (vreset! l_seconds (/ (double (min l_elapsed 100)) 1000.0))
        (if (> (JR/fget @l_body :remainingMillis) 0)
            (do
            (JR/fset @l_body :remainingMillis (max 0 (unchecked-subtract (JR/fget @l_body :remainingMillis) l_elapsed)))))
        (vreset! l_ladder (and (and (not (JR/invoke (JR/fget this :ladders) :jm_isEmpty_0)) (or (or (JR/fget @l_body :climbing) (JR/fget @l_body :grabLadder)) (not (JR/eq (JR/fget @l_body :climb) 0)))) (GDPlatformMotion/jm_nearLadder_1 this l_layer)))
        (JR/fset @l_body :climbing (and @l_ladder (or (not (JR/fget @l_body :jump)) (not (JR/eq (JR/fget @l_body :climb) 0)))))
        (JR/fset @l_body :grabLadder false)
        (if (JR/fget @l_body :climbing)
            (do
            (JR/fset @l_body :jump false)
            (JR/fset @l_body :canJump true)
            (JR/fset @l_body :sustainLeft 0)))
        (vreset! l_takingOff (and (or (JR/fget @l_body :canJump) (> (JR/fget @l_body :remainingMillis) 0)) (JR/fget @l_body :jump)))
        (if @l_takingOff
            (do
            (JR/fset @l_body :remainingMillis 0)
            (JR/fset @l_body :vy (- (JR/fget @l_body :jumpSpeed)))
            (if (JR/fget @l_body :evaluator)
                (do
                (JR/fset @l_body :flightTime 0)
                (JR/fset @l_body :flightSpeed (JR/fget @l_body :jumpSpeed))
                (JR/fset @l_body :flightSustain (JR/fget @l_body :sustainDuration))))
            (JR/fset @l_body :sustainLeft (JR/fget @l_body :sustainDuration))
            (JR/fset @l_body :canJump false)))
        (JR/fset @l_body :jump false)
        (if (and (not (JR/fget @l_body :dashing)) (not (JR/eq (JR/fget @l_body :move) 0)))
            (do
            (JR/fset @l_body :facing (if (< (JR/fget @l_body :move) 0) (unchecked-int (unchecked-negate (JR/c2i 1))) 1))))
        (if (and (and (JR/fget @l_body :dashHeld) (JR/fget @l_body :dashReady)) (> (JR/fget @l_body :maxDuration) 0))
            (do
            (JR/fset @l_body :dashReady false)
            (JR/fset @l_body :dashing true)
            (JR/fset @l_body :dashTime 0)
            (JR/fset @l_body :vx (* (JR/fget @l_body :facing) (JR/fget @l_body :dashInitial)))
            (JR/fset @l_body :vy 0)
            (JR/fset @l_body :remainderY 0)))
        (if (and (JR/fget @l_body :dashing) (or (or (JR/fget @l_body :requestDive) (>= (JR/fget @l_body :dashTime) (JR/fget @l_body :maxDuration))) (and (not (JR/fget @l_body :dashHeld)) (>= (JR/fget @l_body :dashTime) (JR/fget @l_body :minDuration)))))
            (do
            (JR/fset @l_body :dashing false)))
        (if (and (and (not (JR/fget @l_body :dashHeld)) (JR/fget @l_body :grounded)) (not (JR/fget @l_body :dashing)))
            (do
            (JR/fset @l_body :dashReady true)))
        (JR/fset @l_body :dashHeld false)
        (if (JR/fget @l_body :dashing)
            (do
            (JR/fset @l_body :dashTime (JR/add (JR/fget @l_body :dashTime) @l_seconds))
            (JR/fset @l_body :vx (* (JR/fget @l_body :facing) (min (JR/fget @l_body :dashMax) (JR/add (abs (JR/fget @l_body :vx)) (* (JR/fget @l_body :dashAcceleration) @l_seconds))))))
            (if (not (JR/eq (JR/fget @l_body :move) 0))
            (do
            (JR/fset @l_body :vx (max (- @l_limit) (min @l_limit (JR/add (JR/fget @l_body :vx) (* (* (java.lang.Math/signum (double (JR/fget @l_body :move))) l_acceleration) @l_seconds))))))
            (do
            (JR/fset @l_body :vx (* (java.lang.Math/signum (double (JR/fget @l_body :vx))) (max 0 (- (abs (JR/fget @l_body :vx)) (* l_deceleration @l_seconds))))))))
        (JR/fset @l_body :move 0)
        (if (and (JR/fget @l_body :requestDive) (> (JR/fget @l_body :diveLimit) 0))
            (do
            (JR/fset @l_body :diving true)
            (JR/fset @l_body :remainingMillis 0)
            (JR/fset @l_body :canJump false)
            (JR/fset @l_body :vy (JR/fget @l_body :diveSpeed))
            (JR/fset @l_body :remainderY 0)))
        (JR/fset @l_body :requestDive false)
        (if (and (not (JR/fget @l_body :jumpHeld)) (JR/fget @l_body :evaluator))
            (do
            (JR/fset @l_body :flightSustain (min (JR/fget @l_body :flightTime) (JR/fget @l_body :flightSustain)))))
        (if (or (or (or (not (JR/fget @l_body :jumpHeld)) (>= (JR/fget @l_body :vy) 0)) (JR/fget @l_body :dashing)) (JR/fget @l_body :diving))
            (do
            (JR/fset @l_body :sustainLeft 0)))
        (JR/fset @l_body :jumpHeld false)
        (vreset! l_sustained (min @l_seconds (JR/fget @l_body :sustainLeft)))
        (JR/fset @l_body :sustainLeft (- (JR/fget @l_body :sustainLeft) @l_sustained))
        (JR/fset @l_body :remainderX (JR/add (JR/fget @l_body :remainderX) (* (JR/fget @l_body :vx) @l_seconds)))
        (if (and (and (and (and (JR/fget @l_body :evaluator) (> (JR/fget @l_body :flightSpeed) 0)) (not (JR/fget @l_body :diving))) (not (JR/fget @l_body :dashing))) (not (JR/fget @l_body :climbing)))
            (do
            (vreset! l_before (JR/scall 'GDPlatformerTrajectory :jm_jumpY_5 (JR/fget @l_body :flightTime) (JR/fget @l_body :flightSustain) (JR/fget @l_body :flightSpeed) (JR/fget @l_body :gravity) (JR/fget @l_body :maxFall)))
            (JR/fset @l_body :flightTime (JR/add (JR/fget @l_body :flightTime) @l_seconds))
            (vreset! l_after (JR/scall 'GDPlatformerTrajectory :jm_jumpY_5 (JR/fget @l_body :flightTime) (JR/fget @l_body :flightSustain) (JR/fget @l_body :flightSpeed) (JR/fget @l_body :gravity) (JR/fget @l_body :maxFall)))
            (JR/fset @l_body :vy (/ (double (- @l_after @l_before)) @l_seconds))
            (JR/fset @l_body :remainderY (JR/add (JR/fget @l_body :remainderY) (- @l_after @l_before))))
            (do
            (JR/fset @l_body :flightSpeed 0)
            (JR/fset @l_body :vy (if (JR/fget @l_body :diving) (min (JR/fget @l_body :diveLimit) (JR/add (JR/fget @l_body :vy) (* (JR/fget @l_body :diveGravity) @l_seconds))) (min (JR/fget @l_body :maxFall) (JR/add (JR/fget @l_body :vy) (* (if (JR/fget @l_body :dashing) (JR/fget @l_body :dashGravity) (JR/fget @l_body :gravity)) (- @l_seconds @l_sustained))))))
            (if (JR/fget @l_body :climbing)
                (do
                (JR/fset @l_body :vy (* (JR/fget @l_body :climb) @l_limit))))
            (JR/fset @l_body :remainderY (JR/add (JR/fget @l_body :remainderY) (* (JR/fget @l_body :vy) @l_seconds)))))
        (JR/fset @l_body :climb 0)
        (vreset! l_dx (JR/i32 (JR/fget @l_body :remainderX)))
        (vreset! l_dy (JR/i32 (JR/fget @l_body :remainderY)))
        (JR/fset @l_body :remainderX (- (JR/fget @l_body :remainderX) @l_dx))
        (JR/fset @l_body :remainderY (- (JR/fget @l_body :remainderY) @l_dy))
        (vreset! l_x (unchecked-int (unchecked-add (JR/invoke l_layer :jm_getXP_0) @l_dx)))
        (vreset! l_y (unchecked-int (unchecked-add (JR/invoke l_layer :jm_getYP_0) @l_dy)))
        (vreset! l_height (unchecked-int (unchecked-subtract (JR/invoke l_layer :jm_getY2_0) (JR/invoke l_layer :jm_getYP_0))))
        (vreset! l_wasGrounded (JR/fget @l_body :grounded))
        (JR/fset @l_body :grounded false)
        (let [jfe_N109028 (JR/invoke (JR/fget this :surfaces) :jm_iterator_0)]
            (JR/jwhile false false (JR/invoke jfe_N109028 :jm_hasNext_0) (vreset! l_platforms (JR/invoke jfe_N109028 :jm_next_0))
            (vreset! l_fixed (JR/invoke (JR/fget this :bounds) :jm_getOrDefault_2 @l_platforms (GDPlatformMotion/jstatic_WHOLE_OBJECT)))
            (do (vreset! l_i 0)
                (JR/jfor false true (< @l_i (JR/invoke @l_platforms :jm_size_0)) (do (JR/vinc l_i 1 :int false))
                (vreset! l_platform (JR/invoke @l_platforms :jm_get_1 @l_i))
                (if (or (JR/eq @l_platform l_layer) (JR/invoke @l_platform :jm_isDestroyed_0))
                    (do
                    (JR/jcontinue)))
                (vreset! l_field (not (JR/eq (JR/fget @l_platform :field) (JR/sget 'GDMarchingField "EMPTY"))))
                (vreset! l_grid (not (JR/eq (JR/fget @l_platform :grid) (JR/sget 'GDMutableGrid "EMPTY"))))
                (vreset! l_rectangles (if @l_field (JR/invoke (JR/fget @l_platform :field) :jm_hitboxes_0) (if @l_grid (JR/fget (JR/fget @l_platform :grid) :bounds) @l_fixed)))
                (vreset! l_whole (== (JR/alen @l_rectangles) 0))
                (if (and (or @l_field @l_grid) @l_whole)
                    (do
                    (JR/jcontinue)))
                (do (vreset! l_r 0)
                    (JR/jfor false true (< @l_r (max 4 (JR/alen @l_rectangles))) (do (vreset! l_r (unchecked-int (unchecked-add @l_r 4))))
                    (vreset! l_left (unchecked-int (unchecked-add (if @l_field 0 (JR/invoke @l_platform :jm_getXP_0)) (if @l_whole 0 (JR/aget* @l_rectangles @l_r)))))
                    (vreset! l_right (if @l_whole (JR/invoke @l_platform :jm_getX2_0) (unchecked-int (unchecked-add @l_left (JR/aget* @l_rectangles (unchecked-int (unchecked-add @l_r 2)))))))
                    (if (or (>= @l_x @l_right) (<= (unchecked-int (unchecked-add (JR/invoke l_layer :jm_getX2_0) @l_dx)) @l_left))
                        (do
                        (JR/jcontinue)))
                    (vreset! l_top (unchecked-int (unchecked-add (if @l_field 0 (JR/invoke @l_platform :jm_getYP_0)) (if @l_whole 0 (JR/aget* @l_rectangles (unchecked-int (unchecked-add @l_r 1)))))))
                    (vreset! l_bottom (if @l_whole (JR/invoke @l_platform :jm_getY2_0) (unchecked-int (unchecked-add @l_top (JR/aget* @l_rectangles (unchecked-int (unchecked-add @l_r 3)))))))
                    (vreset! l_footAtTop (and (and (JR/fget @l_body :initialStep) (JR/fget @l_body :footOrigin)) (== (JR/invoke l_layer :jm_getYP_0) @l_top)))
                    (vreset! l_startsOnFloor (and (and (and (or (JR/fget @l_body :initialStep) @l_grid) (not (JR/fget (GDPlatformMotion/jm_body_1 this @l_platform) :jumpThrough))) (or @l_footAtTop (<= (unchecked-int (unchecked-add (JR/invoke l_layer :jm_getYP_0) (JR/idiv @l_height 2))) @l_top))) (> (JR/invoke l_layer :jm_getY2_0) @l_top)))
                    (if (and (and (>= (JR/fget @l_body :vy) 0) (or (<= (JR/invoke l_layer :jm_getY2_0) @l_top) @l_startsOnFloor)) (>= (unchecked-int (unchecked-add @l_y @l_height)) @l_top))
                        (do
                        (vreset! l_y (unchecked-int (unchecked-subtract @l_top @l_height)))
                        (JR/fset @l_body :flightSpeed 0)
                        (JR/fset @l_body :grounded true)
                        (JR/fset @l_body :diving false)
                        (JR/fset @l_body :canJump true)
                        (JR/fset @l_body :vy 0)
                        (JR/fset @l_body :remainderY 0))
                        (if (and (and (and (not (JR/fget (GDPlatformMotion/jm_body_1 this @l_platform) :jumpThrough)) (< (JR/fget @l_body :vy) 0)) (>= (JR/invoke l_layer :jm_getYP_0) @l_bottom)) (<= @l_y @l_bottom))
                        (do
                        (vreset! l_y @l_bottom)
                        (JR/fset @l_body :flightSpeed 0)
                        (JR/fset @l_body :vy 0)
                        (JR/fset @l_body :remainderY 0))))))))))
        (if (JR/fget @l_body :grounded)
            (do
            (JR/fset @l_body :remainingMillis 0))
            (if (and (and @l_wasGrounded (not @l_takingOff)) (>= (JR/fget @l_body :graceMillis) 0))
            (do
            (JR/fset @l_body :canJump false)
            (JR/fset @l_body :remainingMillis (JR/fget @l_body :graceMillis)))))
        (JR/fset @l_body :initialStep false)
        (JR/invoke l_layer :jm_setPosition_3 @l_x @l_y (JR/invoke l_layer :jm_getZP_0))
        (JR/invoke l_layer :jm_updateGDObject_1 l_elapsed))))
(JR/signature 'GDPlatformMotion :jm_step_8 "Lorg/allbinary/game/layer/GDGameLayer;JDDDDDD" 'jm_step_8)


(ns GDPlatformMotion_Body)

(JR/register 'GDPlatformMotion_Body nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :controls nil)
  (JR/fdefault this :vx 0.0)
  (JR/fdefault this :vy 0.0)
  (JR/fdefault this :remainderX 0.0)
  (JR/fdefault this :remainderY 0.0)
  (JR/fdefault this :grounded false)
  (JR/fdefault this :footOrigin false)
  (JR/fdefault this :graceMillis 0)
  (JR/fdefault this :remainingMillis 0)
  (JR/fdefault this :initialStep false)
  (JR/fdefault this :paused false)
  (JR/fdefault this :canJump false)
  (JR/fdefault this :jump false)
  (JR/fdefault this :jumpHeld false)
  (JR/fdefault this :touchJumpHeld false)
  (JR/fdefault this :jumpSpeed 0.0)
  (JR/fdefault this :customJumpSpeed false)
  (JR/fdefault this :evaluator false)
  (JR/fdefault this :customSustain false)
  (JR/fdefault this :gravity 0.0)
  (JR/fdefault this :maxFall 0.0)
  (JR/fdefault this :customGravity false)
  (JR/fdefault this :customMaxFall false)
  (JR/fdefault this :flightTime 0.0)
  (JR/fdefault this :flightSpeed 0.0)
  (JR/fdefault this :flightSustain 0.0)
  (JR/fdefault this :sustainLeft 0.0)
  (JR/fdefault this :sustainDuration 0.0)
  (JR/fdefault this :diving false)
  (JR/fdefault this :requestDive false)
  (JR/fdefault this :dashHeld false)
  (JR/fdefault this :dashing false)
  (JR/fdefault this :dashReady false)
  (JR/fdefault this :facing 0)
  (JR/fdefault this :dashTime 0.0)
  (JR/fdefault this :dashInitial 0.0)
  (JR/fdefault this :dashAcceleration 0.0)
  (JR/fdefault this :dashMax 0.0)
  (JR/fdefault this :dashGravity 0.0)
  (JR/fdefault this :minDuration 0.0)
  (JR/fdefault this :maxDuration 0.0)
  (JR/fdefault this :diveSpeed 0.0)
  (JR/fdefault this :diveGravity 0.0)
  (JR/fdefault this :diveLimit 0.0)
  (JR/fdefault this :move 0)
  (JR/fdefault this :speedLimit 0.0)
  (JR/fdefault this :maxSpeed 0.0)
  (JR/fdefault this :ignoreControls false)
  (JR/fdefault this :jumpThrough false)
  (JR/fdefault this :climbing false)
  (JR/fdefault this :grabLadder false)
  (JR/fdefault this :climb 0)
        (JR/fset this :controls (JR/anew "String" 1 0))
        (JR/fset this :graceMillis (unchecked-int (unchecked-negate (JR/c2i 1))))
        (JR/fset this :initialStep true)
        (JR/fset this :canJump true)
        (JR/fset this :gravity 1000.0)
        (JR/fset this :maxFall 700.0)
        (JR/fset this :dashReady true)
        (JR/fset this :facing 1)
        (JR/fset this :speedLimit (double (JR/c2i (unchecked-int (unchecked-negate (JR/c2i 1))))))
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDPlatformMotion_Body)] (jinit_0 o) o))



