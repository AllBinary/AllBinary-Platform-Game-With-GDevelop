#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.init

(require racket/class (only-in racket/class [this janonThis]) racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/nio/file/Files.rkt"
  "../../../../java/nio/file/Path.rkt"
  "../../../../java/nio/file/Paths.rkt"
  "../../../../org/allbinary/game/layout/GDScreenshot.rkt"
  "../../../../java/lang/Runnable.rkt")
(lazy-require ["../../../../org/eclipse/swt/SWT.rkt" (SWT.jstatic_IMAGE_PNG)])
(lazy-require ["../../../../org/eclipse/swt/graphics/ImageLoader.rkt" (ImageLoader.jnew_0)])
(lazy-require ["../../../../org/eclipse/swt/widgets/Display.rkt" (Display.jm_getDefault_0)])
(lazy-require ["../../../../org/microemu/device/DeviceFactory.rkt" (DeviceFactory.jm_getDevice_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/game/layout/GDScreenshot.rkt"))

(define GDSwtScreenshot%
  (class GDScreenshot%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.init.GDSwtScreenshot")
    (define/override (jm_save_1 _filename)
    (let ([_target JR.null][_display JR.null][_loader JR.null][_device JR.null][_frame JR.null])
      (let/ec jreturn
        (set! _target (JR.send (JR.send (Paths.jm_get_1 _filename) jm_toAbsolutePath_0) jm_normalize_0))
        (set! _display (Display.jm_getDefault_0))
        (set! _loader (ImageLoader.jnew_0))
        (JR.send _display jm_syncExec_1 (let* (
      [janon_m1 (lambda (janonSelf)
    (let ([_device JR.null][_frame JR.null])
      (let/ec jreturn
                (set! _device (send (DeviceFactory.jm_getDevice_0) jm_getDeviceDisplay_0))
                (set! _frame (send _device jm_getDisplayImage_0))
                (when (or (JR.null? _frame) (send (get-field f_image _frame) jm_isDisposed_0))
                    (begin
                    (raise (JR.newException "IllegalStateException" "No game frame available"))))
                (set-field! f_data _loader (vector (send (get-field f_image _frame) jm_getImageData_0))))))]
      [janon (new (class Runnable% (super-new)
        (define/public (jm_run_0) (janon_m1 janonThis))) [jclass "Runnable"])])
    janon))
        (Files.jm_createDirectories_1 (JR.send _target jm_getParent_0))
        (JR.send _loader jm_save_2 (JR.send _target jm_toString_0) (SWT.jstatic_IMAGE_PNG)))))))
(define (GDSwtScreenshot.jclassValue) GDSwtScreenshot%)
(JR.registerType "GDSwtScreenshot" GDSwtScreenshot%)

(JR.registerClass! GDSwtScreenshot% GDScreenshot% #f)

(define (GDSwtScreenshot.jinit_0 this)
  (GDScreenshot.jinit_0 this)
  (void))
(define (GDSwtScreenshot.jnew_0)
  (JR.clinitChain GDScreenshot%)
  (define this (new GDSwtScreenshot% [jclass "GDSwtScreenshot"]))
  (GDSwtScreenshot.jinit_0 this)
  this)



