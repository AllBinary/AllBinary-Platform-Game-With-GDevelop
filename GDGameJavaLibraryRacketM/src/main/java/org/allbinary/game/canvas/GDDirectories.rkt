#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/logic/io/file/FileSystem.rkt" (FileSystem.jm_DesktopPath_0)])
(provide (all-defined-out))

; Host capability for the synchronous, single-directory GDevelop action. 
(define GDDirectories%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDDirectories")
    (define/public (jm_desktopPath_0)
    (let ()
      (let/ec jreturn
        (jreturn (FileSystem.jm_DesktopPath_0)))))
    (define/public (jm_documentsPath_0)
    (let ()
      (let/ec jreturn
        (jreturn ""))))
    (define/public (jm_makeDirectory_1 _path)
    (let ()
      (let/ec jreturn
        (jreturn #f))))))
(define (GDDirectories.jclassValue) GDDirectories%)
(JR.registerType "GDDirectories" GDDirectories%)

(define GDDirectories.jcell_OK 'jnone)
(define (GDDirectories.jstatic_OK)
  (when (eq? GDDirectories.jcell_OK 'jnone) (set! GDDirectories.jcell_OK "ok"))
  GDDirectories.jcell_OK)
(define (GDDirectories.jsetstatic_OK value) (set! GDDirectories.jcell_OK value))

(define GDDirectories.jcell_ERROR 'jnone)
(define (GDDirectories.jstatic_ERROR)
  (when (eq? GDDirectories.jcell_ERROR 'jnone) (set! GDDirectories.jcell_ERROR "error"))
  GDDirectories.jcell_ERROR)
(define (GDDirectories.jsetstatic_ERROR value) (set! GDDirectories.jcell_ERROR value))

(define GDDirectories.jcell_service 'jnone)
(define (GDDirectories.jstatic_service)
  (when (eq? GDDirectories.jcell_service 'jnone) (set! GDDirectories.jcell_service (GDDirectories.jnew_0)))
  GDDirectories.jcell_service)
(define (GDDirectories.jsetstatic_service value) (set! GDDirectories.jcell_service value))

(define (GDDirectories.jinit_0 this)
  (void))
(define (GDDirectories.jnew_0)
  (define this (new GDDirectories% [jclass "GDDirectories"]))
  (GDDirectories.jinit_0 this)
  this)

(define (GDDirectories.jm_install_1 _service)
    (let ()
      (let/ec jreturn
        (set! GDDirectories.jcell_service _service))))

(define (GDDirectories.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (GDDirectories.jstatic_service)))))



