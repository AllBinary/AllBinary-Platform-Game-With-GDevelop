;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;; Local cubic SVG tracks sampled by arc length for the SpeedPathMovement behavior. 
(ns GDCurvePath)

(JR/register 'GDCurvePath nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :paths nil)
  (JR/fdefault this :motions nil)
    (JR/fset this :paths (JR/jvm-new java.util.HashMap))
    (JR/fset this :motions (JR/jvm-new java.util.WeakHashMap))
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDCurvePath)] (jinit_0 o) o))

    
(defn jm_create_2 [this p_name p_svg]
  (let [ l_name p_name l_svg p_svg l_track (volatile! nil)]
        (vreset! l_track (GDCurvePath_Track/jnew_0))
        (JR/invoke @l_track :jm_parse_1 l_svg)
        (JR/invoke (JR/fget this :paths) :jm_put_2 l_name @l_track)))
(JR/signature 'GDCurvePath :jm_create_2 "Ljava/lang/String;Ljava/lang/String;" 'jm_create_2)

    
(defn jm_endpoint_2 [this p_name p_horizontal]
  (let [ l_name p_name l_horizontal p_horizontal l_track (volatile! nil)](JR/method
        (if (not (JR/invoke (JR/fget this :paths) :jm_containsKey_1 l_name))
            (do
            (JR/jreturn 0.0)))
        (vreset! l_track (JR/invoke (JR/fget this :paths) :jm_get_1 l_name))
        (if l_horizontal (JR/fget @l_track :x) (JR/fget @l_track :y)))))
(JR/signature 'GDCurvePath :jm_endpoint_2 "Ljava/lang/String;Z" 'jm_endpoint_2)

    
(defn jm_scale_3 [this p_name p_x p_y]
  (let [ l_name p_name l_x p_x l_y p_y l_result (volatile! nil) l_ (volatile! nil) l_point (volatile! nil)]
        (vreset! l_result (GDCurvePath_Track/jnew_0))
        (let [jfe_N84647 (JR/invoke (JR/fget (JR/invoke (JR/fget this :paths) :jm_get_1 l_name) :points) :jm_iterator_0)]
            (JR/jwhile false false (JR/invoke jfe_N84647 :jm_hasNext_0) (vreset! l_point (JR/invoke jfe_N84647 :jm_next_0))
            (JR/invoke @l_result :jm_add_2 (* l_x (JR/aget* @l_point 0)) (* l_y (JR/aget* @l_point 1)))))
        (JR/invoke (JR/fget this :paths) :jm_put_2 l_name @l_result)))
(JR/signature 'GDCurvePath :jm_scale_3 "Ljava/lang/String;DD" 'jm_scale_3)

    
(defn jm_assign_3 [this p_owner p_name p_repeat]
  (let [ l_owner p_owner l_name p_name l_repeat p_repeat]
        (JR/invoke (JR/fget this :motions) :jm_put_2 l_owner (GDCurvePath_Motion/jnew_3 (JR/invoke (JR/fget this :paths) :jm_get_1 l_name) l_owner l_repeat))))
(JR/signature 'GDCurvePath :jm_assign_3 "Lorg/allbinary/game/layer/GDGameLayer;Ljava/lang/String;Z" 'jm_assign_3)

    
(defn jm_position_2 [this p_owner p_offset]
  (let [ l_owner p_owner l_offset p_offset]
        (if (JR/invoke (JR/fget this :motions) :jm_containsKey_1 l_owner)
            (do
            (JR/fset (JR/invoke (JR/fget this :motions) :jm_get_1 l_owner) :offset l_offset)))))
(JR/signature 'GDCurvePath :jm_position_2 "Lorg/allbinary/game/layer/GDGameLayer;D" 'jm_position_2)

    
(defn jm_accelerate_3 [this p_owner p_target p_amount]
  (let [ l_owner p_owner l_target p_target l_amount p_amount l_motion (volatile! nil)](JR/method
        (if (not (JR/invoke (JR/fget this :motions) :jm_containsKey_1 l_owner))
            (do
            (JR/jreturn)))
        (vreset! l_motion (JR/invoke (JR/fget this :motions) :jm_get_1 l_owner))
        (JR/fset @l_motion :target l_target)
        (JR/fset @l_motion :acceleration (abs l_amount)))))
(JR/signature 'GDCurvePath :jm_accelerate_3 "Lorg/allbinary/game/layer/GDGameLayer;DD" 'jm_accelerate_3)

    
(defn jm_speed_1 [this p_owner]
  (let [ l_owner p_owner]
        (if (JR/invoke (JR/fget this :motions) :jm_containsKey_1 l_owner) (JR/fget (JR/invoke (JR/fget this :motions) :jm_get_1 l_owner) :speed) 0)))
(JR/signature 'GDCurvePath :jm_speed_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_speed_1)

    
(defn jm_angle_1 [this p_owner]
  (let [ l_owner p_owner]
        (if (JR/invoke (JR/fget this :motions) :jm_containsKey_1 l_owner) (JR/fget (JR/invoke (JR/fget this :motions) :jm_get_1 l_owner) :angle) 0)))
(JR/signature 'GDCurvePath :jm_angle_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_angle_1)

    
(defn jm_step_2 [this p_layer p_delta]
  (let [ l_layer p_layer l_delta p_delta l_motion (volatile! nil) l_change (volatile! nil) l_track (volatile! nil) l_high (volatile! nil) l_low (volatile! nil) l_middle (volatile! nil) l_a (volatile! nil) l_b (volatile! nil) l_t (volatile! nil)](JR/method
        (if (not (JR/invoke (JR/fget this :motions) :jm_containsKey_1 l_layer))
            (do
            (JR/jreturn)))
        (vreset! l_motion (JR/invoke (JR/fget this :motions) :jm_get_1 l_layer))
        (vreset! l_change (/ (double (unchecked-multiply (JR/fget @l_motion :acceleration) l_delta)) 1000.0))
        (JR/fset @l_motion :speed (JR/add (JR/fget @l_motion :speed) (max (- @l_change) (min @l_change (- (JR/fget @l_motion :target) (JR/fget @l_motion :speed))))))
        (vreset! l_track (JR/fget @l_motion :track))
        (JR/fset @l_motion :offset (JR/add (JR/fget @l_motion :offset) (/ (double (unchecked-multiply (JR/fget @l_motion :speed) l_delta)) 1000.0)))
        (if (JR/fget @l_motion :repeat)
            (do
            (JR/fset @l_motion :offset (- (JR/fget @l_motion :offset) (* (java.lang.Math/floor (double (JR/div (JR/fget @l_motion :offset) (JR/alen @l_track)))) (double (JR/c2i (JR/alen @l_track)))))))
            (do
            (JR/fset @l_motion :offset (max 0 (min (JR/alen @l_track) (JR/fget @l_motion :offset))))))
        (vreset! l_high (unchecked-int (unchecked-subtract (JR/invoke (JR/fget @l_track :points) :jm_size_0) 1)))
        (vreset! l_low 0)
        (JR/jwhile false false (> (unchecked-int (unchecked-subtract @l_high @l_low)) 1)
            (vreset! l_middle (JR/idiv (unchecked-int (unchecked-add @l_high @l_low)) 2))
            (if (< (JR/aget* (JR/invoke (JR/fget @l_track :points) :jm_get_1 @l_middle) 2) (JR/fget @l_motion :offset))
                (do
                (vreset! l_low @l_middle))
                (do
                (vreset! l_high @l_middle))))
        (vreset! l_a (JR/invoke (JR/fget @l_track :points) :jm_get_1 @l_low))
        (vreset! l_b (JR/invoke (JR/fget @l_track :points) :jm_get_1 @l_high))
        (vreset! l_t (JR/div (- (JR/fget @l_motion :offset) (JR/aget* @l_a 2)) (max 0.000001 (- (JR/aget* @l_b 2) (JR/aget* @l_a 2)))))
        (JR/fset @l_motion :angle (JR/add (java.lang.Math/toDegrees (double (java.lang.Math/atan2 (double (- (JR/aget* @l_b 1) (JR/aget* @l_a 1))) (double (- (JR/aget* @l_b 0) (JR/aget* @l_a 0)))))) (double (JR/c2i (if (< (JR/fget @l_motion :speed) 0) 180 0)))))
        (if (< (JR/fget @l_motion :angle) 0)
            (do
            (JR/fset @l_motion :angle (JR/add (JR/fget @l_motion :angle) 360))))
        (JR/invoke (JR/fget l_layer :gdObject) :jm_setX_1 (JR/i32 (java.lang.Math/round (double (JR/add (JR/add (JR/fget @l_motion :x) (JR/aget* @l_a 0)) (* (- (JR/aget* @l_b 0) (JR/aget* @l_a 0)) @l_t))))))
        (JR/invoke (JR/fget l_layer :gdObject) :jm_setY_1 (JR/i32 (java.lang.Math/round (double (JR/add (JR/add (JR/fget @l_motion :y) (JR/aget* @l_a 1)) (* (- (JR/aget* @l_b 1) (JR/aget* @l_a 1)) @l_t))))))
        (JR/invoke l_layer :jm_updatePosition_0))))
(JR/signature 'GDCurvePath :jm_step_2 "Lorg/allbinary/game/layer/GDGameLayer;J" 'jm_step_2)


(ns GDCurvePath_Track)

(JR/register 'GDCurvePath_Track nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :points nil)
  (JR/fdefault this :length 0.0)
  (JR/fdefault this :x 0.0)
  (JR/fdefault this :y 0.0)
  (JR/fdefault this :cx 0.0)
  (JR/fdefault this :cy 0.0)
        (JR/fset this :points (JR/jvm-new java.util.ArrayList))
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDCurvePath_Track)] (jinit_0 o) o))

        
(defn jm_add_2 [this p_x p_y]
  (let [ l_x p_x l_y p_y]
            (if (not (JR/invoke (JR/fget this :points) :jm_isEmpty_0))
                (do
                (JR/fset this :length (JR/d2i (JR/add (JR/alen this) (java.lang.Math/hypot (double (- l_x (JR/fget this :x))) (double (- l_y (JR/fget this :y)))))))))
            (JR/fset this :x l_x)
            (JR/fset this :y l_y)
            (JR/invoke (JR/fget this :points) :jm_add_1 (JR/afrom "DOUBLE" 1 [l_x l_y (double (JR/c2i (JR/alen this)))]))))
(JR/signature 'GDCurvePath_Track :jm_add_2 "DD" 'jm_add_2)

        
(defn jm_cubic_6 [this p_a p_b p_c p_d p_e p_f]
  (let [ l_a p_a l_b p_b l_c p_c l_d p_d l_e p_e l_f p_f l_startX (volatile! nil) l_startY (volatile! nil) l_t (volatile! nil) l_u (volatile! nil) l_i (volatile! nil)]
            (vreset! l_startX (JR/fget this :x))
            (vreset! l_startY (JR/fget this :y))
            (do (vreset! l_i 1)
                (JR/jfor false false (<= @l_i 48) (do (JR/vinc l_i 1 :int false))
                (vreset! l_t (/ (double (double (JR/c2i @l_i))) 48.0))
                (vreset! l_u (- 1.0 @l_t))
                (GDCurvePath_Track/jm_add_2 this (JR/add (JR/add (JR/add (* (* (* @l_u @l_u) @l_u) @l_startX) (* (* (* (* 3.0 @l_u) @l_u) @l_t) l_a)) (* (* (* (* 3.0 @l_u) @l_t) @l_t) l_c)) (* (* (* @l_t @l_t) @l_t) l_e)) (JR/add (JR/add (JR/add (* (* (* @l_u @l_u) @l_u) @l_startY) (* (* (* (* 3.0 @l_u) @l_u) @l_t) l_b)) (* (* (* (* 3.0 @l_u) @l_t) @l_t) l_d)) (* (* (* @l_t @l_t) @l_t) l_f)))))
            (JR/fset this :cx l_c)
            (JR/fset this :cy l_d)))
(JR/signature 'GDCurvePath_Track :jm_cubic_6 "DDDDDD" 'jm_cubic_6)

        
(defn jm_parse_1 [this p_svg]
  (let [ l_svg p_svg l_index (volatile! nil) l_mode (volatile! nil) l_values (volatile! nil) l_count (volatile! nil) l_first (volatile! nil) l_start (volatile! nil) l_base (volatile! nil)]
            (vreset! l_index 0)
            (vreset! l_mode \M)
            (vreset! l_values (JR/anew "DOUBLE" 1 6))
            (vreset! l_count 0)
            (JR/jwhile false true (< @l_index (JR/slength l_svg))
                (vreset! l_first (JR/char-at l_svg @l_index))
                (if (or (java.lang.Character/isWhitespace @l_first) (== (JR/c2i @l_first) (JR/c2i \,)))
                    (do
                    (JR/vinc l_index 1 :int false)
                    (JR/jcontinue)))
                (if (java.lang.Character/isLetter @l_first)
                    (do
                    (vreset! l_mode @l_first)
                    (JR/vinc l_index 1 :int false)
                    (if (or (== (JR/c2i @l_mode) (JR/c2i \z)) (== (JR/c2i @l_mode) (JR/c2i \Z)))
                        (do
                        (GDCurvePath_Track/jm_add_2 this (JR/aget* (JR/invoke (JR/fget this :points) :jm_get_1 0) 0) (JR/aget* (JR/invoke (JR/fget this :points) :jm_get_1 0) 1))))
                    (JR/jcontinue)))
                (vreset! l_start @l_index)
                (if (or (== (JR/c2i @l_first) (JR/c2i \-)) (== (JR/c2i @l_first) (JR/c2i \+)))
                    (do
                    (JR/vinc l_index 1 :int false)))
                (JR/jwhile false false (and (< @l_index (JR/slength l_svg)) (java.lang.Character/isDigit (JR/char-at l_svg @l_index)))
                    (JR/vinc l_index 1 :int false))
                (if (and (< @l_index (JR/slength l_svg)) (== (JR/c2i (JR/char-at l_svg @l_index)) (JR/c2i \.)))
                    (do
                    (JR/vinc l_index 1 :int false)
                    (JR/jwhile false false (and (< @l_index (JR/slength l_svg)) (java.lang.Character/isDigit (JR/char-at l_svg @l_index)))
                        (JR/vinc l_index 1 :int false))))
                (vreset! l_base (if (java.lang.Character/isLowerCase @l_mode) (if (== (rem @l_count 2) 0) (JR/fget this :x) (JR/fget this :y)) 0))
                (JR/aset* @l_values (JR/vinc l_count 1 :int true) (JR/add @l_base (java.lang.Double/parseDouble (JR/invoke l_svg :jm_substring_2 @l_start @l_index))))
                (let [jswitch (java.lang.Character/toUpperCase @l_mode)]
                    (cond
                    (or (JR/case-eq jswitch \M) (JR/case-eq jswitch \L)) (do
                        (if (== @l_count 2)
                            (do
                            (GDCurvePath_Track/jm_add_2 this (JR/aget* @l_values 0) (JR/aget* @l_values 1))
                            (vreset! l_count 0)))
                        nil)
                    (or (JR/case-eq jswitch \C)) (do
                        (if (== @l_count 6)
                            (do
                            (GDCurvePath_Track/jm_cubic_6 this (JR/aget* @l_values 0) (JR/aget* @l_values 1) (JR/aget* @l_values 2) (JR/aget* @l_values 3) (JR/aget* @l_values 4) (JR/aget* @l_values 5))
                            (vreset! l_count 0)))
                        nil)
                    (or (JR/case-eq jswitch \S)) (do
                        (if (== @l_count 4)
                            (do
                            (GDCurvePath_Track/jm_cubic_6 this (- (* 2.0 (JR/fget this :x)) (JR/fget this :cx)) (- (* 2.0 (JR/fget this :y)) (JR/fget this :cy)) (JR/aget* @l_values 0) (JR/aget* @l_values 1) (JR/aget* @l_values 2) (JR/aget* @l_values 3))
                            (vreset! l_count 0)))
                        nil)
                    :else (do
                        (JR/jthrow (JR/jvm-new java.lang.IllegalArgumentException (str (JR/s "Unsupported SVG command ") (JR/cs @l_mode))))))))
            (if (or (not (== @l_count 0)) (== (JR/alen this) 0))
                (do
                (JR/jthrow (JR/jvm-new java.lang.IllegalArgumentException "Incomplete SVG path"))))))
(JR/signature 'GDCurvePath_Track :jm_parse_1 "Ljava/lang/String;" 'jm_parse_1)


(ns GDCurvePath_Motion)

(JR/register 'GDCurvePath_Motion nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :track nil)
  (JR/fdefault this :x 0.0)
  (JR/fdefault this :y 0.0)
  (JR/fdefault this :repeat false)
  (JR/fdefault this :speed 0.0)
  (JR/fdefault this :target 0.0)
  (JR/fdefault this :acceleration 0.0)
  (JR/fdefault this :offset 0.0)
  (JR/fdefault this :angle 0.0)
  this)

        
(defn jinit_3 [this p_track p_layer p_repeat]
  (let [ l_track p_track l_layer p_layer l_repeat p_repeat]
    nil (jinitfields this)
            (JR/fset this :track l_track)
            (JR/fset this :x (- (JR/invoke l_layer :jm_getXP_0) (JR/aget* (JR/invoke (JR/fget l_track :points) :jm_get_1 0) 0)))
            (JR/fset this :y (- (JR/invoke l_layer :jm_getYP_0) (JR/aget* (JR/invoke (JR/fget l_track :points) :jm_get_1 0) 1)))
            (JR/fset this :repeat l_repeat))
  this)

(defn jnew_3 [p_track p_layer p_repeat ]
  (let [o (JR/alloc 'GDCurvePath_Motion)] (jinit_3 o p_track p_layer p_repeat) o))



