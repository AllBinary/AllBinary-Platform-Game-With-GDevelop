#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.media.audio.music

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./BaseMusicService.rkt")
(provide (all-defined-out))
(provide (all-from-out "./BaseMusicService.rkt"))

(define MusicService%
  (class BaseMusicService%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.audio.music.MusicService")))
(define (MusicService.jclassValue) MusicService%)
(JR.registerType "MusicService" MusicService%)

(JR.registerClass! MusicService% BaseMusicService% #f)

(define (MusicService.jinit_0 this)
  (BaseMusicService.jinit_0 this)
  (void))
(define (MusicService.jnew_0)
  (JR.clinitChain BaseMusicService%)
  (define this (new MusicService% [jclass "MusicService"]))
  (MusicService.jinit_0 this)
  this)



