;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;; State for the RoomBasedCameraMovement extension in one scene. 
(ns GDRoomCamera)

(JR/register 'GDRoomCamera nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :active nil)
  (JR/fdefault this :centerX 0.0)
  (JR/fdefault this :centerY 0.0)
  (JR/fdefault this :changed false)
  (JR/fdefault this :moving false)
  (JR/fdefault this :zooming false)
    (JR/fset this :active (JR/jvm-new java.util.ArrayList))
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDRoomCamera)] (jinit_0 o) o))

    
(defn jm_reset_0 [this]
  (let []
        (JR/invoke (JR/fget this :active) :jm_clear_0)
        (JR/fset this :changed false)
        (JR/fset this :moving false)
        (JR/fset this :zooming false)))

    
(defn jm_target_5 [p_position p_start p_size p_view p_margin]
  (let [this nil l_position p_position l_start p_start l_size p_size l_view p_view l_margin p_margin](JR/method
        (if (<= (JR/add (double (JR/c2i l_size)) (* 2.0 l_margin)) (double (JR/c2i l_view)))
            (do
            (JR/jreturn (JR/add (double (JR/c2i l_start)) (* (double (JR/c2i l_size)) 0.5)))))
        (max (JR/add (- (double (JR/c2i l_start)) l_margin) (* (double (JR/c2i l_view)) 0.5)) (min l_position (- (JR/add (double (JR/c2i (unchecked-int (unchecked-add l_start l_size)))) l_margin) (* (double (JR/c2i l_view)) 0.5)))))))

    
(defn jm_follow_10 [this p_state p_rooms p_trigger p_camera p_speed p_maxZoom p_minZoom p_margin p_width p_height]
  (let [ l_state p_state l_rooms p_rooms l_trigger p_trigger l_camera p_camera l_speed p_speed l_maxZoom p_maxZoom l_minZoom p_minZoom l_margin p_margin l_width p_width l_height p_height l_x (volatile! nil) l_y (volatile! nil) l_room (volatile! nil) l_goalX (volatile! nil) l_goalY (volatile! nil) l_fit (volatile! nil) l_goalZoom (volatile! nil) l_ratio (volatile! nil) l_zoom (volatile! nil) l_nextZoom (volatile! nil) l_nextX (volatile! nil) l_nextY (volatile! nil) l_ (volatile! nil) l_layer (volatile! nil)](JR/method
        (JR/fset this :changed false)
        (JR/fset this :moving false)
        (JR/fset this :zooming false)
        (vreset! l_x (JR/invoke l_trigger :jm_CenterX_0))
        (vreset! l_y (JR/invoke l_trigger :jm_CenterY_0))
        (let [jfe_N86739 (JR/invoke l_rooms :jm_iterator_0)]
            (JR/jwhile false true (JR/invoke jfe_N86739 :jm_hasNext_0) (vreset! l_layer (JR/invoke jfe_N86739 :jm_next_0))
            (vreset! l_room (JR/fget @l_layer :gdObject))
            (if (or (or (or (or (JR/invoke @l_layer :jm_isDestroyed_0) (< @l_x (JR/invoke @l_room :jm_X_0))) (>= @l_x (unchecked-int (unchecked-add (JR/invoke @l_room :jm_X_0) (JR/fget @l_room :width))))) (< @l_y (JR/invoke @l_room :jm_Y_0))) (>= @l_y (unchecked-int (unchecked-add (JR/invoke @l_room :jm_Y_0) (JR/fget @l_room :height)))))
                (do
                (JR/jcontinue)))
            (if (JR/invoke (JR/fget this :active) :jm_isEmpty_0)
                (do
                (JR/fset this :centerX (JR/add (double (JR/c2i (JR/invoke l_state :jm_cameraLeft_1 l_camera))) (* (double (JR/c2i l_width)) 0.5)))
                (JR/fset this :centerY (JR/add (double (JR/c2i (JR/invoke l_state :jm_cameraTop_1 l_camera))) (* (double (JR/c2i l_height)) 0.5))))
                (if (not (JR/eq (JR/invoke (JR/fget this :active) :jm_get_1 0) @l_layer))
                (do
                (JR/fset this :changed true))))
            (JR/invoke (JR/fget this :active) :jm_clear_0)
            (JR/invoke (JR/fget this :active) :jm_add_1 @l_layer)
            (vreset! l_goalX (GDRoomCamera/jm_target_5 @l_x (JR/invoke @l_room :jm_X_0) (JR/fget @l_room :width) l_width l_margin))
            (vreset! l_goalY (GDRoomCamera/jm_target_5 @l_y (JR/invoke @l_room :jm_Y_0) (JR/fget @l_room :height) l_height l_margin))
            (vreset! l_fit (min (/ (double (double (JR/c2i l_width))) (JR/add (double (JR/c2i (JR/fget @l_room :width))) (* 2.0 l_margin))) (/ (double (double (JR/c2i l_height))) (JR/add (double (JR/c2i (JR/fget @l_room :height))) (* 2.0 l_margin)))))
            (vreset! l_goalZoom (max l_minZoom (min (if (> l_maxZoom 0.0) l_maxZoom 1) @l_fit)))
            (vreset! l_ratio (if (> l_speed 0.0) l_speed 0.1))
            (vreset! l_zoom (JR/invoke l_state :jm_cameraZoom_1 l_camera))
            (vreset! l_nextZoom (/ (double (java.lang.Math/ceil (double (* (JR/add @l_zoom (* (- @l_goalZoom @l_zoom) @l_ratio)) 1000.0)))) 1000.0))
            (vreset! l_nextX (/ (double (java.lang.Math/ceil (double (* (JR/add (JR/fget this :centerX) (* (- @l_goalX (JR/fget this :centerX)) @l_ratio)) 100.0)))) 100.0))
            (vreset! l_nextY (/ (double (java.lang.Math/ceil (double (* (JR/add (JR/fget this :centerY) (* (- @l_goalY (JR/fget this :centerY)) @l_ratio)) 100.0)))) 100.0))
            (JR/fset this :moving (or (not (== @l_nextX (JR/fget this :centerX))) (not (== @l_nextY (JR/fget this :centerY)))))
            (JR/fset this :zooming (not (== @l_nextZoom @l_zoom)))
            (JR/fset this :centerX @l_nextX)
            (JR/fset this :centerY @l_nextY)
            (JR/invoke l_state :jm_easeView_5 l_camera (- @l_nextX (* (double (JR/c2i l_width)) 0.5)) (- @l_nextY (* (double (JR/c2i l_height)) 0.5)) @l_nextZoom 1)
            (JR/jreturn))))))
(JR/signature 'GDRoomCamera :jm_follow_10 "Lorg/allbinary/game/canvas/GDInstructionState;Ljava/util/ArrayList;Lorg/allbinary/game/layout/GDObject;Ljava/lang/String;DDDDII" 'jm_follow_10)



