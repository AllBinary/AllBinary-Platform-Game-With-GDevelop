;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;; PlatformerTrajectory uses independent falling and jumping velocities. Positive Y points down. 
(ns GDPlatformerTrajectory)

(JR/register 'GDPlatformerTrajectory nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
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
  (let [o (JR/alloc 'GDPlatformerTrajectory)] (jinit_0 o) o))

    
(defn jm_jumpY_5 [p_time p_sustain p_speed p_gravity p_maxFall]
  (let [this nil l_time p_time l_sustain p_sustain l_speed p_speed l_gravity p_gravity l_maxFall p_maxFall l_fallTime (volatile! nil) l_falling (volatile! nil) l_held (volatile! nil) l_decay (volatile! nil)](JR/method
        (if (<= l_gravity 0.0)
            (do
            (JR/jreturn (* (- l_speed) l_time))))
        (vreset! l_fallTime (min l_time (/ (double l_maxFall) l_gravity)))
        (vreset! l_falling (JR/add (/ (double (* (* l_gravity @l_fallTime) @l_fallTime)) 2.0) (* l_maxFall (- l_time @l_fallTime))))
        (vreset! l_held (min l_time l_sustain))
        (vreset! l_decay (min (- l_time @l_held) (/ (double l_speed) l_gravity)))
        (JR/add (- @l_falling (* l_speed (JR/add @l_held @l_decay))) (/ (double (* (* l_gravity @l_decay) @l_decay)) 2.0)))))

    
(defn jm_peakTime_4 [p_sustain p_speed p_gravity p_maxFall]
  (let [this nil l_sustain p_sustain l_speed p_speed l_gravity p_gravity l_maxFall p_maxFall l_peak (volatile! nil)](JR/method
        (if (<= l_gravity 0.0)
            (do
            (JR/jreturn 0.0)))
        (if (<= l_speed (min l_maxFall (* l_gravity l_sustain)))
            (do
            (JR/jreturn (/ (double l_speed) l_gravity))))
        (vreset! l_peak (/ (double (JR/add l_sustain (/ (double l_speed) l_gravity))) 2.0))
        (if (<= @l_peak (/ (double l_maxFall) l_gravity))
            (do
            (JR/jreturn @l_peak)))
        (JR/add l_sustain (/ (double (- l_speed l_maxFall)) l_gravity)))))

    
(defn jm_speedForHeight_4 [p_height p_sustain p_gravity p_maxFall]
  (let [this nil l_height p_height l_sustain p_sustain l_gravity p_gravity l_maxFall p_maxFall l_energy (volatile! nil) l_heldSpeed (volatile! nil) l_change (volatile! nil) l_common (volatile! nil)](JR/method
        (if (<= l_gravity 0.0)
            (do
            (JR/jreturn 0.0)))
        (vreset! l_energy (* (* 2 (abs l_height)) l_gravity))
        (vreset! l_heldSpeed (java.lang.Math/sqrt (double @l_energy)))
        (vreset! l_change (* l_gravity l_sustain))
        (if (<= @l_heldSpeed (min @l_change l_maxFall))
            (do
            (JR/jreturn @l_heldSpeed)))
        (vreset! l_common (java.lang.Math/sqrt (double (* 2.0 (JR/add (* @l_change @l_change) @l_energy)))))
        (if (<= @l_common (* 2.0 l_maxFall))
            (do
            (JR/jreturn (- @l_common @l_change))))
        (JR/add (- l_maxFall @l_change) (java.lang.Math/sqrt (double (max 0 (- (JR/add (* @l_change @l_change) @l_energy) (* l_maxFall l_maxFall)))))))))

    
(defn jm_crossingTime_6 [p_y p_descending p_sustain p_speed p_gravity p_maxFall]
  (let [this nil l_y p_y l_descending p_descending l_sustain p_sustain l_speed p_speed l_gravity p_gravity l_maxFall p_maxFall l_peak (volatile! nil) l_left (volatile! nil) l_right (volatile! nil) l_terminalY (volatile! nil) l_middle (volatile! nil) l_i (volatile! nil)](JR/method
        (if (or (<= l_gravity 0.0) (<= l_maxFall 0.0))
            (do
            (JR/jreturn 0.0)))
        (vreset! l_peak (GDPlatformerTrajectory/jm_peakTime_4 l_sustain l_speed l_gravity l_maxFall))
        (if (<= l_y (GDPlatformerTrajectory/jm_jumpY_5 @l_peak l_sustain l_speed l_gravity l_maxFall))
            (do
            (JR/jreturn @l_peak)))
        (if (and (not l_descending) (>= l_y 0.0))
            (do
            (JR/jreturn 0.0)))
        (vreset! l_left (if l_descending @l_peak 0))
        (vreset! l_right (if l_descending (max (JR/add l_sustain (/ (double l_speed) l_gravity)) (/ (double l_maxFall) l_gravity)) @l_peak))
        (if l_descending
            (do
            (vreset! l_terminalY (GDPlatformerTrajectory/jm_jumpY_5 @l_right l_sustain l_speed l_gravity l_maxFall))
            (if (>= l_y @l_terminalY)
                (do
                (JR/jreturn (JR/add @l_right (/ (double (- l_y @l_terminalY)) l_maxFall)))))))
        (do (vreset! l_i 0)
            (JR/jfor false false (< @l_i 48) (do (JR/vinc l_i 1 :int false))
            (vreset! l_middle (/ (double (JR/add @l_left @l_right)) 2.0))
            (if (= (< (GDPlatformerTrajectory/jm_jumpY_5 @l_middle l_sustain l_speed l_gravity l_maxFall) l_y) l_descending)
                (do
                (vreset! l_left @l_middle))
                (do
                (vreset! l_right @l_middle)))))
        (/ (double (JR/add @l_left @l_right)) 2.0))))



