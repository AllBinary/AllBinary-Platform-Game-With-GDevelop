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
<xsl:when test="$index=0 and $partition=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=0 and $partition=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:when test="$index=1 and $partition=0"><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$index=1 and $partition=1"><xsl:call-template name="fragment3"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutNExternalActionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#lang racket/base
;;objectsGroupsAsString=,,Enemy,
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas.node.action

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../org/allbinary/canvas/GameGlobalsFactory.rkt" (GameGlobalsFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/canvas/GD0LayoutUtil.rkt" (GD0LayoutUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/canvas/GD0GDObjectsFactory.rkt" (GD0GDObjectsFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/canvas/GD0SpecialAnimationGDResources.rkt" (GD0SpecialAnimationGDResources.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/canvas/GD0SpecialAnimationGlobals.rkt" (GD0SpecialAnimationGlobals.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/canvas/GD0SpecialAnimationImageResources.rkt" (GD0SpecialAnimationImageResources.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/canvas/GDExtensionGDNodes.rkt" (GDExtensionGDNodes.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/canvas/GDGameGlobals.rkt" (GDGameGlobals.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/canvas/GDGameSoftwareInfo.rkt" (GDGameSoftwareInfo.jstatic_TEMP_HACK_CLIENT_INFORMATION)])
(lazy-require ["../../../../../../org/allbinary/game/layer/behavior/GDBehaviorUtil.rkt" (GDBehaviorUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/graphics/color/SmallBasicColorCacheFactory.rkt" (SmallBasicColorCacheFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/graphics/color/BasicColorUtil.rkt" (BasicColorUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.rkt" (GameTickDisplayInfoSingleton.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/time/GameTickTimeDelayHelperFactory.rkt" (GameTickTimeDelayHelperFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/util/ArrayUtil.rkt" (ArrayUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory.rkt" (SmallIntegerSingletonFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/layout/GDUtil.rkt" (GDUtil.jm_getInstance_0)])
(provide (all-defined-out))

;LayoutExternalAction name=Phase1
(define GD0ExternalAction0GDNodes%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.action.GD0ExternalAction0GDNodes")
    (field [f_stringUtil JR.null])
    (field [f_EMPTY_STRING JR.null])
    (field [f_nullUtil JR.null])
    (field [f_arrayUtil JR.null])
    (field [f_basicColorUtil JR.null])
    (field [f_smallBasicColorCacheFactory JR.null])
    (field [f_pointFactory JR.null])
    (field [f_gameTickTimeDelayHelper JR.null])
    (field [f_gameTickDisplayInfoSingleton JR.null])
    (field [f_smallIntegerSingletonFactory JR.null])
    (field [f_gameGlobalsFactory JR.null])
    (field [f_gdBehaviorUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_gdObjectsFactory JR.null])
    (field [f_imageResources JR.null])
    (field [f_resources JR.null])
    (field [f_abeClientInformation JR.null])
    (field [f_scale 0.0])
    (field [f_halfScale 0.0])
    (field [f_scaleTouchButtons 0.0])))
(define (GD0ExternalAction0GDNodes.jclassValue) GD0ExternalAction0GDNodes%)
(JR.registerType "GD0ExternalAction0GDNodes" GD0ExternalAction0GDNodes%)

(define GD0ExternalAction0GDNodes.jcell_instance 'jnone)
(define (GD0ExternalAction0GDNodes.jstatic_instance)
  (when (eq? GD0ExternalAction0GDNodes.jcell_instance 'jnone) (set! GD0ExternalAction0GDNodes.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  GD0ExternalAction0GDNodes.jcell_instance)
(define (GD0ExternalAction0GDNodes.jsetstatic_instance value) (set! GD0ExternalAction0GDNodes.jcell_instance value))

(define (GD0ExternalAction0GDNodes.jinit_0 this)
    (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
    (set-field! f_EMPTY_STRING this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
    (set-field! f_arrayUtil this (ArrayUtil.jm_getInstance_0))
    (set-field! f_basicColorUtil this (BasicColorUtil.jm_getInstance_0))
    (set-field! f_smallBasicColorCacheFactory this (SmallBasicColorCacheFactory.jm_getInstance_0))
    (set-field! f_pointFactory this (PointFactory.jm_getInstance_0))
    (set-field! f_gameTickTimeDelayHelper this (GameTickTimeDelayHelperFactory.jm_getInstance_0))
    (set-field! f_gameTickDisplayInfoSingleton this (GameTickDisplayInfoSingleton.jm_getInstance_0))
    (set-field! f_smallIntegerSingletonFactory this (SmallIntegerSingletonFactory.jm_getInstance_0))
    (set-field! f_gameGlobalsFactory this (GameGlobalsFactory.jm_getInstance_0))
    (set-field! f_gdBehaviorUtil this (GDBehaviorUtil.jm_getInstance_0))
    (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
    (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
    (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
    (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
    (set-field! f_gdObjectsFactory this (GD0GDObjectsFactory.jm_getInstance_0))
    (set-field! f_imageResources this (GD0SpecialAnimationImageResources.jm_getInstance_0))
    (set-field! f_resources this (GD0SpecialAnimationGDResources.jm_getInstance_0))
    (set-field! f_abeClientInformation this (GDGameSoftwareInfo.jstatic_TEMP_HACK_CLIENT_INFORMATION))
    (set-field! f_scale this (JR.get-field f_scale (GD0LayoutUtil.jm_getInstance_0)))
    (set-field! f_halfScale this (JR.f32 (/ (JR.f32 (JR.get-field f_scale this)) 2.0)))
    (set-field! f_scaleTouchButtons this 1.0)
  (void))
(define (GD0ExternalAction0GDNodes.jnew_0)
  (define this (new GD0ExternalAction0GDNodes% [jclass "GD0ExternalAction0GDNodes"]))
  (GD0ExternalAction0GDNodes.jinit_0 this)
  this)

(define (GD0ExternalAction0GDNodes.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (when (eq? (GD0ExternalAction0GDNodes.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! GD0ExternalAction0GDNodes.jcell_instance (GD0ExternalAction0GDNodes.jnew_0))))
        (jreturn (GD0ExternalAction0GDNodes.jstatic_instance)))))



</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>#lang racket/base
;;objectsGroupsAsString=,,Enemy,
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas.node.action

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../org/allbinary/canvas/GameGlobalsFactory.rkt" (GameGlobalsFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/canvas/GD0LayoutUtil.rkt" (GD0LayoutUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/canvas/GD0GDObjectsFactory.rkt" (GD0GDObjectsFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/canvas/GD0SpecialAnimationGDResources.rkt" (GD0SpecialAnimationGDResources.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/canvas/GD0SpecialAnimationGlobals.rkt" (GD0SpecialAnimationGlobals.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/canvas/GD0SpecialAnimationImageResources.rkt" (GD0SpecialAnimationImageResources.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/canvas/GDExtensionGDNodes.rkt" (GDExtensionGDNodes.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/canvas/GDGameGlobals.rkt" (GDGameGlobals.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/canvas/GDGameSoftwareInfo.rkt" (GDGameSoftwareInfo.jstatic_TEMP_HACK_CLIENT_INFORMATION)])
(lazy-require ["../../../../../../org/allbinary/game/layer/behavior/GDBehaviorUtil.rkt" (GDBehaviorUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/graphics/color/SmallBasicColorCacheFactory.rkt" (SmallBasicColorCacheFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/graphics/color/BasicColorUtil.rkt" (BasicColorUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.rkt" (GameTickDisplayInfoSingleton.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/time/GameTickTimeDelayHelperFactory.rkt" (GameTickTimeDelayHelperFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/util/ArrayUtil.rkt" (ArrayUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory.rkt" (SmallIntegerSingletonFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/layout/GDUtil.rkt" (GDUtil.jm_getInstance_0)])
(provide (all-defined-out))

;LayoutExternalAction name=Phase1
(define GD0ExternalAction1GDNodes%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.action.GD0ExternalAction1GDNodes")
    (field [f_stringUtil JR.null])
    (field [f_EMPTY_STRING JR.null])
    (field [f_nullUtil JR.null])
    (field [f_arrayUtil JR.null])
    (field [f_basicColorUtil JR.null])
    (field [f_smallBasicColorCacheFactory JR.null])
    (field [f_pointFactory JR.null])
    (field [f_gameTickTimeDelayHelper JR.null])
    (field [f_gameTickDisplayInfoSingleton JR.null])
    (field [f_smallIntegerSingletonFactory JR.null])
    (field [f_gameGlobalsFactory JR.null])
    (field [f_gdBehaviorUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_gdObjectsFactory JR.null])
    (field [f_imageResources JR.null])
    (field [f_resources JR.null])
    (field [f_abeClientInformation JR.null])
    (field [f_scale 0.0])
    (field [f_halfScale 0.0])
    (field [f_scaleTouchButtons 0.0])))
(define (GD0ExternalAction1GDNodes.jclassValue) GD0ExternalAction1GDNodes%)
(JR.registerType "GD0ExternalAction1GDNodes" GD0ExternalAction1GDNodes%)

(define GD0ExternalAction1GDNodes.jcell_instance 'jnone)
(define (GD0ExternalAction1GDNodes.jstatic_instance)
  (when (eq? GD0ExternalAction1GDNodes.jcell_instance 'jnone) (set! GD0ExternalAction1GDNodes.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  GD0ExternalAction1GDNodes.jcell_instance)
(define (GD0ExternalAction1GDNodes.jsetstatic_instance value) (set! GD0ExternalAction1GDNodes.jcell_instance value))

(define (GD0ExternalAction1GDNodes.jinit_0 this)
    (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
    (set-field! f_EMPTY_STRING this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
    (set-field! f_arrayUtil this (ArrayUtil.jm_getInstance_0))
    (set-field! f_basicColorUtil this (BasicColorUtil.jm_getInstance_0))
    (set-field! f_smallBasicColorCacheFactory this (SmallBasicColorCacheFactory.jm_getInstance_0))
    (set-field! f_pointFactory this (PointFactory.jm_getInstance_0))
    (set-field! f_gameTickTimeDelayHelper this (GameTickTimeDelayHelperFactory.jm_getInstance_0))
    (set-field! f_gameTickDisplayInfoSingleton this (GameTickDisplayInfoSingleton.jm_getInstance_0))
    (set-field! f_smallIntegerSingletonFactory this (SmallIntegerSingletonFactory.jm_getInstance_0))
    (set-field! f_gameGlobalsFactory this (GameGlobalsFactory.jm_getInstance_0))
    (set-field! f_gdBehaviorUtil this (GDBehaviorUtil.jm_getInstance_0))
    (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
    (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
    (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
    (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
    (set-field! f_gdObjectsFactory this (GD0GDObjectsFactory.jm_getInstance_0))
    (set-field! f_imageResources this (GD0SpecialAnimationImageResources.jm_getInstance_0))
    (set-field! f_resources this (GD0SpecialAnimationGDResources.jm_getInstance_0))
    (set-field! f_abeClientInformation this (GDGameSoftwareInfo.jstatic_TEMP_HACK_CLIENT_INFORMATION))
    (set-field! f_scale this (JR.get-field f_scale (GD0LayoutUtil.jm_getInstance_0)))
    (set-field! f_halfScale this (JR.f32 (/ (JR.f32 (JR.get-field f_scale this)) 2.0)))
    (set-field! f_scaleTouchButtons this 1.0)
  (void))
(define (GD0ExternalAction1GDNodes.jnew_0)
  (define this (new GD0ExternalAction1GDNodes% [jclass "GD0ExternalAction1GDNodes"]))
  (GD0ExternalAction1GDNodes.jinit_0 this)
  this)

(define (GD0ExternalAction1GDNodes.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (when (eq? (GD0ExternalAction1GDNodes.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! GD0ExternalAction1GDNodes.jcell_instance (GD0ExternalAction1GDNodes.jnew_0))))
        (jreturn (GD0ExternalAction1GDNodes.jstatic_instance)))))



</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>#lang racket/base
;;objectsGroupsAsString=,,
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas.node.action

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../org/allbinary/game/layout/GDConfig.rkt" (GDConfig.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/canvas/GameGlobalsFactory.rkt" (GameGlobalsFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/canvas/GD1LayoutUtil.rkt" (GD1LayoutUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/canvas/GD1GDObjectsFactory.rkt" (GD1GDObjectsFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/canvas/GD1SpecialAnimationGDResources.rkt" (GD1SpecialAnimationGDResources.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/canvas/GD1SpecialAnimationGlobals.rkt" (GD1SpecialAnimationGlobals.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/canvas/GD1SpecialAnimationImageResources.rkt" (GD1SpecialAnimationImageResources.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/canvas/GDExtensionGDNodes.rkt" (GDExtensionGDNodes.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/canvas/GDGameGlobals.rkt" (GDGameGlobals.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/canvas/GDGameSoftwareInfo.rkt" (GDGameSoftwareInfo.jstatic_TEMP_HACK_CLIENT_INFORMATION)])
(lazy-require ["../../../../../../org/allbinary/game/layer/behavior/GDBehaviorUtil.rkt" (GDBehaviorUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/graphics/color/SmallBasicColorCacheFactory.rkt" (SmallBasicColorCacheFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/graphics/color/BasicColorUtil.rkt" (BasicColorUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.rkt" (GameTickDisplayInfoSingleton.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/time/GameTickTimeDelayHelperFactory.rkt" (GameTickTimeDelayHelperFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/util/ArrayUtil.rkt" (ArrayUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory.rkt" (SmallIntegerSingletonFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/layout/GDUtil.rkt" (GDUtil.jm_getInstance_0)])
(provide (all-defined-out))

;LayoutExternalAction name=Title
(define GD1ExternalAction0GDNodes%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.action.GD1ExternalAction0GDNodes")
    (field [f_stringUtil JR.null])
    (field [f_EMPTY_STRING JR.null])
    (field [f_nullUtil JR.null])
    (field [f_arrayUtil JR.null])
    (field [f_basicColorUtil JR.null])
    (field [f_smallBasicColorCacheFactory JR.null])
    (field [f_pointFactory JR.null])
    (field [f_gameTickTimeDelayHelper JR.null])
    (field [f_gameTickDisplayInfoSingleton JR.null])
    (field [f_smallIntegerSingletonFactory JR.null])
    (field [f_gameGlobalsFactory JR.null])
    (field [f_gdBehaviorUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_gdObjectsFactory JR.null])
    (field [f_imageResources JR.null])
    (field [f_resources JR.null])
    (field [f_abeClientInformation JR.null])
    (field [f_scale 0.0])
    (field [f_halfScale 0.0])
    (field [f_scaleTouchButtons 0.0])))
(define (GD1ExternalAction0GDNodes.jclassValue) GD1ExternalAction0GDNodes%)
(JR.registerType "GD1ExternalAction0GDNodes" GD1ExternalAction0GDNodes%)

(define GD1ExternalAction0GDNodes.jcell_instance 'jnone)
(define (GD1ExternalAction0GDNodes.jstatic_instance)
  (when (eq? GD1ExternalAction0GDNodes.jcell_instance 'jnone) (set! GD1ExternalAction0GDNodes.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  GD1ExternalAction0GDNodes.jcell_instance)
(define (GD1ExternalAction0GDNodes.jsetstatic_instance value) (set! GD1ExternalAction0GDNodes.jcell_instance value))

(define (GD1ExternalAction0GDNodes.jinit_0 this)
    (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
    (set-field! f_EMPTY_STRING this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
    (set-field! f_arrayUtil this (ArrayUtil.jm_getInstance_0))
    (set-field! f_basicColorUtil this (BasicColorUtil.jm_getInstance_0))
    (set-field! f_smallBasicColorCacheFactory this (SmallBasicColorCacheFactory.jm_getInstance_0))
    (set-field! f_pointFactory this (PointFactory.jm_getInstance_0))
    (set-field! f_gameTickTimeDelayHelper this (GameTickTimeDelayHelperFactory.jm_getInstance_0))
    (set-field! f_gameTickDisplayInfoSingleton this (GameTickDisplayInfoSingleton.jm_getInstance_0))
    (set-field! f_smallIntegerSingletonFactory this (SmallIntegerSingletonFactory.jm_getInstance_0))
    (set-field! f_gameGlobalsFactory this (GameGlobalsFactory.jm_getInstance_0))
    (set-field! f_gdBehaviorUtil this (GDBehaviorUtil.jm_getInstance_0))
    (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
    (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
    (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
    (set-field! f_globals this (GD1SpecialAnimationGlobals.jm_getInstance_0))
    (set-field! f_gdObjectsFactory this (GD1GDObjectsFactory.jm_getInstance_0))
    (set-field! f_imageResources this (GD1SpecialAnimationImageResources.jm_getInstance_0))
    (set-field! f_resources this (GD1SpecialAnimationGDResources.jm_getInstance_0))
    (set-field! f_abeClientInformation this (GDGameSoftwareInfo.jstatic_TEMP_HACK_CLIENT_INFORMATION))
    (set-field! f_scale this (JR.get-field f_scale (GD1LayoutUtil.jm_getInstance_0)))
    (set-field! f_halfScale this (JR.f32 (/ (JR.f32 (JR.get-field f_scale this)) 2.0)))
    (set-field! f_scaleTouchButtons this (JR.send (GDConfig.jm_getInstance_0) jm_getGameScale_3 (JR.f32 1.0) (JR.f32 1.0) (JR.f32 1.0)))
  (void))
(define (GD1ExternalAction0GDNodes.jnew_0)
  (define this (new GD1ExternalAction0GDNodes% [jclass "GD1ExternalAction0GDNodes"]))
  (GD1ExternalAction0GDNodes.jinit_0 this)
  this)

(define (GD1ExternalAction0GDNodes.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (when (eq? (GD1ExternalAction0GDNodes.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! GD1ExternalAction0GDNodes.jcell_instance (GD1ExternalAction0GDNodes.jnew_0))))
        (jreturn (GD1ExternalAction0GDNodes.jstatic_instance)))))



</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>#lang racket/base
;;objectsGroupsAsString=,,
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas.node.action

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../org/allbinary/game/layout/GDConfig.rkt" (GDConfig.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/canvas/GameGlobalsFactory.rkt" (GameGlobalsFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/canvas/GD1LayoutUtil.rkt" (GD1LayoutUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/canvas/GD1GDObjectsFactory.rkt" (GD1GDObjectsFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/canvas/GD1SpecialAnimationGDResources.rkt" (GD1SpecialAnimationGDResources.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/canvas/GD1SpecialAnimationGlobals.rkt" (GD1SpecialAnimationGlobals.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/canvas/GD1SpecialAnimationImageResources.rkt" (GD1SpecialAnimationImageResources.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/canvas/GDExtensionGDNodes.rkt" (GDExtensionGDNodes.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/canvas/GDGameGlobals.rkt" (GDGameGlobals.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/canvas/GDGameSoftwareInfo.rkt" (GDGameSoftwareInfo.jstatic_TEMP_HACK_CLIENT_INFORMATION)])
(lazy-require ["../../../../../../org/allbinary/game/layer/behavior/GDBehaviorUtil.rkt" (GDBehaviorUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/graphics/color/SmallBasicColorCacheFactory.rkt" (SmallBasicColorCacheFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/graphics/color/BasicColorUtil.rkt" (BasicColorUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.rkt" (GameTickDisplayInfoSingleton.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/time/GameTickTimeDelayHelperFactory.rkt" (GameTickTimeDelayHelperFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/util/ArrayUtil.rkt" (ArrayUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory.rkt" (SmallIntegerSingletonFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/layout/GDUtil.rkt" (GDUtil.jm_getInstance_0)])
(provide (all-defined-out))

;LayoutExternalAction name=Title
(define GD1ExternalAction1GDNodes%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.action.GD1ExternalAction1GDNodes")
    (field [f_stringUtil JR.null])
    (field [f_EMPTY_STRING JR.null])
    (field [f_nullUtil JR.null])
    (field [f_arrayUtil JR.null])
    (field [f_basicColorUtil JR.null])
    (field [f_smallBasicColorCacheFactory JR.null])
    (field [f_pointFactory JR.null])
    (field [f_gameTickTimeDelayHelper JR.null])
    (field [f_gameTickDisplayInfoSingleton JR.null])
    (field [f_smallIntegerSingletonFactory JR.null])
    (field [f_gameGlobalsFactory JR.null])
    (field [f_gdBehaviorUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_gdObjectsFactory JR.null])
    (field [f_imageResources JR.null])
    (field [f_resources JR.null])
    (field [f_abeClientInformation JR.null])
    (field [f_scale 0.0])
    (field [f_halfScale 0.0])
    (field [f_scaleTouchButtons 0.0])))
(define (GD1ExternalAction1GDNodes.jclassValue) GD1ExternalAction1GDNodes%)
(JR.registerType "GD1ExternalAction1GDNodes" GD1ExternalAction1GDNodes%)

(define GD1ExternalAction1GDNodes.jcell_instance 'jnone)
(define (GD1ExternalAction1GDNodes.jstatic_instance)
  (when (eq? GD1ExternalAction1GDNodes.jcell_instance 'jnone) (set! GD1ExternalAction1GDNodes.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  GD1ExternalAction1GDNodes.jcell_instance)
(define (GD1ExternalAction1GDNodes.jsetstatic_instance value) (set! GD1ExternalAction1GDNodes.jcell_instance value))

(define (GD1ExternalAction1GDNodes.jinit_0 this)
    (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
    (set-field! f_EMPTY_STRING this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
    (set-field! f_arrayUtil this (ArrayUtil.jm_getInstance_0))
    (set-field! f_basicColorUtil this (BasicColorUtil.jm_getInstance_0))
    (set-field! f_smallBasicColorCacheFactory this (SmallBasicColorCacheFactory.jm_getInstance_0))
    (set-field! f_pointFactory this (PointFactory.jm_getInstance_0))
    (set-field! f_gameTickTimeDelayHelper this (GameTickTimeDelayHelperFactory.jm_getInstance_0))
    (set-field! f_gameTickDisplayInfoSingleton this (GameTickDisplayInfoSingleton.jm_getInstance_0))
    (set-field! f_smallIntegerSingletonFactory this (SmallIntegerSingletonFactory.jm_getInstance_0))
    (set-field! f_gameGlobalsFactory this (GameGlobalsFactory.jm_getInstance_0))
    (set-field! f_gdBehaviorUtil this (GDBehaviorUtil.jm_getInstance_0))
    (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
    (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
    (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
    (set-field! f_globals this (GD1SpecialAnimationGlobals.jm_getInstance_0))
    (set-field! f_gdObjectsFactory this (GD1GDObjectsFactory.jm_getInstance_0))
    (set-field! f_imageResources this (GD1SpecialAnimationImageResources.jm_getInstance_0))
    (set-field! f_resources this (GD1SpecialAnimationGDResources.jm_getInstance_0))
    (set-field! f_abeClientInformation this (GDGameSoftwareInfo.jstatic_TEMP_HACK_CLIENT_INFORMATION))
    (set-field! f_scale this (JR.get-field f_scale (GD1LayoutUtil.jm_getInstance_0)))
    (set-field! f_halfScale this (JR.f32 (/ (JR.f32 (JR.get-field f_scale this)) 2.0)))
    (set-field! f_scaleTouchButtons this (JR.send (GDConfig.jm_getInstance_0) jm_getGameScale_3 (JR.f32 1.0) (JR.f32 1.0) (JR.f32 1.0)))
  (void))
(define (GD1ExternalAction1GDNodes.jnew_0)
  (define this (new GD1ExternalAction1GDNodes% [jclass "GD1ExternalAction1GDNodes"]))
  (GD1ExternalAction1GDNodes.jinit_0 this)
  this)

(define (GD1ExternalAction1GDNodes.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (when (eq? (GD1ExternalAction1GDNodes.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! GD1ExternalAction1GDNodes.jcell_instance (GD1ExternalAction1GDNodes.jnew_0))))
        (jreturn (GD1ExternalAction1GDNodes.jstatic_instance)))))



</xsl:text>
</xsl:template>
</xsl:stylesheet>
