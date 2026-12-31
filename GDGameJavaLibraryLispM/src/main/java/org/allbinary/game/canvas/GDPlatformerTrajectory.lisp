;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; PlatformerTrajectory uses independent falling and jumping velocities. Positive Y points down. 
(defclass GDPlatformerTrajectory (JObject)
  ())

    
(defun GDPlatformerTrajectory.jnew_0 ()
  (let ((this (make-instance 'GDPlatformerTrajectory)))
    (GDPlatformerTrajectory.jinit_0 this)
    this))

(defun GDPlatformerTrajectory.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn nil))
  this)

    
(defun GDPlatformerTrajectory.jm_jumpY_5 (_time _sustain _speed _gravity _maxFall)
  (declare (ignorable _time _sustain _speed _gravity _maxFall))
  (let (_fallTime _falling _held _decay)
  (declare (ignorable _fallTime _falling _held _decay))
    (block jreturn
        (if (<= _gravity 0.0d0)
            (progn
            (return-from jreturn (* (- _speed) _time))))
        (setf _fallTime (min _time (/ _maxFall _gravity)))
        (setf _falling (+ (/ (* (* _gravity _fallTime) _fallTime) 2.0d0) (* _maxFall (- _time _fallTime))))
        (setf _held (min _time _sustain))
        (setf _decay (min (- _time _held) (/ _speed _gravity)))
        (return-from jreturn (+ (- _falling (* _speed (+ _held _decay))) (/ (* (* _gravity _decay) _decay) 2.0d0))))))

    
(defun GDPlatformerTrajectory.jm_peakTime_4 (_sustain _speed _gravity _maxFall)
  (declare (ignorable _sustain _speed _gravity _maxFall))
  (let (_peak)
  (declare (ignorable _peak))
    (block jreturn
        (if (<= _gravity 0.0d0)
            (progn
            (return-from jreturn 0.0d0)))
        (if (<= _speed (min _maxFall (* _gravity _sustain)))
            (progn
            (return-from jreturn (/ _speed _gravity))))
        (setf _peak (/ (+ _sustain (/ _speed _gravity)) 2.0d0))
        (if (<= _peak (/ _maxFall _gravity))
            (progn
            (return-from jreturn _peak)))
        (return-from jreturn (+ _sustain (/ (- _speed _maxFall) _gravity))))))

    
(defun GDPlatformerTrajectory.jm_speedForHeight_4 (_height _sustain _gravity _maxFall)
  (declare (ignorable _height _sustain _gravity _maxFall))
  (let (_energy _heldSpeed _change _common)
  (declare (ignorable _energy _heldSpeed _change _common))
    (block jreturn
        (if (<= _gravity 0.0d0)
            (progn
            (return-from jreturn 0.0d0)))
        (setf _energy (* (JR.i32 (* 2 (abs _height))) _gravity))
        (setf _heldSpeed (sqrt _energy))
        (setf _change (* _gravity _sustain))
        (if (<= _heldSpeed (min _change _maxFall))
            (progn
            (return-from jreturn _heldSpeed)))
        (setf _common (sqrt (* 2.0d0 (+ (* _change _change) _energy))))
        (if (<= _common (* 2.0d0 _maxFall))
            (progn
            (return-from jreturn (- _common _change))))
        (return-from jreturn (+ (- _maxFall _change) (sqrt (max 0 (- (+ (* _change _change) _energy) (* _maxFall _maxFall)))))))))

    
(defun GDPlatformerTrajectory.jm_crossingTime_6 (_y _descending _sustain _speed _gravity _maxFall)
  (declare (ignorable _y _descending _sustain _speed _gravity _maxFall))
  (let (_peak _left _right _terminalY _middle _i)
  (declare (ignorable _peak _left _right _terminalY _middle _i))
    (block jreturn
        (if (or (<= _gravity 0.0d0) (<= _maxFall 0.0d0))
            (progn
            (return-from jreturn 0.0d0)))
        (setf _peak (GDPlatformerTrajectory.jm_peakTime_4 _sustain _speed _gravity _maxFall))
        (if (<= _y (GDPlatformerTrajectory.jm_jumpY_5 _peak _sustain _speed _gravity _maxFall))
            (progn
            (return-from jreturn _peak)))
        (if (and (not _descending) (>= _y 0.0d0))
            (progn
            (return-from jreturn 0.0d0)))
        (setf _left (if _descending _peak 0))
        (setf _right (if _descending (max (+ _sustain (/ _speed _gravity)) (/ _maxFall _gravity)) _peak))
        (if _descending
            (progn
            (setf _terminalY (GDPlatformerTrajectory.jm_jumpY_5 _right _sustain _speed _gravity _maxFall))
            (if (>= _y _terminalY)
                (progn
                (return-from jreturn (+ _right (/ (- _y _terminalY) _maxFall)))))))
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i 48) do
                (block jcontinue
            (setf _middle (/ (+ _left _right) 2.0d0))
            (if (eq (< (GDPlatformerTrajectory.jm_jumpY_5 _middle _sustain _speed _gravity _maxFall) _y) _descending)
                (progn
                (setf _left _middle))
                (progn
                (setf _right _middle))))
                (setf _i (JR.i32 (+ _i 1))))))
        (return-from jreturn (/ (+ _left _right) 2.0d0)))))


(JR.classPackage "GDPlatformerTrajectory" "org.allbinary.game.canvas")

