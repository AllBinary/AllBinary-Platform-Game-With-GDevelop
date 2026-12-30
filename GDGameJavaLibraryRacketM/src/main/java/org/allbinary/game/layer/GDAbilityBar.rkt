#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/ArrayList.rkt"
  "../../../../java/lang/Integer.rkt"
  "../../../../java/lang/Long.rkt"
  "../../../../java/lang/Character.rkt")
(lazy-require ["./GDWorldImage.rkt" (GDWorldImage.jm_load_1)])
(provide (all-defined-out))

; Runtime for the standard AbilityBar slot list. Times are measured on the scene clock. 
(define GDAbilityBar%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDAbilityBar")
    (field [f_slots JR.null])
    (field [f_icons JR.null])
    (field [f_startX 0])
    (field [f_startY 0])
    (field [f_stepX 0])
    (field [f_stepY 0])
    (field [f_size 0])
    (field [f_width 0])
    (field [f_height 0])
    (field [f_stride 0])
    (field [f_pixels JR.null])
    (field [f_useKeys #f])
    (field [f_time 0])
    (define/public (jm_slot_1 _id)
    (let ([_slot JR.null])
      (let/ec jreturn
        (let/ec jbreak (JR.forEach (JR.get-field f_slots this) (lambda (_slot)
                (let/ec jcontinue
            (when (JR.equals (JR.get-field f_id _slot) _id)
                (begin
                (jreturn _slot)))))))
        (raise (JR.newException "IllegalArgumentException" (JR.concat "Unknown ability " _id))))))
    (define/public (jm_add_6 _id _name _icon _key _seconds _maximum)
    (let ([_found JR.null][_existing JR.null][_slot JR.null])
      (let/ec jreturn
        (when (eq? this (GDAbilityBar.jstatic_EMPTY))
            (begin
            (raise (JR.newException "IllegalStateException" "Uninitialized ability bar"))))
        (set! _found #f)
        (let/ec jbreak (JR.forEach (JR.get-field f_slots this) (lambda (_existing)
                (let/ec jcontinue
            (when (JR.equals (JR.get-field f_id _existing) _id)
                (begin
                (set! _found #t)
                (jbreak (void))))))))
        (set! _slot (if _found (JR.send this jm_slot_1 _id) (GDAbilityBar_Slot.jnew_0)))
        (JR.set-field! f_id _slot _id)
        (JR.set-field! f_name _slot _name)
        (JR.set-field! f_key _slot _key)
        (JR.set-field! f_icon _slot (JR.send (JR.get-field f_icons this) jm_indexOf_1 _icon))
        (when (< (JR.get-field f_icon _slot) 0)
            (begin
            (raise (JR.newException "IllegalArgumentException" (JR.concat "Missing ability icon " _icon)))))
        (JR.set-field! f_interval _slot (max 0 (JR.round JR.d2l (* _seconds 1000.0))))
        (JR.set-field! f_maximum _slot (max 0 _maximum))
        (JR.send _slot jm_reset_0)
        (when (not _found)
            (begin
            (JR.send (JR.get-field f_slots this) jm_add_1 _slot))))))
    (define/public (jm_reset_0)
    (let ([_item JR.null])
      (let/ec jreturn
        (let/ec jbreak (JR.forEach (JR.get-field f_slots this) (lambda (_item)
                (let/ec jcontinue
            (JR.send _item jm_reset_0))))))))
    (define/public (jm_lock_2 _id _locked)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_locked (JR.send this jm_slot_1 _id) _locked))))
    (define/public (jm_highlight_2 _id _active)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_highlighted (JR.send this jm_slot_1 _id) _active))))
    (define/public (jm_triggered_1 _id)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_triggered (JR.send this jm_slot_1 _id))))))
    (define/public (jm_locked_1 _id)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_locked (JR.send this jm_slot_1 _id))))))
    (define/public (jm_charges_1 _id)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_charges (JR.send this jm_slot_1 _id))))))
    (define/public (jm_count_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_slots this) jm_size_0)))))
    (define/public (jm_key_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_key (JR.send (JR.get-field f_slots this) jm_get_1 _index))))))
    (define/public (jm_keys_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_useKeys this)))))
    (define/public (jm_remaining_1 _id)
    (let ()
      (let/ec jreturn
        (jreturn (max 0 (JR.i64 (- (JR.get-field f_deadline (JR.send this jm_slot_1 _id)) (JR.get-field f_time this))))))))
    (define/public (jm_begin_1 _now)
    (let ([_item JR.null])
      (let/ec jreturn
        (JR.set-field! f_time this _now)
        (let/ec jbreak (JR.forEach (JR.get-field f_slots this) (lambda (_item)
                (let/ec jcontinue
            (JR.send _item jm_advance_1 _now))))))))
    (define/public (jm_input_3 _index _held _pressed)
    (let ([_slot JR.null])
      (let/ec jreturn
        (set! _slot (JR.send (JR.get-field f_slots this) jm_get_1 _index))
        (when (or _pressed (and _held (not (JR.get-field f_held _slot))))
            (begin
            (JR.send _slot jm_trigger_1 (JR.get-field f_time this))))
        (JR.set-field! f_held _slot _held))))
    (define/public (jm_at_2 _x _y)
    (let ([_dx JR.null][_dy JR.null][_index JR.null])
      (let/ec jreturn
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.send (JR.get-field f_slots this) jm_size_0))
                (let/ec jcontinue
            (set! _dx (JR.i32 (- (JR.i32 (- _x (JR.get-field f_startX this))) (JR.i32 (* _index (JR.get-field f_stepX this))))))
            (set! _dy (JR.i32 (- (JR.i32 (- _y (JR.get-field f_startY this))) (JR.i32 (* _index (JR.get-field f_stepY this))))))
            (when (and (and (and (>= _dx 0) (< _dx (JR.get-field f_size this))) (>= _dy 0)) (< _dy (JR.get-field f_size this)))
                (begin
                (jreturn _index))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn (JR.i32 (- 1))))))
    (define/public (jm_click_4 _x1 _y1 _x2 _y2)
    (let ([_index JR.null])
      (let/ec jreturn
        (set! _index (JR.send this jm_at_2 _x1 _y1))
        (when (and (>= _index 0) (= _index (JR.send this jm_at_2 _x2 _y2)))
            (begin
            (JR.send (JR.send (JR.get-field f_slots this) jm_get_1 _index) jm_trigger_1 (JR.get-field f_time this)))))))
    (define/public (jm_draw_5 _graphics _index _x _y _rows)
    (let ([_start JR.null][_offset JR.null])
      (let/ec jreturn
        (set! _start (JR.i32 (- (JR.get-field f_size this) _rows)))
        (when (> _rows 0)
            (begin
            (set! _offset (JR.i32 (+ (JR.i32 (* (JR.i32 (+ (JR.i32 (+ (JR.get-field f_height this) (JR.i32 (* (JR.idiv _index 4) (JR.get-field f_size this))))) _start)) (JR.get-field f_stride this))) (JR.i32 (* (remainder _index 4) (JR.get-field f_size this))))))
            (JR.send _graphics jm_drawRGB_8 (JR.get-field f_pixels this) _offset (JR.get-field f_stride this) _x (JR.i32 (+ _y _start)) (JR.get-field f_size this) _rows #t))))))
    (define/public (jm_label_5 _graphics _value _kind _x _y)
    (let ([_first JR.null][_glyph JR.null][_offset JR.null][_i JR.null])
      (let/ec jreturn
        (set! _first (JR.i32 (+ (JR.get-field f_height this) (JR.i32 (* (JR.get-field f_size this) (JR.idiv (JR.i32 (+ (JR.send (JR.get-field f_icons this) jm_size_0) 6)) 4))))))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (string-length _value))
                (let/ec jcontinue
            (set! _glyph (JR.indexOf "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ" (Character.jm_toUpperCase_1 (JR.charAt _value _i))))
            (when (< _glyph 0)
                (begin
                (jcontinue (void))))
            (set! _offset (JR.i32 (+ (JR.i32 (* (JR.i32 (+ _first (JR.i32 (* (JR.i32 (+ _kind (JR.idiv _glyph 10))) 30)))) (JR.get-field f_stride this))) (JR.i32 (* (remainder _glyph 10) 28)))))
            (JR.send _graphics jm_drawRGB_8 (JR.get-field f_pixels this) _offset (JR.get-field f_stride this) (JR.i32 (+ _x (JR.i32 (* _i 16)))) _y 28 30 #t))
                (set! _i (JR.i32 (+ _i 1))) (jloop))))))))
    (define/public (jm_paint_3 _graphics _x _y)
    (let ([_slot JR.null][_left JR.null][_top JR.null][_remaining JR.null][_index JR.null])
      (let/ec jreturn
        (JR.send _graphics jm_drawRGB_8 (JR.get-field f_pixels this) 0 (JR.get-field f_stride this) _x _y (JR.get-field f_width this) (JR.get-field f_height this) #t)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.send (JR.get-field f_slots this) jm_size_0))
                (let/ec jcontinue
            (set! _slot (JR.send (JR.get-field f_slots this) jm_get_1 _index))
            (set! _left (JR.i32 (+ (JR.i32 (+ _x (JR.get-field f_startX this))) (JR.i32 (* _index (JR.get-field f_stepX this))))))
            (set! _top (JR.i32 (+ (JR.i32 (+ _y (JR.get-field f_startY this))) (JR.i32 (* _index (JR.get-field f_stepY this))))))
            (JR.send this jm_draw_5 _graphics (JR.get-field f_icon _slot) _left _top (JR.get-field f_size this))
            (when (JR.get-field f_highlighted _slot)
                (begin
                (JR.send this jm_draw_5 _graphics (JR.i32 (+ (JR.send (JR.get-field f_icons this) jm_size_0) 1)) _left _top (JR.get-field f_size this))))
            (when (JR.get-field f_locked _slot)
                (begin
                (JR.send this jm_draw_5 _graphics (JR.send (JR.get-field f_icons this) jm_size_0) _left _top (JR.get-field f_size this))))
            (set! _remaining (max 0 (JR.i64 (- (JR.get-field f_deadline _slot) (JR.get-field f_time this)))))
            (when (and (> _remaining 0) (> (JR.get-field f_interval _slot) 0))
                (begin
                (JR.send this jm_draw_5 _graphics (JR.i32 (+ (JR.send (JR.get-field f_icons this) jm_size_0) 2)) _left _top (JR.castIntegral 'INT (min (JR.get-field f_size this) (JR.ldiv (JR.i64 (* _remaining (JR.get-field f_size this))) (JR.get-field f_interval _slot)))))
                (JR.send this jm_label_5 _graphics (JR.str (JR.ldiv (JR.i64 (+ _remaining 999)) 1000)) 5 (JR.i32 (- (JR.i32 (+ _left (JR.idiv (JR.get-field f_size this) 2))) 14)) (JR.i32 (- (JR.i32 (+ _top (JR.idiv (JR.get-field f_size this) 2))) 12)))))
            (when (JR.get-field f_useKeys this)
                (begin
                (JR.send this jm_label_5 _graphics (JR.get-field f_key _slot) 0 _left (JR.i32 (- _top 3)))))
            (when (> (JR.get-field f_maximum _slot) 0)
                (begin
                (JR.send this jm_label_5 _graphics (JR.str (JR.get-field f_charges _slot)) 4 (JR.i32 (- (JR.i32 (+ _left (JR.get-field f_size this))) 29)) (JR.i32 (- (JR.i32 (+ _top (JR.get-field f_size this))) 31))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))))
(define (GDAbilityBar.jclassValue) GDAbilityBar%)
(JR.registerType "GDAbilityBar" GDAbilityBar%)

(define GDAbilityBar.jcell_EMPTY 'jnone)
(define (GDAbilityBar.jstatic_EMPTY)
  (when (eq? GDAbilityBar.jcell_EMPTY 'jnone) (set! GDAbilityBar.jcell_EMPTY (GDAbilityBar.jnew_0)))
  GDAbilityBar.jcell_EMPTY)
(define (GDAbilityBar.jsetstatic_EMPTY value) (set! GDAbilityBar.jcell_EMPTY value))

(define (GDAbilityBar.jinit_0 this)
    (set-field! f_slots this (ArrayList.jnew_0))
    (set-field! f_icons this (ArrayList.jnew_0))
    
    
    
    
    
    
    
    
    (set-field! f_pixels this (JR.newTypedArray #\I 0 0))
    
    
    (let ()
      (let/ec jreturn (void))))
(define (GDAbilityBar.jnew_0)
  (define this (new GDAbilityBar% [jclass "GDAbilityBar"]))
  (GDAbilityBar.jinit_0 this)
  this)

(define (GDAbilityBar.jinit_10 this _atlas _names _width _height _x _y _size _spacing _vertical _keys)
    (set-field! f_slots this (ArrayList.jnew_0))
    (set-field! f_icons this (ArrayList.jnew_0))
    
    
    
    
    
    
    
    
    (set-field! f_pixels this (JR.newTypedArray #\I 0 0))
    
    
    (let ([_icon JR.null][_image JR.null])
      (let/ec jreturn
        (JR.set-field! f_width this _width)
        (JR.set-field! f_height this _height)
        (JR.set-field! f_startX this _x)
        (JR.set-field! f_startY this _y)
        (JR.set-field! f_size this _size)
        (JR.set-field! f_stepX this (if _vertical 0 (JR.i32 (+ _size _spacing))))
        (JR.set-field! f_stepY this (if _vertical (JR.i32 (+ _size _spacing)) 0))
        (JR.set-field! f_useKeys this _keys)
        (let/ec jbreak (JR.forEach (JR.split _names ",") (lambda (_icon)
                (let/ec jcontinue
            (JR.send (JR.get-field f_icons this) jm_add_1 _icon)))))
        (set! _image (GDWorldImage.jm_load_1 _atlas))
        (JR.set-field! f_stride this (JR.send _image jm_getWidth_0))
        (JR.set-field! f_pixels this (JR.newTypedArray #\I 0 (JR.i32 (* (JR.get-field f_stride this) (JR.send _image jm_getHeight_0)))))
        (JR.send _image jm_getRGB_7 (JR.get-field f_pixels this) 0 (JR.get-field f_stride this) 0 0 (JR.get-field f_stride this) (JR.send _image jm_getHeight_0)))))
(define (GDAbilityBar.jnew_10 _atlas _names _width _height _x _y _size _spacing _vertical _keys)
  (define this (new GDAbilityBar% [jclass "GDAbilityBar"]))
  (GDAbilityBar.jinit_10 this _atlas _names _width _height _x _y _size _spacing _vertical _keys)
  this)

(define GDAbilityBar_Slot%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDAbilityBar_Slot")
    (field [f_id JR.null])
    (field [f_name JR.null])
    (field [f_key JR.null])
    (field [f_icon 0])
    (field [f_interval 0])
    (field [f_deadline 0])
    (field [f_maximum 0])
    (field [f_charges 0])
    (field [f_locked #f])
    (field [f_highlighted #f])
    (field [f_triggered #f])
    (field [f_held #f])
    (define/public (jm_reset_0)
    (let ()
      (let/ec jreturn
            (JR.set-field! f_deadline this 0)
            (JR.set-field! f_charges this (JR.get-field f_maximum this)))))
    (define/public (jm_advance_1 _now)
    (let ()
      (let/ec jreturn
            (JR.set-field! f_triggered this #f)
            (when (or (= (JR.get-field f_deadline this) 0) (> (JR.get-field f_deadline this) _now))
                (begin
                (jreturn (void))))
            (when (and (> (JR.get-field f_maximum this) 0) (< (JR.get-field f_charges this) (JR.get-field f_maximum this)))
                (begin
                (JR.update! (JR.get-field f_charges this) jold (JR.i32 (+ jold 1)))))
            (JR.set-field! f_deadline this (if (< (JR.get-field f_charges this) (JR.get-field f_maximum this)) (JR.i64 (+ _now (JR.get-field f_interval this))) 0)))))
    (define/public (jm_trigger_1 _now)
    (let ()
      (let/ec jreturn
            (when (or (or (JR.get-field f_locked this) (JR.get-field f_triggered this)) (if (= (JR.get-field f_maximum this) 0) (> (JR.get-field f_deadline this) _now) (= (JR.get-field f_charges this) 0)))
                (begin
                (jreturn (void))))
            (when (> (JR.get-field f_maximum this) 0)
                (begin
                (JR.update! (JR.get-field f_charges this) jold (JR.i32 (- jold 1)))))
            (when (and (> (JR.get-field f_interval this) 0) (= (JR.get-field f_deadline this) 0))
                (begin
                (JR.set-field! f_deadline this (JR.i64 (+ _now (JR.get-field f_interval this))))))
            (JR.set-field! f_triggered this #t))))))
(define (GDAbilityBar_Slot.jclassValue) GDAbilityBar_Slot%)
(JR.registerType "GDAbilityBar_Slot" GDAbilityBar_Slot%)

(define (GDAbilityBar_Slot.jinit_0 this)
        (set-field! f_id this "")
        (set-field! f_name this "")
        (set-field! f_key this "")
        
        
        
        
        
        
        
        
        
  (void))
(define (GDAbilityBar_Slot.jnew_0)
  (define this (new GDAbilityBar_Slot% [jclass "GDAbilityBar_Slot"]))
  (GDAbilityBar_Slot.jinit_0 this)
  this)




