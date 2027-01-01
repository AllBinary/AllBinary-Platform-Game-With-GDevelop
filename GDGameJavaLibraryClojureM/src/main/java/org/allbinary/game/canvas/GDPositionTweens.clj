;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;; Updates position relative to the layer's current position, including camera scrolling. 
(ns GDPositionTweens)

(JR/register 'GDPositionTweens nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :lockObject nil)
  (JR/fdefault this :active nil)
  (JR/fdefault this :sceneTransitions nil)
  (JR/fdefault this :cameraTransitions nil)
  (JR/fdefault this :completed nil)
    (JR/fset this :lockObject (JR/jvm-new java.lang.Object))
    (JR/fset this :active (JR/jvm-new java.util.ArrayList))
    (JR/fset this :sceneTransitions (JR/jvm-new java.util.ArrayList))
    (JR/fset this :cameraTransitions (JR/jvm-new java.util.ArrayList))
    (JR/fset this :completed (JR/jvm-new java.util.WeakHashMap))
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDPositionTweens)] (jinit_0 o) o))

    
(defn jm_eased_2 [p_t p_easing]
  (let [this nil l_t p_t l_easing p_easing l_progress (volatile! nil) l_inverse (volatile! nil) l_center (volatile! nil) l_distance (volatile! nil) l_u (volatile! nil)]
        (vreset! l_progress 0.0)
        (if (or (JR/sequals "swingFrom" l_easing) (JR/sequals "easeInBack" l_easing))
            (do
            (vreset! l_progress (* (* l_t l_t) (- (* 2.70158 l_t) 1.70158))))
            (if (or (JR/sequals "swingTo" l_easing) (JR/sequals "easeOutBack" l_easing))
            (do
            (vreset! l_u (- l_t 1.0))
            (vreset! l_progress (JR/add (* (* @l_u @l_u) (JR/add (* 2.70158 @l_u) 1.70158)) 1.0)))
            (if (JR/sequals "bouncePast" l_easing)
            (do
            (vreset! l_center (if (< l_t (/ (double 1.0) 2.75)) 0 (if (< l_t (/ (double 2.0) 2.75)) 1.5 (if (< l_t (/ (double 2.5) 2.75)) 2.25 2.625))))
            (vreset! l_distance (- (* 2.75 l_t) @l_center))
            (vreset! l_progress (if (== @l_center 0.0) (* @l_distance @l_distance) (- (if (== @l_center 1.5) 1.25 (if (== @l_center 2.25) 1.0625 1.015625)) (* @l_distance @l_distance)))))
            (if (JR/sequals "easeOutQuad" l_easing)
            (do
            (vreset! l_progress (* l_t (- 2.0 l_t))))
            (if (JR/sequals "easeInOutQuad" l_easing)
            (do
            (vreset! l_progress (if (< l_t 0.5) (* (* 2.0 l_t) l_t) (- 1.0 (* (* 2.0 (- 1.0 l_t)) (- 1.0 l_t))))))
            (if (JR/sequals "easeInOutCubic" l_easing)
            (do
            (vreset! l_progress (if (< l_t 0.5) (* (* (* 4.0 l_t) l_t) l_t) (- 1.0 (* (* (* 4.0 (- 1.0 l_t)) (- 1.0 l_t)) (- 1.0 l_t))))))
            (if (JR/sequals "easeInOutSine" l_easing)
            (do
            (vreset! l_progress (/ (double (- 1.0 (java.lang.Math/cos (double (* l_t java.lang.Math/PI))))) 2.0)))
            (if (JR/sequals "easeOutSine" l_easing)
            (do
            (vreset! l_progress (java.lang.Math/sin (double (/ (double (* l_t java.lang.Math/PI)) 2.0)))))
            (if (JR/sequals "easeOutExpo" l_easing)
            (do
            (vreset! l_progress (if (>= l_t 1.0) 1 (- 1.0 (java.lang.Math/pow (double 2) (double (* (double (JR/c2i (unchecked-int (unchecked-negate (JR/c2i 10))))) l_t)))))))
            (if (JR/sequals "easeOutCubic" l_easing)
            (do
            (vreset! l_inverse (- 1.0 l_t))
            (vreset! l_progress (- 1.0 (* (* @l_inverse @l_inverse) @l_inverse))))
            (if (JR/sequals "easeInCirc" l_easing)
            (do
            (vreset! l_progress (- 1.0 (java.lang.Math/sqrt (double (max 0 (- 1.0 (* l_t l_t))))))))
            (if (JR/sequals "easeInCubic" l_easing)
            (do
            (vreset! l_progress (* (* l_t l_t) l_t)))
            (do
            (vreset! l_progress l_t))))))))))))))
        @l_progress))

    
(defn jm_startCamera_7 [this p_state p_name p_layer p_x p_y p_easing p_duration]
  (let [ l_state p_state l_name p_name l_layer p_layer l_x p_x l_y p_y l_easing p_easing l_duration p_duration l_prior (volatile! nil) l_i (volatile! nil) l_camera (volatile! nil)]
        (locking (JR/fget this :lockObject)
            (do (vreset! l_i (unchecked-int (unchecked-subtract (JR/invoke (JR/fget this :cameraTransitions) :jm_size_0) 1)))
                (JR/jfor false false (>= @l_i 0) (do (JR/vinc l_i -1 :int false))
                (vreset! l_prior (JR/invoke (JR/fget this :cameraTransitions) :jm_get_1 @l_i))
                (if (or (JR/invoke (JR/fget @l_prior :name) :jm_equals_1 l_name) (JR/invoke (JR/fget @l_prior :layer) :jm_equals_1 l_layer))
                    (do
                    (JR/remove-at (JR/fget this :cameraTransitions) (int @l_i))))))
            (vreset! l_camera (GDPositionTweens_CameraTransition/jnew_7 l_state l_name l_layer l_x l_y l_easing l_duration))
            (if (not (JR/invoke @l_camera :jm_update_1 (JR/fget @l_camera :start)))
                (do
                (JR/invoke (JR/fget this :cameraTransitions) :jm_add_1 @l_camera))))))
(JR/signature 'GDPositionTweens :jm_startCamera_7 "Lorg/allbinary/game/canvas/GDInstructionState;Ljava/lang/String;Ljava/lang/String;DDLjava/lang/String;J" 'jm_startCamera_7)

    
(defn jm_startSceneVariable_8 [this p_scene p_variables p_name p_path p_target p_easing p_start p_duration]
  (let [ l_scene p_scene l_variables p_variables l_name p_name l_path p_path l_target p_target l_easing p_easing l_start p_start l_duration p_duration l_index (volatile! nil) l_transition (volatile! nil)]
        (locking (JR/fget this :lockObject)
            (do (vreset! l_index (unchecked-int (unchecked-subtract (JR/invoke (JR/fget this :sceneTransitions) :jm_size_0) 1)))
                (JR/jfor false false (>= @l_index 0) (do (JR/vinc l_index -1 :int false))
                (if (JR/invoke (JR/fget (JR/invoke (JR/fget this :sceneTransitions) :jm_get_1 @l_index) :name) :jm_equals_1 l_name)
                    (do
                    (JR/remove-at (JR/fget this :sceneTransitions) (int @l_index))))))
            (vreset! l_transition (GDPositionTweens_SceneTransition/jnew_8 l_scene l_variables l_name l_path l_target l_easing l_start l_duration))
            (if (not (JR/invoke @l_transition :jm_update_1 l_start))
                (do
                (JR/invoke (JR/fget this :sceneTransitions) :jm_add_1 @l_transition))))))
(JR/signature 'GDPositionTweens :jm_startSceneVariable_8 "Lorg/allbinary/game/canvas/GDSceneGlobals;Lorg/allbinary/game/canvas/GDInstructionVariables;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;JJ" 'jm_startSceneVariable_8)

    
(defn jm_startVariable_9 [this p_layer p_name p_path p_variables p_target p_easing p_start p_duration p_destroy]
  (let [ l_layer p_layer l_name p_name l_path p_path l_variables p_variables l_target p_target l_easing p_easing l_start p_start l_duration p_duration l_destroy p_destroy]
        (GDPositionTweens/jm_schedule_1 this (GDPositionTweens_VariableTransition/jnew_9 l_layer l_name l_path l_variables l_target l_easing l_start l_duration l_destroy))))
(JR/signature 'GDPositionTweens :jm_startVariable_9 "Lorg/allbinary/game/layer/GDGameLayer;Ljava/lang/String;Ljava/lang/String;Lorg/allbinary/game/canvas/GDInstructionVariables;DLjava/lang/String;JJZ" 'jm_startVariable_9)

    
(defn jm_stop_3 [this p_layer p_name p_finish]
  (let [ l_layer p_layer l_name p_name l_finish p_finish l_item (volatile! nil) l_index (volatile! nil)]
        (locking (JR/fget this :lockObject)
            (do (vreset! l_index (unchecked-int (unchecked-subtract (JR/invoke (JR/fget this :active) :jm_size_0) 1)))
                (JR/jfor false false (>= @l_index 0) (do (JR/vinc l_index -1 :int false))
                (vreset! l_item (JR/invoke (JR/fget this :active) :jm_get_1 @l_index))
                (if (and (JR/eq (JR/fget @l_item :layer) l_layer) (JR/invoke (JR/fget @l_item :name) :jm_equals_1 l_name))
                    (do
                    (JR/remove-at (JR/fget this :active) (int @l_index))
                    (if (and l_finish (JR/invoke @l_item :jm_update_1 (JR/add (JR/fget @l_item :start) (JR/fget @l_item :duration))))
                        (do
                        (GDPositionTweens/jm_complete_1 this @l_item))))))))))
(JR/signature 'GDPositionTweens :jm_stop_3 "Lorg/allbinary/game/layer/GDGameLayer;Ljava/lang/String;Z" 'jm_stop_3)

    
(defn jm_clear_0 [this]
  (let []
        (locking (JR/fget this :lockObject)
            (JR/invoke (JR/fget this :active) :jm_clear_0)
            (JR/invoke (JR/fget this :sceneTransitions) :jm_clear_0)
            (JR/invoke (JR/fget this :cameraTransitions) :jm_clear_0)
            (JR/invoke (JR/fget this :completed) :jm_clear_0))))

    
(defn jm_finished_2 [this p_layer p_name]
  (let [ l_layer p_layer l_name p_name](JR/method
        (locking (JR/fget this :lockObject)
            (JR/jreturn (and (JR/invoke (JR/fget this :completed) :jm_containsKey_1 (JR/fget l_layer :gdObject)) (JR/invoke (JR/invoke (JR/fget this :completed) :jm_get_1 (JR/fget l_layer :gdObject)) :jm_contains_1 l_name)))))))
(JR/signature 'GDPositionTweens :jm_finished_2 "Lorg/allbinary/game/layer/GDGameLayer;Ljava/lang/String;" 'jm_finished_2)

    
(defn jm_complete_1 [this p_transition]
  (let [ l_transition p_transition](JR/method
        (if (or (not (JR/eq (JR/fget (JR/fget l_transition :layer) :gdObject) (JR/fget l_transition :owner))) (JR/invoke (JR/fget l_transition :layer) :jm_isDestroyed_0))
            (do
            (JR/invoke (JR/fget this :completed) :jm_remove_1 (JR/fget l_transition :owner))
            (JR/jreturn)))
        (if (not (JR/invoke (JR/fget this :completed) :jm_containsKey_1 (JR/fget (JR/fget l_transition :layer) :gdObject)))
            (do
            (JR/invoke (JR/fget this :completed) :jm_put_2 (JR/fget (JR/fget l_transition :layer) :gdObject) (JR/jvm-new java.util.HashSet))))
        (JR/invoke (JR/invoke (JR/fget this :completed) :jm_get_1 (JR/fget (JR/fget l_transition :layer) :gdObject)) :jm_add_1 (JR/fget l_transition :name)))))
(JR/signature 'GDPositionTweens :jm_complete_1 "Lorg/allbinary/game/canvas/GDPositionTweens$Transition;" 'jm_complete_1)

    
(defn jm_progress_3 [this p_layer p_name p_now]
  (let [ l_layer p_layer l_name p_name l_now p_now l_ (volatile! nil) l_item (volatile! nil)](JR/method
        (locking (JR/fget this :lockObject)
            (let [jfe_N98048 (JR/invoke (JR/fget this :active) :jm_iterator_0)]
                (JR/jwhile false false (JR/invoke jfe_N98048 :jm_hasNext_0) (vreset! l_item (JR/invoke jfe_N98048 :jm_next_0))
                (if (and (and (JR/eq (JR/fget @l_item :layer) l_layer) (JR/eq (JR/fget @l_item :owner) (JR/fget l_layer :gdObject))) (JR/invoke (JR/fget @l_item :name) :jm_equals_1 l_name))
                    (do
                    (JR/jreturn (JR/invoke @l_item :jm_progress_1 l_now))))))
            (JR/jreturn (if (GDPositionTweens/jm_finished_2 this l_layer l_name) 1.0 0.0))))))
(JR/signature 'GDPositionTweens :jm_progress_3 "Lorg/allbinary/game/layer/GDGameLayer;Ljava/lang/String;J" 'jm_progress_3)

    
(defn jm_playing_2 [this p_layer p_name]
  (let [ l_layer p_layer l_name p_name l_ (volatile! nil) l_item (volatile! nil)](JR/method
        (locking (JR/fget this :lockObject)
            (let [jfe_N98411 (JR/invoke (JR/fget this :active) :jm_iterator_0)]
                (JR/jwhile false false (JR/invoke jfe_N98411 :jm_hasNext_0) (vreset! l_item (JR/invoke jfe_N98411 :jm_next_0))
                (if (and (and (JR/eq (JR/fget @l_item :layer) l_layer) (JR/eq (JR/fget @l_item :owner) (JR/fget l_layer :gdObject))) (JR/invoke (JR/fget @l_item :name) :jm_equals_1 l_name))
                    (do
                    (JR/jreturn true)))))
            (JR/jreturn false)))))
(JR/signature 'GDPositionTweens :jm_playing_2 "Lorg/allbinary/game/layer/GDGameLayer;Ljava/lang/String;" 'jm_playing_2)

    
(defn jm_start_8 [this p_layer p_name p_horizontal p_target p_easing p_now p_duration p_destroy]
  (let [ l_layer p_layer l_name p_name l_horizontal p_horizontal l_target p_target l_easing p_easing l_now p_now l_duration p_duration l_destroy p_destroy]
        (GDPositionTweens/jm_schedule_1 this (GDPositionTweens_Transition/jnew_8 l_layer l_name l_horizontal l_target l_easing l_now l_duration l_destroy))))
(JR/signature 'GDPositionTweens :jm_start_8 "Lorg/allbinary/game/layer/GDGameLayer;Ljava/lang/String;ZDLjava/lang/String;JJZ" 'jm_start_8)

    
(defn jm_startSize_8 [this p_layer p_name p_width p_target p_easing p_now p_duration p_destroy]
  (let [ l_layer p_layer l_name p_name l_width p_width l_target p_target l_easing p_easing l_now p_now l_duration p_duration l_destroy p_destroy l_item (volatile! nil)]
        (vreset! l_item (GDPositionTweens_Transition/jnew_8 l_layer l_name l_width l_target l_easing l_now l_duration l_destroy))
        (JR/fset @l_item :resizing true)
        (JR/fset @l_item :initialSize (if l_width (JR/fget (JR/fget l_layer :gdObject) :width) (JR/fget (JR/fget l_layer :gdObject) :height)))
        (JR/fset @l_item :distance (- l_target (JR/fget @l_item :initialSize)))
        (GDPositionTweens/jm_schedule_1 this @l_item)))
(JR/signature 'GDPositionTweens :jm_startSize_8 "Lorg/allbinary/game/layer/GDGameLayer;Ljava/lang/String;ZDLjava/lang/String;JJZ" 'jm_startSize_8)

    
(defn jm_startOpacity_7 [this p_layer p_name p_target p_easing p_now p_duration p_destroy]
  (let [ l_layer p_layer l_name p_name l_target p_target l_easing p_easing l_now p_now l_duration p_duration l_destroy p_destroy l_transition (volatile! nil)]
        (vreset! l_transition (GDPositionTweens_Transition/jnew_8 l_layer l_name true (JR/invoke l_layer :jm_getXP_0) l_easing l_now l_duration l_destroy))
        (JR/fset @l_transition :alpha true)
        (JR/fset @l_transition :initialOpacity (JR/fget (JR/fget l_layer :gdObject) :opacity))
        (JR/fset @l_transition :distance (- (max 0 (min 255 l_target)) (JR/fget @l_transition :initialOpacity)))
        (GDPositionTweens/jm_schedule_1 this @l_transition)))
(JR/signature 'GDPositionTweens :jm_startOpacity_7 "Lorg/allbinary/game/layer/GDGameLayer;Ljava/lang/String;DLjava/lang/String;JJZ" 'jm_startOpacity_7)

    
(defn jm_startScale_8 [this p_layer p_name p_x p_y p_easing p_now p_duration p_destroy]
  (let [ l_layer p_layer l_name p_name l_x p_x l_y p_y l_easing p_easing l_now p_now l_duration p_duration l_destroy p_destroy l_transition (volatile! nil)]
        (vreset! l_transition (GDPositionTweens_Transition/jnew_8 l_layer l_name true (JR/invoke l_layer :jm_getXP_0) l_easing l_now l_duration l_destroy))
        (JR/fset @l_transition :scaling true)
        (JR/fset @l_transition :initialScaleX (JR/fget (JR/fget l_layer :gdObject) :scaleX))
        (JR/fset @l_transition :initialScaleY (JR/fget (JR/fget l_layer :gdObject) :scaleY))
        (JR/fset @l_transition :distance (- l_x (JR/fget @l_transition :initialScaleX)))
        (JR/fset @l_transition :otherDistance (- l_y (JR/fget @l_transition :initialScaleY)))
        (JR/invoke l_layer :jm_setScalable_0)
        (GDPositionTweens/jm_schedule_1 this @l_transition)))
(JR/signature 'GDPositionTweens :jm_startScale_8 "Lorg/allbinary/game/layer/GDGameLayer;Ljava/lang/String;DDLjava/lang/String;JJZ" 'jm_startScale_8)

    
(defn jm_startAngle_7 [this p_layer p_name p_target p_easing p_now p_duration p_destroy]
  (let [ l_layer p_layer l_name p_name l_target p_target l_easing p_easing l_now p_now l_duration p_duration l_destroy p_destroy l_transition (volatile! nil)]
        (vreset! l_transition (GDPositionTweens_Transition/jnew_8 l_layer l_name true (JR/invoke l_layer :jm_getXP_0) l_easing l_now l_duration l_destroy))
        (JR/fset @l_transition :angular true)
        (JR/fset @l_transition :initialAngle (JR/invoke (JR/fget l_layer :gdObject) :jm_Angle_0))
        (JR/fset @l_transition :distance (- l_target (JR/fget @l_transition :initialAngle)))
        (GDPositionTweens/jm_schedule_1 this @l_transition)))
(JR/signature 'GDPositionTweens :jm_startAngle_7 "Lorg/allbinary/game/layer/GDGameLayer;Ljava/lang/String;DLjava/lang/String;JJZ" 'jm_startAngle_7)

    
(defn jm_startPosition_8 [this p_layer p_name p_x p_y p_easing p_now p_duration p_destroy]
  (let [ l_layer p_layer l_name p_name l_x p_x l_y p_y l_easing p_easing l_now p_now l_duration p_duration l_destroy p_destroy l_transition (volatile! nil)]
        (vreset! l_transition (GDPositionTweens_Transition/jnew_8 l_layer l_name true l_x l_easing l_now l_duration l_destroy))
        (JR/fset @l_transition :otherDistance (- l_y (double (JR/c2i (JR/invoke l_layer :jm_getYP_0)))))
        (GDPositionTweens/jm_schedule_1 this @l_transition)))
(JR/signature 'GDPositionTweens :jm_startPosition_8 "Lorg/allbinary/game/layer/GDGameLayer;Ljava/lang/String;DDLjava/lang/String;JJZ" 'jm_startPosition_8)

    
(defn jm_schedule_1 [this p_next]
  (let [ l_next p_next l_item (volatile! nil) l_index (volatile! nil)]
        (locking (JR/fget this :lockObject)
            (do (vreset! l_index (unchecked-int (unchecked-subtract (JR/invoke (JR/fget this :active) :jm_size_0) 1)))
                (JR/jfor false false (>= @l_index 0) (do (JR/vinc l_index -1 :int false))
                (vreset! l_item (JR/invoke (JR/fget this :active) :jm_get_1 @l_index))
                (if (and (JR/eq (JR/fget @l_item :layer) (JR/fget l_next :layer)) (JR/invoke (JR/fget @l_item :name) :jm_equals_1 (JR/fget l_next :name)))
                    (do
                    (JR/remove-at (JR/fget this :active) (int @l_index))))))
            (if (JR/invoke (JR/fget this :completed) :jm_containsKey_1 (JR/fget (JR/fget l_next :layer) :gdObject))
                (do
                (JR/invoke (JR/invoke (JR/fget this :completed) :jm_get_1 (JR/fget (JR/fget l_next :layer) :gdObject)) :jm_remove_1 (JR/fget l_next :name))))
            (if (JR/invoke l_next :jm_update_1 (JR/fget l_next :start))
                (do
                (GDPositionTweens/jm_complete_1 this l_next))
                (do
                (JR/invoke (JR/fget this :active) :jm_add_1 l_next))))))
(JR/signature 'GDPositionTweens :jm_schedule_1 "Lorg/allbinary/game/canvas/GDPositionTweens$Transition;" 'jm_schedule_1)

    
(defn jm_update_1 [this p_now]
  (let [ l_now p_now l_index (volatile! nil) l_transition (volatile! nil)]
        (locking (JR/fget this :lockObject)
            (do (vreset! l_index (unchecked-int (unchecked-subtract (JR/invoke (JR/fget this :cameraTransitions) :jm_size_0) 1)))
                (JR/jfor false false (>= @l_index 0) (do (JR/vinc l_index -1 :int false))
                (if (JR/invoke (JR/invoke (JR/fget this :cameraTransitions) :jm_get_1 @l_index) :jm_update_1 l_now)
                    (do
                    (JR/remove-at (JR/fget this :cameraTransitions) (int @l_index))))))
            (do (vreset! l_index (unchecked-int (unchecked-subtract (JR/invoke (JR/fget this :sceneTransitions) :jm_size_0) 1)))
                (JR/jfor false false (>= @l_index 0) (do (JR/vinc l_index -1 :int false))
                (if (JR/invoke (JR/invoke (JR/fget this :sceneTransitions) :jm_get_1 @l_index) :jm_update_1 l_now)
                    (do
                    (JR/remove-at (JR/fget this :sceneTransitions) (int @l_index))))))
            (do (vreset! l_index (unchecked-int (unchecked-subtract (JR/invoke (JR/fget this :active) :jm_size_0) 1)))
                (JR/jfor false false (>= @l_index 0) (do (JR/vinc l_index -1 :int false))
                (vreset! l_transition (JR/invoke (JR/fget this :active) :jm_get_1 @l_index))
                (if (JR/invoke @l_transition :jm_update_1 l_now)
                    (do
                    (JR/remove-at (JR/fget this :active) (int @l_index))
                    (GDPositionTweens/jm_complete_1 this @l_transition))))))))
(JR/signature 'GDPositionTweens :jm_update_1 "J" 'jm_update_1)


(ns GDPositionTweens_CameraTransition)

(JR/register 'GDPositionTweens_CameraTransition nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :state nil)
  (JR/fdefault this :name nil)
  (JR/fdefault this :layer nil)
  (JR/fdefault this :easing nil)
  (JR/fdefault this :fromX 0)
  (JR/fdefault this :fromY 0)
  (JR/fdefault this :toX 0.0)
  (JR/fdefault this :toY 0.0)
  (JR/fdefault this :start 0)
  (JR/fdefault this :duration 0)
  this)

        
(defn jinit_7 [this p_state p_name p_layer p_x p_y p_easing p_duration]
  (let [ l_state p_state l_name p_name l_layer p_layer l_x p_x l_y p_y l_easing p_easing l_duration p_duration]
    nil (jinitfields this)
            (JR/fset this :state l_state)
            (JR/fset this :name l_name)
            (JR/fset this :layer l_layer)
            (JR/fset this :easing l_easing)
            (JR/fset this :fromX (JR/invoke l_state :jm_cameraLeft_1 l_layer))
            (JR/fset this :fromY (JR/invoke l_state :jm_cameraTop_1 l_layer))
            (JR/fset this :toX l_x)
            (JR/fset this :toY l_y)
            (JR/fset this :start (JR/invoke l_state :jm_sceneTime_0))
            (JR/fset this :duration l_duration))
  this)

(defn jnew_7 [p_state p_name p_layer p_x p_y p_easing p_duration ]
  (let [o (JR/alloc 'GDPositionTweens_CameraTransition)] (jinit_7 o p_state p_name p_layer p_x p_y p_easing p_duration) o))

        
(defn jm_update_1 [this p_now]
  (let [ l_now p_now l_t (volatile! nil) l_progress (volatile! nil)]
            (vreset! l_t (if (<= (JR/fget this :duration) 0) 1 (max 0 (min 1 (/ (double (double (JR/c2i (unchecked-subtract l_now (JR/fget this :start))))) (double (JR/c2i (JR/fget this :duration))))))))
            (vreset! l_progress (if (>= @l_t 1.0) 1 (GDPositionTweens/jm_eased_2 @l_t (JR/fget this :easing))))
            (JR/invoke (JR/fget this :state) :jm_centerWorldView_3 (JR/fget this :layer) (JR/i32 (java.lang.Math/round (double (JR/add (double (JR/c2i (JR/fget this :fromX))) (* (- (JR/fget this :toX) (double (JR/c2i (JR/fget this :fromX)))) @l_progress))))) (JR/i32 (java.lang.Math/round (double (JR/add (double (JR/c2i (JR/fget this :fromY))) (* (- (JR/fget this :toY) (double (JR/c2i (JR/fget this :fromY)))) @l_progress))))))
            (>= @l_t 1.0)))
(JR/signature 'GDPositionTweens_CameraTransition :jm_update_1 "J" 'jm_update_1)


(ns GDPositionTweens_SceneTransition)

(JR/register 'GDPositionTweens_SceneTransition nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :scene nil)
  (JR/fdefault this :variables nil)
  (JR/fdefault this :name nil)
  (JR/fdefault this :path nil)
  (JR/fdefault this :easing nil)
  (JR/fdefault this :initial 0.0)
  (JR/fdefault this :target 0.0)
  (JR/fdefault this :start 0)
  (JR/fdefault this :duration 0)
  this)

        
(defn jinit_8 [this p_scene p_variables p_name p_path p_target p_easing p_start p_duration]
  (let [ l_scene p_scene l_variables p_variables l_name p_name l_path p_path l_target p_target l_easing p_easing l_start p_start l_duration p_duration l_value (volatile! nil)]
    nil (jinitfields this)
            (JR/fset this :scene l_scene)
            (JR/fset this :variables l_variables)
            (JR/fset this :name l_name)
            (JR/fset this :path l_path)
            (JR/fset this :target l_target)
            (JR/fset this :easing l_easing)
            (JR/fset this :start l_start)
            (JR/fset this :duration l_duration)
            (vreset! l_value (JR/invoke l_variables :jm_get_2 l_scene l_path))
            (JR/fset this :initial (if (JR/instance-of @l_value java.lang.Number) (JR/invoke @l_value :jm_doubleValue_0) 0)))
  this)

(defn jnew_8 [p_scene p_variables p_name p_path p_target p_easing p_start p_duration ]
  (let [o (JR/alloc 'GDPositionTweens_SceneTransition)] (jinit_8 o p_scene p_variables p_name p_path p_target p_easing p_start p_duration) o))

        
(defn jm_update_1 [this p_now]
  (let [ l_now p_now l_t (volatile! nil) l_value (volatile! nil)]
            (vreset! l_t (if (<= (JR/fget this :duration) 0) 1 (min 1 (max 0 (/ (double (double (JR/c2i (unchecked-subtract l_now (JR/fget this :start))))) (double (JR/c2i (JR/fget this :duration))))))))
            (vreset! l_value (if (>= @l_t 1.0) (JR/fget this :target) (JR/add (JR/fget this :initial) (* (- (JR/fget this :target) (JR/fget this :initial)) (GDPositionTweens/jm_eased_2 @l_t (JR/fget this :easing))))))
            (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/fget this :scene) (JR/fget this :path) @l_value)
            (>= @l_t 1.0)))
(JR/signature 'GDPositionTweens_SceneTransition :jm_update_1 "J" 'jm_update_1)


(ns GDPositionTweens_Transition)

(JR/register 'GDPositionTweens_Transition nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :layer nil)
  (JR/fdefault this :owner nil)
  (JR/fdefault this :name nil)
  (JR/fdefault this :horizontal false)
  (JR/fdefault this :distance 0.0)
  (JR/fdefault this :angular false)
  (JR/fdefault this :resizing false)
  (JR/fdefault this :scaling false)
  (JR/fdefault this :initialScaleX 0.0)
  (JR/fdefault this :initialScaleY 0.0)
  (JR/fdefault this :initialSize 0)
  (JR/fdefault this :alpha false)
  (JR/fdefault this :initialOpacity 0.0)
  (JR/fdefault this :initialAngle 0)
  (JR/fdefault this :easing nil)
  (JR/fdefault this :start 0)
  (JR/fdefault this :duration 0)
  (JR/fdefault this :destroy false)
  (JR/fdefault this :advanced 0)
  (JR/fdefault this :otherDistance 0.0)
  (JR/fdefault this :otherAdvanced 0)
  this)

        
(defn jinit_8 [this p_layer p_name p_horizontal p_target p_easing p_start p_duration p_destroy]
  (let [ l_layer p_layer l_name p_name l_horizontal p_horizontal l_target p_target l_easing p_easing l_start p_start l_duration p_duration l_destroy p_destroy]
    nil (jinitfields this)
            (JR/fset this :layer l_layer)
            (JR/fset this :owner (JR/fget l_layer :gdObject))
            (JR/fset this :name l_name)
            (JR/fset this :horizontal l_horizontal)
            (JR/fset this :distance (- l_target (double (JR/c2i (if l_horizontal (JR/invoke l_layer :jm_getXP_0) (JR/invoke l_layer :jm_getYP_0))))))
            (JR/fset this :easing l_easing)
            (JR/fset this :start l_start)
            (JR/fset this :duration l_duration)
            (JR/fset this :destroy l_destroy))
  this)

(defn jnew_8 [p_layer p_name p_horizontal p_target p_easing p_start p_duration p_destroy ]
  (let [o (JR/alloc 'GDPositionTweens_Transition)] (jinit_8 o p_layer p_name p_horizontal p_target p_easing p_start p_duration p_destroy) o))

        
(defn jm_progress_1 [this p_now]
  (let [ l_now p_now]
            (if (<= (JR/fget this :duration) 0) 1.0 (max 0 (min 1 (/ (double (double (JR/c2i (unchecked-subtract l_now (JR/fget this :start))))) (double (JR/c2i (JR/fget this :duration)))))))))
(JR/signature 'GDPositionTweens_Transition :jm_progress_1 "J" 'jm_progress_1)

        
(defn jm_update_1 [this p_now]
  (let [ l_now p_now l_t (volatile! nil)](JR/method
            (if (or (not (JR/eq (JR/fget (JR/fget this :layer) :gdObject) (JR/fget this :owner))) (JR/invoke (JR/fget this :layer) :jm_isDestroyed_0))
                (do
                (JR/jreturn true)))
            (vreset! l_t (JR/invoke this :jm_progress_1 l_now))
            (JR/invoke this :jm_apply_1 (GDPositionTweens/jm_eased_2 @l_t (JR/fget this :easing)))
            (if (and (>= @l_t 1.0) (JR/fget this :destroy))
                (do
                (JR/invoke (JR/fget this :layer) :jm_setDestroyed_1 true)))
            (>= @l_t 1.0))))
(JR/signature 'GDPositionTweens_Transition :jm_update_1 "J" 'jm_update_1)

        
(defn jm_apply_1 [this p_progress]
  (let [ l_progress p_progress l_amount (volatile! nil) l_delta (volatile! nil) l_otherAmount (volatile! nil) l_otherDelta (volatile! nil) l_dimension (volatile! nil)]
            (vreset! l_amount (JR/i32 (java.lang.Math/round (double (* (JR/fget this :distance) l_progress)))))
            (vreset! l_delta (unchecked-int (unchecked-subtract @l_amount (JR/fget this :advanced))))
            (JR/fset this :advanced @l_amount)
            (vreset! l_otherAmount (JR/i32 (java.lang.Math/round (double (* (JR/fget this :otherDistance) l_progress)))))
            (vreset! l_otherDelta (unchecked-int (unchecked-subtract @l_otherAmount (JR/fget this :otherAdvanced))))
            (JR/fset this :otherAdvanced @l_otherAmount)
            (if (JR/fget this :scaling)
                (do
                (JR/fset (JR/fget this :owner) :scaleX (JR/f32 (JR/add (double (JR/c2i (JR/fget this :initialScaleX))) (* (JR/fget this :distance) l_progress))))
                (JR/fset (JR/fget this :owner) :scaleY (JR/f32 (JR/add (double (JR/c2i (JR/fget this :initialScaleY))) (* (JR/fget this :otherDistance) l_progress))))
                (JR/invoke (JR/fget this :layer) :jm_updateGDObject_1 0))
                (if (JR/fget this :resizing)
                (do
                (vreset! l_dimension (max 0 (unchecked-int (unchecked-add (JR/fget this :initialSize) @l_amount))))
                (JR/invoke (JR/fget (JR/fget this :layer) :gdObject) :jm_updateSize_2 (if (JR/fget this :horizontal) @l_dimension (JR/fget (JR/fget (JR/fget this :layer) :gdObject) :width)) (if (JR/fget this :horizontal) (JR/fget (JR/fget (JR/fget this :layer) :gdObject) :height) @l_dimension))
                (JR/invoke (JR/fget this :layer) :jm_updateSize_0))
                (if (JR/fget this :alpha)
                (do
                (JR/fset (JR/fget (JR/fget this :layer) :gdObject) :opacity (JR/f32 (JR/add (double (JR/c2i (JR/fget this :initialOpacity))) (* (JR/fget this :distance) l_progress))))
                (JR/invoke (JR/fget this :layer) :jm_updateGDObject_1 0))
                (if (JR/fget this :angular)
                (do
                (if (not (== @l_delta 0))
                    (do
                    (JR/invoke (JR/fget (JR/fget this :layer) :gdObject) :jm_setAngle_2 (JR/i16 (unchecked-int (unchecked-add (JR/fget this :initialAngle) @l_amount))) (JR/fget this :layer)))))
                (if (or (not (== @l_delta 0)) (not (== @l_otherDelta 0)))
                (do
                (JR/invoke (JR/fget this :layer) :jm_setPosition_3 (unchecked-int (unchecked-add (JR/invoke (JR/fget this :layer) :jm_getXP_0) (if (JR/fget this :horizontal) @l_delta @l_otherDelta))) (unchecked-int (unchecked-add (JR/invoke (JR/fget this :layer) :jm_getYP_0) (if (JR/fget this :horizontal) @l_otherDelta @l_delta))) (JR/invoke (JR/fget this :layer) :jm_getZP_0))
                (JR/invoke (JR/fget this :layer) :jm_updateGDObject_1 0)))))))))
(JR/signature 'GDPositionTweens_Transition :jm_apply_1 "D" 'jm_apply_1)


(ns GDPositionTweens_VariableTransition)

(JR/register 'GDPositionTweens_VariableTransition 'GDPositionTweens_Transition '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :variables nil)
  (JR/fdefault this :path nil)
  (JR/fdefault this :initial 0.0)
  (JR/fdefault this :target 0.0)
  this)

        
(defn jinit_9 [this p_layer p_name p_path p_variables p_target p_easing p_start p_duration p_destroy]
  (let [ l_layer p_layer l_name p_name l_path p_path l_variables p_variables l_target p_target l_easing p_easing l_start p_start l_duration p_duration l_destroy p_destroy l_value (volatile! nil)]
            (GDPositionTweens_Transition/jinit_8 this l_layer l_name true (JR/invoke l_layer :jm_getXP_0) l_easing l_start l_duration l_destroy) (jinitfields this)
            (JR/fset this :variables l_variables)
            (JR/fset this :path l_path)
            (JR/fset this :target l_target)
            (vreset! l_value (JR/invoke l_variables :jm_get_2 (JR/fget this :owner) l_path))
            (JR/fset this :initial (if (JR/instance-of @l_value java.lang.Number) (JR/invoke @l_value :jm_doubleValue_0) 0.0)))
  this)

(defn jnew_9 [p_layer p_name p_path p_variables p_target p_easing p_start p_duration p_destroy ]
  (let [o (JR/alloc 'GDPositionTweens_VariableTransition)] (jinit_9 o p_layer p_name p_path p_variables p_target p_easing p_start p_duration p_destroy) o))

        
(defn jm_apply_1 [this p_progress]
  (let [ l_progress p_progress]
            (JR/invoke (JR/fget this :variables) :jm_set_3 (JR/fget this :owner) (JR/fget this :path) (if (== l_progress 1.0) (JR/fget this :target) (JR/add (JR/fget this :initial) (* (- (JR/fget this :target) (JR/fget this :initial)) l_progress))))))
(JR/signature 'GDPositionTweens_VariableTransition :jm_apply_1 "D" 'jm_apply_1)



