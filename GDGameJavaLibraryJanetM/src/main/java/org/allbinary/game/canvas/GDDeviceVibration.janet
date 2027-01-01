# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/lang/Integer :as Integer)
(import ../../../../java/lang/Math :as Math)

# A vibration pattern alternates motor pulses and silent intervals, starting with a pulse. 
# Java class GDDeviceVibration
(var jproto nil)
(var jcell_output :jnone)
(var jstatic_output nil)
(var jsetstatic_output nil)
(var jcell_platformInstalled :jnone)
(var jstatic_platformInstalled nil)
(var jsetstatic_platformInstalled nil)
(var jcell_EMPTY :jnone)
(var jstatic_EMPTY nil)
(var jsetstatic_EMPTY nil)
(var jnew_0 nil)
(var jm_installPlatform nil)
(var jm_installDisplay nil)
(var jm_pulseCount nil)
(var jm_lastPulse nil)
(var jm_active nil)
(var jm_stop nil)
(var jm_start nil)
(var jm_startPattern nil)
(var jm_play nil)
(var jm_advance_1 nil)
(var jm_advance_2 nil)
(JR/aliasClass (curenv) "GDDeviceVibration/")
(var Output/jproto nil)
(var Output/jnew_0 nil)
(var Output/jm_vibrate nil)

# Java member class Output
(def- jenv_Output (make-env (curenv)))
(each jform '[
# Java class Output
(var jproto nil)
(var jnew_0 nil)
(var jm_vibrate nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "Output" :jname "org.allbinary.game.canvas.Output"} jproto))
    this))

        
(set jm_vibrate (fn jm_vibrate [this _milliseconds]
    nil))

(set jproto @{:java-type "Output" :java-interfaces [] :jm_vibrate jm_vibrate :jm_vibrate_1 jm_vibrate})

] (eval jform jenv_Output))
(JR/mergeClass (curenv) jenv_Output "Output/")

(set jstatic_output (fn jstatic_output []
  (when (= jcell_output :jnone) (set jcell_output (Output/jnew_0)))
  jcell_output))
(set jsetstatic_output (fn jsetstatic_output [value] (set jcell_output value)))

(set jstatic_platformInstalled (fn jstatic_platformInstalled []
  (when (= jcell_platformInstalled :jnone) (set jcell_platformInstalled false))
  jcell_platformInstalled))
(set jsetstatic_platformInstalled (fn jsetstatic_platformInstalled [value] (set jcell_platformInstalled value)))

(set jstatic_EMPTY (fn jstatic_EMPTY []
  (when (= jcell_EMPTY :jnone) (set jcell_EMPTY (JR/tagArray "I" (array/new-filled 0 0))))
  jcell_EMPTY))
(set jsetstatic_EMPTY (fn jsetstatic_EMPTY [value] (set jcell_EMPTY value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDDeviceVibration" :jname "org.allbinary.game.canvas.GDDeviceVibration" :f_pattern nil :f_index 0 :f_remaining 0 :f_pulseCount 0 :f_lastPulse 0} jproto))
    (put this :f_pattern (jstatic_EMPTY))
    
    
    
    
    this))

    
(set jm_installPlatform (fn jm_installPlatform [_output]
        (set jcell_output _output)
        (set jcell_platformInstalled true)))
    
(set jm_installDisplay (fn jm_installDisplay [_output]
        (if (not (jstatic_platformInstalled))
            (do
            (set jcell_output _output)))))
    
(set jm_pulseCount (fn jm_pulseCount [this]
        (this :f_pulseCount)))
    
(set jm_lastPulse (fn jm_lastPulse [this]
        (this :f_lastPulse)))
    
(set jm_active (fn jm_active [this]
        (< (this :f_index) (length (this :f_pattern)))))
    
(set jm_stop (fn jm_stop [this]
        (if (JR/invoke this :jm_active)
            (do
            (JR/invoke (jstatic_output) :jm_vibrate 0)))
        (set (this :f_pattern) (jstatic_EMPTY))
        (set (this :f_index) 0)
        (set (this :f_remaining) 0)))
    
(set jm_start (fn jm_start [this _duration]
        (JR/invoke this :jm_stop)
        (if (> _duration 0)
            (do
            (JR/invoke this :jm_play @[_duration])))))
    
(set jm_startPattern (fn jm_startPattern [this _text]
    (label jreturn
        (var _parts (JR/split _text "," (JR/i32 (- 1))))
        (var _values (JR/tagArray "I" (array/new-filled (length _parts) 0)))
        (do
            (var _i 0)
            (while (< (let [jv _i] jv) (length _parts))
                (do
            (try
                (do
                (set (_values _i) (max 0 (Integer/jm_parseInt (JR/invoke (_parts _i) :jm_trim)))))
                ([jerror jfiber] (do (def jexception (JR/javaException jerror)) (cond (or (JR/exceptionIs jexception "NumberFormatException"))
                (do (var _invalid jexception)
                (return jreturn)) (propagate jerror jfiber))))))
                (do (set _i (JR/i32 (+ _i 1))))))
        (JR/invoke this :jm_stop)
        (JR/invoke this :jm_play _values))))
    
(set jm_play (fn jm_play [this _values]
        (set (this :f_pattern) _values)
        (set (this :f_remaining) (_values 0))
        (JR/invoke this :jm_advance 0 true)))
    
(set jm_advance_1 (fn jm_advance_1 [this _elapsed]
        (if (JR/lgt _elapsed 0)
            (do
            (JR/invoke this :jm_advance _elapsed false)))))
    
(set jm_advance_2 (fn jm_advance_2 [this _elapsed _starting]
    (label jreturn
        (if (not (JR/invoke this :jm_active))
            (do
            (return jreturn)))
        (var _previous (this :f_index))
        (var _delta (max 0 _elapsed))
        (do
            (while (and (JR/invoke this :jm_active) (JR/lge _delta (this :f_remaining)))
                (do
            (set _delta (JR/lsub _delta (this :f_remaining)))
            (set (this :f_index) (JR/i32 (+ (this :f_index) 1)))
            (if (JR/invoke this :jm_active)
                (do
                (set (this :f_remaining) ((this :f_pattern) (this :f_index))))))))
        (if (not (JR/invoke this :jm_active))
            (do
            (return jreturn)))
        (set (this :f_remaining) (JR/i32 (- (this :f_remaining) (JR/l2i _delta))))
        (if (and (= (JR/bitAnd (this :f_index) 1) 0) (or (not= _previous (this :f_index)) _starting))
            (do
            (set (this :f_pulseCount) (JR/i32 (+ (this :f_pulseCount) 1)))
            (set (this :f_lastPulse) ((this :f_pattern) (this :f_index)))
            (JR/invoke (jstatic_output) :jm_vibrate (this :f_remaining)))))))

(set jproto @{:java-type "GDDeviceVibration" :java-interfaces [] :jm_pulseCount jm_pulseCount :jm_pulseCount_0 jm_pulseCount :jm_lastPulse jm_lastPulse :jm_lastPulse_0 jm_lastPulse :jm_active jm_active :jm_active_0 jm_active :jm_stop jm_stop :jm_stop_0 jm_stop :jm_start jm_start :jm_start_1 jm_start :jm_startPattern jm_startPattern :types_jm_startPattern_1 ["Any" "String" ]  :jm_startPattern_1 jm_startPattern :jm_play jm_play :jm_play_1 jm_play :jm_advance_1 jm_advance_1 :jm_advance_2 jm_advance_2})


