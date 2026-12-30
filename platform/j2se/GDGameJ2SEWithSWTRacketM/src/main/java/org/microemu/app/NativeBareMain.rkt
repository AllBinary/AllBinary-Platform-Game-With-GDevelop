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
;; package org.microemu.app

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(lazy-require ["./BareMain.rkt" (BareMain.jm_main2_7)])
(provide (all-defined-out))

(define NativeBareMain%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.microemu.app.NativeBareMain")))
(define (NativeBareMain.jclassValue) NativeBareMain%)
(JR.registerType "NativeBareMain" NativeBareMain%)

(define (NativeBareMain.jinit_0 this)
  (void))
(define (NativeBareMain.jnew_0)
  (define this (new NativeBareMain% [jclass "NativeBareMain"]))
  (NativeBareMain.jinit_0 this)
  this)

(define (NativeBareMain.jm_main_1 _args)
    (let ()
      (let/ec jreturn
        (BareMain.jm_main2_7 _args "GDGameDesktopMIDlet" "/gd_icon.ico" 1280 720 #f #f))))



