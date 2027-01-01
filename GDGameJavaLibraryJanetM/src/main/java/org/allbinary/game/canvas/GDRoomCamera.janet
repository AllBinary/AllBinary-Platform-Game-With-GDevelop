# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/util/ArrayList :as ArrayList)
(import ../../../../java/lang/Math :as Math)

# State for the RoomBasedCameraMovement extension in one scene. 
# Java class GDRoomCamera
(var jproto nil)
(var jnew_0 nil)
(var jm_reset nil)
(var jm_target nil)
(var jm_follow nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDRoomCamera" :jname "org.allbinary.game.canvas.GDRoomCamera" :f_active nil :f_centerX 0.0 :f_centerY 0.0 :f_changed false :f_moving false :f_zooming false} jproto))
    (put this :f_active (ArrayList/jnew_0))
    
    
    
    
    
    this))

    
(set jm_reset (fn jm_reset [this]
        (JR/invoke (this :f_active) :jm_clear)
        (set (this :f_changed) false)
        (set (this :f_moving) false)
        (set (this :f_zooming) false)))
    
(set jm_target (fn jm_target [_position _start _size _view _margin]
        (if (<= (+ _size (* 2 _margin)) _view)
            (do
            (break (+ _start (* _size 0.5)))))
        (break (max (+ (- _start _margin) (* _view 0.5)) (min _position (- (+ (JR/i32 (+ _start _size)) _margin) (* _view 0.5)))))))
    
(set jm_follow (fn jm_follow [this _state _rooms _trigger _camera _speed _maxZoom _minZoom _margin _width _height]
    (label jreturn
        (set (this :f_changed) false)
        (set (this :f_moving) false)
        (set (this :f_zooming) false)
        (var _x (JR/invoke _trigger :jm_CenterX))
        (var _y (JR/invoke _trigger :jm_CenterY))
        (do (def jeach (JR/iterableValues _rooms)) (var jindex 0)
            (while (< jindex (length jeach)) (var _layer (jeach jindex)) (++ jindex)
                (while true
            (var _room (_layer :f_gdObject))
            (if (or (or (or (or (JR/invoke _layer :jm_isDestroyed) (< _x (JR/invoke _room :jm_X))) (>= _x (JR/i32 (+ (JR/invoke _room :jm_X) (_room :f_width))))) (< _y (JR/invoke _room :jm_Y))) (>= _y (JR/i32 (+ (JR/invoke _room :jm_Y) (_room :f_height)))))
                (do
                (break)))
            (if (JR/invoke (this :f_active) :jm_isEmpty)
                (do
                (set (this :f_centerX) (+ (JR/invoke _state :jm_cameraLeft _camera) (* _width 0.5)))
                (set (this :f_centerY) (+ (JR/invoke _state :jm_cameraTop _camera) (* _height 0.5))))
                (if (not= (JR/invoke (this :f_active) :jm_get 0) _layer)
                (do
                (set (this :f_changed) true))))
            (JR/invoke (this :f_active) :jm_clear)
            (JR/invoke (this :f_active) :jm_add _layer)
            (var _goalX (jm_target _x (JR/invoke _room :jm_X) (_room :f_width) _width _margin))
            (var _goalY (jm_target _y (JR/invoke _room :jm_Y) (_room :f_height) _height _margin))
            (var _fit (min (/ _width (+ (_room :f_width) (* 2 _margin))) (/ _height (+ (_room :f_height) (* 2 _margin)))))
            (var _goalZoom (max _minZoom (min (if (> _maxZoom 0) _maxZoom 1) _fit)))
            (var _ratio (if (> _speed 0) _speed 0.1))
            (var _zoom (JR/invoke _state :jm_cameraZoom _camera))
            (var _nextZoom (/ (math/ceil (* (+ _zoom (* (- _goalZoom _zoom) _ratio)) 1000)) 1000))
            (var _nextX (/ (math/ceil (* (+ (this :f_centerX) (* (- _goalX (this :f_centerX)) _ratio)) 100)) 100))
            (var _nextY (/ (math/ceil (* (+ (this :f_centerY) (* (- _goalY (this :f_centerY)) _ratio)) 100)) 100))
            (set (this :f_moving) (or (not= _nextX (this :f_centerX)) (not= _nextY (this :f_centerY))))
            (set (this :f_zooming) (not= _nextZoom _zoom))
            (set (this :f_centerX) _nextX)
            (set (this :f_centerY) _nextY)
            (JR/invoke _state :jm_easeView _camera (- _nextX (* _width 0.5)) (- _nextY (* _height 0.5)) _nextZoom 1)
            (return jreturn) (break)))))))

(set jproto @{:java-type "GDRoomCamera" :java-interfaces [] :jm_reset jm_reset :jm_reset_0 jm_reset :jm_follow jm_follow :types_jm_follow_10 ["Any" "GDInstructionState" "ArrayList" "GDObject" "String" "DOUBLE" "DOUBLE" "DOUBLE" "DOUBLE" "INT" "INT" ]  :jm_follow_10 jm_follow})


