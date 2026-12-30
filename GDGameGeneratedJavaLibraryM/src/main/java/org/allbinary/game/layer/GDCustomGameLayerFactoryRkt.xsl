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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCustomGameLayerFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./GDGameLayerFactory.rkt")
(lazy-require ["../../../../org/allbinary/game/layer/special/GDCustomCollidableBehavior.rkt" (GDCustomCollidableBehavior.jnew_2)])
(lazy-require ["../../../../org/allbinary/game/layer/special/GDCustomMaskCollidableBehavior.rkt" (GDCustomMaskCollidableBehavior.jnew_2)])
(lazy-require ["../../../../org/allbinary/game/multiplayer/layer/RemoteInfo.rkt" (RemoteInfo.jstatic_REMOTE_INFO)])
(lazy-require ["../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/Rectangle.rkt" (Rectangle.jnew_3)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["./GDCustomGameLayer.rkt" (GDCustomGameLayer.jnew_15)])
(provide (all-defined-out))

(define GDCustomGameLayerFactory%
  (class GDGameLayerFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDCustomGameLayerFactory")
    (field [f_primitiveDrawingAnimationFactory JR.null])
    (field [f_width 0])
    (field [f_height 0])
    (define/override (jm_create_6 _layoutIndex _name _gdObject _scaleX _scaleY _collidableBehavior)
    (let ([_stringUtil JR.null][_gdObjectWidth JR.null][_gdObjectHeight JR.null][_rectangle JR.null][_gameLayer JR.null])
      (let/ec jreturn
        (when (not (JR.startsWith _name (JR.get-field f_name _gdObject)))
            (begin
            (set! _stringUtil (StringUtil.jm_getInstance_0))
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 _name) jm_append_1 " 0GDObject name: ") jm_append_1 (JR.get-field f_name _gdObject)) jm_append_1 " animationInterfaceFactoryInterfaceArray size: ") jm_appendint_1 (JR.length (JR.get-field f_animationInterfaceFactoryInterfaceArray this))) jm_append_1 " animationInterfaceFactoryInterfaceArray[0]: ") jm_append_1 (JR.send _stringUtil jm_toString_1 (vector-ref (JR.get-field f_animationInterfaceFactoryInterfaceArray this) 0))) jm_toString_0) this "create" (JR.newException "Exception"))))
        (set! _gdObjectWidth (JR.send _gdObject jm_Width_1 JR.null))
        (set! _gdObjectHeight (JR.send _gdObject jm_Height_1 JR.null))
        (if (and (and (not (= _gdObjectWidth 0)) (not (= _gdObjectHeight 0))) (or (not (= (JR.get-field f_width this) _gdObjectWidth)) (not (= (JR.get-field f_height this) _gdObjectHeight))))
            (begin
            (JR.send (JR.get-field f_layerInfo this) jm_setWidth_1 _gdObjectWidth)
            (JR.send (JR.get-field f_layerInfo this) jm_setHeight_1 _gdObjectHeight))
            (begin
            (JR.send (JR.get-field f_layerInfo this) jm_setWidth_1 (JR.get-field f_width this))
            (JR.send (JR.get-field f_layerInfo this) jm_setHeight_1 (JR.get-field f_height this))))
        (set! _rectangle (JR.send this jm_init_3 _gdObject _scaleX _scaleY))
        (set! _gameLayer (GDCustomGameLayer.jnew_15 _layoutIndex (JR.send (JR.get-field f_primitiveDrawingAnimationFactory this) jm_getInstance_1 0) (JR.get-field f_gameLayerList this) (JR.get-field f_gameLayerDestroyedList this) (JR.get-field f_behaviorList this) (RemoteInfo.jstatic_REMOTE_INFO) (JR.get-field f_groupInterface this) _name (JR.get-field f_animationInterfaceFactoryInterfaceArray this) (JR.get-field f_proceduralAnimationInterfaceFactoryInterfaceArray this) _rectangle (JR.get-field f_rectangleArrayOfArrays this) _gdObject (JR.send (JR.get-field f_animationBehaviorFactory this) jm_create_0) (JR.get-field f_resetAnimationBehavior this)))
        (if (JR.send _gameLayer jm_hasCollisionMask_0)
            (begin
            (JR.send _gameLayer jm_setCollidableInferface_1 (GDCustomMaskCollidableBehavior.jnew_2 _collidableBehavior #t)))
            (begin
            (JR.send _gameLayer jm_setCollidableInferface_1 (GDCustomCollidableBehavior.jnew_2 _collidableBehavior #t))))
        (jreturn _gameLayer))))
    (define/public (jm_init_3 _gdObject _scaleX _scaleY)
    (let ([_rectangle JR.null])
      (let/ec jreturn
        (JR.send _gdObject jm_updateScale_2 _scaleX _scaleY)
        (set! _rectangle (Rectangle.jnew_3 (JR.get-field f_ZERO_ZERO (PointFactory.jm_getInstance_0)) (JR.castIntegral 'INT (JR.f32 (* (JR.f32 (JR.send (JR.get-field f_layerInfo this) jm_getWidth_0)) _scaleX))) (JR.castIntegral 'INT (JR.f32 (* (JR.f32 (JR.send (JR.get-field f_layerInfo this) jm_getHeight_0)) _scaleY)))))
        (jreturn _rectangle))))))
(define (GDCustomGameLayerFactory.jclassValue) GDCustomGameLayerFactory%)
(JR.registerType "GDCustomGameLayerFactory" GDCustomGameLayerFactory%)

(JR.registerClass! GDCustomGameLayerFactory% GDGameLayerFactory% #f)

(define (GDCustomGameLayerFactory.jinit_10 this _primitiveDrawingAnimationFactory _gameLayerList _gameLayerDestroyedList _groupInterface _behaviorList _animationInterfaceFactoryInterfaceArray _proceduralAnimationInterfaceFactoryInterfaceArray _layerInfo _rectangleArrayOfArrays _animationBehaviorFactory)
  (GDGameLayerFactory.jinit_10 this _gameLayerList _gameLayerDestroyedList _groupInterface _behaviorList _animationInterfaceFactoryInterfaceArray _proceduralAnimationInterfaceFactoryInterfaceArray _layerInfo _rectangleArrayOfArrays _animationBehaviorFactory #t)
    
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_primitiveDrawingAnimationFactory this _primitiveDrawingAnimationFactory)
        (JR.set-field! f_width this (JR.send _layerInfo jm_getWidth_0))
        (JR.set-field! f_height this (JR.send _layerInfo jm_getHeight_0)))))
(define (GDCustomGameLayerFactory.jnew_10 _primitiveDrawingAnimationFactory _gameLayerList _gameLayerDestroyedList _groupInterface _behaviorList _animationInterfaceFactoryInterfaceArray _proceduralAnimationInterfaceFactoryInterfaceArray _layerInfo _rectangleArrayOfArrays _animationBehaviorFactory)
  (JR.clinitChain GDGameLayerFactory%)
  (define this (new GDCustomGameLayerFactory% [jclass "GDCustomGameLayerFactory"]))
  (GDCustomGameLayerFactory.jinit_10 this _primitiveDrawingAnimationFactory _gameLayerList _gameLayerDestroyedList _groupInterface _behaviorList _animationInterfaceFactoryInterfaceArray _proceduralAnimationInterfaceFactoryInterfaceArray _layerInfo _rectangleArrayOfArrays _animationBehaviorFactory)
  this)



</xsl:text>
</xsl:template>
</xsl:stylesheet>
