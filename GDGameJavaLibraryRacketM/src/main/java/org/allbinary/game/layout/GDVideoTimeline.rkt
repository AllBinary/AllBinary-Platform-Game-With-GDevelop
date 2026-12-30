#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.layout

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/lang/Double.rkt")
(provide (all-defined-out))

; Playback clock for an imported silent clip with equally sized strips of video frames. 
(define GDVideoTimeline%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layout.GDVideoTimeline")
    (field [f_frames 0])
    (field [f_stripSize 0])
    (field [f_rate 0.0])
    (field [f_time 0.0])
    (field [f_playing #f])
    (field [f_loop #f])
    (field [f_muted #f])
    (field [f_toggleHeld #f])
    (field [f_playingAtToggle #f])
    (field [f_volume 0.0])
    (define/public (jm_toggleRequested_1 _down)
    (let ([_edge JR.null])
      (let/ec jreturn
        (set! _edge (and (and _down (not (JR.get-field f_toggleHeld this))) (> (JR.get-field f_frames this) 0)))
        (when _edge
            (begin
            (JR.set-field! f_playingAtToggle this (JR.get-field f_playing this))))
        (JR.set-field! f_toggleHeld this (and _down (> (JR.get-field f_frames this) 0)))
        (jreturn _edge))))
    (define/public (jm_play_0)
    (let ()
      (let/ec jreturn
        (when (= (JR.get-field f_frames this) 0)
            (begin
            (jreturn (void))))
        (when (>= (JR.get-field f_time this) (JR.send this jm_duration_0))
            (begin
            (JR.set-field! f_time this 0.0)))
        (JR.set-field! f_playing this #t))))
    (define/public (jm_pause_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_playing this #f))))
    (define/public (jm_playing_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_playing this)))))
    (define/public (jm_wasPlaying_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_playingAtToggle this)))))
    (define/public (jm_looping_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_loop this)))))
    (define/public (jm_muted_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_muted this)))))
    (define/public (jm_loop_1 _enabled)
    (let ()
      (let/ec jreturn
        (when (> (JR.get-field f_frames this) 0)
            (begin
            (JR.set-field! f_loop this _enabled))))))
    (define/public (jm_mute_1 _enabled)
    (let ()
      (let/ec jreturn
        (when (> (JR.get-field f_frames this) 0)
            (begin
            (JR.set-field! f_muted this _enabled))))))
    (define/public (jm_volume_1 _value)
    (let ()
      (let/ec jreturn
        (when (> (JR.get-field f_frames this) 0)
            (begin
            (JR.set-field! f_volume this (max 0 (min 100 _value))))))))
    (define/public (jm_volume_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_volume this)))))
    (define/public (jm_duration_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.fdiv (JR.toDouble (JR.get-field f_frames this)) (JR.get-field f_rate this))))))
    (define/public (jm_time_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_time this)))))
    (define/public (jm_seek_1 _seconds)
    (let ()
      (let/ec jreturn
        (when (and (> (JR.get-field f_frames this) 0) (not (Double.jm_isNaN_1 _seconds)))
            (begin
            (JR.set-field! f_time this (max 0 (min (JR.send this jm_duration_0) _seconds))))))))
    (define/public (jm_advance_1 _milliseconds)
    (let ()
      (let/ec jreturn
        (when (or (not (JR.get-field f_playing this)) (<= _milliseconds 0))
            (begin
            (jreturn (void))))
        (JR.update! (JR.get-field f_time this) jold (+ jold (* (JR.toDouble _milliseconds) 0.001)))
        (when (>= (JR.get-field f_time this) (JR.send this jm_duration_0))
            (begin
            (if (JR.get-field f_loop this)
                (begin
                (JR.update! (JR.get-field f_time this) jold (JR.frem jold (JR.send this jm_duration_0))))
                (begin
                (JR.set-field! f_time this (JR.send this jm_duration_0))
                (JR.set-field! f_playing this #f))))))))
    (define/public (jm_frame_0)
    (let ()
      (let/ec jreturn
        (jreturn (max 0 (min (JR.i32 (- (JR.get-field f_frames this) 1)) (JR.castIntegral 'INT (* (JR.get-field f_time this) (JR.get-field f_rate this)))))))))
    (define/public (jm_strip_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.idiv (JR.send this jm_frame_0) (JR.get-field f_stripSize this))))))
    (define/public (jm_offset_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.irem (JR.send this jm_frame_0) (JR.get-field f_stripSize this))))))))
(define (GDVideoTimeline.jclassValue) GDVideoTimeline%)
(JR.registerType "GDVideoTimeline" GDVideoTimeline%)

(define GDVideoTimeline.jcell_EMPTY 'jnone)
(define (GDVideoTimeline.jstatic_EMPTY)
  (when (eq? GDVideoTimeline.jcell_EMPTY 'jnone) (set! GDVideoTimeline.jcell_EMPTY (GDVideoTimeline.jnew_5 0 1 1 #f 0)))
  GDVideoTimeline.jcell_EMPTY)
(define (GDVideoTimeline.jsetstatic_EMPTY value) (set! GDVideoTimeline.jcell_EMPTY value))

(define (GDVideoTimeline.jinit_5 this _frames _stripSize _rate _loop _volume)
    
    
    
    
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (when (or (or (< _frames 0) (< _stripSize 1)) (not (> _rate 0.0)))
            (begin
            (raise (JR.newException "IllegalArgumentException" "Invalid video dimensions"))))
        (JR.set-field! f_frames this _frames)
        (JR.set-field! f_stripSize this _stripSize)
        (JR.set-field! f_rate this _rate)
        (JR.set-field! f_loop this _loop)
        (JR.set-field! f_volume this (max 0 (min 100 _volume))))))
(define (GDVideoTimeline.jnew_5 _frames _stripSize _rate _loop _volume)
  (define this (new GDVideoTimeline% [jclass "GDVideoTimeline"]))
  (GDVideoTimeline.jinit_5 this _frames _stripSize _rate _loop _volume)
  this)



