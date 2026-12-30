#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/ArrayList.rkt"
  "../../../../java/lang/System.rkt")
(lazy-require ["../../../../javax/microedition/lcdui/Font.rkt" (Font.jm_getFont_3 Font.jstatic_STYLE_PLAIN Font.jstatic_FACE_SYSTEM Font.jstatic_STYLE_BOLD)])
(lazy-require ["./GDSettingsDialog.rkt" (GDSettingsDialog.jm_box_6 GDSettingsDialog.jm_center_4)])
(provide (all-defined-out))

; CharacterSelector carousel. The selected item is distinct from the currently focused card. 
(define GDCharacterSelector%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDCharacterSelector")
    (field [f_cards JR.null])
    (field [f_labels JR.null])
    (field [f_bounds JR.null])
    (field [f_animations JR.null])
    (field [f_focused 0])
    (field [f_selected JR.null])
    (field [f_lockedChoice JR.null])
    (field [f_selectedFrame 0])
    (field [f_lockedFrame 0])
    (field [f_inputFrame 0])
    (define/public (jm_reset_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_cards this) jm_clear_0)
        (JR.set-field! f_focused this 0)
        (JR.set-field! f_selected this "")
        (JR.set-field! f_lockedChoice this "")
        (JR.set-field! f_selectedFrame this (JR.i32 (- 1)))
        (JR.set-field! f_lockedFrame this (JR.i32 (- 1)))
        (JR.set-field! f_inputFrame this (JR.i32 (- 1))))))
    (define/public (jm_find_1 _id)
    (let ([_index JR.null])
      (let/ec jreturn
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.send (JR.get-field f_cards this) jm_size_0))
                (let/ec jcontinue
            (when (equal? _id (JR.get-field f_id (JR.send (JR.get-field f_cards this) jm_get_1 _index)))
                (begin
                (jreturn _index))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn (JR.i32 (- 1))))))
    (define/public (jm_add_2 _state _card)
    (let ([_i JR.null][_frames JR.null][_index JR.null])
      (let/ec jreturn
        (let/ec jbreak (JR.forEach (JR.get-field f_animations this) (lambda (_frames)
                (let/ec jcontinue
            (when (and (> (JR.length _frames) 1) (JR.equals (vector-ref _frames 0) (JR.get-field f_animation _card)))
                (begin
                (JR.set-field! f_images _card (JR.newArray JR.null (JR.i32 (- (JR.length _frames) 1))))
                (begin
                    (set! _i 1)
                    (let/ec jbreak (let jloop () (when (< _i (JR.length _frames))
                        (let/ec jcontinue
                    (vector-set! (JR.get-field f_images _card) (JR.i32 (- _i 1)) (vector-ref (JR.send _state jm_worldImage_1 (vector-ref _frames _i)) 0)))
                        (set! _i (JR.i32 (+ _i 1))) (jloop)))))
                (jbreak (void))))))))
        (set! _index (JR.send this jm_find_1 (JR.get-field f_id _card)))
        (if (< _index 0)
            (begin
            (JR.send (JR.get-field f_cards this) jm_add_1 _card))
            (begin
            (JR.send (JR.get-field f_cards this) jm_set_2 _index _card))))))
    (define/public (jm_confirm_2 _card _frame)
    (let ()
      (let/ec jreturn
        (if (JR.get-field f_locked _card)
            (begin
            (JR.set-field! f_lockedChoice this (JR.get-field f_id _card))
            (JR.set-field! f_lockedFrame this _frame))
            (begin
            (JR.set-field! f_selected this (JR.get-field f_id _card))
            (JR.set-field! f_selectedFrame this _frame))))))
    (define/public (jm_input_2 _state _layer)
    (let ([_frame JR.null][_hit JR.null])
      (let/ec jreturn
        (set! _frame (JR.send _state jm_frameIndex_0))
        (when (or (or (= (JR.get-field f_inputFrame this) _frame) (JR.send (JR.get-field f_cards this) jm_isEmpty_0)) (not (JR.send _layer jm_isVisible_0)))
            (begin
            (jreturn (void))))
        (JR.set-field! f_inputFrame this _frame)
        (set! _hit (JR.send _state jm_titleHit_2 _layer (JR.get-field f_bounds this)))
        (if (or (or (= _hit 0) (JR.send _state jm_justPressed_1 "Left")) (JR.send _state jm_justPressed_1 "a"))
            (begin
            (JR.set-field! f_focused this (JR.irem (JR.i32 (- (JR.i32 (+ (JR.get-field f_focused this) (JR.send (JR.get-field f_cards this) jm_size_0))) 1)) (JR.send (JR.get-field f_cards this) jm_size_0))))
            (when (or (or (= _hit 1) (JR.send _state jm_justPressed_1 "Right")) (JR.send _state jm_justPressed_1 "d"))
            (begin
            (JR.set-field! f_focused this (JR.irem (JR.i32 (+ (JR.get-field f_focused this) 1)) (JR.send (JR.get-field f_cards this) jm_size_0))))))
        (when (or (or (or (= _hit 2) (JR.send _state jm_justPressed_1 "Return")) (JR.send _state jm_justPressed_1 "Space")) (JR.send _state jm_justPressed_1 "NumpadReturn"))
            (begin
            (JR.send this jm_confirm_2 (JR.send (JR.get-field f_cards this) jm_get_1 (JR.get-field f_focused this)) _frame))))))
    (define/public (jm_process_3 _data _layer _operation)
    (let ([_frame JR.null][_id JR.null][_index JR.null][_card JR.null][_i JR.null])
      (let/ec jreturn
        (set! _frame (JR.send (JR.get-field f_state _data) jm_frameIndex_0))
        (when (or (equal? "WasItemSelected" _operation) (equal? "WasLockedItemChosen" _operation))
            (begin
            (JR.send this jm_input_2 (JR.get-field f_state _data) _layer)
            (jreturn (if (equal? "WasItemSelected" _operation) (= (JR.get-field f_selectedFrame this) _frame) (= (JR.get-field f_lockedFrame this) _frame)))))
        (set! _id (JR.send _data jm_text_1 (JR.send _data jm_p_1 1)))
        (when (equal? "AddItem" _operation)
            (begin
            (JR.send this jm_add_2 (JR.get-field f_state _data) (GDCharacterSelector_Card.jnew_4 _id (JR.send _data jm_text_1 (JR.send _data jm_p_1 2)) (JR.send _data jm_text_1 (JR.send _data jm_p_1 3)) (JR.send _data jm_text_1 (JR.send _data jm_p_1 4))))
            (jreturn #t)))
        (set! _index (JR.send this jm_find_1 _id))
        (when (< _index 0)
            (begin
            (jreturn #f)))
        (set! _card (JR.send (JR.get-field f_cards this) jm_get_1 _index))
        (let ([jswitch _operation]) (let/ec jbreak (letrec (
        [jcase1 (lambda () (void)
                (begin
                    (set! _i 0)
                    (let/ec jbreak (let jloop () (when (< _i (JR.length (JR.get-field f_stats _card)))
                        (let/ec jcontinue
                    (vector-set! (JR.get-field f_stats _card) _i (max 0 (min 100 (JR.castIntegral 'INT (JR.round JR.d2l (JR.send _data jm_n_1 (JR.i32 (+ _i 2)))))))))
                        (set! _i (JR.i32 (+ _i 1))) (jloop)))))
                (jbreak (void)) (jcase2))]
        [jcase2 (lambda () (void)
                (JR.set-field! f_locked _card (or (JR.equalsIgnoreCase "yes" (JR.send _data jm_p_1 2)) (JR.equalsIgnoreCase "true" (JR.send _data jm_p_1 2))))
                (JR.set-field! f_price _card (JR.castIntegral 'INT (JR.send _data jm_n_1 3)))
                (jbreak (void)) (jcase3))]
        [jcase3 (lambda () (void)
                (JR.set-field! f_selected this _id)
                (JR.set-field! f_focused this _index)
                (jbreak (void)) (jcase4))]
        [jcase4 (lambda () (void)
                (JR.set-field! f_focused this _index)
                (jbreak (void)) (jcase5))]
        [jcase5 (lambda () (void)
                (JR.send this jm_confirm_2 _card _frame)
                (jbreak (void)) (jcase6))]
        [jcase6 (lambda () (void)
                (jreturn (JR.get-field f_locked _card)) (jcase7))]
        [jcase7 (lambda () (void)
                (jreturn #f))]) (cond
        [(or (equal? jswitch "SetItemStats")) (jcase1)]
        [(or (equal? jswitch "LockItem")) (jcase2)]
        [(or (equal? jswitch "SelectItem")) (jcase3)]
        [(or (equal? jswitch "FocusItem")) (jcase4)]
        [(or (equal? jswitch "ChooseItem")) (jcase5)]
        [(or (equal? jswitch "IsItemLocked")) (jcase6)] [else (jcase7)]))))
        (jreturn #t))))
    (define/public (jm_selected_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_selected this)))))
    (define/public (jm_lockedChoice_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_lockedChoice this)))))
    (define/public (jm_focused_0)
    (let ()
      (let/ec jreturn
        (jreturn (if (JR.send (JR.get-field f_cards this) jm_isEmpty_0) "" (JR.get-field f_id (JR.send (JR.get-field f_cards this) jm_get_1 (JR.get-field f_focused this))))))))
    (define/public (jm_paint_3 _g _x _y)
    (let ([_original JR.null][_color JR.null][_center JR.null][_card JR.null][_mid JR.null][_top JR.null][_width JR.null][_height JR.null][_image JR.null][_size JR.null][_imageWidth JR.null][_imageHeight JR.null][_largest JR.null][_w JR.null][_h JR.null][_row JR.null][_start JR.null][_i JR.null][_delta JR.null])
      (let/ec jreturn
        (when (JR.send (JR.get-field f_cards this) jm_isEmpty_0)
            (begin
            (jreturn (void))))
        (set! _original (JR.send _g jm_getFont_0))
        (set! _color (JR.send _g jm_getColor_0))
        (dynamic-wind void (lambda () (begin
            (set! _center (JR.i32 (+ _x (JR.idiv (vector-ref (JR.get-field f_bounds this) 0) 2))))
            (GDSettingsDialog.jm_box_6 _g _x _y (vector-ref (JR.get-field f_bounds this) 0) (vector-ref (JR.get-field f_bounds this) 1) #x14263e)
            (JR.send _g jm_setFont_1 (Font.jm_getFont_3 (Font.jstatic_FACE_SYSTEM) (Font.jstatic_STYLE_BOLD) 32))
            (GDSettingsDialog.jm_center_4 _g (vector-ref (JR.get-field f_labels this) 0) _center (JR.i32 (+ _y 66)))
            (begin
                (set! _delta (JR.i32 (- 1)))
                (let/ec jbreak (let jloop () (when (<= _delta 1)
                    (let/ec jcontinue
                (when (>= (JR.i32 (abs _delta)) (JR.send (JR.get-field f_cards this) jm_size_0))
                    (begin
                    (jcontinue (void))))
                (set! _card (JR.send (JR.get-field f_cards this) jm_get_1 (floorMod (JR.i32 (+ (JR.get-field f_focused this) _delta)) (JR.send (JR.get-field f_cards this) jm_size_0))))
                (set! _mid (JR.i32 (+ _center (JR.i32 (* _delta 258)))))
                (set! _top (JR.i32 (+ (JR.i32 (+ _y 128)) (JR.i32 (* 28 (JR.i32 (abs _delta)))))))
                (set! _width (if (= _delta 0) 268 190))
                (set! _height (if (= _delta 0) 362 304))
                (GDSettingsDialog.jm_box_6 _g (JR.i32 (- (JR.i32 (- _mid (JR.idiv _width 2))) 3)) (JR.i32 (- _top 3)) (JR.i32 (+ _width 6)) (JR.i32 (+ _height 6)) (if (= _delta 0) #xe9c064 #x344869))
                (GDSettingsDialog.jm_box_6 _g (JR.i32 (- _mid (JR.idiv _width 2))) _top _width _height #x223957)
                (when (> (JR.length (JR.get-field f_images _card)) 0)
                    (begin
                    (set! _image (vector-ref (JR.get-field f_images _card) (JR.castIntegral 'INT (JR.irem (JR.ldiv (JR.currentTimeMillis) 120) (JR.length (JR.get-field f_images _card))))))
                    (set! _size (if (= _delta 0) 128 92))
                    (set! _imageWidth (JR.send (JR.send _image jm_getSource_0) jm_getWidth_0))
                    (set! _imageHeight (JR.send (JR.send _image jm_getSource_0) jm_getHeight_0))
                    (set! _largest (max 1 (max _imageWidth _imageHeight)))
                    (set! _w (JR.idiv (JR.i32 (* _imageWidth _size)) _largest))
                    (set! _h (JR.idiv (JR.i32 (* _imageHeight _size)) _largest))
                    (JR.send _image jm_draw_6 _g (JR.i32 (- _mid (JR.idiv _w 2))) (JR.i32 (+ (JR.i32 (+ _top 20)) (JR.idiv (JR.i32 (- _size _h)) 2))) 0 _w _h)))
                (JR.send _g jm_setFont_1 (Font.jm_getFont_3 (Font.jstatic_FACE_SYSTEM) (Font.jstatic_STYLE_BOLD) 21))
                (GDSettingsDialog.jm_center_4 _g (JR.get-field f_name _card) _mid (JR.i32 (- (JR.i32 (+ _top _height)) 176)))
                (JR.send _g jm_setFont_1 (Font.jm_getFont_3 (Font.jstatic_FACE_SYSTEM) (Font.jstatic_STYLE_PLAIN) 15))
                (GDSettingsDialog.jm_center_4 _g (JR.get-field f_description _card) _mid (JR.i32 (- (JR.i32 (+ _top _height)) 148)))
                (begin
                    (set! _i 0)
                    (let/ec jbreak (let jloop () (when (< _i (JR.length (JR.get-field f_stats _card)))
                        (let/ec jcontinue
                    (set! _row (JR.i32 (+ (JR.i32 (- (JR.i32 (+ _top _height)) 112)) (JR.i32 (* 27 _i)))))
                    (set! _start (JR.i32 (+ (JR.i32 (- _mid (JR.idiv _width 2))) 82)))
                    (GDSettingsDialog.jm_center_4 _g (vector-ref (JR.get-field f_labels this) (JR.i32 (+ _i 1))) (JR.i32 (+ (JR.i32 (- _mid (JR.idiv _width 2))) 44)) _row)
                    (GDSettingsDialog.jm_box_6 _g _start (JR.i32 (- _row 5)) (JR.i32 (- _width 100)) 10 #x14263e)
                    (GDSettingsDialog.jm_box_6 _g _start (JR.i32 (- _row 5)) (JR.idiv (JR.i32 (* (JR.i32 (- _width 100)) (vector-ref (JR.get-field f_stats _card) _i))) 100) 10 #x50d6bc))
                        (set! _i (JR.i32 (+ _i 1))) (jloop)))))
                (when (or (JR.get-field f_locked _card) (equal? (JR.get-field f_selected this) (JR.get-field f_id _card)))
                    (begin
                    (GDSettingsDialog.jm_center_4 _g (if (JR.get-field f_locked _card) (JR.concat (JR.concat (vector-ref (JR.get-field f_labels this) 6) " ") (JR.str (JR.get-field f_price _card))) (vector-ref (JR.get-field f_labels this) 5)) _mid (JR.i32 (- (JR.i32 (+ _top _height)) 24))))))
                    (set! _delta (JR.i32 (+ _delta 1))) (jloop)))))
            (JR.send _g jm_setFont_1 (Font.jm_getFont_3 (Font.jstatic_FACE_SYSTEM) (Font.jstatic_STYLE_BOLD) 23))
            (GDCharacterSelector.jm_button_6 _g (JR.get-field f_bounds this) 0 _x _y "<")
            (GDCharacterSelector.jm_button_6 _g (JR.get-field f_bounds this) 1 _x _y ">")
            (GDCharacterSelector.jm_button_6 _g (JR.get-field f_bounds this) 2 _x _y (if (JR.get-field f_locked (JR.send (JR.get-field f_cards this) jm_get_1 (JR.get-field f_focused this))) (vector-ref (JR.get-field f_labels this) 6) (vector-ref (JR.get-field f_labels this) 4)))))
            (lambda ()
            (JR.send _g jm_setFont_1 _original)
            (JR.send _g jm_setColor_1 _color))))))))
(define (GDCharacterSelector.jclassValue) GDCharacterSelector%)
(JR.registerType "GDCharacterSelector" GDCharacterSelector%)

(define GDCharacterSelector.jcell_EMPTY 'jnone)
(define (GDCharacterSelector.jstatic_EMPTY)
  (when (eq? GDCharacterSelector.jcell_EMPTY 'jnone) (set! GDCharacterSelector.jcell_EMPTY (GDCharacterSelector.jnew_3 (JR.newArray JR.null 0) (JR.newTypedArray #\I 0 0) (JR.newArray JR.null 0))))
  GDCharacterSelector.jcell_EMPTY)
(define (GDCharacterSelector.jsetstatic_EMPTY value) (set! GDCharacterSelector.jcell_EMPTY value))

(define (GDCharacterSelector.jinit_3 this _labels _bounds _animations)
    (set-field! f_cards this (ArrayList.jnew_0))
    
    
    
    
    (set-field! f_selected this "")
    (set-field! f_lockedChoice this "")
    (set-field! f_selectedFrame this (JR.i32 (- 1)))
    (set-field! f_lockedFrame this (JR.i32 (- 1)))
    (set-field! f_inputFrame this (JR.i32 (- 1)))
    (let ()
      (let/ec jreturn
        (JR.set-field! f_labels this _labels)
        (JR.set-field! f_bounds this _bounds)
        (JR.set-field! f_animations this _animations))))
(define (GDCharacterSelector.jnew_3 _labels _bounds _animations)
  (define this (new GDCharacterSelector% [jclass "GDCharacterSelector"]))
  (GDCharacterSelector.jinit_3 this _labels _bounds _animations)
  this)

(define (GDCharacterSelector.jm_button_6 _g _bounds _index _x _y _label)
    (let ([_start JR.null][_left JR.null][_top JR.null][_width JR.null][_height JR.null])
      (let/ec jreturn
        (set! _start (JR.i32 (+ 2 (JR.i32 (* _index 4)))))
        (set! _left (JR.i32 (+ _x (vector-ref _bounds _start))))
        (set! _top (JR.i32 (+ _y (vector-ref _bounds (JR.i32 (+ _start 1))))))
        (set! _width (vector-ref _bounds (JR.i32 (+ _start 2))))
        (set! _height (vector-ref _bounds (JR.i32 (+ _start 3))))
        (GDSettingsDialog.jm_box_6 _g _left _top _width _height #x3967a0)
        (GDSettingsDialog.jm_center_4 _g _label (JR.i32 (+ _left (JR.idiv _width 2))) (JR.i32 (+ _top (JR.idiv _height 2)))))))

(define GDCharacterSelector_Card%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDCharacterSelector_Card")
    (field [f_id JR.null])
    (field [f_name JR.null])
    (field [f_description JR.null])
    (field [f_animation JR.null])
    (field [f_stats JR.null])
    (field [f_images JR.null])
    (field [f_locked #f])
    (field [f_price 0])))
(define (GDCharacterSelector_Card.jclassValue) GDCharacterSelector_Card%)
(JR.registerType "GDCharacterSelector_Card" GDCharacterSelector_Card%)

(define (GDCharacterSelector_Card.jinit_4 this _id _name _description _animation)
        
        
        
        
        (set-field! f_stats this (JR.newTypedArray #\I 0 3))
        (set-field! f_images this (JR.newArray JR.null 0))
        
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_id this _id)
            (JR.set-field! f_name this _name)
            (JR.set-field! f_description this _description)
            (JR.set-field! f_animation this _animation))))
(define (GDCharacterSelector_Card.jnew_4 _id _name _description _animation)
  (define this (new GDCharacterSelector_Card% [jclass "GDCharacterSelector_Card"]))
  (GDCharacterSelector_Card.jinit_4 this _id _name _description _animation)
  this)




