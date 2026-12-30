#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.init

(require racket/class (only-in racket/class [this janonThis]) racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/game/layout/GDPointer.rkt"
  "../../../../java/lang/Runnable.rkt")
(lazy-require ["../../../../org/eclipse/swt/SWT.rkt" (SWT.jstatic_MouseDown SWT.jstatic_Dispose)])
(lazy-require ["../../../../org/eclipse/swt/graphics/Cursor.rkt" (Cursor.jnew_4 Cursor.jclassValue)])
(lazy-require ["../../../../org/eclipse/swt/graphics/ImageData.rkt" (ImageData.jnew_4)])
(lazy-require ["../../../../org/eclipse/swt/graphics/PaletteData.rkt" (PaletteData.jnew_3)])
(lazy-require ["../../../../org/eclipse/swt/widgets/Display.rkt" (Display.jm_getDefault_0)])
(lazy-require ["../../../../org/eclipse/swt/widgets/Listener.rkt" (Listener.jnew_0 Listener.jclassValue)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/game/layout/GDPointer.rkt"))

(define GDSwtPointer%
  (class GDPointer%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.init.GDSwtPointer")
    (field [f_tracking #f])
    (define/override (jm_watchButtons_0)
    (let ([_display JR.null])
      (let/ec jreturn
        (set! _display (Display.jm_getDefault_0))
        (when (JR.send _display jm_isDisposed_0)
            (begin
            (jreturn (void))))
        (JR.send _display jm_asyncExec_1 (let* (
      [janon_m1 (lambda (janonSelf)
    (let ()
      (let/ec jreturn
                (when (or (get-field f_tracking this) (send _display jm_isDisposed_0))
                    (begin
                    (jreturn (void))))
                (set-field! f_tracking this #t)
                (send _display jm_addFilter_2 (SWT.jstatic_MouseDown) (let* (
      [janon_m1 (lambda (janonSelf _event)
    (let ()
      (let/ec jreturn
                        (send this jm_recordButton_1 (get-field f_button _event)))))]
      [janon (new (class (Listener.jclassValue) (super-new)
        (define/override (jm_handleEvent_1 _event) (janon_m1 janonThis _event))) [jclass "Listener"])])
    janon)))))]
      [janon (new (class Runnable% (super-new)
        (define/public (jm_run_0) (janon_m1 janonThis))) [jclass "Runnable"])])
    janon)))))
    (define/override (jm_updateCursor_1 _show)
    (let ([_display JR.null][_key JR.null][_image JR.null][_hidden JR.null][_shell JR.null])
      (let/ec jreturn
        (set! _display (Display.jm_getDefault_0))
        (when (JR.send _display jm_isDisposed_0)
            (begin
            (jreturn (void))))
        (JR.send _display jm_asyncExec_1 (let* (
      [janon_m1 (lambda (janonSelf)
    (let ([_key JR.null][_image JR.null][_hidden JR.null][_shell JR.null])
      (let/ec jreturn
                (let/ec jbreak (JR.forEach (send _display jm_getShells_0) (lambda (_shell)
                        (let/ec jcontinue
                    (when (or (send _shell jm_isDisposed_0) (not (JR.null? (send _shell jm_getParent_0))))
                        (begin
                        (jcontinue (void))))
                    (set! _key "org.allbinary.game.init.GDSwtPointer")
                    (if _show
                        (begin
                        (when (is-a? (send _shell jm_getData_1 _key) (Cursor.jclassValue))
                            (begin
                            (send _shell jm_setCursor_1 (send _shell jm_getData_1 (JR.concat _key ".original"))))))
                        (begin
                        (when (not (is-a? (send _shell jm_getData_1 _key) (Cursor.jclassValue)))
                            (begin
                            (set! _image (ImageData.jnew_4 16 16 24 (PaletteData.jnew_3 #xff0000 #xff00 #xff)))
                            (set-field! f_alphaData _image (JR.newTypedArray #\B 0 256))
                            (set! _hidden (Cursor.jnew_4 _display _image 0 0))
                            (send _shell jm_setData_2 _key _hidden)
                            (send _shell jm_addListener_2 (SWT.jstatic_Dispose) (let* (
      [janon_m1 (lambda (janonSelf _event)
    (let ()
      (let/ec jreturn
                                    (send _hidden jm_dispose_0))))]
      [janon (new (class (Listener.jclassValue) (super-new)
        (define/override (jm_handleEvent_1 _event) (janon_m1 janonThis _event))) [jclass "Listener"])])
    janon))))
                        (when (not (eq? (send _shell jm_getCursor_0) (send _shell jm_getData_1 _key)))
                            (begin
                            (send _shell jm_setData_2 (JR.concat _key ".original") (send _shell jm_getCursor_0))
                            (send _shell jm_setCursor_1 (send _shell jm_getData_1 _key)))))))))))))]
      [janon (new (class Runnable% (super-new)
        (define/public (jm_run_0) (janon_m1 janonThis))) [jclass "Runnable"])])
    janon)))))))
(define (GDSwtPointer.jclassValue) GDSwtPointer%)
(JR.registerType "GDSwtPointer" GDSwtPointer%)

(JR.registerClass! GDSwtPointer% GDPointer% #f)

(define (GDSwtPointer.jinit_0 this)
  (GDPointer.jinit_0 this)
    
  (void))
(define (GDSwtPointer.jnew_0)
  (JR.clinitChain GDPointer%)
  (define this (new GDSwtPointer% [jclass "GDSwtPointer"]))
  (GDSwtPointer.jinit_0 this)
  this)



