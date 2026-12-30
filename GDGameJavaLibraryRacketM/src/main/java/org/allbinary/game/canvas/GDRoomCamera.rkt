#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/ArrayList.rkt")
(provide (all-defined-out))

; State for the RoomBasedCameraMovement extension in one scene. 
(define GDRoomCamera%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDRoomCamera")
    (field [f_active JR.null])
    (field [f_centerX 0.0])
    (field [f_centerY 0.0])
    (field [f_changed #f])
    (field [f_moving #f])
    (field [f_zooming #f])
    (define/public (jm_reset_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_active this) jm_clear_0)
        (JR.set-field! f_changed this #f)
        (JR.set-field! f_moving this #f)
        (JR.set-field! f_zooming this #f))))
    (define/public (jm_follow_10 _state _rooms _trigger _camera _speed _maxZoom _minZoom _margin _width _height)
    (let ([_x JR.null][_y JR.null][_room JR.null][_goalX JR.null][_goalY JR.null][_fit JR.null][_goalZoom JR.null][_ratio JR.null][_zoom JR.null][_nextZoom JR.null][_nextX JR.null][_nextY JR.null][_layer JR.null])
      (let/ec jreturn
        (JR.set-field! f_changed this #f)
        (JR.set-field! f_moving this #f)
        (JR.set-field! f_zooming this #f)
        (set! _x (JR.send _trigger jm_CenterX_0))
        (set! _y (JR.send _trigger jm_CenterY_0))
        (let/ec jbreak (JR.forEach _rooms (lambda (_layer)
                (let/ec jcontinue
            (set! _room (JR.get-field f_gdObject _layer))
            (when (or (or (or (or (JR.send _layer jm_isDestroyed_0) (< _x (JR.send _room jm_X_0))) (>= _x (JR.i32 (+ (JR.send _room jm_X_0) (JR.get-field f_width _room))))) (< _y (JR.send _room jm_Y_0))) (>= _y (JR.i32 (+ (JR.send _room jm_Y_0) (JR.get-field f_height _room)))))
                (begin
                (jcontinue (void))))
            (if (JR.send (JR.get-field f_active this) jm_isEmpty_0)
                (begin
                (JR.set-field! f_centerX this (+ (JR.toDouble (JR.send _state jm_cameraLeft_1 _camera)) (* (JR.toDouble _width) 0.5)))
                (JR.set-field! f_centerY this (+ (JR.toDouble (JR.send _state jm_cameraTop_1 _camera)) (* (JR.toDouble _height) 0.5))))
                (when (not (eq? (JR.send (JR.get-field f_active this) jm_get_1 0) _layer))
                (begin
                (JR.set-field! f_changed this #t))))
            (JR.send (JR.get-field f_active this) jm_clear_0)
            (JR.send (JR.get-field f_active this) jm_add_1 _layer)
            (set! _goalX (GDRoomCamera.jm_target_5 _x (JR.send _room jm_X_0) (JR.get-field f_width _room) _width _margin))
            (set! _goalY (GDRoomCamera.jm_target_5 _y (JR.send _room jm_Y_0) (JR.get-field f_height _room) _height _margin))
            (set! _fit (min (JR.fdiv (JR.toDouble _width) (+ (JR.toDouble (JR.get-field f_width _room)) (* 2.0 _margin))) (JR.fdiv (JR.toDouble _height) (+ (JR.toDouble (JR.get-field f_height _room)) (* 2.0 _margin)))))
            (set! _goalZoom (max _minZoom (min (if (> _maxZoom 0.0) _maxZoom (JR.toDouble 1)) _fit)))
            (set! _ratio (if (> _speed 0.0) _speed 0.1))
            (set! _zoom (JR.send _state jm_cameraZoom_1 _camera))
            (set! _nextZoom (/ (ceil (* (+ _zoom (* (- _goalZoom _zoom) _ratio)) 1000.0)) 1000.0))
            (set! _nextX (/ (ceil (* (+ (JR.get-field f_centerX this) (* (- _goalX (JR.get-field f_centerX this)) _ratio)) 100.0)) 100.0))
            (set! _nextY (/ (ceil (* (+ (JR.get-field f_centerY this) (* (- _goalY (JR.get-field f_centerY this)) _ratio)) 100.0)) 100.0))
            (JR.set-field! f_moving this (or (not (= _nextX (JR.get-field f_centerX this))) (not (= _nextY (JR.get-field f_centerY this)))))
            (JR.set-field! f_zooming this (not (= _nextZoom _zoom)))
            (JR.set-field! f_centerX this _nextX)
            (JR.set-field! f_centerY this _nextY)
            (JR.send _state jm_easeView_5 _camera (- _nextX (* (JR.toDouble _width) 0.5)) (- _nextY (* (JR.toDouble _height) 0.5)) _nextZoom 1)
            (jreturn (void)))))))))))
(define (GDRoomCamera.jclassValue) GDRoomCamera%)
(JR.registerType "GDRoomCamera" GDRoomCamera%)

(define (GDRoomCamera.jinit_0 this)
    (set-field! f_active this (ArrayList.jnew_0))
    
    
    
    
    
  (void))
(define (GDRoomCamera.jnew_0)
  (define this (new GDRoomCamera% [jclass "GDRoomCamera"]))
  (GDRoomCamera.jinit_0 this)
  this)

(define (GDRoomCamera.jm_target_5 _position _start _size _view _margin)
    (let ()
      (let/ec jreturn
        (when (<= (+ (JR.toDouble _size) (* 2.0 _margin)) (JR.toDouble _view))
            (begin
            (jreturn (+ (JR.toDouble _start) (* (JR.toDouble _size) 0.5)))))
        (jreturn (max (+ (- (JR.toDouble _start) _margin) (* (JR.toDouble _view) 0.5)) (min _position (- (+ (JR.toDouble (JR.i32 (+ _start _size))) _margin) (* (JR.toDouble _view) 0.5))))))))



