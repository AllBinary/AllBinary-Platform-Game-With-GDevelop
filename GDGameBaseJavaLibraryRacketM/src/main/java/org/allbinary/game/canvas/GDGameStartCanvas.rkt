#lang racket/base
;;
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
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
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/game/displayable/canvas/DemoCanvas.rkt")
(lazy-require ["../../../../org/allbinary/game/canvas/GDGameSoftwareInfo.rkt" (GDGameSoftwareInfo.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/canvas/GDGameMenuPaintable.rkt" (GDGameMenuPaintable.jnew_1)])
(lazy-require ["../../../../javax/microedition/lcdui/NullCommandListener.rkt" (NullCommandListener.jstatic_NULL_COMMAND_LISTENER)])
(lazy-require ["../../../../org/allbinary/game/init/GDGameStaticInitializerFactory.rkt" (GDGameStaticInitializerFactory.jnew_0)])
(lazy-require ["../../../../org/allbinary/game/layer/GDGameLayerManager.rkt" (GDGameLayerManager.jnew_3 GDGameLayerManager.jstatic_MAX_LEVEL)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/PreLogUtil.rkt" (PreLogUtil.jm_put_3)])
(lazy-require ["../../../../org/allbinary/game/GameInfo.rkt" (GameInfo.jnew_5)])
(lazy-require ["../../../../org/allbinary/game/GameMode.rkt" (GameMode.jstatic_SERVER)])
(lazy-require ["../../../../org/allbinary/game/GameTypeFactory.rkt" (GameTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/PlayerTypesFactory.rkt" (PlayerTypesFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/GameSpeed.rkt" (GameSpeed.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/AllBinaryGameLayerManager.rkt" (AllBinaryGameLayerManager.jm_getNullInstance_0)])
(lazy-require ["../../../../org/allbinary/game/paint/ColorFillPaintableFactory.rkt" (ColorFillPaintableFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/score/BasicHighScoresFactory.rkt" (BasicHighScoresFactory.jnew_2)])
(lazy-require ["../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/form/FormPaintable.rkt" (FormPaintable.jnew_1)])
(lazy-require ["../../../../org/allbinary/graphics/paint/NullInitUpdatePaintable.rkt" (NullInitUpdatePaintable.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/paint/NullPaintable.rkt" (NullPaintable.jm_getInstance_0)])
(lazy-require ["./GD0SpecialAnimation.rkt" (GD0SpecialAnimation.jm_getInstance_2 GD0SpecialAnimation.jm_getInstance_0)])
(lazy-require ["./GDGameGameCanvas.rkt" (GDGameGameCanvas.jnew_3)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/game/displayable/canvas/DemoCanvas.rkt"))

(define GDGameStartCanvas%
  (class DemoCanvas%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDGameStartCanvas")
    (field [f_WAIT 0])
    (define/override (jm_initPostPaint_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setBasicGameDemoPaintable_1 (GDGameMenuPaintable.jnew_1 (FormPaintable.jnew_1 (JR.send this jm_getMenuForm_0))))
        (JR.send this jm_setSpecialAnimationInterface_1 (GD0SpecialAnimation.jm_getInstance_0))
        (JR.send this jm_setDefaultPaintableInterface_1 (JR.send (ColorFillPaintableFactory.jm_getInstance_0) jm_getInstance_2 (JR.get-field f_RED (BasicColorFactory.jm_getInstance_0)) #f)))))
    (define/override (jm_getNextRandom_0)
    (let ()
      (let/ec jreturn
        (PreLogUtil.jm_put_3 "******************Demo Next Random Is Always 1" this "getNextRandom")
        (jreturn 1))))
    (define/override (jm_createGameLayerManager_1 _randomValue)
    (let ([_gameInfo JR.null][_basicColorFactory JR.null])
      (let/ec jreturn
        (set! _gameInfo (GameInfo.jnew_5 (JR.get-field f_BOT (GameTypeFactory.jm_getInstance_0)) (GameMode.jstatic_SERVER) (JR.get-field f_PLAYER_TYPE_ONE (PlayerTypesFactory.jm_getInstance_0)) (GDGameLayerManager.jstatic_MAX_LEVEL) _randomValue))
        (set! _basicColorFactory (BasicColorFactory.jm_getInstance_0))
        (jreturn (GDGameLayerManager.jnew_3 (JR.get-field f_NULL_COLOR _basicColorFactory) (JR.get-field f_NULL_COLOR _basicColorFactory) _gameInfo)))))
    (define/override (jm_createRunnable_1 _randomValue)
    (let ()
      (let/ec jreturn
        (jreturn (GDGameGameCanvas.jnew_3 (JR.get-field f_abeClientInformation this) (NullCommandListener.jstatic_NULL_COMMAND_LISTENER) (JR.send this jm_createGameLayerManager_1 (JR.send this jm_getNextRandom_0)))))))))
(define (GDGameStartCanvas.jclassValue) GDGameStartCanvas%)
(JR.registerType "GDGameStartCanvas" GDGameStartCanvas%)

(JR.registerClass! GDGameStartCanvas% DemoCanvas% #f)

(define (GDGameStartCanvas.jinit_2 this _abeClientInformation _commandListener)
  (DemoCanvas.jinit_7 this _abeClientInformation _commandListener (BasicHighScoresFactory.jnew_2 _abeClientInformation (GDGameSoftwareInfo.jm_getInstance_0)) (NullPaintable.jm_getInstance_0) (NullInitUpdatePaintable.jm_getInstance_0) (GDGameStaticInitializerFactory.jnew_0) #f)
    (set-field! f_WAIT this (arithmetic-shift (JR.i32 (* (JR.send (GameSpeed.jm_getInstance_0) jm_getDelay_0) 3)) (- (bitwise-and 1 31))))
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_setWait_1 (JR.get-field f_WAIT this))
        (GD0SpecialAnimation.jm_getInstance_2 this (AllBinaryGameLayerManager.jm_getNullInstance_0)))))
(define (GDGameStartCanvas.jnew_2 _abeClientInformation _commandListener)
  (JR.clinitChain DemoCanvas%)
  (define this (new GDGameStartCanvas% [jclass "GDGameStartCanvas"]))
  (GDGameStartCanvas.jinit_2 this _abeClientInformation _commandListener)
  this)



