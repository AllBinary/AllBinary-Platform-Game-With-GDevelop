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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGlobalsGDResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#lang racket/base
;;objectsGroupsAsString=,
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/animation/special/SpecialAnimation.rkt")
(lazy-require ["../../../../org/allbinary/game/layout/GDConfig.rkt" (GDConfig.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layout/GDUtil.rkt" (GDUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/animation/AnimationBehavior.rkt" (AnimationBehavior.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/animation/image/GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.rkt" (GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jnew_0)])
(lazy-require ["../../../../org/allbinary/game/canvas/GDExtensionGDNodes.rkt" (GDExtensionGDNodes.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/color/BasicColorUtil.rkt" (BasicColorUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/color/SmallBasicColorCacheFactory.rkt" (SmallBasicColorCacheFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/feature/Features.rkt" (Features.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory.rkt" (OpenGLFeatureFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["./GDGameGlobals.rkt" (GDGameGlobals.jm_getInstance_0)])
(lazy-require ["./GDGlobalSpecialAnimationResources.rkt" (GDGlobalSpecialAnimationResources.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/special/SpecialAnimation.rkt"))

(define GDGlobalsGDResources%
  (class SpecialAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDGlobalsGDResources")
    (field [f_basicColorUtil JR.null])
    (field [f_pointFactory JR.null])
    (field [f_smallBasicColorCacheFactory JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_specialAnimationResources JR.null])
    (field [f_animationInterfaceFactoryInterfaceFactory JR.null])))
(define (GDGlobalsGDResources.jclassValue) GDGlobalsGDResources%)
(JR.registerType "GDGlobalsGDResources" GDGlobalsGDResources%)

(JR.registerClass! GDGlobalsGDResources% SpecialAnimation% #f)

(define GDGlobalsGDResources.jcell_instance 'jnone)
(define (GDGlobalsGDResources.jstatic_instance)
  (JR.clinitChain SpecialAnimation%)
  (when (eq? GDGlobalsGDResources.jcell_instance 'jnone) (set! GDGlobalsGDResources.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  GDGlobalsGDResources.jcell_instance)
(define (GDGlobalsGDResources.jsetstatic_instance value)
  (JR.clinitChain SpecialAnimation%) (set! GDGlobalsGDResources.jcell_instance value))

(define (GDGlobalsGDResources.jinit_0 this)
  (SpecialAnimation.jinit_1 this (AnimationBehavior.jm_getInstance_0))
    (set-field! f_basicColorUtil this (BasicColorUtil.jm_getInstance_0))
    (set-field! f_pointFactory this (PointFactory.jm_getInstance_0))
    (set-field! f_smallBasicColorCacheFactory this (SmallBasicColorCacheFactory.jm_getInstance_0))
    (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
    (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
    (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
    (set-field! f_specialAnimationResources this (GDGlobalSpecialAnimationResources.jm_getInstance_0))
    (set-field! f_animationInterfaceFactoryInterfaceFactory this (GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jnew_0))
    (let ([_features JR.null][_openGLFeatureFactory JR.null][_isThreed JR.null][_scale JR.null][_colorAsInt JR.null][_basicColor JR.null][_size JR.null])
      (let/ec jreturn
        (void)
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
        (set! _features (Features.jm_getInstance_0))
        (set! _openGLFeatureFactory (OpenGLFeatureFactory.jm_getInstance_0))
        (set! _isThreed #f)
        (when (or (JR.send _features jm_isFeature_1 (JR.get-field f_OPENGL_2D_AND_3D _openGLFeatureFactory)) (JR.send _features jm_isFeature_1 (JR.get-field f_OPENGL_3D _openGLFeatureFactory)))
            (begin
            (set! _isThreed #t)))
        (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_init_1 (JR.i32 (- 1)))
        (set! _scale (JR.send (GDConfig.jm_getInstance_0) jm_getGameScale_3 (JR.f32 1.0) (JR.f32 1.0) (JR.f32 1.0)))
        (set! _colorAsInt 0)
        (set! _basicColor JR.null)
        (set! _size 0)
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_END (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this))))))
(define (GDGlobalsGDResources.jnew_0)
  (JR.clinitChain SpecialAnimation%)
  (define this (new GDGlobalsGDResources% [jclass "GDGlobalsGDResources"]))
  (GDGlobalsGDResources.jinit_0 this)
  this)

(define (GDGlobalsGDResources.jm_getInstanceOrCreate_0)
  (JR.clinitChain SpecialAnimation%)
    (let ()
      (let/ec jreturn
        (when (eq? (GDGlobalsGDResources.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! GDGlobalsGDResources.jcell_instance (GDGlobalsGDResources.jnew_0))))
        (jreturn (GDGlobalsGDResources.jstatic_instance)))))

(define (GDGlobalsGDResources.jm_getInstance_0)
  (JR.clinitChain SpecialAnimation%)
    (let ()
      (let/ec jreturn
        (jreturn (GDGlobalsGDResources.jstatic_instance)))))



</xsl:text>
</xsl:template>
</xsl:stylesheet>
