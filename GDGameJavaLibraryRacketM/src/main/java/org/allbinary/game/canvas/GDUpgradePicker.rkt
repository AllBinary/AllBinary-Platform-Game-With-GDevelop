#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/ArrayList.rkt")
(lazy-require ["../../../../javax/microedition/lcdui/Font.rkt" (Font.jm_getFont_3 Font.jstatic_STYLE_PLAIN Font.jstatic_FACE_SYSTEM Font.jstatic_STYLE_BOLD)])
(lazy-require ["./GDSettingsDialog.rkt" (GDSettingsDialog.jm_text_5 GDSettingsDialog.jm_box_6 GDSettingsDialog.jm_center_4)])
(provide (all-defined-out))

; Upgrade picker cards, selection and rerolls for layouts using the GDevelop custom object. 
(define GDUpgradePicker%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDUpgradePicker")
    (field [f_cards JR.null])
    (field [f_originalTitle JR.null])
    (field [f_originalSubtitle JR.null])
    (field [f_originalRerollText JR.null])
    (field [f_originalCount 0])
    (field [f_spacing 0])
    (field [f_pause #f])
    (field [f_darken #f])
    (field [f_escape #f])
    (field [f_lastFrame 0])
    (field [f_pickedFrame 0])
    (field [f_rerollFrame 0])
    (field [f_picked JR.null])
    (field [f_focused 0])
    (field [f_bounds JR.null])
    (field [f_opened #f])
    (field [f_previousScale 0.0])
    (field [f_title JR.null])
    (field [f_subtitle JR.null])
    (field [f_rerollText JR.null])
    (field [f_rerolls 0])
    (define/public (jm_reset_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_clear_0)
        (JR.set-field! f_title this (JR.get-field f_originalTitle this))
        (JR.set-field! f_subtitle this (JR.get-field f_originalSubtitle this))
        (JR.set-field! f_rerollText this (JR.get-field f_originalRerollText this))
        (JR.set-field! f_rerolls this (JR.get-field f_originalCount this))
        (JR.set-field! f_opened this #f)
        (JR.set-field! f_lastFrame this (JR.i32 (- 1)))
        (JR.set-field! f_pickedFrame this (JR.i32 (- 1)))
        (JR.set-field! f_rerollFrame this (JR.i32 (- 1)))
        (JR.set-field! f_picked this ""))))
    (define/public (jm_clear_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_cards this) jm_clear_0)
        (JR.set-field! f_focused this 0)
        (JR.set-field! f_bounds this (JR.newTypedArray #\I 0 0)))))
    (define/public (jm_add_7 _id _title _description _icon _rarity _badge _stat)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_cards this) jm_add_1 (GDUpgradePicker_Card.jnew_7 _id _title _description _icon _rarity _badge _stat)))))
    (define/public (jm_count_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_cards this) jm_size_0)))))
    (define/public (jm_isOpen_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_opened this)))))
    (define/public (jm_rerolled_1 _frame)
    (let ()
      (let/ec jreturn
        (jreturn (= (JR.get-field f_rerollFrame this) _frame)))))
    (define/public (jm_wasPicked_1 _frame)
    (let ()
      (let/ec jreturn
        (jreturn (= (JR.get-field f_pickedFrame this) _frame)))))
    (define/public (jm_picked_2 _frame _id)
    (let ()
      (let/ec jreturn
        (jreturn (and (JR.send this jm_wasPicked_1 _frame) (equal? (JR.get-field f_picked this) _id))))))
    (define/public (jm_open_1 _state)
    (let ()
      (let/ec jreturn
        (when (and (not (JR.get-field f_opened this)) (JR.get-field f_pause this))
            (begin
            (JR.set-field! f_previousScale this (JR.get-field f_timeScale _state))
            (JR.set-field! f_timeScale _state 0.0)))
        (JR.set-field! f_opened this #t)
        (JR.set-field! f_lastFrame this (JR.send _state jm_frameIndex_0))
        (JR.set-field! f_focused this 0))))
    (define/public (jm_close_1 _state)
    (let ()
      (let/ec jreturn
        (when (and (JR.get-field f_opened this) (JR.get-field f_pause this))
            (begin
            (JR.set-field! f_timeScale _state (JR.get-field f_previousScale this))))
        (JR.set-field! f_opened this #f))))
    (define/public (jm_layout_2 _width _height)
    (let ([_count JR.null][_length JR.null][_gap JR.null][_cardWidth JR.null][_start JR.null][_i JR.null])
      (let/ec jreturn
        (set! _count (JR.send (JR.get-field f_cards this) jm_size_0))
        (set! _length (JR.i32 (+ 2 (JR.i32 (* 4 (JR.i32 (+ _count 1)))))))
        (when (and (and (= (JR.length (JR.get-field f_bounds this)) _length) (= (vector-ref (JR.get-field f_bounds this) 0) _width)) (= (vector-ref (JR.get-field f_bounds this) 1) _height))
            (begin
            (jreturn (void))))
        (JR.set-field! f_bounds this (JR.newTypedArray #\I 0 _length))
        (vector-set! (JR.get-field f_bounds this) 0 _width)
        (vector-set! (JR.get-field f_bounds this) 1 _height)
        (set! _gap (min (JR.get-field f_spacing this) (JR.idiv _width (JR.i32 (* 3 (JR.i32 (+ _count 1)))))))
        (set! _cardWidth (JR.idiv (JR.i32 (- _width (JR.i32 (* (JR.i32 (+ _count 1)) _gap)))) (max 1 _count)))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i _count)
                (let/ec jcontinue
            (set! _start (JR.i32 (+ 2 (JR.i32 (* 4 _i)))))
            (vector-set! (JR.get-field f_bounds this) _start (JR.i32 (+ _gap (JR.i32 (* _i (JR.i32 (+ _cardWidth _gap)))))))
            (vector-set! (JR.get-field f_bounds this) (JR.i32 (+ _start 1)) (JR.idiv _height 5))
            (vector-set! (JR.get-field f_bounds this) (JR.i32 (+ _start 2)) _cardWidth)
            (vector-set! (JR.get-field f_bounds this) (JR.i32 (+ _start 3)) (JR.idiv (JR.i32 (* _height 3)) 5)))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (vector-set! (JR.get-field f_bounds this) (JR.i32 (- _length 4)) (JR.idiv _width 3))
        (vector-set! (JR.get-field f_bounds this) (JR.i32 (- _length 3)) (JR.idiv (JR.i32 (* _height 5)) 6))
        (vector-set! (JR.get-field f_bounds this) (JR.i32 (- _length 2)) (JR.idiv _width 3))
        (vector-set! (JR.get-field f_bounds this) (JR.i32 (- _length 1)) (JR.idiv _height 8)))))
    (define/public (jm_input_2 _state _layer)
    (let ([_frame JR.null][_hit JR.null][_count JR.null][_selection JR.null][_i JR.null])
      (let/ec jreturn
        (set! _frame (JR.send _state jm_frameIndex_0))
        (when (or (or (or (not (JR.get-field f_opened this)) (= (JR.get-field f_lastFrame this) _frame)) (JR.send (JR.get-field f_cards this) jm_isEmpty_0)) (not (JR.send _layer jm_isVisible_0)))
            (begin
            (jreturn (void))))
        (JR.set-field! f_lastFrame this _frame)
        (JR.send this jm_layout_2 (JR.get-field f_width (JR.get-field f_gdObject _layer)) (JR.get-field f_height (JR.get-field f_gdObject _layer)))
        (set! _hit (JR.send _state jm_titleHit_2 _layer (JR.get-field f_bounds this)))
        (set! _count (JR.send (JR.get-field f_cards this) jm_size_0))
        (when (and (JR.get-field f_escape this) (JR.send _state jm_justPressed_1 "Escape"))
            (begin
            (JR.send this jm_close_1 _state)
            (jreturn (void))))
        (set! _selection _hit)
        (when (< _selection 0)
            (begin
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (< _i (min 4 _count))
                    (let/ec jcontinue
                (when (JR.send _state jm_justPressed_1 (JR.concat "Num" (JR.str (JR.i32 (+ _i 1)))))
                    (begin
                    (set! _selection _i)
                    (jbreak (void)))))
                    (set! _i (JR.i32 (+ _i 1))) (jloop)))))))
        (when (and (> (JR.get-field f_rerolls this) 0) (or (= _hit _count) (and (< _selection 0) (JR.send _state jm_justPressed_1 "r"))))
            (begin
            (JR.update! (JR.get-field f_rerolls this) jold (JR.i32 (- jold 1)))
            (JR.set-field! f_rerollFrame this _frame)
            (jreturn (void))))
        (when (< _selection 0)
            (begin
            (if (or (JR.send _state jm_justPressed_1 "Right") (JR.send _state jm_justPressed_1 "d"))
                (begin
                (JR.set-field! f_focused this (JR.irem (JR.i32 (+ (JR.get-field f_focused this) 1)) _count)))
                (when (or (JR.send _state jm_justPressed_1 "Left") (JR.send _state jm_justPressed_1 "a"))
                (begin
                (JR.set-field! f_focused this (JR.irem (JR.i32 (- (JR.i32 (+ (JR.get-field f_focused this) _count)) 1)) _count)))))
            (when (or (JR.send _state jm_justPressed_1 "Space") (JR.send _state jm_justPressed_1 "Return"))
                (begin
                (set! _selection (JR.get-field f_focused this))))))
        (when (and (>= _selection 0) (< _selection _count))
            (begin
            (JR.set-field! f_picked this (JR.get-field f_id (JR.send (JR.get-field f_cards this) jm_get_1 _selection)))
            (JR.set-field! f_pickedFrame this _frame)
            (JR.send this jm_close_1 _state))))))
    (define/public (jm_paint_5 _graphics _x _y _width _height)
    (let ([_font JR.null][_color JR.null][_regular JR.null][_card JR.null][_offset JR.null][_left JR.null][_top JR.null][_w JR.null][_h JR.null][_center JR.null][_i JR.null][_button JR.null])
      (let/ec jreturn
        (when (or (or (not (JR.get-field f_opened this)) (<= _width 0)) (<= _height 0))
            (begin
            (jreturn (void))))
        (JR.send this jm_layout_2 _width _height)
        (set! _font (JR.send _graphics jm_getFont_0))
        (set! _color (JR.send _graphics jm_getColor_0))
        (dynamic-wind void (lambda () (begin
            (when (JR.get-field f_darken this)
                (begin
                (GDSettingsDialog.jm_box_6 _graphics _x _y _width _height #x141a30)))
            (JR.send _graphics jm_setFont_1 (Font.jm_getFont_3 (Font.jstatic_FACE_SYSTEM) (Font.jstatic_STYLE_BOLD) (max 12 (JR.idiv _height 16))))
            (GDSettingsDialog.jm_center_4 _graphics (JR.get-field f_title this) (JR.i32 (+ _x (JR.idiv _width 2))) (JR.i32 (+ _y (JR.idiv _height 15))))
            (set! _regular (Font.jm_getFont_3 (Font.jstatic_FACE_SYSTEM) (Font.jstatic_STYLE_PLAIN) (max 10 (JR.idiv _height 30))))
            (JR.send _graphics jm_setFont_1 _regular)
            (GDSettingsDialog.jm_center_4 _graphics (JR.get-field f_subtitle this) (JR.i32 (+ _x (JR.idiv _width 2))) (JR.i32 (+ _y (JR.idiv _height 7))))
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (< _i (JR.send (JR.get-field f_cards this) jm_size_0))
                    (let/ec jcontinue
                (set! _card (JR.send (JR.get-field f_cards this) jm_get_1 _i))
                (set! _offset (JR.i32 (+ 2 (JR.i32 (* 4 _i)))))
                (set! _left (JR.i32 (+ _x (vector-ref (JR.get-field f_bounds this) _offset))))
                (set! _top (JR.i32 (+ _y (vector-ref (JR.get-field f_bounds this) (JR.i32 (+ _offset 1))))))
                (set! _w (vector-ref (JR.get-field f_bounds this) (JR.i32 (+ _offset 2))))
                (set! _h (vector-ref (JR.get-field f_bounds this) (JR.i32 (+ _offset 3))))
                (set! _center (JR.i32 (+ _left (JR.idiv _w 2))))
                (GDSettingsDialog.jm_box_6 _graphics _left _top _w _h (if (= _i (JR.get-field f_focused this)) #xffffff (JR.send _card jm_color_0)))
                (GDSettingsDialog.jm_box_6 _graphics (JR.i32 (+ _left 4)) (JR.i32 (+ _top 4)) (JR.i32 (- _w 8)) (JR.i32 (- _h 8)) (if (= _i (JR.get-field f_focused this)) #x394575 #x283253))
                (GDSettingsDialog.jm_text_5 _graphics (JR.concat (JR.concat (JR.str (JR.i32 (+ _i 1))) "  ") (JR.get-field f_rarity _card)) (JR.i32 (+ _left 14)) (JR.i32 (+ _top (JR.idiv _h 10))) (JR.send _card jm_color_0))
                (GDSettingsDialog.jm_center_4 _graphics (JR.get-field f_badge _card) _center (JR.i32 (+ _top (JR.idiv _h 4))))
                (JR.send _graphics jm_setFont_1 (Font.jm_getFont_3 (Font.jstatic_FACE_SYSTEM) (Font.jstatic_STYLE_BOLD) (max 11 (min (JR.idiv _w 10) (JR.idiv _h 13)))))
                (GDSettingsDialog.jm_center_4 _graphics (JR.get-field f_title _card) _center (JR.i32 (+ _top (JR.idiv (JR.i32 (* _h 2)) 5))))
                (JR.send _graphics jm_setFont_1 _regular)
                (GDUpgradePicker.jm_description_5 _graphics (JR.get-field f_description _card) _center (JR.i32 (+ _top (JR.idiv (JR.i32 (* _h 11)) 20))) (JR.i32 (- _w 26)))
                (GDSettingsDialog.jm_center_4 _graphics (JR.get-field f_stat _card) _center (JR.i32 (+ _top (JR.idiv (JR.i32 (* _h 7)) 8)))))
                    (set! _i (JR.i32 (+ _i 1))) (jloop)))))
            (set! _button (JR.i32 (- (JR.length (JR.get-field f_bounds this)) 4)))
            (GDSettingsDialog.jm_box_6 _graphics (JR.i32 (+ _x (vector-ref (JR.get-field f_bounds this) _button))) (JR.i32 (+ _y (vector-ref (JR.get-field f_bounds this) (JR.i32 (+ _button 1))))) (vector-ref (JR.get-field f_bounds this) (JR.i32 (+ _button 2))) (vector-ref (JR.get-field f_bounds this) (JR.i32 (+ _button 3))) (if (> (JR.get-field f_rerolls this) 0) #x395d90 #x3e4353))
            (GDSettingsDialog.jm_center_4 _graphics (JR.concat (JR.concat (JR.concat (JR.get-field f_rerollText this) " (") (JR.str (JR.get-field f_rerolls this))) ")") (JR.i32 (+ _x (JR.idiv _width 2))) (JR.i32 (+ (JR.i32 (+ _y (vector-ref (JR.get-field f_bounds this) (JR.i32 (+ _button 1))))) (JR.idiv (vector-ref (JR.get-field f_bounds this) (JR.i32 (+ _button 3))) 2))))))
            (lambda ()
            (JR.send _graphics jm_setFont_1 _font)
            (JR.send _graphics jm_setColor_1 _color))))))))
(define (GDUpgradePicker.jclassValue) GDUpgradePicker%)
(JR.registerType "GDUpgradePicker" GDUpgradePicker%)

(define GDUpgradePicker.jcell_EMPTY 'jnone)
(define (GDUpgradePicker.jstatic_EMPTY)
  (when (eq? GDUpgradePicker.jcell_EMPTY 'jnone) (set! GDUpgradePicker.jcell_EMPTY (GDUpgradePicker.jnew_8 "" "" "" 0 0 #f #f #f)))
  GDUpgradePicker.jcell_EMPTY)
(define (GDUpgradePicker.jsetstatic_EMPTY value) (set! GDUpgradePicker.jcell_EMPTY value))

(define (GDUpgradePicker.jinit_8 this _title _subtitle _rerollText _rerolls _spacing _pause _darken _escape)
    (set-field! f_cards this (ArrayList.jnew_0))
    
    
    
    
    
    
    
    
    (set-field! f_lastFrame this (JR.i32 (- 1)))
    (set-field! f_pickedFrame this (JR.i32 (- 1)))
    (set-field! f_rerollFrame this (JR.i32 (- 1)))
    (set-field! f_picked this "")
    
    (set-field! f_bounds this (JR.newTypedArray #\I 0 0))
    
    (set-field! f_previousScale this 1.0)
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_originalTitle this _title)
        (JR.set-field! f_originalSubtitle this _subtitle)
        (JR.set-field! f_originalRerollText this _rerollText)
        (JR.set-field! f_originalCount this (max 0 _rerolls))
        (JR.set-field! f_spacing this (max 0 _spacing))
        (JR.set-field! f_pause this _pause)
        (JR.set-field! f_darken this _darken)
        (JR.set-field! f_escape this _escape)
        (JR.send this jm_reset_0))))
(define (GDUpgradePicker.jnew_8 _title _subtitle _rerollText _rerolls _spacing _pause _darken _escape)
  (define this (new GDUpgradePicker% [jclass "GDUpgradePicker"]))
  (GDUpgradePicker.jinit_8 this _title _subtitle _rerollText _rerolls _spacing _pause _darken _escape)
  this)

(define (GDUpgradePicker.jm_description_5 _graphics _text _center _y _width)
    (let ([_font JR.null][_start JR.null][_end JR.null][_space JR.null][_row JR.null])
      (let/ec jreturn
        (set! _font (JR.send _graphics jm_getFont_0))
        (set! _start 0)
        (begin
            (set! _row 0)
            (let/ec jbreak (let jloop () (when (and (< _row 3) (< _start (string-length _text)))
                (let/ec jcontinue
            (set! _end (string-length _text))
            (let/ec jbreak (let jloop () (when (and (> _end (JR.i32 (+ _start 1))) (> (JR.send _font jm_stringWidth_1 (JR.substring _text _start _end)) _width))
                    (let/ec jcontinue
                (set! _end (JR.i32 (- _end 1)))) (jloop))))
            (when (< _end (string-length _text))
                (begin
                (set! _space (JR.lastIndexOf _text 32 _end))
                (when (> _space _start)
                    (begin
                    (set! _end _space)))))
            (GDSettingsDialog.jm_center_4 _graphics (JR.substring _text _start _end) _center (JR.i32 (+ _y (JR.i32 (* _row (JR.send _font jm_getHeight_0))))))
            (set! _start _end)
            (let/ec jbreak (let jloop () (when (and (< _start (string-length _text)) (eq? (JR.charAt _text _start) 32))
                    (let/ec jcontinue
                (set! _start (JR.i32 (+ _start 1)))) (jloop)))))
                (set! _row (JR.i32 (+ _row 1))) (jloop))))))))

(define GDUpgradePicker_Card%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDUpgradePicker_Card")
    (field [f_id JR.null])
    (field [f_title JR.null])
    (field [f_description JR.null])
    (field [f_icon JR.null])
    (field [f_rarity JR.null])
    (field [f_badge JR.null])
    (field [f_stat JR.null])
    (define/public (jm_color_0)
    (let ()
      (let/ec jreturn
            (when (JR.equalsIgnoreCase "Legendary" (JR.get-field f_rarity this))
                (begin
                (jreturn #xffbd42)))
            (when (JR.equalsIgnoreCase "Epic" (JR.get-field f_rarity this))
                (begin
                (jreturn #xc48aff)))
            (when (JR.equalsIgnoreCase "Rare" (JR.get-field f_rarity this))
                (begin
                (jreturn #x61c9ff)))
            (jreturn #x7be3b2))))))
(define (GDUpgradePicker_Card.jclassValue) GDUpgradePicker_Card%)
(JR.registerType "GDUpgradePicker_Card" GDUpgradePicker_Card%)

(define (GDUpgradePicker_Card.jinit_7 this _id _title _description _icon _rarity _badge _stat)
        
        
        
        
        
        
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_id this _id)
            (JR.set-field! f_title this _title)
            (JR.set-field! f_description this _description)
            (JR.set-field! f_icon this _icon)
            (JR.set-field! f_rarity this _rarity)
            (JR.set-field! f_badge this _badge)
            (JR.set-field! f_stat this _stat))))
(define (GDUpgradePicker_Card.jnew_7 _id _title _description _icon _rarity _badge _stat)
  (define this (new GDUpgradePicker_Card% [jclass "GDUpgradePicker_Card"]))
  (GDUpgradePicker_Card.jinit_7 this _id _title _description _icon _rarity _badge _stat)
  this)




