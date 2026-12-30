<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="roots" select="$scene | /game/externalLayouts[associatedLayout = $scene/name] | /game/externalEvents[associatedLayout = $scene/name]"/>
<xsl:variable name="events" select="$roots//events"/>
<xsl:variable name="actions" select="$events/actions"/>
<xsl:variable name="conditions" select="$events/conditions | $events/whileConditions | $events/conditions//subInstructions"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="true()"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCustomCollidableBehavior</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#lang racket/base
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

(define GDCustomCollidableBehavior%
  (class CollidableBaseBehavior%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.special.GDCustomCollidableBehavior")
    (field [f_stringUtil JR.null])
    (field [f_conditionWIthGroupActions JR.null])
    (define/override (jm_isCollision_2 _ownerLayer _collisionLayer)
    (let ([_collisionMaskCustomGameLayer JR.null])
      (let/ec jreturn
        (set! _collisionMaskCustomGameLayer _collisionLayer)
        (jreturn (super jm_isCollision_2 _ownerLayer _collisionLayer)))))
    (define/public (jm_isCollision2_2 _ownerLayer _collisionLayer)
    (let ()
      (let/ec jreturn
        (if (&gt; (JR.send (JR.get-field f_groupWithActionsList (JR.get-field f_conditionWIthGroupActions (JR.send _collisionLayer jm_getCollidableInferface_0))) jm_size_0) 0)
            (begin
            (when (not (eq? (vector-ref (JR.send _ownerLayer jm_getGroupInterface_0) 0) (vector-ref (JR.send _collisionLayer jm_getGroupInterface_0) 0)))
                (begin
                (jreturn (super jm_isCollision_2 _ownerLayer _collisionLayer)))))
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
        (if (&gt; (JR.send (JR.get-field f_groupWithActionsList (JR.get-field f_conditionWIthGroupActions this)) jm_size_0) 0)
            (begin
            (set! _groupInterfaceArray (JR.send _collisionLayer jm_getGroupInterface_0))
            (set! _size (JR.length _groupInterfaceArray))
            (set! _indexOfGroup 0)
            (set! _node JR.null)
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (&lt; _index _size)
                    (let/ec jcontinue
                (set! _indexOfGroup (JR.send (JR.get-field f_groupWithActionsList (JR.get-field f_conditionWIthGroupActions this)) jm_indexOf_1 (vector-ref _groupInterfaceArray _index)))
                (when (&gt;= _indexOfGroup 0)
                    (begin
                    (set! _node (JR.send (JR.get-field f_actionForGroupsList (JR.get-field f_conditionWIthGroupActions this)) jm_get_1 _indexOfGroup))
                    (when #t
                        (begin
                        (raise (JR.newException "RuntimeException"))))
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
    (let ([_size JR.null][_index JR.null])
      (let/ec jreturn
        (set! _size (JR.length (JR.send _ownerLayer jm_getGroupInterface_0)))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (&lt; _index _size)
                (let/ec jcontinue
            (JR.send _stringBuilder jm_append_1 (JR.send (JR.get-field f_stringUtil this) jm_toString_1 (vector-ref (JR.send _ownerLayer jm_getGroupInterface_0) _index))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send _stringBuilder jm_append_1 " != ")
        (set! _size (JR.length (JR.send _collisionLayer jm_getGroupInterface_0)))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (&lt; _index _size)
                (let/ec jcontinue
            (JR.send _stringBuilder jm_append_1 (JR.send (JR.get-field f_stringUtil this) jm_toString_1 (vector-ref (JR.send _collisionLayer jm_getGroupInterface_0) _index))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn (JR.send _stringBuilder jm_toString_0)))))))
(define (GDCustomCollidableBehavior.jclassValue) GDCustomCollidableBehavior%)
(JR.registerType "GDCustomCollidableBehavior" GDCustomCollidableBehavior%)

(JR.registerClass! GDCustomCollidableBehavior% CollidableBaseBehavior% #f)

(define (GDCustomCollidableBehavior.jinit_2 this _collidableBehavior _collidable)
  (CollidableBaseBehavior.jinit_1 this _collidable)
    (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_conditionWIthGroupActions this _collidableBehavior))))
(define (GDCustomCollidableBehavior.jnew_2 _collidableBehavior _collidable)
  (JR.clinitChain CollidableBaseBehavior%)
  (define this (new GDCustomCollidableBehavior% [jclass "GDCustomCollidableBehavior"]))
  (GDCustomCollidableBehavior.jinit_2 this _collidableBehavior _collidable)
  this)



</xsl:text>
</xsl:template>
</xsl:stylesheet>
