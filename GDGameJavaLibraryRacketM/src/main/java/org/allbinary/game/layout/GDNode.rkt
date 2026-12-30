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
;; package org.allbinary.game.layout

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/lang/Integer.rkt"
  "../../../../java/lang/Runnable.rkt")
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/thread/NullRunnable.rkt" (NullRunnable.jm_getInstance_0)])
(lazy-require ["./GDNodeStatsFactory.rkt" (GDNodeStatsFactory.jm_getInstance_0)])
(provide (all-defined-out))

(define GDNode%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layout.GDNode")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_nodeStatsFactory JR.null])
    (field [f_currentRunnable JR.null])
    (field [f_matchedForElse #f])
    (field [f_name 0])
    (define/public (jm_init_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_reset_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_currentRunnable this (NullRunnable.jm_getInstance_0)))))
    (define/public (jm_process_0)
    (let ()
      (let/ec jreturn
        (jreturn #t))))
    (define/public (jm_processExtensionParams_4 _objecArray _intArray _longArray _floatArray)
    (let ()
      (let/ec jreturn
        (jreturn #t))))
    (define/public (jm_processStats_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_nodeStatsFactory this) jm_push_2 2 (JR.get-field f_name this)))))
    (define/public (jm_processStatsE_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_nodeStatsFactory this) jm_push_2 3 (JR.get-field f_name this)))))
    (define/public (jm_processReleased_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_processReleasedStats_0)
        (jreturn #t))))
    (define/public (jm_processReleasedStats_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_nodeStatsFactory this) jm_push_2 4 (JR.get-field f_name this)))))
    (define/public (jm_processGameKey_1 _gameKeyEvent)
    (let ()
      (let/ec jreturn
        (jreturn #f))))
    (define/public (jm_processReleased_1 jp1)
      (cond
        [(and (JR.namedInstance? jp1 "GameKeyEvent"))
         ((lambda (_gameKeyEvent)
    (let ()
      (let/ec jreturn
        (jreturn #f)))) jp1)]
        [else
         ((lambda (_keyAsInteger)
    (let ()
      (let/ec jreturn
        (jreturn #f)))) jp1)]))
    (define/public (jm_processKeyAsInteger_1 _keyAsInteger)
    (let ()
      (let/ec jreturn
        (jreturn #f))))
    (define/public (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
        (jreturn #f))))
    (define/public (jm_processScrolling_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
        (jreturn #f))))
    (define/public (jm_processMotionStats_1 _motionGestureEvent)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_nodeStatsFactory this) jm_push_2 5 (JR.get-field f_name this)))))
    (define/public (jm_processIndex_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn #f))))
    (define/public (jm_processIndexStats_1 _index)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_nodeStatsFactory this) jm_push_2 6 (JR.get-field f_name this)))))
    (define/public (jm_processEnd_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_processIndexEnd_2 _index _createIndex)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_processEndStats_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_nodeStatsFactory this) jm_push_2 7 (JR.get-field f_name this)))))
    (define/public (jm_processCreate_0)
    (let ()
      (let/ec jreturn
        (when #t
            (begin
            (raise (JR.newException "RuntimeException"))))
        (jreturn #t))))
    (define/public (jm_processCreateWithGDObject_1 _gdObject)
    (let ()
      (let/ec jreturn
        (when #t
            (begin
            (raise (JR.newException "RuntimeException"))))
        (jreturn #t))))
    (define/public (jm_processCreateByName_3 _gdObject _createString _createIndex)
    (let ()
      (let/ec jreturn
        (when #t
            (begin
            (raise (JR.newException "RuntimeException"))))
        (jreturn #t))))
    (define/public (jm_processCreateGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
        (when #t
            (begin
            (raise (JR.newException "RuntimeException"))))
        (jreturn #t))))
    (define/public (jm_processCreateStats_1 _gdObject)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_nodeStatsFactory this) jm_push_2 10 (JR.get-field f_name this)))))
    (define/public (jm_processReleasedStats_1 _gdObject)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_nodeStatsFactory this) jm_push_2 11 (JR.get-field f_name this)))))
    (define/public (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
        (JR.send this jm_processGDStats_1 _gameLayerArray)
        (jreturn #f))))
    (define/public (jm_processGDStats_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_nodeStatsFactory this) jm_push_2 14 (JR.get-field f_name this)))))
    (define/public (jm_processGDGameLayer_3 _gameLayer _x _y)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_processGDObject_3 _gdObject _x _y)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_processSub_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_processMotionSub_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_processArraySub_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_processC_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getReturnValue_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))))
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_name this)))))))
(define (GDNode.jclassValue) GDNode%)
(JR.registerType "GDNode" GDNode%)

(define (GDNode.jinit_1 this _name)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_nodeStatsFactory this (GDNodeStatsFactory.jm_getInstance_0))
    (set-field! f_currentRunnable this (NullRunnable.jm_getInstance_0))
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_name this _name)
        (JR.send this jm_init_0))))
(define (GDNode.jnew_1 _name)
  (define this (new GDNode% [jclass "GDNode"]))
  (GDNode.jinit_1 this _name)
  this)



