# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/lang/Math :as Math)

# PlatformerTrajectory uses independent falling and jumping velocities. Positive Y points down. 
# Java class GDPlatformerTrajectory
(var jproto nil)
(var jnew_0 nil)
(var jm_jumpY nil)
(var jm_peakTime nil)
(var jm_speedForHeight nil)
(var jm_crossingTime nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDPlatformerTrajectory" :jname "org.allbinary.game.canvas.GDPlatformerTrajectory"} jproto))
    this))
    
(set jm_jumpY (fn jm_jumpY [_time _sustain _speed _gravity _maxFall]
        (if (<= _gravity 0)
            (do
            (break (* (- _speed) _time))))
        (var _fallTime (min _time (/ _maxFall _gravity)))
        (var _falling (+ (/ (* (* _gravity _fallTime) _fallTime) 2) (* _maxFall (- _time _fallTime))))
        (var _held (min _time _sustain))
        (var _decay (min (- _time _held) (/ _speed _gravity)))
        (break (+ (- _falling (* _speed (+ _held _decay))) (/ (* (* _gravity _decay) _decay) 2)))))
    
(set jm_peakTime (fn jm_peakTime [_sustain _speed _gravity _maxFall]
        (if (<= _gravity 0)
            (do
            (break 0)))
        (if (<= _speed (min _maxFall (* _gravity _sustain)))
            (do
            (break (/ _speed _gravity))))
        (var _peak (/ (+ _sustain (/ _speed _gravity)) 2))
        (if (<= _peak (/ _maxFall _gravity))
            (do
            (break _peak)))
        (break (+ _sustain (/ (- _speed _maxFall) _gravity)))))
    
(set jm_speedForHeight (fn jm_speedForHeight [_height _sustain _gravity _maxFall]
        (if (<= _gravity 0)
            (do
            (break 0)))
        (var _energy (* (* 2 (math/abs _height)) _gravity))
        (var _heldSpeed (math/sqrt _energy))
        (var _change (* _gravity _sustain))
        (if (<= _heldSpeed (min _change _maxFall))
            (do
            (break _heldSpeed)))
        (var _common (math/sqrt (* 2 (+ (* _change _change) _energy))))
        (if (<= _common (* 2 _maxFall))
            (do
            (break (- _common _change))))
        (break (+ (- _maxFall _change) (math/sqrt (max 0 (- (+ (* _change _change) _energy) (* _maxFall _maxFall))))))))
    
(set jm_crossingTime (fn jm_crossingTime [_y _descending _sustain _speed _gravity _maxFall]
    (label jreturn
        (if (or (<= _gravity 0) (<= _maxFall 0))
            (do
            (return jreturn 0)))
        (var _peak (jm_peakTime _sustain _speed _gravity _maxFall))
        (if (<= _y (jm_jumpY _peak _sustain _speed _gravity _maxFall))
            (do
            (return jreturn _peak)))
        (if (and (not _descending) (>= _y 0))
            (do
            (return jreturn 0)))
        (var _left (if _descending _peak 0))
        (var _right (if _descending (max (+ _sustain (/ _speed _gravity)) (/ _maxFall _gravity)) _peak))
        (if _descending
            (do
            (var _terminalY (jm_jumpY _right _sustain _speed _gravity _maxFall))
            (if (>= _y _terminalY)
                (do
                (return jreturn (+ _right (/ (- _y _terminalY) _maxFall)))))))
        (do
            (var _i 0)
            (while (< (let [jv _i] jv) 48)
                (do
            (var _middle (/ (+ _left _right) 2))
            (if (= (< (jm_jumpY _middle _sustain _speed _gravity _maxFall) _y) _descending)
                (do
                (set _left _middle))
                (do
                (set _right _middle))))
                (do (set _i (JR/i32 (+ _i 1))))))
        (return jreturn (/ (+ _left _right) 2)))))

(set jproto @{:java-type "GDPlatformerTrajectory" :java-interfaces [] })


