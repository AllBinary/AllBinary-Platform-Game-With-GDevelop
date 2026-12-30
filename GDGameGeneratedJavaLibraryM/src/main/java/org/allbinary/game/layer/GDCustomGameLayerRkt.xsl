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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCustomGameLayer</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./GDGameLayer.rkt")
(lazy-require ["../../../../org/allbinary/game/layout/GDConfig.rkt" (GDConfig.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layout/GDUtil.rkt" (GDUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/canvas/GDGameGlobals.rkt" (GDGameGlobals.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/feature/Features.rkt" (Features.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/identification/GroupCommonFactory.rkt" (GroupCommonFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/behavior/GDBehaviorUtil.rkt" (GDBehaviorUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/physics/velocity/VelocityProperties.rkt" (VelocityProperties.jnew_2)])
(lazy-require ["../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory.rkt" (OpenGLFeatureFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMapUtil.rkt" (BasicGeographicMapUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/view/ViewPosition.rkt" (ViewPosition.jm_getInstanceD_0)])
(lazy-require ["../../../../org/allbinary/game/canvas/GD0LayoutUtil.rkt" (GD0LayoutUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/canvas/GD1LayoutUtil.rkt" (GD1LayoutUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define GDCustomGameLayer%
  (class GDGameLayer%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDCustomGameLayer")
    (field [f_basicGeographicMapUtil JR.null])
    (field [f_gdBehaviorUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_groupCommonFactory JR.null])
    (field [f_scale 0.0])
    (define/override (jm_onMeasure_0)
    (let ([_textInterface JR.null])
      (let/ec jreturn
        (set! _textInterface (vector-ref (JR.get-field f_initIndexedAnimationInterfaceArrayP this) 0))
        (JR.set-field! f_width (JR.get-field f_gdObject this) (JR.castIntegral 'INT (JR.f32 (JR.fdiv (JR.f32 (JR.send _textInterface jm_getWidth_0)) (JR.get-field f_scale this)))))
        (JR.set-field! f_height (JR.get-field f_gdObject this) (JR.send _textInterface jm_getFontHeight_0))
        (JR.send this jm_setWidth_1 (JR.get-field f_width (JR.get-field f_gdObject this)))
        (JR.send this jm_setHeight_1 (JR.get-field f_height (JR.get-field f_gdObject this))))))
    (define/public (jm_upp_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_leftp_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_rightp_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_reset_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_terrainMove_4 _geographicMapInterfaceArray _geographicMapCellTypeArray _dx _dy)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_terrainEvent_5 _dx _dy _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_setValue_1 _value)
    (let ()
      (let/ec jreturn
        (JR.send (JR.send (JR.send this jm_getDimensionalBehavior_0) jm_getAnimationBehavior_0) jm_setValue_1 _value))))
    (define/override (jm_Value_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.send (JR.send this jm_getDimensionalBehavior_0) jm_getAnimationBehavior_0) jm_Value_0)))))
    (define/public (jm_handleLayout0_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_handleLayout1_0)
    (let ()
      (let/ec jreturn (void))))))
(define (GDCustomGameLayer.jclassValue) GDCustomGameLayer%)
(JR.registerType "GDCustomGameLayer" GDCustomGameLayer%)

(JR.registerClass! GDCustomGameLayer% GDGameLayer% #f)

(define (GDCustomGameLayer.jinit_15 this _layoutIndex _primitiveDrawing _gameLayerList _gameLayerDestroyedList _behaviorList _remoteInfo _groupInterface _gdName _animationInterfaceFactoryInterfaceArray _proceduralAnimationInterfaceFactoryInterfaceArray _layerInfo _rectangleArrayOfArrays _gdObject _animationBehavior _resetAnimationBehavior)
  (GDGameLayer.jinit_16 this _primitiveDrawing _gameLayerList _gameLayerDestroyedList _behaviorList (VelocityProperties.jnew_2 9600 9600) _remoteInfo _groupInterface _gdName _animationInterfaceFactoryInterfaceArray _proceduralAnimationInterfaceFactoryInterfaceArray _layerInfo _rectangleArrayOfArrays (ViewPosition.jm_getInstanceD_0) _gdObject _animationBehavior _resetAnimationBehavior)
    (set-field! f_basicGeographicMapUtil this (BasicGeographicMapUtil.jm_getInstance_0))
    (set-field! f_gdBehaviorUtil this (GDBehaviorUtil.jm_getInstance_0))
    (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
    (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
    (set-field! f_groupCommonFactory this (GroupCommonFactory.jm_getInstance_0))
    
    (let ([_features JR.null][_openGLFeatureFactory JR.null][_isThreed JR.null])
      (let/ec jreturn
        (void)
        (set! _features (Features.jm_getInstance_0))
        (set! _openGLFeatureFactory (OpenGLFeatureFactory.jm_getInstance_0))
        (set! _isThreed #f)
        (when (or (JR.send _features jm_isFeature_1 (JR.get-field f_OPENGL_2D_AND_3D _openGLFeatureFactory)) (JR.send _features jm_isFeature_1 (JR.get-field f_OPENGL_3D _openGLFeatureFactory)))
            (begin
            (set! _isThreed #t)))
        (when (= _layoutIndex 0)
            (begin
            (JR.send this jm_handleLayout0_0)
            (JR.set-field! f_scale this (JR.send (GDConfig.jm_getInstance_0) jm_getScaleThreed_1 (JR.get-field f_scale (GD0LayoutUtil.jm_getInstance_0))))))
        (when (= _layoutIndex 1)
            (begin
            (JR.send this jm_handleLayout1_0)
            (JR.set-field! f_scale this (JR.send (GDConfig.jm_getInstance_0) jm_getScaleThreed_1 (JR.get-field f_scale (GD1LayoutUtil.jm_getInstance_0)))))))))
(define (GDCustomGameLayer.jnew_15 _layoutIndex _primitiveDrawing _gameLayerList _gameLayerDestroyedList _behaviorList _remoteInfo _groupInterface _gdName _animationInterfaceFactoryInterfaceArray _proceduralAnimationInterfaceFactoryInterfaceArray _layerInfo _rectangleArrayOfArrays _gdObject _animationBehavior _resetAnimationBehavior)
  (JR.clinitChain GDGameLayer%)
  (define this (new GDCustomGameLayer% [jclass "GDCustomGameLayer"]))
  (GDCustomGameLayer.jinit_15 this _layoutIndex _primitiveDrawing _gameLayerList _gameLayerDestroyedList _behaviorList _remoteInfo _groupInterface _gdName _animationInterfaceFactoryInterfaceArray _proceduralAnimationInterfaceFactoryInterfaceArray _layerInfo _rectangleArrayOfArrays _gdObject _animationBehavior _resetAnimationBehavior)
  this)



</xsl:text>
</xsl:template>
</xsl:stylesheet>
