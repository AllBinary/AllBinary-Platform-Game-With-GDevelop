;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layout

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Playback clock for an imported silent clip with equally sized strips of video frames. 
(defclass GDVideoTimeline (JObject)
  ((f_frames :initform 0)
   (f_stripSize :initform 0)
   (f_rate :initform 0.0d0)
   (f_time :initform 0.0d0)
   (f_playing :initform nil)
   (f_loop :initform nil)
   (f_muted :initform nil)
   (f_toggleHeld :initform nil)
   (f_playingAtToggle :initform nil)
   (f_volume :initform 0.0d0)))

(defvar GDVideoTimeline.jcell_EMPTY :jnone)
(defun GDVideoTimeline.jstatic_EMPTY ()
  (when (eq GDVideoTimeline.jcell_EMPTY :jnone) (setf GDVideoTimeline.jcell_EMPTY (GDVideoTimeline.jnew_5 0 1 1 nil 0)))
  GDVideoTimeline.jcell_EMPTY)
(defun (setf GDVideoTimeline.jstatic_EMPTY) (value) (setf GDVideoTimeline.jcell_EMPTY value))

    
(defun GDVideoTimeline.jnew_5 (_frames _stripSize _rate _loop _volume)
  (declare (ignorable _frames _stripSize _rate _loop _volume))
  (let ((this (make-instance 'GDVideoTimeline)))
    (GDVideoTimeline.jinit_5 this _frames _stripSize _rate _loop _volume)
    this))

(defun GDVideoTimeline.jinit_5 (this _frames _stripSize _rate _loop _volume)
  (declare (ignorable this _frames _stripSize _rate _loop _volume))
    
    
    
    
    
    
    
    
    
    
  (let ()
    (block jreturn
        (if (or (or (< _frames 0) (< _stripSize 1)) (not (> _rate 0.0d0)))
            (progn
            (JR.throw (JR.newException "IllegalArgumentException" "Invalid video dimensions"))))
        (setf (JR.lexicalField this 'f_frames) _frames)
        (setf (JR.lexicalField this 'f_stripSize) _stripSize)
        (setf (JR.lexicalField this 'f_rate) _rate)
        (setf (JR.lexicalField this 'f_loop) _loop)
        (setf (JR.lexicalField this 'f_volume) (max 0 (min 100 _volume)))))
  this)

    
(unless (fboundp 'jm_toggleRequested_1) (defgeneric jm_toggleRequested_1 (this p1)))
(defmethod jm_toggleRequested_1 ((this GDVideoTimeline) _down)
  (declare (ignorable this _down))
  (let (_edge)
  (declare (ignorable _edge))
    (block jreturn
        (setf _edge (and (and _down (not (JR.lexicalField this 'f_toggleHeld))) (> (JR.lexicalField this 'f_frames) 0)))
        (if _edge
            (progn
            (setf (JR.lexicalField this 'f_playingAtToggle) (JR.lexicalField this 'f_playing))))
        (setf (JR.lexicalField this 'f_toggleHeld) (and _down (> (JR.lexicalField this 'f_frames) 0)))
        (return-from jreturn _edge))))

    
(unless (fboundp 'jm_play_0) (defgeneric jm_play_0 (this)))
(defmethod jm_play_0 ((this GDVideoTimeline))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (= (JR.lexicalField this 'f_frames) 0)
            (progn
            (return-from jreturn)))
        (if (>= (JR.lexicalField this 'f_time) (jm_duration_0 this))
            (progn
            (setf (JR.lexicalField this 'f_time) 0.0d0)))
        (setf (JR.lexicalField this 'f_playing) t))))

    
(unless (fboundp 'jm_pause_0) (defgeneric jm_pause_0 (this)))
(defmethod jm_pause_0 ((this GDVideoTimeline))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_playing) nil))))

    
(unless (fboundp 'jm_playing_0) (defgeneric jm_playing_0 (this)))
(defmethod jm_playing_0 ((this GDVideoTimeline))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_playing)))))

    
(unless (fboundp 'jm_wasPlaying_0) (defgeneric jm_wasPlaying_0 (this)))
(defmethod jm_wasPlaying_0 ((this GDVideoTimeline))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_playingAtToggle)))))

    
(unless (fboundp 'jm_looping_0) (defgeneric jm_looping_0 (this)))
(defmethod jm_looping_0 ((this GDVideoTimeline))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_loop)))))

    
(unless (fboundp 'jm_muted_0) (defgeneric jm_muted_0 (this)))
(defmethod jm_muted_0 ((this GDVideoTimeline))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_muted)))))

    
(unless (fboundp 'jm_loop_1) (defgeneric jm_loop_1 (this p1)))
(defmethod jm_loop_1 ((this GDVideoTimeline) _enabled)
  (declare (ignorable this _enabled))
  (let ()
    (block jreturn
        (if (> (JR.lexicalField this 'f_frames) 0)
            (progn
            (setf (JR.lexicalField this 'f_loop) _enabled))))))

    
(unless (fboundp 'jm_mute_1) (defgeneric jm_mute_1 (this p1)))
(defmethod jm_mute_1 ((this GDVideoTimeline) _enabled)
  (declare (ignorable this _enabled))
  (let ()
    (block jreturn
        (if (> (JR.lexicalField this 'f_frames) 0)
            (progn
            (setf (JR.lexicalField this 'f_muted) _enabled))))))

    
(unless (fboundp 'jm_volume_1) (defgeneric jm_volume_1 (this p1)))
(defmethod jm_volume_1 ((this GDVideoTimeline) _value)
  (declare (ignorable this _value))
  (let ()
    (block jreturn
        (if (> (JR.lexicalField this 'f_frames) 0)
            (progn
            (setf (JR.lexicalField this 'f_volume) (max 0 (min 100 _value))))))))

    
(unless (fboundp 'jm_volume_0) (defgeneric jm_volume_0 (this)))
(defmethod jm_volume_0 ((this GDVideoTimeline))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_volume)))))

    
(unless (fboundp 'jm_duration_0) (defgeneric jm_duration_0 (this)))
(defmethod jm_duration_0 ((this GDVideoTimeline))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (/ (coerce (JR.lexicalField this 'f_frames) 'double-float) (JR.lexicalField this 'f_rate))))))

    
(unless (fboundp 'jm_time_0) (defgeneric jm_time_0 (this)))
(defmethod jm_time_0 ((this GDVideoTimeline))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_time)))))

    
(unless (fboundp 'jm_seek_1) (defgeneric jm_seek_1 (this p1)))
(defmethod jm_seek_1 ((this GDVideoTimeline) _seconds)
  (declare (ignorable this _seconds))
  (let ()
    (block jreturn
        (if (and (> (JR.lexicalField this 'f_frames) 0) (not (Double.jm_isNaN_1 _seconds)))
            (progn
            (setf (JR.lexicalField this 'f_time) (max 0 (min (jm_duration_0 this) _seconds))))))))

    
(unless (fboundp 'jm_advance_1) (defgeneric jm_advance_1 (this p1)))
(defmethod jm_advance_1 ((this GDVideoTimeline) _milliseconds)
  (declare (ignorable this _milliseconds))
  (let ()
    (block jreturn
        (if (or (not (JR.lexicalField this 'f_playing)) (<= _milliseconds 0))
            (progn
            (return-from jreturn)))
        (setf (JR.lexicalField this 'f_time) (+ (JR.lexicalField this 'f_time) (* (coerce _milliseconds 'double-float) 0.001d0)))
        (if (>= (JR.lexicalField this 'f_time) (jm_duration_0 this))
            (progn
            (if (JR.lexicalField this 'f_loop)
                (progn
                (setf (JR.lexicalField this 'f_time) (rem (JR.lexicalField this 'f_time) (jm_duration_0 this))))
                (progn
                (setf (JR.lexicalField this 'f_time) (jm_duration_0 this))
                (setf (JR.lexicalField this 'f_playing) nil))))))))

    
(unless (fboundp 'jm_frame_0) (defgeneric jm_frame_0 (this)))
(defmethod jm_frame_0 ((this GDVideoTimeline))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (max 0 (min (JR.i32 (- (JR.lexicalField this 'f_frames) 1)) (JR.i32 (* (JR.lexicalField this 'f_time) (JR.lexicalField this 'f_rate)))))))))

    
(unless (fboundp 'jm_strip_0) (defgeneric jm_strip_0 (this)))
(defmethod jm_strip_0 ((this GDVideoTimeline))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.idiv (jm_frame_0 this) (JR.lexicalField this 'f_stripSize))))))

    
(unless (fboundp 'jm_offset_0) (defgeneric jm_offset_0 (this)))
(defmethod jm_offset_0 ((this GDVideoTimeline))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (rem (jm_frame_0 this) (JR.lexicalField this 'f_stripSize))))))


(JR.classPackage "GDVideoTimeline" "org.allbinary.game.layout")

