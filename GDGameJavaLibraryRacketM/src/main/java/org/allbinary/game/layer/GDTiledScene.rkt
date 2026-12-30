#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/HashMap.rkt"
  "../../../../java/util/Arrays.rkt"
  "../../../../java/lang/Integer.rkt")
(lazy-require ["./GDWorldImage.rkt" (GDWorldImage.jm_load_1)])
(provide (all-defined-out))

; Projects the imported Tiled layers and per-cell animation sequences. 
(define GDTiledScene%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDTiledScene")
    (field [f_maps JR.null])
    (field [f_atlas JR.null])
    (field [f_frame JR.null])
    (field [f_stride 0])
    (field [f_width 0])
    (field [f_height 0])
    (field [f_fps 0.0])
    (field [f_elapsed 0.0])
    (field [f_lastIndex 0])
    (field [f_lastMode JR.null])
    (field [f_lastFile JR.null])
    (field [f_lastFrame 0])
    (field [f_tick 0])
    (field [f_file JR.null])
    (field [f_mode JR.null])
    (field [f_index 0])
    (field [f_speed 0.0])
    (define/public (jm_add_7 _file _texture _w _h _tileSize _animated _layers)
    (let ([_source JR.null])
      (let/ec jreturn
        (when (= (JR.length (JR.get-field f_atlas this)) 0)
            (begin
            (set! _source (GDWorldImage.jm_load_1 _texture))
            (JR.set-field! f_stride this (JR.send _source jm_getWidth_0))
            (JR.set-field! f_atlas this (JR.newTypedArray #\I 0 (JR.i32 (* (JR.get-field f_stride this) (JR.send _source jm_getHeight_0)))))
            (JR.send _source jm_getRGB_7 (JR.get-field f_atlas this) 0 (JR.get-field f_stride this) 0 0 (JR.get-field f_stride this) (JR.send _source jm_getHeight_0))
            (JR.set-field! f_width this _w)
            (JR.set-field! f_height this _h)
            (JR.set-field! f_frame this (JR.newTypedArray #\I 0 (JR.i32 (* _w _h))))))
        (when (or (not (= (JR.get-field f_width this) _w)) (not (= (JR.get-field f_height this) _h)))
            (begin
            (raise (JR.newException "IllegalArgumentException" (JR.concat "Inconsistent map size " _file)))))
        (JR.send (JR.get-field f_maps this) jm_put_2 _file (GDTiledScene_MapData.jnew_3 _tileSize _animated _layers)))))
    (define/public (jm_update_2 _image _milliseconds)
    (let ([_map JR.null][_frames JR.null][_layer JR.null][_size JR.null][_offset JR.null][_x JR.null][_y JR.null][_flags JR.null][_count JR.null][_sample JR.null][_u JR.null][_v JR.null][_iy JR.null][_ix JR.null][_pixel JR.null][_dx JR.null][_dy JR.null][_i JR.null])
      (let/ec jreturn
        (set! _map (JR.send (JR.get-field f_maps this) jm_get_1 (JR.get-field f_file this)))
        (when (JR.null? _map)
            (begin
            (raise (JR.newException "IllegalArgumentException" (JR.concat "Unknown Tiled map " (JR.get-field f_file this))))))
        (when (and (and (JR.get-field f_animated _map) (> (JR.get-field f_speed this) 0.0)) (> (JR.get-field f_fps this) 0.0))
            (begin
            (JR.update! (JR.get-field f_elapsed this) jold (+ jold (* (* (* (JR.toDouble _milliseconds) 0.001) (JR.get-field f_fps this)) (JR.get-field f_speed this))))
            (set! _frames (JR.castIntegral 'INT (JR.get-field f_elapsed this)))
            (JR.update! (JR.get-field f_tick this) jold (JR.i32 (+ jold _frames)))
            (JR.update! (JR.get-field f_elapsed this) jold (- jold (JR.toDouble _frames)))))
        (when (and (and (and (= (JR.get-field f_tick this) (JR.get-field f_lastFrame this)) (= (JR.get-field f_index this) (JR.get-field f_lastIndex this))) (equal? (JR.get-field f_mode this) (JR.get-field f_lastMode this))) (equal? (JR.get-field f_file this) (JR.get-field f_lastFile this)))
            (begin
            (jreturn (void))))
        (Arrays.jm_fill_2 (JR.get-field f_frame this) 0)
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.length (JR.get-field f_layers _map)))
                (let/ec jcontinue
            (set! _layer (vector-ref (JR.get-field f_layers _map) _i))
            (when (if (equal? "index" (JR.get-field f_mode this)) (not (= _i (JR.get-field f_index this))) (and (equal? "visible" (JR.get-field f_mode this)) (= (vector-ref _layer 0) 0)))
                (begin
                (jcontinue (void))))
            (set! _size (JR.get-field f_tileSize _map))
            (set! _offset 1)
            (let/ec jbreak (let jloop () (when (< _offset (JR.length _layer))
                    (let/ec jcontinue
                (set! _x (vector-ref _layer (let ([jvalue _offset]) (set! _offset (JR.i32 (+ _offset 1))) jvalue)))
                (set! _y (vector-ref _layer (let ([jvalue _offset]) (set! _offset (JR.i32 (+ _offset 1))) jvalue)))
                (set! _flags (vector-ref _layer (let ([jvalue _offset]) (set! _offset (JR.i32 (+ _offset 1))) jvalue)))
                (set! _count (vector-ref _layer (let ([jvalue _offset]) (set! _offset (JR.i32 (+ _offset 1))) jvalue)))
                (set! _sample (JR.i32 (+ _offset (JR.i32 (* (floorMod (JR.get-field f_tick this) _count) 2)))))
                (set! _u (vector-ref _layer _sample))
                (set! _v (vector-ref _layer (JR.i32 (+ _sample 1))))
                (set! _offset (JR.i32 (+ _offset (JR.i32 (* _count 2)))))
                (begin
                    (set! _dy 0)
                    (let/ec jbreak (let jloop () (when (< _dy _size)
                        (let/ec jcontinue
                    (when (or (< (JR.i32 (+ _y _dy)) 0) (>= (JR.i32 (+ _y _dy)) (JR.get-field f_height this)))
                        (begin
                        (jcontinue (void))))
                    (set! _iy (if (= (bitwise-and _flags 2) 0) _dy (JR.i32 (- (JR.i32 (- _size 1)) _dy))))
                    (begin
                        (set! _dx 0)
                        (let/ec jbreak (let jloop () (when (< _dx _size)
                            (let/ec jcontinue
                        (when (or (< (JR.i32 (+ _x _dx)) 0) (>= (JR.i32 (+ _x _dx)) (JR.get-field f_width this)))
                            (begin
                            (jcontinue (void))))
                        (set! _ix (if (= (bitwise-and _flags 4) 0) _dx (JR.i32 (- (JR.i32 (- _size 1)) _dx))))
                        (set! _pixel (if (= (bitwise-and _flags 1) 0) (vector-ref (JR.get-field f_atlas this) (JR.i32 (+ (JR.i32 (+ (JR.i32 (* (JR.i32 (+ _v _iy)) (JR.get-field f_stride this))) _u)) _ix))) (vector-ref (JR.get-field f_atlas this) (JR.i32 (+ (JR.i32 (+ (JR.i32 (* (JR.i32 (+ _v _ix)) (JR.get-field f_stride this))) _u)) _iy)))))
                        (when (not (= (JR.urshift _pixel 24) 0))
                            (begin
                            (vector-set! (JR.get-field f_frame this) (JR.i32 (+ (JR.i32 (+ (JR.i32 (* (JR.i32 (+ _y _dy)) (JR.get-field f_width this))) _x)) _dx)) _pixel))))
                            (set! _dx (JR.i32 (+ _dx 1))) (jloop))))))
                        (set! _dy (JR.i32 (+ _dy 1))) (jloop)))))) (jloop)))))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (JR.set-field! f_lastFrame this (JR.get-field f_tick this))
        (JR.set-field! f_lastIndex this (JR.get-field f_index this))
        (JR.set-field! f_lastMode this (JR.get-field f_mode this))
        (JR.set-field! f_lastFile this (JR.get-field f_file this))
        (JR.send _image jm_setFrame_1 (JR.get-field f_frame this)))))))
(define (GDTiledScene.jclassValue) GDTiledScene%)
(JR.registerType "GDTiledScene" GDTiledScene%)

(define GDTiledScene.jcell_EMPTY 'jnone)
(define (GDTiledScene.jstatic_EMPTY)
  (when (eq? GDTiledScene.jcell_EMPTY 'jnone) (set! GDTiledScene.jcell_EMPTY (GDTiledScene.jnew_0)))
  GDTiledScene.jcell_EMPTY)
(define (GDTiledScene.jsetstatic_EMPTY value) (set! GDTiledScene.jcell_EMPTY value))

(define (GDTiledScene.jinit_0 this)
    (set-field! f_maps this (HashMap.jnew_0))
    (set-field! f_atlas this (JR.newTypedArray #\I 0 0))
    (set-field! f_frame this (JR.newTypedArray #\I 0 0))
    
    
    
    
    
    (set-field! f_lastIndex this (JR.i32 (- 1)))
    (set-field! f_lastMode this "")
    (set-field! f_lastFile this "")
    (set-field! f_lastFrame this (JR.i32 (- 1)))
    
    (set-field! f_file this "")
    (set-field! f_mode this "")
    
    
    (let ()
      (let/ec jreturn (void))))
(define (GDTiledScene.jnew_0)
  (define this (new GDTiledScene% [jclass "GDTiledScene"]))
  (GDTiledScene.jinit_0 this)
  this)

(define (GDTiledScene.jinit_5 this _file _mode _index _fps _speed)
    (set-field! f_maps this (HashMap.jnew_0))
    (set-field! f_atlas this (JR.newTypedArray #\I 0 0))
    (set-field! f_frame this (JR.newTypedArray #\I 0 0))
    
    
    
    
    
    (set-field! f_lastIndex this (JR.i32 (- 1)))
    (set-field! f_lastMode this "")
    (set-field! f_lastFile this "")
    (set-field! f_lastFrame this (JR.i32 (- 1)))
    
    (set-field! f_file this "")
    (set-field! f_mode this "")
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_file this _file)
        (JR.set-field! f_mode this _mode)
        (JR.set-field! f_index this _index)
        (JR.set-field! f_fps this _fps)
        (JR.set-field! f_speed this _speed))))
(define (GDTiledScene.jnew_5 _file _mode _index _fps _speed)
  (define this (new GDTiledScene% [jclass "GDTiledScene"]))
  (GDTiledScene.jinit_5 this _file _mode _index _fps _speed)
  this)

(define GDTiledScene_MapData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDTiledScene_MapData")
    (field [f_layers JR.null])
    (field [f_animated #f])
    (field [f_tileSize 0])))
(define (GDTiledScene_MapData.jclassValue) GDTiledScene_MapData%)
(JR.registerType "GDTiledScene_MapData" GDTiledScene_MapData%)

(define (GDTiledScene_MapData.jinit_3 this _tileSize _animated _layers)
        
        
        
    (let ([_tokens JR.null][_k JR.null][_i JR.null])
      (let/ec jreturn
            (JR.set-field! f_tileSize this _tileSize)
            (JR.set-field! f_animated this _animated)
            (JR.set-field! f_layers this (JR.newArray JR.null (JR.length _layers)))
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (< _i (JR.length _layers))
                    (let/ec jcontinue
                (set! _tokens (JR.send (vector-ref _layers _i) jm_split_1 ","))
                (vector-set! (JR.get-field f_layers this) _i (JR.newTypedArray #\I 0 (JR.length _tokens)))
                (begin
                    (set! _k 0)
                    (let/ec jbreak (let jloop () (when (< _k (JR.length _tokens))
                        (let/ec jcontinue
                    (vector-set! (vector-ref (JR.get-field f_layers this) _i) _k (Integer.jm_parseInt_1 (vector-ref _tokens _k))))
                        (set! _k (JR.i32 (+ _k 1))) (jloop))))))
                    (set! _i (JR.i32 (+ _i 1))) (jloop))))))))
(define (GDTiledScene_MapData.jnew_3 _tileSize _animated _layers)
  (define this (new GDTiledScene_MapData% [jclass "GDTiledScene_MapData"]))
  (GDTiledScene_MapData.jinit_3 this _tileSize _animated _layers)
  this)




