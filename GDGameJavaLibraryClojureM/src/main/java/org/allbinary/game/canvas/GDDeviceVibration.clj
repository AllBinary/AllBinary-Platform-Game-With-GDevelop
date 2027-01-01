;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;; A vibration pattern alternates motor pulses and silent intervals, starting with a pulse. 
(ns GDDeviceVibration)

(JR/register 'GDDeviceVibration nil '[])

(def jsv_output (atom nil))
(def jsv_platformInstalled (atom false))
(def jsv_EMPTY (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_output [] (JR/ensure-init jclinit-state jclinit) @jsv_output)
(defn jstatic_set_output [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_output v))
(defn jstatic_platformInstalled [] (JR/ensure-init jclinit-state jclinit) @jsv_platformInstalled)
(defn jstatic_set_platformInstalled [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_platformInstalled v))
(defn jstatic_EMPTY [] (JR/ensure-init jclinit-state jclinit) @jsv_EMPTY)
(defn jstatic_set_EMPTY [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_EMPTY v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_output (GDDeviceVibration_Output/jnew_0))
    (reset! jsv_EMPTY (JR/anew "INT" 1 0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :pattern nil)
  (JR/fdefault this :index 0)
  (JR/fdefault this :remaining 0)
  (JR/fdefault this :pulseCount 0)
  (JR/fdefault this :lastPulse 0)
    (JR/fset this :pattern (GDDeviceVibration/jstatic_EMPTY))
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDDeviceVibration)] (jinit_0 o) o))

    
(defn jm_installPlatform_1 [p_output]
  (let [this nil l_output p_output]
        (GDDeviceVibration/jstatic_set_output l_output)
        (GDDeviceVibration/jstatic_set_platformInstalled true)))

    
(defn jm_installDisplay_1 [p_output]
  (let [this nil l_output p_output]
        (if (not (GDDeviceVibration/jstatic_platformInstalled))
            (do
            (GDDeviceVibration/jstatic_set_output l_output)))))

    
(defn jm_pulseCount_0 [this]
  (let []
        (JR/fget this :pulseCount)))

    
(defn jm_lastPulse_0 [this]
  (let []
        (JR/fget this :lastPulse)))

    
(defn jm_active_0 [this]
  (let []
        (< (JR/fget this :index) (JR/alen (JR/fget this :pattern)))))

    
(defn jm_stop_0 [this]
  (let []
        (if (GDDeviceVibration/jm_active_0 this)
            (do
            (JR/invoke (GDDeviceVibration/jstatic_output) :jm_vibrate_1 0)))
        (JR/fset this :pattern (GDDeviceVibration/jstatic_EMPTY))
        (JR/fset this :index 0)
        (JR/fset this :remaining 0)))

    
(defn jm_start_1 [this p_duration]
  (let [ l_duration p_duration]
        (GDDeviceVibration/jm_stop_0 this)
        (if (> l_duration 0)
            (do
            (GDDeviceVibration/jm_play_1 this (JR/afrom "INT" 1 [l_duration]))))))
(JR/signature 'GDDeviceVibration :jm_start_1 "I" 'jm_start_1)

    
(defn jm_startPattern_1 [this p_text]
  (let [ l_text p_text l_parts (volatile! nil) l_values (volatile! nil) l_invalid (volatile! nil) l_i (volatile! nil)](JR/method
        (vreset! l_parts (JR/invoke l_text :jm_split_2 "," (unchecked-int (unchecked-negate (JR/c2i 1)))))
        (vreset! l_values (JR/anew "INT" 1 (JR/alen @l_parts)))
        (do (vreset! l_i 0)
            (JR/jfor false false (< @l_i (JR/alen @l_parts)) (do (JR/vinc l_i 1 :int false))
            (try (do
                (JR/aset* @l_values @l_i (max 0 (java.lang.Integer/parseInt (JR/invoke (JR/aget* @l_parts @l_i) :jm_trim_0)))))
                (catch Throwable jt (let [je (JR/caught jt)] (cond
                    (JR/instance-of je java.lang.NumberFormatException) (do (vreset! l_invalid je)
                (JR/jreturn)) :else (throw jt)))))))
        (GDDeviceVibration/jm_stop_0 this)
        (GDDeviceVibration/jm_play_1 this @l_values))))
(JR/signature 'GDDeviceVibration :jm_startPattern_1 "Ljava/lang/String;" 'jm_startPattern_1)

    
(defn jm_play_1 [this p_values]
  (let [ l_values p_values]
        (JR/fset this :pattern l_values)
        (JR/fset this :remaining (JR/aget* l_values 0))
        (GDDeviceVibration/jm_advance_2 this 0 true)))
(JR/signature 'GDDeviceVibration :jm_play_1 "[I" 'jm_play_1)

    
(defn jm_advance_1 [this p_elapsed]
  (let [ l_elapsed p_elapsed]
        (if (> l_elapsed 0)
            (do
            (GDDeviceVibration/jm_advance_2 this l_elapsed false)))))
(JR/signature 'GDDeviceVibration :jm_advance_1 "J" 'jm_advance_1)

    
(defn jm_advance_2 [this p_elapsed p_starting]
  (let [ l_elapsed p_elapsed l_starting p_starting l_previous (volatile! nil) l_delta (volatile! nil)](JR/method
        (if (not (GDDeviceVibration/jm_active_0 this))
            (do
            (JR/jreturn)))
        (vreset! l_previous (JR/fget this :index))
        (vreset! l_delta (max 0 l_elapsed))
        (JR/jwhile false false (and (GDDeviceVibration/jm_active_0 this) (>= @l_delta (JR/fget this :remaining)))
            (vreset! l_delta (unchecked-subtract @l_delta (JR/fget this :remaining)))
            (JR/finc this :index 1 :int false)
            (if (GDDeviceVibration/jm_active_0 this)
                (do
                (JR/fset this :remaining (JR/aget* (JR/fget this :pattern) (JR/fget this :index))))))
        (if (not (GDDeviceVibration/jm_active_0 this))
            (do
            (JR/jreturn)))
        (JR/fset this :remaining (unchecked-int (unchecked-subtract (JR/fget this :remaining) (JR/i32 @l_delta))))
        (if (and (== (bit-and (JR/fget this :index) 1) 0) (or (not (== @l_previous (JR/fget this :index))) l_starting))
            (do
            (JR/finc this :pulseCount 1 :int false)
            (JR/fset this :lastPulse (JR/aget* (JR/fget this :pattern) (JR/fget this :index)))
            (JR/invoke (GDDeviceVibration/jstatic_output) :jm_vibrate_1 (JR/fget this :remaining)))))))
(JR/signature 'GDDeviceVibration :jm_advance_2 "JZ" 'jm_advance_2)


(ns GDDeviceVibration_Output)

(JR/register 'GDDeviceVibration_Output nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDDeviceVibration_Output)] (jinit_0 o) o))

        
(defn jm_vibrate_1 [this p_milliseconds]
  (let [ l_milliseconds p_milliseconds]
            nil))
(JR/signature 'GDDeviceVibration_Output :jm_vibrate_1 "I" 'jm_vibrate_1)



