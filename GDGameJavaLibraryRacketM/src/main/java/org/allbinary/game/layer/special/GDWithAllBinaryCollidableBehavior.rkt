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
;; package org.allbinary.game.layer.special

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/game/collision/CollidableBaseBehavior.rkt")
(lazy-require ["../../../../../org/allbinary/logic/communication/log/ForcedLogUtil.rkt" (ForcedLogUtil.jm_log_2)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["./TempGameLayerUtil.rkt" (TempGameLayerUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/game/collision/CollidableBaseBehavior.rkt"))

(define GDWithAllBinaryCollidableBehavior%
  (class CollidableBaseBehavior%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.special.GDWithAllBinaryCollidableBehavior")
    (field [f_conditionWIthGroupActions JR.null])
    (field [f_IS_COLLISION JR.null])
    (define/override (jm_isCollision_2 _ownerLayer _collisionLayer)
    (let ([_gdWithAllBinaryCollidableBehavior JR.null])
      (let/ec jreturn
        (set! _gdWithAllBinaryCollidableBehavior (JR.send _collisionLayer jm_getCollidableInferface_0))
        (if (> (JR.send (JR.get-field f_groupWithActionsList (JR.get-field f_conditionWIthGroupActions _gdWithAllBinaryCollidableBehavior)) jm_size_0) 0)
            (begin
            (when (not (eq? (vector-ref (JR.send _ownerLayer jm_getGroupInterface_0) 0) (vector-ref (JR.send _collisionLayer jm_getGroupInterface_0) 0)))
                (begin
                (when (not (eq? _ownerLayer _collisionLayer))
                    (begin
                    (jreturn (super jm_isCollision_2 _ownerLayer _collisionLayer)))))))
            (begin
            (void)))
        (jreturn #f))))
    (define/override (jm_collide_2 _ownerLayer _collisionLayer)
    (let ([_groupInterfaceArray JR.null][_size JR.null][_indexOfGroup JR.null][_node JR.null][_tempGameLayerUtil JR.null][_index JR.null])
      (let/ec jreturn
        (when (JR.send _collisionLayer jm_isDestroyed_0)
            (begin
            (jreturn (void))))
        (when (JR.send _ownerLayer jm_isDestroyed_0)
            (begin
            (jreturn (void))))
        (if (> (JR.send (JR.get-field f_groupWithActionsList (JR.get-field f_conditionWIthGroupActions this)) jm_size_0) 0)
            (begin
            (set! _groupInterfaceArray (JR.send _collisionLayer jm_getGroupInterface_0))
            (set! _size (JR.length _groupInterfaceArray))
            (set! _indexOfGroup 0)
            (set! _node JR.null)
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _indexOfGroup (JR.send (JR.get-field f_groupWithActionsList (JR.get-field f_conditionWIthGroupActions this)) jm_indexOf_1 (vector-ref _groupInterfaceArray _index)))
                (when (>= _indexOfGroup 0)
                    (begin
                    (set! _node (JR.send (JR.get-field f_actionForGroupsList (JR.get-field f_conditionWIthGroupActions this)) jm_get_1 _indexOfGroup))
                    (set! _tempGameLayerUtil (TempGameLayerUtil.jm_getInstance_0))
                    (JR.send _tempGameLayerUtil jm_clear_0)
                    (vector-set! (JR.get-field f_gameLayerArray _tempGameLayerUtil) 0 _ownerLayer)
                    (vector-set! (JR.get-field f_gameLayerArray _tempGameLayerUtil) 1 _collisionLayer)
                    (JR.send _tempGameLayerUtil jm_clear2_0))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop))))))
            (begin
            (void))))))
    (define/override (jm_isCollisionInterface_2 _ownerLayer _collidableInterfaceCompositeInterface)
    (let ()
      (let/ec jreturn
        (ForcedLogUtil.jm_log_2 "No Longer Used" this)
        (jreturn #f))))
    (define/override (jm_collideInterface_2 _ownerLayer _collidableInterfaceCompositeInterface)
    (let ()
      (let/ec jreturn
        (ForcedLogUtil.jm_log_2 "No Longer Used" this))))
    (define/public (jm_toString_3 _ownerLayer _collisionLayer _stringBuilder)
    (let ([_stringUtil JR.null][_size JR.null][_index JR.null])
      (let/ec jreturn
        (set! _stringUtil (StringUtil.jm_getInstance_0))
        (set! _size (JR.length (JR.send _ownerLayer jm_getGroupInterface_0)))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (JR.send _stringBuilder jm_append_1 (JR.send _stringUtil jm_toString_1 (vector-ref (JR.send _ownerLayer jm_getGroupInterface_0) _index))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send _stringBuilder jm_append_1 " != ")
        (set! _size (JR.length (JR.send _collisionLayer jm_getGroupInterface_0)))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (JR.send _stringBuilder jm_append_1 (JR.send _stringUtil jm_toString_1 (vector-ref (JR.send _collisionLayer jm_getGroupInterface_0) _index))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn (JR.send _stringBuilder jm_toString_0)))))))
(define (GDWithAllBinaryCollidableBehavior.jclassValue) GDWithAllBinaryCollidableBehavior%)
(JR.registerType "GDWithAllBinaryCollidableBehavior" GDWithAllBinaryCollidableBehavior%)

(JR.registerClass! GDWithAllBinaryCollidableBehavior% CollidableBaseBehavior% #f)

(define (GDWithAllBinaryCollidableBehavior.jinit_2 this _collidableBehavior _collidable)
  (CollidableBaseBehavior.jinit_1 this _collidable)
    
    (set-field! f_IS_COLLISION this "isCollision")
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_conditionWIthGroupActions this _collidableBehavior))))
(define (GDWithAllBinaryCollidableBehavior.jnew_2 _collidableBehavior _collidable)
  (JR.clinitChain CollidableBaseBehavior%)
  (define this (new GDWithAllBinaryCollidableBehavior% [jclass "GDWithAllBinaryCollidableBehavior"]))
  (GDWithAllBinaryCollidableBehavior.jinit_2 this _collidableBehavior _collidable)
  this)



