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
<xsl:when test="true()"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCustomMaskCollidableBehavior</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.layer.special

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/game/collision/CollidableBaseBehavior.rkt")
(lazy-require ["../../../../../org/allbinary/game/canvas/GDGameGlobals.rkt" (GDGameGlobals.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/graphics/color/BasicColorSetUtil.rkt" (BasicColorSetUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/ForcedLogUtil.rkt" (ForcedLogUtil.jm_log_2)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/math/RectangleCollisionUtil.rkt" (RectangleCollisionUtil.jm_getInstance_0)])
(lazy-require ["./TempGameLayerUtil.rkt" (TempGameLayerUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/game/collision/CollidableBaseBehavior.rkt"))

(define GDCustomMaskCollidableBehavior%
  (class CollidableBaseBehavior%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.special.GDCustomMaskCollidableBehavior")
    (field [f_stringUtil JR.null])
    (field [f_rectangleCollisionUtil JR.null])
    (field [f_conditionWIthGroupActions JR.null])
    (field [f_COLLISION_MASK_COLOR JR.null])
    (field [f_basicColorUtil JR.null])
    (define/override (jm_update_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException" (JR.get-field f_NOT_IMPLEMENTED (JR.get-field f_commonStrings this)))))))
    (define/override (jm_isCollision_2 _ownerLayer _collisionLayer)
    (let ([_gameGlobals JR.null][_customGameLayer JR.null][_collisionMaskCustomGameLayer2 JR.null][_frame JR.null][_ownerMaskRectangle JR.null][_ownerMaskPoint JR.null][_ownerViewPosition JR.null][_ownerViewX JR.null][_ownerViewY JR.null][_viewPosition JR.null][_viewX JR.null][_viewY JR.null][_frame2 JR.null][_maskRectangle JR.null][_maskPoint JR.null])
      (let/ec jreturn
        (when (eq? _ownerLayer _collisionLayer)
            (begin
            (jreturn #f)))
        (set! _gameGlobals (GDGameGlobals.jm_getInstance_0))
        (set! _customGameLayer _collisionLayer)
        (set! _collisionMaskCustomGameLayer2 _ownerLayer)
        (set! _frame (JR.send (JR.send _collisionMaskCustomGameLayer2 jm_getIndexedAnimationInterface_0) jm_getFrame_0))
        (set! _ownerMaskRectangle (vector-ref (vector-ref (JR.get-field f_rectangleArrayOfArrays _collisionMaskCustomGameLayer2) (JR.get-field f_animation (JR.get-field f_gdObject _collisionMaskCustomGameLayer2))) _frame))
        (set! _ownerMaskPoint (JR.send _ownerMaskRectangle jm_getPoint_0))
        (set! _ownerViewPosition (JR.send _ownerLayer jm_getViewPosition_0))
        (set! _ownerViewX (JR.send _ownerViewPosition jm_getX_0))
        (set! _ownerViewY (JR.send _ownerViewPosition jm_getY_0))
        (set! _viewPosition (JR.send _customGameLayer jm_getViewPosition_0))
        (set! _viewX (JR.send _viewPosition jm_getX_0))
        (set! _viewY (JR.send _viewPosition jm_getY_0))
        (if (JR.send _customGameLayer jm_hasCollisionMask_0)
            (begin
            (set! _frame2 (JR.send (JR.send _customGameLayer jm_getIndexedAnimationInterface_0) jm_getFrame_0))
            (set! _maskRectangle (vector-ref (vector-ref (JR.get-field f_rectangleArrayOfArrays _customGameLayer) (JR.get-field f_animation (JR.get-field f_gdObject _customGameLayer))) _frame2))
            (set! _maskPoint (JR.send _maskRectangle jm_getPoint_0))
            (jreturn (JR.send (JR.get-field f_rectangleCollisionUtil this) jm_isCollision_8 (JR.i32 (+ _ownerViewX (JR.send _ownerMaskPoint jm_getX_0))) (JR.i32 (+ _ownerViewY (JR.send _ownerMaskPoint jm_getY_0))) (JR.i32 (+ (JR.i32 (+ _ownerViewX (JR.send _ownerMaskPoint jm_getX_0))) (JR.send _ownerMaskRectangle jm_getWidth_0))) (JR.i32 (+ (JR.i32 (+ _ownerViewY (JR.send _ownerMaskPoint jm_getY_0))) (JR.send _ownerMaskRectangle jm_getHeight_0))) (JR.i32 (+ _viewX (JR.send _maskPoint jm_getX_0))) (JR.i32 (+ _viewY (JR.send _maskPoint jm_getY_0))) (JR.i32 (+ (JR.i32 (+ _viewX (JR.send _maskPoint jm_getX_0))) (JR.send _maskRectangle jm_getWidth_0))) (JR.i32 (+ (JR.i32 (+ _viewY (JR.send _maskPoint jm_getY_0))) (JR.send _maskRectangle jm_getHeight_0))))))
            (begin
            (jreturn (JR.send (JR.get-field f_rectangleCollisionUtil this) jm_isCollision_8 (JR.i32 (+ _ownerViewX (JR.send _ownerMaskPoint jm_getX_0))) (JR.i32 (+ _ownerViewY (JR.send _ownerMaskPoint jm_getY_0))) (JR.i32 (+ (JR.i32 (+ _ownerViewX (JR.send _ownerMaskPoint jm_getX_0))) (JR.send _ownerMaskRectangle jm_getWidth_0))) (JR.i32 (+ (JR.i32 (+ _ownerViewY (JR.send _ownerMaskPoint jm_getY_0))) (JR.send _ownerMaskRectangle jm_getHeight_0))) _viewX _viewY (JR.i32 (+ _viewX (JR.send _customGameLayer jm_getWidth_0))) (JR.i32 (+ _viewY (JR.send _customGameLayer jm_getHeight_0))))))))))
    (define/public (jm_isCollision2_2 _ownerLayer _collisionLayer)
    (let ([_customGameLayer JR.null][_collisionMackCustomGameLayer JR.null][_frame JR.null][_ownerMaskRectangle JR.null][_ownerMaskPoint JR.null][_ownerViewPosition JR.null][_ownerViewX JR.null][_ownerViewY JR.null][_viewPosition JR.null][_viewX JR.null][_viewY JR.null][_frame2 JR.null][_maskRectangle JR.null][_maskPoint JR.null])
      (let/ec jreturn
        (when (eq? _ownerLayer _collisionLayer)
            (begin
            (jreturn #f)))
        (set! _customGameLayer _collisionLayer)
        (if (&gt; (JR.send (JR.get-field f_groupWithActionsList (JR.get-field f_conditionWIthGroupActions (JR.send _customGameLayer jm_getCollidableInferface_0))) jm_size_0) 0)
            (begin
            (when (not (eq? (vector-ref (JR.send _ownerLayer jm_getGroupInterface_0) 0) (vector-ref (JR.send _collisionLayer jm_getGroupInterface_0) 0)))
                (begin
                (set! _collisionMackCustomGameLayer _ownerLayer)
                (set! _frame (JR.send (JR.send _collisionMackCustomGameLayer jm_getIndexedAnimationInterface_0) jm_getFrame_0))
                (set! _ownerMaskRectangle (vector-ref (vector-ref (JR.get-field f_rectangleArrayOfArrays _collisionMackCustomGameLayer) (JR.get-field f_animation (JR.get-field f_gdObject _collisionMackCustomGameLayer))) _frame))
                (set! _ownerMaskPoint (JR.send _ownerMaskRectangle jm_getPoint_0))
                (set! _ownerViewPosition (JR.send _ownerLayer jm_getViewPosition_0))
                (set! _ownerViewX (JR.send _ownerViewPosition jm_getX_0))
                (set! _ownerViewY (JR.send _ownerViewPosition jm_getY_0))
                (set! _viewPosition (JR.send _customGameLayer jm_getViewPosition_0))
                (set! _viewX (JR.send _viewPosition jm_getX_0))
                (set! _viewY (JR.send _viewPosition jm_getY_0))
                (if (JR.send _customGameLayer jm_hasCollisionMask_0)
                    (begin
                    (set! _frame2 (JR.send (JR.send _customGameLayer jm_getIndexedAnimationInterface_0) jm_getFrame_0))
                    (set! _maskRectangle (vector-ref (vector-ref (JR.get-field f_rectangleArrayOfArrays _customGameLayer) (JR.get-field f_animation (JR.get-field f_gdObject _customGameLayer))) _frame2))
                    (set! _maskPoint (JR.send _maskRectangle jm_getPoint_0))
                    (jreturn (JR.send (JR.get-field f_rectangleCollisionUtil this) jm_isCollision_8 (JR.i32 (+ _ownerViewX (JR.send _ownerMaskPoint jm_getX_0))) (JR.i32 (+ _ownerViewY (JR.send _ownerMaskPoint jm_getY_0))) (JR.i32 (+ (JR.i32 (+ _ownerViewX (JR.send _ownerMaskPoint jm_getX_0))) (JR.send _ownerMaskRectangle jm_getWidth_0))) (JR.i32 (+ (JR.i32 (+ _ownerViewY (JR.send _ownerMaskPoint jm_getY_0))) (JR.send _ownerMaskRectangle jm_getHeight_0))) (JR.i32 (+ _viewX (JR.send _maskPoint jm_getX_0))) (JR.i32 (+ _viewY (JR.send _maskPoint jm_getY_0))) (JR.i32 (+ (JR.i32 (+ _viewX (JR.send _maskPoint jm_getX_0))) (JR.send _maskRectangle jm_getWidth_0))) (JR.i32 (+ (JR.i32 (+ _viewY (JR.send _maskPoint jm_getY_0))) (JR.send _maskRectangle jm_getHeight_0))))))
                    (begin
                    (jreturn (JR.send (JR.get-field f_rectangleCollisionUtil this) jm_isCollision_8 (JR.i32 (+ _ownerViewX (JR.send _ownerMaskPoint jm_getX_0))) (JR.i32 (+ _ownerViewY (JR.send _ownerMaskPoint jm_getY_0))) (JR.i32 (+ (JR.i32 (+ _ownerViewX (JR.send _ownerMaskPoint jm_getX_0))) (JR.send _ownerMaskRectangle jm_getWidth_0))) (JR.i32 (+ (JR.i32 (+ _ownerViewY (JR.send _ownerMaskPoint jm_getY_0))) (JR.send _ownerMaskRectangle jm_getHeight_0))) _viewX _viewY (JR.i32 (+ _viewX (JR.send _customGameLayer jm_getWidth_0))) (JR.i32 (+ _viewY (JR.send _customGameLayer jm_getHeight_0))))))))))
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
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    (let ()
      (let/ec jreturn
        (ForcedLogUtil.jm_log_2 "No Longer Used" this)
        (jreturn #f))))
    (define/override (jm_collideInterface_2 _ownerLayer _collidableInterfaceCompositeInterface)
    (let ()
      (let/ec jreturn
        (ForcedLogUtil.jm_log_2 "No Longer Used" this))))
    (define/override (jm_paint_2 _ownerLayer _graphics)
    (let ([_customGameLayer JR.null][_frame JR.null][_ownerMaskRectangle JR.null][_ownerMaskPoint JR.null][_viewPosition JR.null][_viewX JR.null][_viewY JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.concat (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) (JR.send _ownerLayer jm_getName_0)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (set! _customGameLayer _ownerLayer)
            (set! _frame (JR.send (JR.send _customGameLayer jm_getIndexedAnimationInterface_0) jm_getFrame_0))
            (set! _ownerMaskRectangle (vector-ref (vector-ref (JR.get-field f_rectangleArrayOfArrays _customGameLayer) (JR.get-field f_animation (JR.get-field f_gdObject _customGameLayer))) _frame))
            (set! _ownerMaskPoint (JR.send _ownerMaskRectangle jm_getPoint_0))
            (set! _viewPosition (JR.send _ownerLayer jm_getViewPosition_0))
            (set! _viewX (JR.send _viewPosition jm_getX_0))
            (set! _viewY (JR.send _viewPosition jm_getY_0))
            (JR.send (JR.get-field f_basicColorUtil this) jm_setBasicColorP_2 _graphics (JR.get-field f_COLLISION_MASK_COLOR this))
            (JR.send _graphics jm_drawRect_4 (JR.i32 (+ _viewX (JR.send _ownerMaskPoint jm_getX_0))) (JR.i32 (+ _viewY (JR.send _ownerMaskPoint jm_getY_0))) (JR.send _ownerMaskRectangle jm_getWidth_0) (JR.send _ownerMaskRectangle jm_getHeight_0))))))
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
(define (GDCustomMaskCollidableBehavior.jclassValue) GDCustomMaskCollidableBehavior%)
(JR.registerType "GDCustomMaskCollidableBehavior" GDCustomMaskCollidableBehavior%)

(JR.registerClass! GDCustomMaskCollidableBehavior% CollidableBaseBehavior% #f)

(define (GDCustomMaskCollidableBehavior.jinit_2 this _collidableBehavior _collidable)
  (CollidableBaseBehavior.jinit_1 this _collidable)
    (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
    (set-field! f_rectangleCollisionUtil this (RectangleCollisionUtil.jm_getInstance_0))
    
    (set-field! f_COLLISION_MASK_COLOR this (JR.get-field f_YELLOW (BasicColorFactory.jm_getInstance_0)))
    (set-field! f_basicColorUtil this (BasicColorSetUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_conditionWIthGroupActions this _collidableBehavior))))
(define (GDCustomMaskCollidableBehavior.jnew_2 _collidableBehavior _collidable)
  (JR.clinitChain CollidableBaseBehavior%)
  (define this (new GDCustomMaskCollidableBehavior% [jclass "GDCustomMaskCollidableBehavior"]))
  (GDCustomMaskCollidableBehavior.jinit_2 this _collidableBehavior _collidable)
  this)



</xsl:text>
</xsl:template>
</xsl:stylesheet>
