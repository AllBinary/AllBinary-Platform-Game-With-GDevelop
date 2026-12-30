#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.layout

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/io/File.rkt"
  "../../../../java/lang/System.rkt")
(provide (all-defined-out))

; Capture the game's published frame through the current rendering backend. 
(define GDScreenshot%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layout.GDScreenshot")
    (define/public (jm_desktopPath_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (File.jnew_2 (System.jm_getProperty_1 "user.home") "Desktop") jm_getPath_0)))))
    (define/public (jm_save_1 _filename)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "UnsupportedOperationException" "No screenshot backend installed")))))))
(define (GDScreenshot.jclassValue) GDScreenshot%)
(JR.registerType "GDScreenshot" GDScreenshot%)

(define GDScreenshot.jcell_backend 'jnone)
(define (GDScreenshot.jstatic_backend)
  (when (eq? GDScreenshot.jcell_backend 'jnone) (set! GDScreenshot.jcell_backend (GDScreenshot.jnew_0)))
  GDScreenshot.jcell_backend)
(define (GDScreenshot.jsetstatic_backend value) (set! GDScreenshot.jcell_backend value))

(define (GDScreenshot.jinit_0 this)
  (void))
(define (GDScreenshot.jnew_0)
  (define this (new GDScreenshot% [jclass "GDScreenshot"]))
  (GDScreenshot.jinit_0 this)
  this)

(define (GDScreenshot.jm_install_1 _service)
    (let ()
      (let/ec jreturn
        (set! GDScreenshot.jcell_backend _service))))

(define (GDScreenshot.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (GDScreenshot.jstatic_backend)))))



