#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

; The host decides whether and how to provide speech recognition. 
(define GDVoiceRecognition%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDVoiceRecognition")
    (field [f_status JR.null])
    (field [f_error JR.null])
    (field [f_result JR.null])
    (field [f_success #f])
    (field [f_failed #f])
    (define/public (jm_listen_1 _language)
    (let ()
      (let/ec jreturn
        (JR.send this jm_reject_1 "Speech recognition unavailable"))))
    (define/public (jm_begin_1 _message)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_success this #f)
        (JR.set-field! f_failed this #f)
        (JR.set-field! f_error this "")
        (JR.set-field! f_result this "")
        (JR.set-field! f_status this _message))))
    (define/public (jm_reject_1 _message)
    (let ()
      (let/ec jreturn
        (JR.send this jm_begin_1 _message)
        (JR.set-field! f_error this _message)
        (JR.set-field! f_failed this #t))))
    (define/public (jm_recognized_1 _text)
    (let ()
      (let/ec jreturn
        (JR.send this jm_begin_1 "Recognized")
        (JR.set-field! f_result this _text)
        (JR.set-field! f_success this #t))))
    (define/public (jm_success_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_success this)))))
    (define/public (jm_failed_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_failed this)))))
    (define/public (jm_status_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_status this)))))
    (define/public (jm_error_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_error this)))))
    (define/public (jm_result_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_result this)))))))
(define (GDVoiceRecognition.jclassValue) GDVoiceRecognition%)
(JR.registerType "GDVoiceRecognition" GDVoiceRecognition%)

(define (GDVoiceRecognition.jinit_0 this)
    (set-field! f_status this "")
    (set-field! f_error this "")
    (set-field! f_result this "")
    
    
  (void))
(define (GDVoiceRecognition.jnew_0)
  (define this (new GDVoiceRecognition% [jclass "GDVoiceRecognition"]))
  (GDVoiceRecognition.jinit_0 this)
  this)



