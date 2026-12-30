#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2022 AllBinary 
;;  
;; By agreeing to this license you and any business entity you represent are 
;; legally bound to the AllBinary Open License Version 1 legal agreement. 
;;  
;; You may obtain the AllBinary Open License Version 1 legal agreement from 
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;;  
;; Created By: Travis Berthelot 
;;   
;; Generated Code Do Not Modify
;; package org.allbinary.media.audio.music

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/media/audio/music/MusicManager.rkt" (MusicManager.jnew_2)])
(provide (all-defined-out))

(define MusicManagerFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.audio.music.MusicManagerFactory")))
(define (MusicManagerFactory.jclassValue) MusicManagerFactory%)
(JR.registerType "MusicManagerFactory" MusicManagerFactory%)

(define (MusicManagerFactory.jinit_0 this)
  (void))
(define (MusicManagerFactory.jnew_0)
  (define this (new MusicManagerFactory% [jclass "MusicManagerFactory"]))
  (MusicManagerFactory.jinit_0 this)
  this)

(define (MusicManagerFactory.jm_createMusicManager_1 _list)
    (let ()
      (let/ec jreturn
        (jreturn (MusicManager.jnew_2 "org.allbinary.media.audio.music.MusicService" _list)))))



