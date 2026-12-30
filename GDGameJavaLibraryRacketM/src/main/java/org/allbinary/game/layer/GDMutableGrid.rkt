#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/Arrays.rkt"
  "../../../../java/lang/System.rkt"
  "../../../../java/lang/Integer.rkt")
(lazy-require ["./GDWorldImage.rkt" (GDWorldImage.jm_load_1)])
(provide (all-defined-out))

; One editable square-tile layer, with shared visual and platform state. 
(define GDMutableGrid%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDMutableGrid")
    (field [f_columns 0])
    (field [f_rows 0])
    (field [f_size 0])
    (field [f_stride 0])
    (field [f_ids JR.null])
    (field [f_source JR.null])
    (field [f_picture JR.null])
    (field [f_solid JR.null])
    (field [f_bounds JR.null])
    (define/public (jm_copyCell_1 _at)
    (let ([_id JR.null][_across JR.null][_from JR.null][_width JR.null][_to JR.null][_y JR.null])
      (let/ec jreturn
        (set! _id (vector-ref (JR.get-field f_ids this) _at))
        (set! _across (JR.idiv (JR.get-field f_stride this) (JR.get-field f_size this)))
        (set! _from (JR.i32 (* (JR.i32 (+ (JR.i32 (* (JR.idiv _id _across) (JR.get-field f_stride this))) (JR.irem _id _across))) (JR.get-field f_size this))))
        (set! _width (JR.i32 (* (JR.get-field f_columns this) (JR.get-field f_size this))))
        (set! _to (JR.i32 (* (JR.i32 (+ (JR.i32 (* (JR.idiv _at (JR.get-field f_columns this)) _width)) (JR.irem _at (JR.get-field f_columns this)))) (JR.get-field f_size this))))
        (begin
            (set! _y 0)
            (let/ec jbreak (let jloop () (when (< _y (JR.get-field f_size this))
                (let/ec jcontinue
            (if (< _id 0)
                (begin
                (Arrays.jm_fill_4 (JR.get-field f_picture this) (JR.i32 (+ _to (JR.i32 (* _y _width)))) (JR.i32 (+ (JR.i32 (+ _to (JR.i32 (* _y _width)))) (JR.get-field f_size this))) 0))
                (begin
                (JR.arraycopy (JR.get-field f_source this) (JR.i32 (+ _from (JR.i32 (* _y (JR.get-field f_stride this))))) (JR.get-field f_picture this) (JR.i32 (+ _to (JR.i32 (* _y _width)))) (JR.get-field f_size this)))))
                (set! _y (JR.i32 (+ _y 1))) (jloop))))))))
    (define/public (jm_rebuild_1 _map)
    (let ([_rectangles JR.null][_used JR.null][_id JR.null][_x JR.null][_y JR.null][_left JR.null][_top JR.null][_i JR.null][_r JR.null])
      (let/ec jreturn
        (JR.send (vector-ref (JR.get-field f_worldImage _map) 0) jm_setFrame_1 (JR.get-field f_picture this))
        (set! _rectangles (JR.newTypedArray #\I 0 (JR.i32 (* (JR.length (JR.get-field f_ids this)) 4))))
        (set! _used 0)
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.length (JR.get-field f_ids this)))
                (let/ec jcontinue
            (set! _id (vector-ref (JR.get-field f_ids this) _i))
            (when (or (< _id 0) (not (vector-ref (JR.get-field f_solid this) _id)))
                (begin
                (jcontinue (void))))
            (set! _x (JR.irem _i (JR.get-field f_columns this)))
            (set! _y (JR.idiv _i (JR.get-field f_columns this)))
            (set! _left (JR.idiv (JR.i32 (* _x (JR.get-field f_width (JR.get-field f_gdObject _map)))) (JR.get-field f_columns this)))
            (set! _top (JR.idiv (JR.i32 (* _y (JR.get-field f_height (JR.get-field f_gdObject _map)))) (JR.get-field f_rows this)))
            (vector-set! _rectangles (let ([jvalue _used]) (set! _used (JR.i32 (+ _used 1))) jvalue) _left)
            (vector-set! _rectangles (let ([jvalue _used]) (set! _used (JR.i32 (+ _used 1))) jvalue) _top)
            (vector-set! _rectangles (let ([jvalue _used]) (set! _used (JR.i32 (+ _used 1))) jvalue) (JR.i32 (- (JR.idiv (JR.i32 (* (JR.i32 (+ _x 1)) (JR.get-field f_width (JR.get-field f_gdObject _map)))) (JR.get-field f_columns this)) _left)))
            (vector-set! _rectangles (let ([jvalue _used]) (set! _used (JR.i32 (+ _used 1))) jvalue) (JR.i32 (- (JR.idiv (JR.i32 (* (JR.i32 (+ _y 1)) (JR.get-field f_height (JR.get-field f_gdObject _map)))) (JR.get-field f_rows this)) _top))))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (JR.set-field! f_bounds this (Arrays.jm_copyOf_2 _rectangles _used))
        (JR.set-field! f_tileSurfaces _map (Arrays.jm_copyOf_2 (JR.get-field f_bounds this) (JR.length (JR.get-field f_bounds this))))
        (begin
            (set! _r 0)
            (let/ec jbreak (let jloop () (when (< _r _used)
                (let/ec jcontinue
            (JR.update! (vector-ref (JR.get-field f_tileSurfaces _map) (JR.i32 (+ _r 2))) jold (JR.i32 (+ jold (vector-ref (JR.get-field f_tileSurfaces _map) _r))))
            (JR.update! (vector-ref (JR.get-field f_tileSurfaces _map) (JR.i32 (+ _r 3))) jold (JR.i32 (+ jold (vector-ref (JR.get-field f_tileSurfaces _map) (JR.i32 (+ _r 1)))))))
                (set! _r (JR.i32 (+ _r 4))) (jloop))))))))
    (define/public (jm_at_2 _map _cursor)
    (let ([_x JR.null][_y JR.null])
      (let/ec jreturn
        (set! _x (JR.i32 (- (JR.send (JR.get-field f_gdObject _cursor) jm_CenterX_0) (JR.send (JR.get-field f_gdObject _map) jm_X_0))))
        (set! _y (JR.i32 (- (JR.send (JR.get-field f_gdObject _cursor) jm_CenterY_0) (JR.send (JR.get-field f_gdObject _map) jm_Y_0))))
        (when (or (or (or (< _x 0) (< _y 0)) (>= _x (JR.get-field f_width (JR.get-field f_gdObject _map)))) (>= _y (JR.get-field f_height (JR.get-field f_gdObject _map))))
            (begin
            (jreturn (JR.i32 (- 1)))))
        (jreturn (JR.i32 (+ (JR.i32 (* (JR.idiv (JR.i32 (* _y (JR.get-field f_rows this))) (JR.get-field f_height (JR.get-field f_gdObject _map))) (JR.get-field f_columns this))) (JR.idiv (JR.i32 (* _x (JR.get-field f_columns this))) (JR.get-field f_width (JR.get-field f_gdObject _map)))))))))
    (define/public (jm_id_1 _cell)
    (let ()
      (let/ec jreturn
        (jreturn (if (or (< _cell 0) (>= _cell (JR.length (JR.get-field f_ids this)))) (JR.i32 (- 1)) (vector-ref (JR.get-field f_ids this) _cell))))))
    (define/public (jm_set_3 _map _cell _value)
    (let ()
      (let/ec jreturn
        (when (or (or (or (or (< _cell 0) (>= _cell (JR.length (JR.get-field f_ids this)))) (< _value (JR.i32 (- 1)))) (>= _value (JR.length (JR.get-field f_solid this)))) (= (vector-ref (JR.get-field f_ids this) _cell) _value))
            (begin
            (jreturn (void))))
        (vector-set! (JR.get-field f_ids this) _cell _value)
        (JR.send this jm_copyCell_1 _cell)
        (JR.send this jm_rebuild_1 _map))))
    (define/public (jm_snap_3 _map _cursor _cell)
    (let ([_x JR.null][_y JR.null])
      (let/ec jreturn
        (when (< _cell 0)
            (begin
            (jreturn (void))))
        (set! _x (JR.i32 (+ (JR.send (JR.get-field f_gdObject _map) jm_X_0) (JR.idiv (JR.i32 (* (JR.i32 (+ (JR.i32 (* 2 (JR.irem _cell (JR.get-field f_columns this)))) 1)) (JR.get-field f_width (JR.get-field f_gdObject _map)))) (JR.i32 (* 2 (JR.get-field f_columns this)))))))
        (set! _y (JR.i32 (+ (JR.send (JR.get-field f_gdObject _map) jm_Y_0) (JR.idiv (JR.i32 (* (JR.i32 (+ (JR.i32 (* 2 (JR.idiv _cell (JR.get-field f_columns this)))) 1)) (JR.get-field f_height (JR.get-field f_gdObject _map)))) (JR.i32 (* 2 (JR.get-field f_rows this)))))))
        (JR.send _cursor jm_setPosition_3 (JR.i32 (- _x (JR.idiv (JR.get-field f_width (JR.get-field f_gdObject _cursor)) 2))) (JR.i32 (- _y (JR.idiv (JR.get-field f_height (JR.get-field f_gdObject _cursor)) 2))) (JR.send _cursor jm_getZP_0))
        (JR.send _cursor jm_updateGDObject_1 0))))))
(define (GDMutableGrid.jclassValue) GDMutableGrid%)
(JR.registerType "GDMutableGrid" GDMutableGrid%)

(define GDMutableGrid.jcell_EMPTY 'jnone)
(define (GDMutableGrid.jstatic_EMPTY)
  (when (eq? GDMutableGrid.jcell_EMPTY 'jnone) (set! GDMutableGrid.jcell_EMPTY (GDMutableGrid.jnew_0)))
  GDMutableGrid.jcell_EMPTY)
(define (GDMutableGrid.jsetstatic_EMPTY value) (set! GDMutableGrid.jcell_EMPTY value))

(define (GDMutableGrid.jinit_0 this)
    
    
    
    
    (set-field! f_ids this (JR.newTypedArray #\I 0 0))
    (set-field! f_source this (JR.newTypedArray #\I 0 0))
    (set-field! f_picture this (JR.newTypedArray #\I 0 0))
    (set-field! f_solid this (JR.newTypedArray #\Z #f 0))
    (set-field! f_bounds this (JR.newTypedArray #\I 0 0))
    (let ()
      (let/ec jreturn (void))))
(define (GDMutableGrid.jnew_0)
  (define this (new GDMutableGrid% [jclass "GDMutableGrid"]))
  (GDMutableGrid.jinit_0 this)
  this)

(define (GDMutableGrid.jinit_7 this _map _resource _columns _rows _size _cells _collision)
    
    
    
    
    (set-field! f_ids this (JR.newTypedArray #\I 0 0))
    (set-field! f_source this (JR.newTypedArray #\I 0 0))
    (set-field! f_picture this (JR.newTypedArray #\I 0 0))
    (set-field! f_solid this (JR.newTypedArray #\Z #f 0))
    (set-field! f_bounds this (JR.newTypedArray #\I 0 0))
    (let ([_image JR.null][_token JR.null][_tokens JR.null][_i JR.null])
      (let/ec jreturn
        (JR.set-field! f_columns this _columns)
        (JR.set-field! f_rows this _rows)
        (JR.set-field! f_size this _size)
        (set! _image (GDWorldImage.jm_load_1 _resource))
        (JR.set-field! f_stride this (JR.send _image jm_getWidth_0))
        (JR.set-field! f_source this (JR.newTypedArray #\I 0 (JR.i32 (* (JR.get-field f_stride this) (JR.send _image jm_getHeight_0)))))
        (JR.send _image jm_getRGB_7 (JR.get-field f_source this) 0 (JR.get-field f_stride this) 0 0 (JR.get-field f_stride this) (JR.send _image jm_getHeight_0))
        (JR.set-field! f_solid this (JR.newTypedArray #\Z #f (JR.i32 (* (JR.idiv (JR.get-field f_stride this) _size) (JR.idiv (JR.send _image jm_getHeight_0) _size)))))
        (let/ec jbreak (JR.forEach (JR.split _collision ",") (lambda (_token)
                (let/ec jcontinue
            (when (not (= (string-length (JR.trim _token)) 0))
                (begin
                (vector-set! (JR.get-field f_solid this) (Integer.jm_parseInt_1 (JR.trim _token)) #t)))))))
        (JR.set-field! f_picture this (JR.newTypedArray #\I 0 (JR.i32 (* (JR.i32 (* (JR.i32 (* _columns _rows)) _size)) _size))))
        (set! _tokens (JR.split _cells ","))
        (when (not (= (JR.length _tokens) (JR.i32 (* _columns _rows))))
            (begin
            (raise (JR.newException "IllegalArgumentException" "Bad grid length"))))
        (JR.set-field! f_ids this (JR.newTypedArray #\I 0 (JR.length _tokens)))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.length (JR.get-field f_ids this)))
                (let/ec jcontinue
            (vector-set! (JR.get-field f_ids this) _i (Integer.jm_parseInt_1 (vector-ref _tokens _i)))
            (JR.send this jm_copyCell_1 _i))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (JR.send this jm_rebuild_1 _map))))
(define (GDMutableGrid.jnew_7 _map _resource _columns _rows _size _cells _collision)
  (define this (new GDMutableGrid% [jclass "GDMutableGrid"]))
  (GDMutableGrid.jinit_7 this _map _resource _columns _rows _size _cells _collision)
  this)



