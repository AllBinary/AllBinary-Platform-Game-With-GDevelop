#lang racket/base
;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/gdevelop/extensions/builtin/sprite/GDParticleSystemParticleEmitterObject.rkt" (GDParticleSystemParticleEmitterObject.jnew_2)])
(lazy-require ["../../../../org/allbinary/gdevelop/extensions/builtin/sprite/GDSpriteObject.rkt" (GDSpriteObject.jnew_2)])
(lazy-require ["../../../../org/allbinary/gdevelop/extensions/builtin/sprite/GDTileMapObject.rkt" (GDTileMapObject.jnew_2)])
(lazy-require ["./GDProjectStrings.rkt" (GDProjectStrings.jm_getInstance_0)])
(lazy-require ["./GDObject.rkt" (GDObject.jnew_2)])
(provide (all-defined-out))

(define GDObjectFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.json.GDObjectFactory")
    (field [f_SPRITE JR.null])
    (field [f_TILE_MAP JR.null])
    (field [f_PARTICLE_SYSTEM_PARTICLE_EMITTER JR.null])
    (define/public (jm_create_1 _jsonObject)
    (let ([_gdProjectStrings JR.null][_type JR.null])
      (let/ec jreturn
        (set! _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
        (set! _type (JR.send _jsonObject jm_getString_1 (JR.get-field f_TYPE _gdProjectStrings)))
        (if (eq? (JR.compareTo _type (JR.get-field f_SPRITE this)) 0)
            (begin
            (jreturn (GDSpriteObject.jnew_2 (JR.get-field f_SPRITE this) _jsonObject)))
            (if (eq? (JR.compareTo _type (JR.get-field f_PARTICLE_SYSTEM_PARTICLE_EMITTER this)) 0)
            (begin
            (jreturn (GDParticleSystemParticleEmitterObject.jnew_2 (JR.get-field f_PARTICLE_SYSTEM_PARTICLE_EMITTER this) _jsonObject)))
            (if (eq? (JR.compareTo _type (JR.get-field f_TILE_MAP this)) 0)
            (begin
            (jreturn (GDTileMapObject.jnew_2 (JR.get-field f_TILE_MAP this) _jsonObject)))
            (begin
            (jreturn (GDObject.jnew_2 _type _jsonObject)))))))))))
(define (GDObjectFactory.jclassValue) GDObjectFactory%)
(JR.registerType "GDObjectFactory" GDObjectFactory%)

(define GDObjectFactory.jcell_instance 'jnone)
(define (GDObjectFactory.jstatic_instance)
  (when (eq? GDObjectFactory.jcell_instance 'jnone) (set! GDObjectFactory.jcell_instance (GDObjectFactory.jnew_0)))
  GDObjectFactory.jcell_instance)
(define (GDObjectFactory.jsetstatic_instance value) (set! GDObjectFactory.jcell_instance value))

(define (GDObjectFactory.jinit_0 this)
    (set-field! f_SPRITE this "Sprite")
    (set-field! f_TILE_MAP this "TileMap::TileMap")
    (set-field! f_PARTICLE_SYSTEM_PARTICLE_EMITTER this "ParticleSystem::ParticleEmitter")
  (void))
(define (GDObjectFactory.jnew_0)
  (define this (new GDObjectFactory% [jclass "GDObjectFactory"]))
  (GDObjectFactory.jinit_0 this)
  this)

(define (GDObjectFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (GDObjectFactory.jstatic_instance)))))



