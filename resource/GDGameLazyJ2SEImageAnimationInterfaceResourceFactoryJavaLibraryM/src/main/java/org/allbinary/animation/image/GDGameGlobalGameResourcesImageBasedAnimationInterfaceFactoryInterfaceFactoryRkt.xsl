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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#lang racket/base
;;instancesAsString=,
;; Generated Code Do Not Modify
;; package org.allbinary.animation.image

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory.rkt")
(lazy-require ["../../../../org/allbinary/game/canvas/GDGlobalSpecialAnimationResources.rkt" (GDGlobalSpecialAnimationResources.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/resource/ResourceLoadingLevelFactory.rkt" (ResourceLoadingLevelFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory.rkt" (OpenGLFeatureFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/feature/Features.rkt" (Features.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/feature/GraphicsFeatureFactory.rkt" (GraphicsFeatureFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/image/ImageCacheFactory.rkt" (ImageCacheFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layout/GDConfig.rkt" (GDConfig.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory.rkt"))

(define GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory%
  (class BaseResourceAnimationInterfaceFactoryInterfaceFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.image.GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory")
    (field [f_pointFactory JR.null])
    (field [f_specialAnimationResources JR.null])
    (field [f_scale 0.0])
    (field [f_NaN 0])
    (field [f_angleIncrement 0])
    (field [f_sequenceArray JR.null])
    (define/override (jm_init_1 _level)
    (let ()
      (let/ec jreturn
        (JR.send this jm_init_2 (ImageCacheFactory.jm_getInstance_0) _level))))
    (define/public (jm_init_2 _imageCache _level)
    (let ()
      (let/ec jreturn
        (when (JR.send this jm_isInitialized_0)
            (begin
            (jreturn (void))))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (void))
        (super jm_init_1 _level))))
    (define/override (jm_isLoadingLevel_1 _level)
    (let ()
      (let/ec jreturn
        (if (= _level (JR.send (JR.get-field f_LOAD_GAME (ResourceLoadingLevelFactory.jm_getInstance_0)) jm_getLevel_0))
            (begin
            (jreturn #t))
            (begin
            (jreturn (super jm_isLoadingLevel_1 _level)))))))
    (define/override (jm_isFeature_0)
    (let ([_features JR.null])
      (let/ec jreturn
        (set! _features (Features.jm_getInstance_0))
        (if (and (and (JR.send _features jm_isFeature_1 (JR.get-field f_IMAGE_GRAPHICS (GraphicsFeatureFactory.jm_getInstance_0))) (JR.send _features jm_isFeature_1 (JR.get-field f_IMAGE_TO_ARRAY_GRAPHICS (GraphicsFeatureFactory.jm_getInstance_0)))) (not (JR.send _features jm_isDefault_1 (JR.get-field f_OPENGL (OpenGLFeatureFactory.jm_getInstance_0)))))
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))
    (define/public (jm_addRectangles_0)
    (let ()
      (let/ec jreturn (void))))))
(define (GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jclassValue) GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory%)
(JR.registerType "GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory%)

(JR.registerClass! GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory% BaseResourceAnimationInterfaceFactoryInterfaceFactory% #f)

(define (GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jinit_0 this)
  (BaseResourceAnimationInterfaceFactoryInterfaceFactory.jinit_4 this "Game Image Animations" (JR.send (StdUtil.jm_getInstance_0) jm_createHashtable_0) (JR.send (StdUtil.jm_getInstance_0) jm_createHashtable_0) (JR.send (StdUtil.jm_getInstance_0) jm_createHashtable_0))
    (set-field! f_pointFactory this (PointFactory.jm_getInstance_0))
    (set-field! f_specialAnimationResources this (GDGlobalSpecialAnimationResources.jm_getInstance_0))
    (set-field! f_scale this (JR.send (GDConfig.jm_getInstance_0) jm_getGameScale_3 (JR.f32 1.0) (JR.f32 1.0) (JR.f32 1.0)))
    (set-field! f_NaN this 0)
    (set-field! f_angleIncrement this 1)
    (set-field! f_sequenceArray this (JR.typedArray #\I (vector (JR.i32 (- 1)))))
    (let ()
      (let/ec jreturn
        (void))))
(define (GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jnew_0)
  (JR.clinitChain BaseResourceAnimationInterfaceFactoryInterfaceFactory%)
  (define this (new GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory% [jclass "GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory"]))
  (GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jinit_0 this)
  this)



</xsl:text>
</xsl:template>
</xsl:stylesheet>
