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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameLevelBuilder</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#lang racket/base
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
;; package org.allbinary.game.level

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/layer/LayerInterfaceVisitor.rkt")
(lazy-require ["../../../../org/allbinary/game/ai/ArtificialIntelligenceInterfaceFactoryInterfaceFactory.rkt" (ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/canvas/GD0LayoutUtil.rkt" (GD0LayoutUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/special/TempNoMapMovementBehavior.rkt" (TempNoMapMovementBehavior.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/special/TempMovementBehaviorFactory.rkt" (TempMovementBehaviorFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/gd/resource/GDResources.rkt" (GDResources.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/layer/LayerInterfaceFactory.rkt" (LayerInterfaceFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/layer/LayerInterfaceVisitor.rkt"))

(define GDGamePhase1LevelBuilder%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.level.GDGamePhase1LevelBuilder")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_commonSeps JR.null])
    (field [f_COLORS JR.null])
    (field [f_gdResources JR.null])
    (field [f_layerManager JR.null])
    (field [f_generatedWidth 0])
    (field [f_generatedHeight 0])
    (define/public (jm_init_0)
    (let ([_scale JR.null][_scaleLayout JR.null][_scaleTouchButtons JR.null][_layerInterfaceFactory JR.null][_artificialIntelligenceInterfaceFactoryInterfaceFactory JR.null])
      (let/ec jreturn
        (set! _scale (JR.get-field f_scale (GD0LayoutUtil.jm_getInstance_0)))
        (set! _scaleLayout 1)
        (set! _scaleTouchButtons (JR.f32 1.0))
        (set! _layerInterfaceFactory (LayerInterfaceFactory.jm_getInstance_0))
        (JR.send _layerInterfaceFactory jm_init_0)
        (JR.set-field! f_movementBehavior (TempMovementBehaviorFactory.jm_getInstance_0) (TempNoMapMovementBehavior.jm_getInstance_0))
        (set! _artificialIntelligenceInterfaceFactoryInterfaceFactory (ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jm_getInstance_0))
        (JR.send _artificialIntelligenceInterfaceFactoryInterfaceFactory jm_clear_0))))
    (define/public (jm_build_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_init_0))))
    (define/public (jm_visit_1 _layerInterface)
    (let ()
      (let/ec jreturn
        (JR.send _layerInterface jm_setVisible_1 #t)
        (JR.send (JR.get-field f_layerManager this) jm_append_1 _layerInterface))))))
(define (GDGamePhase1LevelBuilder.jclassValue) GDGamePhase1LevelBuilder%)
(JR.registerType "GDGamePhase1LevelBuilder" GDGamePhase1LevelBuilder%)

(define (GDGamePhase1LevelBuilder.jinit_1 this _layerManager)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_commonSeps this (CommonSeps.jm_getInstance_0))
    (set-field! f_COLORS this (vector (JR.get-field f_RED (BasicColorFactory.jm_getInstance_0)) (JR.get-field f_GREEN (BasicColorFactory.jm_getInstance_0))))
    (set-field! f_gdResources this (GDResources.jm_getInstance_0))
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_layerManager this _layerManager))))
(define (GDGamePhase1LevelBuilder.jnew_1 _layerManager)
  (define this (new GDGamePhase1LevelBuilder% [jclass "GDGamePhase1LevelBuilder"]))
  (GDGamePhase1LevelBuilder.jinit_1 this _layerManager)
  this)



</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>#lang racket/base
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
;; package org.allbinary.game.level

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/layer/LayerInterfaceVisitor.rkt")
(lazy-require ["../../../../org/allbinary/game/ai/ArtificialIntelligenceInterfaceFactoryInterfaceFactory.rkt" (ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/canvas/GD1LayoutUtil.rkt" (GD1LayoutUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/special/TempNoMapMovementBehavior.rkt" (TempNoMapMovementBehavior.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/special/TempMovementBehaviorFactory.rkt" (TempMovementBehaviorFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/gd/resource/GDResources.rkt" (GDResources.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/layer/LayerInterfaceFactory.rkt" (LayerInterfaceFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layout/GDConfig.rkt" (GDConfig.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/layer/LayerInterfaceVisitor.rkt"))

(define GDGameTitleLevelBuilder%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.level.GDGameTitleLevelBuilder")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_commonSeps JR.null])
    (field [f_COLORS JR.null])
    (field [f_gdResources JR.null])
    (field [f_layerManager JR.null])
    (field [f_generatedWidth 0])
    (field [f_generatedHeight 0])
    (define/public (jm_init_0)
    (let ([_scale JR.null][_scaleLayout JR.null][_scaleTouchButtons JR.null][_layerInterfaceFactory JR.null][_artificialIntelligenceInterfaceFactoryInterfaceFactory JR.null])
      (let/ec jreturn
        (set! _scale (JR.get-field f_scale (GD1LayoutUtil.jm_getInstance_0)))
        (set! _scaleLayout 1)
        (set! _scaleTouchButtons (JR.send (GDConfig.jm_getInstance_0) jm_getGameScale_3 (JR.f32 1.0) (JR.f32 1.0) (JR.f32 1.0)))
        (set! _layerInterfaceFactory (LayerInterfaceFactory.jm_getInstance_0))
        (JR.send _layerInterfaceFactory jm_init_0)
        (JR.set-field! f_movementBehavior (TempMovementBehaviorFactory.jm_getInstance_0) (TempNoMapMovementBehavior.jm_getInstance_0))
        (set! _artificialIntelligenceInterfaceFactoryInterfaceFactory (ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jm_getInstance_0))
        (JR.send _artificialIntelligenceInterfaceFactoryInterfaceFactory jm_clear_0))))
    (define/public (jm_build_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_init_0))))
    (define/public (jm_visit_1 _layerInterface)
    (let ()
      (let/ec jreturn
        (JR.send _layerInterface jm_setVisible_1 #t)
        (JR.send (JR.get-field f_layerManager this) jm_append_1 _layerInterface))))))
(define (GDGameTitleLevelBuilder.jclassValue) GDGameTitleLevelBuilder%)
(JR.registerType "GDGameTitleLevelBuilder" GDGameTitleLevelBuilder%)

(define (GDGameTitleLevelBuilder.jinit_1 this _layerManager)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_commonSeps this (CommonSeps.jm_getInstance_0))
    (set-field! f_COLORS this (vector (JR.get-field f_RED (BasicColorFactory.jm_getInstance_0)) (JR.get-field f_GREEN (BasicColorFactory.jm_getInstance_0))))
    (set-field! f_gdResources this (GDResources.jm_getInstance_0))
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_layerManager this _layerManager))))
(define (GDGameTitleLevelBuilder.jnew_1 _layerManager)
  (define this (new GDGameTitleLevelBuilder% [jclass "GDGameTitleLevelBuilder"]))
  (GDGameTitleLevelBuilder.jinit_1 this _layerManager)
  this)



</xsl:text>
</xsl:template>
</xsl:stylesheet>
