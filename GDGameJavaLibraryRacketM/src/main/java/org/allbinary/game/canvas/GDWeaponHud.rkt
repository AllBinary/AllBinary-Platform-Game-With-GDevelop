#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/ArrayList.rkt"
  "../../../../java/lang/Integer.rkt")
(lazy-require ["./GDSettingsDialog.rkt" (GDSettingsDialog.jm_box_6 GDSettingsDialog.jm_text_5)])
(provide (all-defined-out))

; Local weapon HUD. The firing behavior remains the source of ammunition counts. 
(define GDWeaponHud%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDWeaponHud")
    (field [f_slots JR.null])
    (field [f_hotkeys #f])
    (field [f_width 0])
    (field [f_height 0])
    (field [f_bounds JR.null])
    (field [f_selected 0])
    (field [f_changedFrame 0])
    (field [f_lastInput 0])
    (field [f_flashUntil 0])
    (field [f_flashColor 0])
    (field [f_remaining 0.0])
    (field [f_duration 0.0])
    (define/public (jm_setSlot_6 _index _name _magazine _capacity _reserve _locked)
    (let ([_slot JR.null][_step JR.null][_at JR.null][_i JR.null])
      (let/ec jreturn
        (when (or (< _index 1) (> _index 64))
            (begin
            (jreturn (void))))
        (let/ec jbreak (let jloop () (when (< (JR.send (JR.get-field f_slots this) jm_size_0) _index)
                (let/ec jcontinue
            (JR.send (JR.get-field f_slots this) jm_add_1 (GDWeaponHud_Slot.jnew_0))) (jloop))))
        (set! _slot (JR.send (JR.get-field f_slots this) jm_get_1 (JR.i32 (- _index 1))))
        (JR.set-field! f_name _slot _name)
        (JR.set-field! f_locked _slot _locked)
        (GDWeaponHud.jm_ammo_4 _slot _magazine _capacity _reserve)
        (when (and (= (JR.get-field f_selected this) 0) (not _locked))
            (begin
            (JR.set-field! f_selected this _index)))
        (JR.set-field! f_bounds this (JR.newTypedArray #\I 0 (JR.i32 (+ 2 (JR.i32 (* (JR.send (JR.get-field f_slots this) jm_size_0) 4))))))
        (set! _step (JR.idiv (JR.get-field f_width this) (JR.send (JR.get-field f_slots this) jm_size_0)))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.send (JR.get-field f_slots this) jm_size_0))
                (let/ec jcontinue
            (set! _at (JR.i32 (+ 2 (JR.i32 (* 4 _i)))))
            (vector-set! (JR.get-field f_bounds this) _at (JR.i32 (* _step _i)))
            (vector-set! (JR.get-field f_bounds this) (JR.i32 (+ _at 1)) (JR.idiv (JR.i32 (* (JR.get-field f_height this) 2)) 3))
            (vector-set! (JR.get-field f_bounds this) (JR.i32 (+ _at 2)) (JR.i32 (- _step 2)))
            (vector-set! (JR.get-field f_bounds this) (JR.i32 (+ _at 3)) (JR.idiv (JR.get-field f_height this) 3)))
                (set! _i (JR.i32 (+ _i 1))) (jloop))))))))
    (define/public (jm_select_2 _index _frame)
    (let ()
      (let/ec jreturn
        (when (or (or (or (< _index 1) (> _index (JR.send (JR.get-field f_slots this) jm_size_0))) (= (JR.get-field f_selected this) _index)) (JR.get-field f_locked (JR.send (JR.get-field f_slots this) jm_get_1 (JR.i32 (- _index 1)))))
            (begin
            (jreturn (void))))
        (JR.set-field! f_selected this _index)
        (JR.set-field! f_changedFrame this _frame))))
    (define/public (jm_selected_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_selected this)))))
    (define/public (jm_changed_2 _state _layer)
    (let ([_frame JR.null][_hit JR.null][_i JR.null])
      (let/ec jreturn
        (set! _frame (JR.send _state jm_frameIndex_0))
        (when (and (not (= (JR.get-field f_lastInput this) _frame)) (JR.send _state jm_layerVisible_1 (JR.get-field f_gdLayerName (JR.get-field f_gdObject _layer))))
            (begin
            (JR.set-field! f_lastInput this _frame)
            (set! _hit (JR.send _state jm_titleHit_2 _layer (JR.get-field f_bounds this)))
            (if (>= _hit 0)
                (begin
                (JR.send this jm_select_2 (JR.i32 (+ _hit 1)) _frame))
                (when (JR.get-field f_hotkeys this)
                (begin
                (when (and (JR.send _state jm_justPressed_1 "q") (not (JR.send (JR.get-field f_slots this) jm_isEmpty_0)))
                    (begin
                    (JR.send this jm_select_2 (JR.i32 (+ (JR.irem (JR.get-field f_selected this) (JR.send (JR.get-field f_slots this) jm_size_0)) 1)) _frame)))
                (begin
                    (set! _i 1)
                    (let/ec jbreak (let jloop () (when (<= _i (JR.send (JR.get-field f_slots this) jm_size_0))
                        (let/ec jcontinue
                    (when (JR.send _state jm_justPressed_1 (JR.concat "Num" (JR.str _i)))
                        (begin
                        (JR.send this jm_select_2 _i _frame))))
                        (set! _i (JR.i32 (+ _i 1))) (jloop))))))))))
        (jreturn (= (JR.get-field f_changedFrame this) _frame)))))
    (define/public (jm_ammo_3 _magazine _capacity _reserve)
    (let ()
      (let/ec jreturn
        (when (> (JR.get-field f_selected this) 0)
            (begin
            (GDWeaponHud.jm_ammo_4 (JR.send (JR.get-field f_slots this) jm_get_1 (JR.i32 (- (JR.get-field f_selected this) 1))) _magazine _capacity _reserve))))))
    (define/public (jm_reload_2 _remaining _duration)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_remaining this (max 0 _remaining))
        (JR.set-field! f_duration this (max 0 _duration)))))
    (define/public (jm_flash_2 _now _empty)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_flashUntil this (JR.i64 (+ _now (GDWeaponHud.jstatic_FLASH_MILLIS))))
        (JR.set-field! f_flashColor this (if _empty (GDWeaponHud.jstatic_LOW) (GDWeaponHud.jstatic_TEXT))))))
    (define/public (jm_paint_4 _graphics _x _y _now)
    (let ([_slot JR.null][_color JR.null][_accent JR.null][_label JR.null][_fill JR.null][_at JR.null][_left JR.null][_top JR.null][_w JR.null][_h JR.null][_i JR.null])
      (let/ec jreturn
        (when (= (JR.get-field f_selected this) 0)
            (begin
            (jreturn (void))))
        (set! _slot (JR.send (JR.get-field f_slots this) jm_get_1 (JR.i32 (- (JR.get-field f_selected this) 1))))
        (set! _color (JR.send _graphics jm_getColor_0))
        (set! _accent (if (< _now (JR.get-field f_flashUntil this)) (JR.get-field f_flashColor this) (if (and (>= (JR.get-field f_magazine _slot) 0) (<= (JR.i32 (* (JR.get-field f_magazine _slot) 4)) (JR.get-field f_capacity _slot))) (GDWeaponHud.jstatic_LOW) (GDWeaponHud.jstatic_ACTIVE))))
        (GDSettingsDialog.jm_box_6 _graphics _x _y (JR.get-field f_width this) (JR.get-field f_height this) (GDWeaponHud.jstatic_PANEL))
        (set! _label (if (< (JR.get-field f_magazine _slot) 0) "Unlimited" (JR.concat (JR.concat (JR.str (JR.get-field f_magazine _slot)) " / ") (JR.str (if (< (JR.get-field f_reserve _slot) 0) "Unlimited" (JR.get-field f_reserve _slot))))))
        (GDSettingsDialog.jm_text_5 _graphics (JR.get-field f_name _slot) (JR.i32 (+ _x 8)) (JR.i32 (+ _y (JR.idiv (JR.get-field f_height this) 6))) (GDWeaponHud.jstatic_TEXT))
        (GDSettingsDialog.jm_text_5 _graphics _label (JR.i32 (+ _x 8)) (JR.i32 (+ _y (JR.idiv (JR.i32 (* (JR.get-field f_height this) 2)) 5))) _accent)
        (set! _fill (if (and (> (JR.get-field f_remaining this) 0.0) (> (JR.get-field f_duration this) 0.0)) (max 0 (- 1.0 (JR.fdiv (JR.get-field f_remaining this) (JR.get-field f_duration this)))) (if (< (JR.get-field f_magazine _slot) 0) 1 (JR.fdiv (JR.toDouble (JR.get-field f_magazine _slot)) (JR.get-field f_capacity _slot)))))
        (JR.send _graphics jm_setColor_1 (bitwise-ior (JR.i32 #xff000000) _accent))
        (JR.send _graphics jm_fillRect_4 (JR.i32 (+ _x 8)) (JR.i32 (+ _y (JR.idiv (JR.i32 (* (JR.get-field f_height this) 11)) 20))) (JR.castIntegral 'INT (* (JR.toDouble (JR.i32 (- (JR.get-field f_width this) 16))) _fill)) 4)
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.send (JR.get-field f_slots this) jm_size_0))
                (let/ec jcontinue
            (set! _at (JR.i32 (+ 2 (JR.i32 (* 4 _i)))))
            (set! _left (JR.i32 (+ _x (vector-ref (JR.get-field f_bounds this) _at))))
            (set! _top (JR.i32 (+ _y (vector-ref (JR.get-field f_bounds this) (JR.i32 (+ _at 1))))))
            (set! _w (vector-ref (JR.get-field f_bounds this) (JR.i32 (+ _at 2))))
            (set! _h (vector-ref (JR.get-field f_bounds this) (JR.i32 (+ _at 3))))
            (GDSettingsDialog.jm_box_6 _graphics _left _top _w _h (if (= (JR.get-field f_selected this) (JR.i32 (+ _i 1))) _accent (GDWeaponHud.jstatic_DISABLED)))
            (GDSettingsDialog.jm_text_5 _graphics (if (JR.get-field f_locked (JR.send (JR.get-field f_slots this) jm_get_1 _i)) "-" (JR.str (JR.i32 (+ _i 1)))) (JR.i32 (- (JR.i32 (+ _left (JR.idiv _w 2))) 4)) (JR.i32 (+ _top (JR.idiv _h 2))) (if (= (JR.get-field f_selected this) (JR.i32 (+ _i 1))) (GDWeaponHud.jstatic_PANEL) (GDWeaponHud.jstatic_TEXT))))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (JR.send _graphics jm_setColor_1 _color))))))
(define (GDWeaponHud.jclassValue) GDWeaponHud%)
(JR.registerType "GDWeaponHud" GDWeaponHud%)

(define GDWeaponHud.jcell_EMPTY 'jnone)
(define (GDWeaponHud.jstatic_EMPTY)
  (when (eq? GDWeaponHud.jcell_EMPTY 'jnone) (set! GDWeaponHud.jcell_EMPTY (GDWeaponHud.jnew_3 0 0 #f)))
  GDWeaponHud.jcell_EMPTY)
(define (GDWeaponHud.jsetstatic_EMPTY value) (set! GDWeaponHud.jcell_EMPTY value))

(define GDWeaponHud.jcell_PANEL 'jnone)
(define (GDWeaponHud.jstatic_PANEL)
  (when (eq? GDWeaponHud.jcell_PANEL 'jnone) (set! GDWeaponHud.jcell_PANEL #x142231))
  GDWeaponHud.jcell_PANEL)
(define (GDWeaponHud.jsetstatic_PANEL value) (set! GDWeaponHud.jcell_PANEL value))

(define GDWeaponHud.jcell_TEXT 'jnone)
(define (GDWeaponHud.jstatic_TEXT)
  (when (eq? GDWeaponHud.jcell_TEXT 'jnone) (set! GDWeaponHud.jcell_TEXT #xf3f6ff))
  GDWeaponHud.jcell_TEXT)
(define (GDWeaponHud.jsetstatic_TEXT value) (set! GDWeaponHud.jcell_TEXT value))

(define GDWeaponHud.jcell_ACTIVE 'jnone)
(define (GDWeaponHud.jstatic_ACTIVE)
  (when (eq? GDWeaponHud.jcell_ACTIVE 'jnone) (set! GDWeaponHud.jcell_ACTIVE #x52dcff))
  GDWeaponHud.jcell_ACTIVE)
(define (GDWeaponHud.jsetstatic_ACTIVE value) (set! GDWeaponHud.jcell_ACTIVE value))

(define GDWeaponHud.jcell_LOW 'jnone)
(define (GDWeaponHud.jstatic_LOW)
  (when (eq? GDWeaponHud.jcell_LOW 'jnone) (set! GDWeaponHud.jcell_LOW #xff9455))
  GDWeaponHud.jcell_LOW)
(define (GDWeaponHud.jsetstatic_LOW value) (set! GDWeaponHud.jcell_LOW value))

(define GDWeaponHud.jcell_DISABLED 'jnone)
(define (GDWeaponHud.jstatic_DISABLED)
  (when (eq? GDWeaponHud.jcell_DISABLED 'jnone) (set! GDWeaponHud.jcell_DISABLED #x405063))
  GDWeaponHud.jcell_DISABLED)
(define (GDWeaponHud.jsetstatic_DISABLED value) (set! GDWeaponHud.jcell_DISABLED value))

(define GDWeaponHud.jcell_FLASH_MILLIS 'jnone)
(define (GDWeaponHud.jstatic_FLASH_MILLIS)
  (when (eq? GDWeaponHud.jcell_FLASH_MILLIS 'jnone) (set! GDWeaponHud.jcell_FLASH_MILLIS 120))
  GDWeaponHud.jcell_FLASH_MILLIS)
(define (GDWeaponHud.jsetstatic_FLASH_MILLIS value) (set! GDWeaponHud.jcell_FLASH_MILLIS value))

(define (GDWeaponHud.jinit_3 this _width _height _hotkeys)
    (set-field! f_slots this (ArrayList.jnew_0))
    
    
    
    (set-field! f_bounds this (JR.newTypedArray #\I 0 2))
    
    (set-field! f_changedFrame this (JR.i32 (- 1)))
    (set-field! f_lastInput this (JR.i32 (- 1)))
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_width this _width)
        (JR.set-field! f_height this _height)
        (JR.set-field! f_hotkeys this _hotkeys))))
(define (GDWeaponHud.jnew_3 _width _height _hotkeys)
  (define this (new GDWeaponHud% [jclass "GDWeaponHud"]))
  (GDWeaponHud.jinit_3 this _width _height _hotkeys)
  this)

(define (GDWeaponHud.jm_ammo_4 _slot _magazine _capacity _reserve)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_capacity _slot (max 1 _capacity))
        (JR.set-field! f_magazine _slot (min (JR.get-field f_capacity _slot) _magazine))
        (JR.set-field! f_reserve _slot _reserve))))

(define GDWeaponHud_Slot%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDWeaponHud_Slot")
    (field [f_name JR.null])
    (field [f_magazine 0])
    (field [f_capacity 0])
    (field [f_reserve 0])
    (field [f_locked #f])))
(define (GDWeaponHud_Slot.jclassValue) GDWeaponHud_Slot%)
(JR.registerType "GDWeaponHud_Slot" GDWeaponHud_Slot%)

(define (GDWeaponHud_Slot.jinit_0 this)
        (set-field! f_name this "")
        
        
        
        
  (void))
(define (GDWeaponHud_Slot.jnew_0)
  (define this (new GDWeaponHud_Slot% [jclass "GDWeaponHud_Slot"]))
  (GDWeaponHud_Slot.jinit_0 this)
  this)




