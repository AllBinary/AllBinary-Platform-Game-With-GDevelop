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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#lang racket/base
;;instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
;; Generated Code Do Not Modify
;; package org.allbinary.animation.image

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory.rkt")
(lazy-require ["../../../../org/allbinary/game/canvas/GD0LayoutUtil.rkt" (GD0LayoutUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/canvas/GD0SpecialAnimationResources.rkt" (GD0SpecialAnimationResources.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory.rkt" (OpenGLFeatureFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/feature/Features.rkt" (Features.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/feature/GraphicsFeatureFactory.rkt" (GraphicsFeatureFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/image/ImageCacheFactory.rkt" (ImageCacheFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory.rkt"))

(define GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory%
  (class BaseResourceAnimationInterfaceFactoryInterfaceFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.image.GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory")
    (field [f_pointFactory JR.null])
    (field [f_specialAnimationResources JR.null])
    (field [f_scale 0.0])
    (field [f_halfScale 0.0])
    (field [f_scaleTouchButtons 0.0])
    (field [f_animationScale 0])
    (define/override (jm_init_1 _level)
    (let ()
      (let/ec jreturn
        (JR.send this jm_init_2 (ImageCacheFactory.jm_getInstance_0) _level))))
    (define/public (jm_init_2 _imageCache _level)
    (let ([_NaN JR.null][_angleIncrement JR.null])
      (let/ec jreturn
        (when (JR.send this jm_isInitialized_0)
            (begin
            (jreturn (void))))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (set! _NaN 0)
            (set! _angleIncrement 1))
        (super jm_init_1 _level))))
    (define/override (jm_isLoadingLevel_1 _level)
    (let ()
      (let/ec jreturn
        (when (= _level 1)
            (begin
            (jreturn #t)))
        (jreturn #f))))
    (define/override (jm_isFeature_0)
    (let ([_features JR.null][_graphicsFeatureFactory JR.null][_openGLFeatureFactory JR.null])
      (let/ec jreturn
        (set! _features (Features.jm_getInstance_0))
        (set! _graphicsFeatureFactory (GraphicsFeatureFactory.jm_getInstance_0))
        (set! _openGLFeatureFactory (OpenGLFeatureFactory.jm_getInstance_0))
        (if (and (and (and (JR.send _features jm_isFeature_1 (JR.get-field f_IMAGE_GRAPHICS _graphicsFeatureFactory)) (JR.send _features jm_isFeature_1 (JR.get-field f_IMAGE_TO_ARRAY_GRAPHICS _graphicsFeatureFactory))) (JR.send _features jm_isDefault_1 (JR.get-field f_OPENGL _openGLFeatureFactory))) (or (JR.send _features jm_isFeature_1 (JR.get-field f_OPENGL_2D_AND_3D _openGLFeatureFactory)) (JR.send _features jm_isFeature_1 (JR.get-field f_OPENGL_3D _openGLFeatureFactory))))
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))
    (define/public (jm_addRectangles_0)
    (let ()
      (let/ec jreturn (void))))))
(define (GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jclassValue) GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory%)
(JR.registerType "GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory%)

(JR.registerClass! GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory% BaseResourceAnimationInterfaceFactoryInterfaceFactory% #f)

(define (GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jinit_3 this _hashtable _rectangleHashtable _rectangleArrayHashtable)
  (BaseResourceAnimationInterfaceFactoryInterfaceFactory.jinit_4 this "Game Image Animations" _hashtable _rectangleHashtable _rectangleArrayHashtable)
    (set-field! f_pointFactory this (PointFactory.jm_getInstance_0))
    (set-field! f_specialAnimationResources this (GD0SpecialAnimationResources.jm_getInstance_0))
    (set-field! f_scale this (JR.get-field f_scale (GD0LayoutUtil.jm_getInstance_0)))
    (set-field! f_halfScale this (JR.f32 (/ (JR.f32 (JR.get-field f_scale this)) 2.0)))
    (set-field! f_scaleTouchButtons this 1.0)
    (set-field! f_animationScale this 1)
    (let ()
      (let/ec jreturn
        (void))))
(define (GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jnew_3 _hashtable _rectangleHashtable _rectangleArrayHashtable)
  (JR.clinitChain BaseResourceAnimationInterfaceFactoryInterfaceFactory%)
  (define this (new GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory% [jclass "GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory"]))
  (GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jinit_3 this _hashtable _rectangleHashtable _rectangleArrayHashtable)
  this)



</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>#lang racket/base
;;instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
;; Generated Code Do Not Modify
;; package org.allbinary.animation.image

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory.rkt")
(lazy-require ["../../../../org/allbinary/game/canvas/GD1LayoutUtil.rkt" (GD1LayoutUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/canvas/GD1SpecialAnimationResources.rkt" (GD1SpecialAnimationResources.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory.rkt" (OpenGLFeatureFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/feature/Features.rkt" (Features.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/feature/GraphicsFeatureFactory.rkt" (GraphicsFeatureFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/image/ImageCacheFactory.rkt" (ImageCacheFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layout/GDConfig.rkt" (GDConfig.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory.rkt"))

(define GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory%
  (class BaseResourceAnimationInterfaceFactoryInterfaceFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.image.GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory")
    (field [f_pointFactory JR.null])
    (field [f_specialAnimationResources JR.null])
    (field [f_scale 0.0])
    (field [f_halfScale 0.0])
    (field [f_scaleTouchButtons 0.0])
    (field [f_animationScale 0])
    (define/override (jm_init_1 _level)
    (let ()
      (let/ec jreturn
        (JR.send this jm_init_2 (ImageCacheFactory.jm_getInstance_0) _level))))
    (define/public (jm_init_2 _imageCache _level)
    (let ([_NaN JR.null][_angleIncrement JR.null])
      (let/ec jreturn
        (when (JR.send this jm_isInitialized_0)
            (begin
            (jreturn (void))))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (set! _NaN 0)
            (set! _angleIncrement 1))
        (super jm_init_1 _level))))
    (define/override (jm_isLoadingLevel_1 _level)
    (let ()
      (let/ec jreturn
        (when (= _level 1)
            (begin
            (jreturn #t)))
        (jreturn #f))))
    (define/override (jm_isFeature_0)
    (let ([_features JR.null][_graphicsFeatureFactory JR.null][_openGLFeatureFactory JR.null])
      (let/ec jreturn
        (set! _features (Features.jm_getInstance_0))
        (set! _graphicsFeatureFactory (GraphicsFeatureFactory.jm_getInstance_0))
        (set! _openGLFeatureFactory (OpenGLFeatureFactory.jm_getInstance_0))
        (if (and (and (and (JR.send _features jm_isFeature_1 (JR.get-field f_IMAGE_GRAPHICS _graphicsFeatureFactory)) (JR.send _features jm_isFeature_1 (JR.get-field f_IMAGE_TO_ARRAY_GRAPHICS _graphicsFeatureFactory))) (JR.send _features jm_isDefault_1 (JR.get-field f_OPENGL _openGLFeatureFactory))) (or (JR.send _features jm_isFeature_1 (JR.get-field f_OPENGL_2D_AND_3D _openGLFeatureFactory)) (JR.send _features jm_isFeature_1 (JR.get-field f_OPENGL_3D _openGLFeatureFactory))))
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))
    (define/public (jm_addRectangles_0)
    (let ()
      (let/ec jreturn (void))))))
(define (GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jclassValue) GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory%)
(JR.registerType "GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory%)

(JR.registerClass! GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory% BaseResourceAnimationInterfaceFactoryInterfaceFactory% #f)

(define (GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jinit_3 this _hashtable _rectangleHashtable _rectangleArrayHashtable)
  (BaseResourceAnimationInterfaceFactoryInterfaceFactory.jinit_4 this "Game Image Animations" _hashtable _rectangleHashtable _rectangleArrayHashtable)
    (set-field! f_pointFactory this (PointFactory.jm_getInstance_0))
    (set-field! f_specialAnimationResources this (GD1SpecialAnimationResources.jm_getInstance_0))
    (set-field! f_scale this (JR.get-field f_scale (GD1LayoutUtil.jm_getInstance_0)))
    (set-field! f_halfScale this (JR.f32 (/ (JR.f32 (JR.get-field f_scale this)) 2.0)))
    (set-field! f_scaleTouchButtons this (JR.send (GDConfig.jm_getInstance_0) jm_getGameScale_3 (JR.f32 1.0) (JR.f32 1.0) (JR.f32 1.0)))
    (set-field! f_animationScale this 1)
    (let ()
      (let/ec jreturn
        (void))))
(define (GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jnew_3 _hashtable _rectangleHashtable _rectangleArrayHashtable)
  (JR.clinitChain BaseResourceAnimationInterfaceFactoryInterfaceFactory%)
  (define this (new GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory% [jclass "GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory"]))
  (GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jinit_3 this _hashtable _rectangleHashtable _rectangleArrayHashtable)
  this)



</xsl:text>
</xsl:template>
</xsl:stylesheet>
