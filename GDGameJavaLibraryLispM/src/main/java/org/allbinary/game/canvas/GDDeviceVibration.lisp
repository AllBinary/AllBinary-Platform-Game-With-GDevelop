;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; A vibration pattern alternates motor pulses and silent intervals, starting with a pulse. 
(defclass GDDeviceVibration (JObject)
  ((f_pattern :initform nil)
   (f_index :initform 0)
   (f_remaining :initform 0)
   (f_pulseCount :initform 0)
   (f_lastPulse :initform 0)))

(defclass GDDeviceVibration_Output (JObject)
  ())

(defun GDDeviceVibration_Output.jnew_0 ()
  (let ((this (make-instance 'GDDeviceVibration_Output)))
    (JR.rememberOuter this)
    (GDDeviceVibration_Output.jinit_0 this)
    this))

(defun GDDeviceVibration_Output.jinit_0 (this)
  this)

        
(unless (fboundp 'jm_vibrate_1) (defgeneric jm_vibrate_1 (this p1)))
(defmethod jm_vibrate_1 ((this GDDeviceVibration_Output) _milliseconds)
  (declare (ignorable this _milliseconds))
  (let ()
    (block jreturn nil)))


(defvar GDDeviceVibration.jcell_output :jnone)
(defun GDDeviceVibration.jstatic_output ()
  (when (eq GDDeviceVibration.jcell_output :jnone) (setf GDDeviceVibration.jcell_output (GDDeviceVibration_Output.jnew_0)))
  GDDeviceVibration.jcell_output)
(defun (setf GDDeviceVibration.jstatic_output) (value) (setf GDDeviceVibration.jcell_output value))

(defvar GDDeviceVibration.jcell_platformInstalled :jnone)
(defun GDDeviceVibration.jstatic_platformInstalled ()
  (when (eq GDDeviceVibration.jcell_platformInstalled :jnone) (setf GDDeviceVibration.jcell_platformInstalled nil))
  GDDeviceVibration.jcell_platformInstalled)
(defun (setf GDDeviceVibration.jstatic_platformInstalled) (value) (setf GDDeviceVibration.jcell_platformInstalled value))

(defvar GDDeviceVibration.jcell_EMPTY :jnone)
(defun GDDeviceVibration.jstatic_EMPTY ()
  (when (eq GDDeviceVibration.jcell_EMPTY :jnone) (setf GDDeviceVibration.jcell_EMPTY (JR.tagArray "I" (JR.newArray 0 0))))
  GDDeviceVibration.jcell_EMPTY)
(defun (setf GDDeviceVibration.jstatic_EMPTY) (value) (setf GDDeviceVibration.jcell_EMPTY value))

(defun GDDeviceVibration.jnew_0 ()
  (let ((this (make-instance 'GDDeviceVibration)))
    (GDDeviceVibration.jinit_0 this)
    this))

(defun GDDeviceVibration.jinit_0 (this)
    (setf (slot-value this 'f_pattern) (GDDeviceVibration.jstatic_EMPTY))
    
    
    
    
  this)

    
(defun GDDeviceVibration.jm_installPlatform_1 (_output)
  (declare (ignorable _output))
  (let ()
    (block jreturn
        (setf (GDDeviceVibration.jstatic_output) _output)
        (setf (GDDeviceVibration.jstatic_platformInstalled) t))))

    
(defun GDDeviceVibration.jm_installDisplay_1 (_output)
  (declare (ignorable _output))
  (let ()
    (block jreturn
        (if (not (GDDeviceVibration.jstatic_platformInstalled))
            (progn
            (setf (GDDeviceVibration.jstatic_output) _output))))))

    
(unless (fboundp 'jm_pulseCount_0) (defgeneric jm_pulseCount_0 (this)))
(defmethod jm_pulseCount_0 ((this GDDeviceVibration))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_pulseCount)))))

    
(unless (fboundp 'jm_lastPulse_0) (defgeneric jm_lastPulse_0 (this)))
(defmethod jm_lastPulse_0 ((this GDDeviceVibration))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_lastPulse)))))

    
(unless (fboundp 'jm_active_0) (defgeneric jm_active_0 (this)))
(defmethod jm_active_0 ((this GDDeviceVibration))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (< (JR.lexicalField this 'f_index) (length (JR.lexicalField this 'f_pattern)))))))

    
(unless (fboundp 'jm_stop_0) (defgeneric jm_stop_0 (this)))
(defmethod jm_stop_0 ((this GDDeviceVibration))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (jm_active_0 this)
            (progn
            (jm_vibrate_1 (GDDeviceVibration.jstatic_output) 0)))
        (setf (JR.lexicalField this 'f_pattern) (GDDeviceVibration.jstatic_EMPTY))
        (setf (JR.lexicalField this 'f_index) 0)
        (setf (JR.lexicalField this 'f_remaining) 0))))

    
(unless (fboundp 'jm_start_1) (defgeneric jm_start_1 (this p1)))
(defmethod jm_start_1 ((this GDDeviceVibration) _duration)
  (declare (ignorable this _duration))
  (let ()
    (block jreturn
        (jm_stop_0 this)
        (if (> _duration 0)
            (progn
            (jm_play_1 this (vector _duration)))))))

    
(unless (fboundp 'jm_startPattern_1) (defgeneric jm_startPattern_1 (this p1)))
(defmethod jm_startPattern_1 ((this GDDeviceVibration) _text)
  (declare (ignorable this _text))
  (let (_parts _values _i)
  (declare (ignorable _parts _values _i))
    (block jreturn
        (setf _parts (JR.split _text "," (JR.i32 (- 1))))
        (setf _values (JR.tagArray "I" (JR.newArray 0 (length _parts))))
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (length _parts)) do
                (block jcontinue
            (handler-case (progn
                (setf (aref _values _i) (max 0 (Integer.jm_parseInt_1 (jm_trim_0 (aref _parts _i)))))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (NumberFormatException ))) (let ((_invalid (JR.caught jcaught))) (declare (ignorable _invalid))
                (return-from jreturn))) (t (error jcaught))))))
                (setf _i (JR.i32 (+ _i 1))))))
        (jm_stop_0 this)
        (jm_play_1 this _values))))

    
(unless (fboundp 'jm_play_1) (defgeneric jm_play_1 (this p1)))
(defmethod jm_play_1 ((this GDDeviceVibration) _values)
  (declare (ignorable this _values))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_pattern) _values)
        (setf (JR.lexicalField this 'f_remaining) (aref _values 0))
        (jm_advance_2 this 0 t))))

    
(unless (fboundp 'jm_advance_1) (defgeneric jm_advance_1 (this p1)))
(defmethod jm_advance_1 ((this GDDeviceVibration) _elapsed)
  (declare (ignorable this _elapsed))
  (let ()
    (block jreturn
        (if (> _elapsed 0)
            (progn
            (jm_advance_2 this _elapsed nil))))))

    
(unless (fboundp 'jm_advance_2) (defgeneric jm_advance_2 (this p1 p2)))
(defmethod jm_advance_2 ((this GDDeviceVibration) _elapsed _starting)
  (declare (ignorable this _elapsed _starting))
  (let (_previous _delta)
  (declare (ignorable _previous _delta))
    (block jreturn
        (if (not (jm_active_0 this))
            (progn
            (return-from jreturn)))
        (setf _previous (JR.lexicalField this 'f_index))
        (setf _delta (max 0 _elapsed))
        (block jbreak (loop while (and (jm_active_0 this) (>= _delta (JR.i64 (JR.lexicalField this 'f_remaining)))) do
                (block jcontinue
            (setf _delta (JR.i64 (- _delta (JR.i64 (JR.lexicalField this 'f_remaining)))))
            (setf (JR.lexicalField this 'f_index) (JR.i32 (+ (JR.lexicalField this 'f_index) 1)))
            (if (jm_active_0 this)
                (progn
                (setf (JR.lexicalField this 'f_remaining) (aref (JR.lexicalField this 'f_pattern) (JR.lexicalField this 'f_index))))))))
        (if (not (jm_active_0 this))
            (progn
            (return-from jreturn)))
        (setf (JR.lexicalField this 'f_remaining) (JR.i32 (- (JR.lexicalField this 'f_remaining) (JR.i32 _delta))))
        (if (and (= (logand (JR.lexicalField this 'f_index) 1) 0) (or (/= _previous (JR.lexicalField this 'f_index)) _starting))
            (progn
            (setf (JR.lexicalField this 'f_pulseCount) (JR.i32 (+ (JR.lexicalField this 'f_pulseCount) 1)))
            (setf (JR.lexicalField this 'f_lastPulse) (aref (JR.lexicalField this 'f_pattern) (JR.lexicalField this 'f_index)))
            (jm_vibrate_1 (GDDeviceVibration.jstatic_output) (JR.lexicalField this 'f_remaining)))))))


(JR.classPackage "GDDeviceVibration" "org.allbinary.game.canvas")

