#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/ArrayList.rkt"
  "../../../../java/lang/Double.rkt")
(lazy-require ["../../../../javax/microedition/lcdui/Font.rkt" (Font.jm_getFont_3 Font.jstatic_STYLE_BOLD Font.jstatic_FACE_SYSTEM Font.jstatic_STYLE_PLAIN)])
(lazy-require ["../../../../javax/microedition/lcdui/Graphics.rkt" (Graphics.jstatic_LEFT Graphics.jstatic_HCENTER Graphics.jstatic_TOP)])
(provide (all-defined-out))

; Passive GamepadTester row. Only the local input adapter updates controller state. 
(define GDGamepadTester%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDGamepadTester")
    (field [f_state JR.null])
    (field [f_controls JR.null])
    (field [f_sceneWidth 0])
    (field [f_sceneHeight 0])
    (field [f_width 0])
    (field [f_height 0])
    (field [f_player 0])
    (define/public (jm_connected_0)
    (let ()
      (let/ec jreturn
        (jreturn (not (JR.send (JR.send (JR.get-field f_state this) jm_gamepadType_1 (JR.get-field f_player this)) jm_isEmpty_0))))))
    (define/public (jm_direction_0)
    (let ()
      (let/ec jreturn
        (when (JR.send (JR.get-field f_state this) jm_buttonHeld_2 (JR.get-field f_player this) "Right")
            (begin
            (jreturn "Right")))
        (when (JR.send (JR.get-field f_state this) jm_buttonHeld_2 (JR.get-field f_player this) "Left")
            (begin
            (jreturn "Left")))
        (when (JR.send (JR.get-field f_state this) jm_buttonHeld_2 (JR.get-field f_player this) "Down")
            (begin
            (jreturn "Down")))
        (when (JR.send (JR.get-field f_state this) jm_buttonHeld_2 (JR.get-field f_player this) "Up")
            (begin
            (jreturn "Up")))
        (jreturn "Default"))))
    (define/public (jm_offset_2 _right _vertical)
    (let ()
      (let/ec jreturn
        (jreturn (JR.round JR.d2i (JR.f32 (* (JR.f32 (GDGamepadTester.jstatic_TRAVEL)) (JR.send (JR.get-field f_state this) jm_axisValue_3 (JR.get-field f_player this) (if _right "Right" "Left") (if _vertical "Vertical" "Horizontal")))))))))
    (define/public (jm_draw_7 _graphics _control _left _top _scale _alpha _direction)
    (let ([_down JR.null][_x JR.null][_y JR.null][_w JR.null][_h JR.null][_right JR.null][_screenX JR.null][_screenY JR.null][_screenW JR.null][_screenH JR.null])
      (let/ec jreturn
        (when (and (equal? "Dpad" (JR.get-field f_name _control)) (not (equal? _direction (JR.get-field f_frame _control))))
            (begin
            (jreturn (void))))
        (set! _down (JR.send (JR.get-field f_state this) jm_buttonHeld_2 (JR.get-field f_player this) (JR.get-field f_button _control)))
        (set! _x (JR.get-field f_x _control))
        (set! _y (JR.get-field f_y _control))
        (set! _w (GDGamepadTester.jstatic_CELL))
        (set! _h (GDGamepadTester.jstatic_CELL))
        (if (equal? "Cursor" (JR.get-field f_frame _control))
            (begin
            (set! _right (equal? "RightStick" (JR.get-field f_name _control)))
            (set! _w (GDGamepadTester.jstatic_MARKER))
            (set! _h (GDGamepadTester.jstatic_MARKER))
            (set! _x (JR.i32 (+ _x (JR.i32 (+ (JR.idiv (JR.i32 (- (GDGamepadTester.jstatic_CELL) _w)) 2) (JR.send this jm_offset_2 _right #f))))))
            (set! _y (JR.i32 (+ _y (JR.i32 (+ (JR.idiv (JR.i32 (- (GDGamepadTester.jstatic_CELL) _h)) 2) (JR.send this jm_offset_2 _right #t)))))))
            (when (equal? "Bar" (JR.get-field f_frame _control))
            (begin
            (when (not _down)
                (begin
                (jreturn (void))))
            (set! _x (JR.i32 (+ _x 14)))
            (set! _y (JR.i32 (+ _y 90)))
            (set! _w 72)
            (set! _h 6))))
        (set! _screenX (JR.i32 (+ _left (JR.castIntegral 'INT (JR.round JR.d2l (* (JR.toDouble _x) _scale))))))
        (set! _screenY (JR.i32 (+ _top (JR.castIntegral 'INT (JR.round JR.d2l (* (JR.toDouble _y) _scale))))))
        (set! _screenW (JR.castIntegral 'INT (JR.round JR.d2l (* (JR.toDouble _w) _scale))))
        (set! _screenH (JR.castIntegral 'INT (JR.round JR.d2l (* (JR.toDouble _h) _scale))))
        (when (and _down (not (equal? "Bar" (JR.get-field f_frame _control))))
            (begin
            (JR.send _graphics jm_setColor_1 (JR.i32 #xfff7bd53))
            (JR.send _graphics jm_fillRect_4 _screenX _screenY _screenW _screenH)))
        (if (and (and (= _alpha 255) (= _screenW (JR.send (JR.send (JR.get-field f_image _control) jm_getSource_0) jm_getWidth_0))) (= _screenH (JR.send (JR.send (JR.get-field f_image _control) jm_getSource_0) jm_getHeight_0)))
            (begin
            (JR.send _graphics jm_drawImage_4 (JR.send (JR.get-field f_image _control) jm_getSource_0) _screenX _screenY (bitwise-ior (Graphics.jstatic_LEFT) (Graphics.jstatic_TOP))))
            (begin
            (JR.send (JR.get-field f_image _control) jm_draw_7 _graphics _screenX _screenY 0 _screenW _screenH (bitwise-ior (JR.i32 (arithmetic-shift _alpha (bitwise-and 24 31))) (GDGamepadTester.jstatic_WHITE))))))))
    (define/public (jm_paint_4 _graphics _layer _x _y)
    (let ([_alpha JR.null][_availableWidth JR.null][_availableHeight JR.null][_scale JR.null][_left JR.null][_top JR.null][_oldColor JR.null][_oldFont JR.null][_online JR.null][_direction JR.null][_control JR.null][_center JR.null])
      (let/ec jreturn
        (set! _alpha (JR.castIntegral 'INT (JR.get-field f_opacity (JR.get-field f_gdObject _layer))))
        (when (<= _alpha 0)
            (begin
            (jreturn (void))))
        (set! _availableWidth (JR.send _graphics jm_getClipWidth_0))
        (set! _availableHeight (JR.send _graphics jm_getClipHeight_0))
        (set! _scale (if (and (and (and (> (JR.get-field f_sceneWidth this) 0) (> (JR.get-field f_sceneHeight this) 0)) (> _availableWidth 0)) (> _availableHeight 0)) (min 1.0 (min (JR.fdiv (JR.toDouble _availableWidth) (JR.toDouble (JR.get-field f_sceneWidth this))) (JR.fdiv (JR.toDouble _availableHeight) (JR.toDouble (JR.get-field f_sceneHeight this))))) 1))
        (set! _left (JR.castIntegral 'INT (JR.round JR.d2l (* (JR.toDouble _x) _scale))))
        (set! _top (JR.castIntegral 'INT (JR.round JR.d2l (* (JR.toDouble _y) _scale))))
        (set! _oldColor (JR.send _graphics jm_getColor_0))
        (set! _oldFont (JR.send _graphics jm_getFont_0))
        (dynamic-wind void (lambda () (begin
            (set! _online (JR.send this jm_connected_0))
            (JR.send _graphics jm_setColor_1 (if _online (JR.i32 #xff404040) (JR.i32 #xff292929)))
            (JR.send _graphics jm_fillRect_4 _left _top (JR.castIntegral 'INT (JR.round JR.d2l (* (JR.toDouble (JR.get-field f_width this)) _scale))) (JR.castIntegral 'INT (JR.round JR.d2l (* (JR.toDouble (JR.get-field f_height this)) _scale))))
            (set! _direction (JR.send this jm_direction_0))
            (let/ec jbreak (JR.forEach (JR.get-field f_controls this) (lambda (_control)
                    (let/ec jcontinue
                (JR.send this jm_draw_7 _graphics _control _left _top _scale _alpha _direction)))))
            (set! _center (JR.i32 (+ _left (JR.castIntegral 'INT (JR.round JR.d2l (* 65.0 _scale))))))
            (JR.send _graphics jm_setColor_1 (if _online (JR.i32 #xffe4e4e4) (JR.i32 #xff989898)))
            (JR.send _graphics jm_setFont_1 (Font.jm_getFont_3 (Font.jstatic_FACE_SYSTEM) (Font.jstatic_STYLE_BOLD) (max 12 (JR.castIntegral 'INT (* 46.0 _scale)))))
            (JR.send _graphics jm_drawString_4 (JR.concat "P" (JR.str (JR.get-field f_player this))) _center (JR.i32 (+ _top (JR.castIntegral 'INT (* 53.0 _scale)))) (bitwise-ior (Graphics.jstatic_HCENTER) (Graphics.jstatic_TOP)))
            (JR.send _graphics jm_setFont_1 (Font.jm_getFont_3 (Font.jstatic_FACE_SYSTEM) (Font.jstatic_STYLE_PLAIN) (max 9 (JR.castIntegral 'INT (* 16.0 _scale)))))
            (JR.send _graphics jm_drawString_4 (if _online "Connected" "Disconnected") _center (JR.i32 (+ _top (JR.castIntegral 'INT (* 123.0 _scale)))) (bitwise-ior (Graphics.jstatic_HCENTER) (Graphics.jstatic_TOP)))))
            (lambda ()
            (JR.send _graphics jm_setFont_1 _oldFont)
            (JR.send _graphics jm_setColor_1 _oldColor))))))))
(define (GDGamepadTester.jclassValue) GDGamepadTester%)
(JR.registerType "GDGamepadTester" GDGamepadTester%)

(define GDGamepadTester.jcell_NONE 'jnone)
(define (GDGamepadTester.jstatic_NONE)
  (when (eq? GDGamepadTester.jcell_NONE 'jnone) (set! GDGamepadTester.jcell_NONE (JR.newArray JR.null 0)))
  GDGamepadTester.jcell_NONE)
(define (GDGamepadTester.jsetstatic_NONE value) (set! GDGamepadTester.jcell_NONE value))

(define GDGamepadTester.jcell_CELL 'jnone)
(define (GDGamepadTester.jstatic_CELL)
  (when (eq? GDGamepadTester.jcell_CELL 'jnone) (set! GDGamepadTester.jcell_CELL 100))
  GDGamepadTester.jcell_CELL)
(define (GDGamepadTester.jsetstatic_CELL value) (set! GDGamepadTester.jcell_CELL value))

(define GDGamepadTester.jcell_MARKER 'jnone)
(define (GDGamepadTester.jstatic_MARKER)
  (when (eq? GDGamepadTester.jcell_MARKER 'jnone) (set! GDGamepadTester.jcell_MARKER 16))
  GDGamepadTester.jcell_MARKER)
(define (GDGamepadTester.jsetstatic_MARKER value) (set! GDGamepadTester.jcell_MARKER value))

(define GDGamepadTester.jcell_TRAVEL 'jnone)
(define (GDGamepadTester.jstatic_TRAVEL)
  (when (eq? GDGamepadTester.jcell_TRAVEL 'jnone) (set! GDGamepadTester.jcell_TRAVEL 34))
  GDGamepadTester.jcell_TRAVEL)
(define (GDGamepadTester.jsetstatic_TRAVEL value) (set! GDGamepadTester.jcell_TRAVEL value))

(define GDGamepadTester.jcell_WHITE 'jnone)
(define (GDGamepadTester.jstatic_WHITE)
  (when (eq? GDGamepadTester.jcell_WHITE 'jnone) (set! GDGamepadTester.jcell_WHITE #xffffff))
  GDGamepadTester.jcell_WHITE)
(define (GDGamepadTester.jsetstatic_WHITE value) (set! GDGamepadTester.jcell_WHITE value))

(define (GDGamepadTester.jinit_7 this _state _player _specs _width _height _sceneWidth _sceneHeight)
    
    (set-field! f_controls this (ArrayList.jnew_0))
    
    
    
    
    
    (let ([_spec JR.null])
      (let/ec jreturn
        (JR.set-field! f_state this _state)
        (JR.set-field! f_player this _player)
        (JR.set-field! f_width this _width)
        (JR.set-field! f_height this _height)
        (JR.set-field! f_sceneWidth this _sceneWidth)
        (JR.set-field! f_sceneHeight this _sceneHeight)
        (let/ec jbreak (JR.forEach _specs (lambda (_spec)
                (let/ec jcontinue
            (when (and (= (JR.length _spec) 5) (not (JR.send (vector-ref _spec 2) jm_isEmpty_0)))
                (begin
                (JR.send (JR.get-field f_controls this) jm_add_1 (GDGamepadTester_Control.jnew_2 _state _spec)))))))))))
(define (GDGamepadTester.jnew_7 _state _player _specs _width _height _sceneWidth _sceneHeight)
  (define this (new GDGamepadTester% [jclass "GDGamepadTester"]))
  (GDGamepadTester.jinit_7 this _state _player _specs _width _height _sceneWidth _sceneHeight)
  this)

(define GDGamepadTester_Control%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDGamepadTester_Control")
    (field [f_name JR.null])
    (field [f_frame JR.null])
    (field [f_button JR.null])
    (field [f_x 0])
    (field [f_y 0])
    (field [f_image JR.null])))
(define (GDGamepadTester_Control.jclassValue) GDGamepadTester_Control%)
(JR.registerType "GDGamepadTester_Control" GDGamepadTester_Control%)

(define (GDGamepadTester_Control.jinit_2 this _state _spec)
        
        
        
        
        
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_name this (vector-ref _spec 0))
            (JR.set-field! f_frame this (vector-ref _spec 1))
            (JR.set-field! f_image this (vector-ref (JR.send _state jm_worldImage_1 (vector-ref _spec 2)) 0))
            (JR.set-field! f_x this (JR.castIntegral 'INT (Double.jm_parseDouble_1 (vector-ref _spec 3))))
            (JR.set-field! f_y this (JR.castIntegral 'INT (Double.jm_parseDouble_1 (vector-ref _spec 4))))
            (if (JR.endsWith (JR.get-field f_name this) "_Button")
                (begin
                (JR.set-field! f_button this (JR.substring (JR.get-field f_name this) 0 (JR.i32 (- (string-length (JR.get-field f_name this)) 7)))))
                (if (equal? "LeftTrigger" (JR.get-field f_name this))
                (begin
                (JR.set-field! f_button this "LT"))
                (if (equal? "RightTrigger" (JR.get-field f_name this))
                (begin
                (JR.set-field! f_button this "RT"))
                (begin
                (JR.set-field! f_button this (JR.get-field f_name this)))))))))
(define (GDGamepadTester_Control.jnew_2 _state _spec)
  (define this (new GDGamepadTester_Control% [jclass "GDGamepadTester_Control"]))
  (GDGamepadTester_Control.jinit_2 this _state _spec)
  this)




