#lang racket/base
;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.extensions.builtin.sprite

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/lang/Double.rkt")
(lazy-require ["../../../../../../org/allbinary/gdevelop/json/GDProjectStrings.rkt" (GDProjectStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(provide (all-defined-out))

(define GDContent%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.extensions.builtin.sprite.GDContent")
    (field [f_tilemapJsonFile JR.null])
    (field [f_tilesetJsonFile JR.null])
    (field [f_tilemapAtlasImage JR.null])
    (field [f_displayMode JR.null])
    (field [f_layerIndex 0])
    (field [f_levelIndex 0])
    (field [f_animationSpeedScale JR.null])
    (field [f_animationFps JR.null])
    (field [f_directionList JR.null])))
(define (GDContent.jclassValue) GDContent%)
(JR.registerType "GDContent" GDContent%)

(define (GDContent.jinit_1 this _jsonObject)
    
    
    
    
    
    
    
    
    (set-field! f_directionList this (BasicArrayListD.jnew_0))
    (let ([_projectStrings JR.null][_levelIndex JR.null])
      (let/ec jreturn
        (set! _projectStrings (GDProjectStrings.jm_getInstance_0))
        (JR.set-field! f_tilemapJsonFile this (JR.send _jsonObject jm_getString_1 (JR.get-field f_TILEMAP_JSON_FILE _projectStrings)))
        (JR.set-field! f_tilesetJsonFile this (JR.send _jsonObject jm_getString_1 (JR.get-field f_TILESET_JSON_FILE _projectStrings)))
        (JR.set-field! f_tilemapAtlasImage this (JR.send _jsonObject jm_getString_1 (JR.get-field f_TILEMAP_ATLAS_IMAGE _projectStrings)))
        (JR.set-field! f_displayMode this (JR.send _jsonObject jm_getString_1 (JR.get-field f_DISPLAY_MODE _projectStrings)))
        (JR.set-field! f_layerIndex this (JR.send _jsonObject jm_getInt_1 (JR.get-field f_LAYER_INDEX _projectStrings)))
        (set! _levelIndex 0)
        (when (JR.send _jsonObject jm_has_1 (JR.get-field f_LEVEL_INDEX _projectStrings))
            (begin
            (set! _levelIndex (JR.send _jsonObject jm_getInt_1 (JR.get-field f_LEVEL_INDEX _projectStrings)))))
        (JR.set-field! f_levelIndex this _levelIndex)
        (JR.set-field! f_animationSpeedScale this (JR.toDouble (JR.send _jsonObject jm_getDouble_1 (JR.get-field f_ANIMATION_SPEED_SCALE _projectStrings))))
        (JR.set-field! f_animationFps this (JR.toDouble (JR.send _jsonObject jm_getDouble_1 (JR.get-field f_ANIMATION_FPS _projectStrings)))))))
(define (GDContent.jnew_1 _jsonObject)
  (define this (new GDContent% [jclass "GDContent"]))
  (GDContent.jinit_1 this _jsonObject)
  this)



