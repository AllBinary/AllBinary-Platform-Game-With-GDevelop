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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGlobalsGDObjectsFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#lang racket/base
;;objectsGroupsAsString=,
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/game/layout/GDObject.rkt")
(lazy-require ["../../../../org/allbinary/game/layout/GDUtil.rkt" (GDUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/canvas/GDExtensionGDNodes.rkt" (GDExtensionGDNodes.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/behavior/GDBehaviorUtil.rkt" (GDBehaviorUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/TsUtil.rkt" (TsUtil.jm_getInstance_0)])
(lazy-require ["./GDGameGlobals.rkt" (GDGameGlobals.jm_getInstance_0)])
(provide (all-defined-out))

(define GDGlobalsGDObjectsFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDGlobalsGDObjectsFactory")
    (field [f_logUtil JR.null])
    (field [f_stringUtil JR.null])
    (field [f_gdBehaviorUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])))
(define (GDGlobalsGDObjectsFactory.jclassValue) GDGlobalsGDObjectsFactory%)
(JR.registerType "GDGlobalsGDObjectsFactory" GDGlobalsGDObjectsFactory%)

(define GDGlobalsGDObjectsFactory.jcell_instance 'jnone)
(define (GDGlobalsGDObjectsFactory.jstatic_instance)
  (when (eq? GDGlobalsGDObjectsFactory.jcell_instance 'jnone) (set! GDGlobalsGDObjectsFactory.jcell_instance (GDGlobalsGDObjectsFactory.jnew_0)))
  GDGlobalsGDObjectsFactory.jcell_instance)
(define (GDGlobalsGDObjectsFactory.jsetstatic_instance value) (set! GDGlobalsGDObjectsFactory.jcell_instance value))

(define (GDGlobalsGDObjectsFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
    (set-field! f_gdBehaviorUtil this (GDBehaviorUtil.jm_getInstance_0))
    (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
    (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
    (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (GDGlobalsGDObjectsFactory.jnew_0)
  (define this (new GDGlobalsGDObjectsFactory% [jclass "GDGlobalsGDObjectsFactory"]))
  (GDGlobalsGDObjectsFactory.jinit_0 this)
  this)

(define (GDGlobalsGDObjectsFactory.jm_getInstanceOrCreate_0)
    (let ()
      (let/ec jreturn
        (jreturn (GDGlobalsGDObjectsFactory.jstatic_instance)))))

(define (GDGlobalsGDObjectsFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (GDGlobalsGDObjectsFactory.jstatic_instance)))))

;ObjectsGroups - GDObject
(define GDGlobalsGDObjectsFactory_Enemy%
  (class GDObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDGlobalsGDObjectsFactory_Enemy")
    (field [f_jouter JR.null])
    (field [f_stringUtil JR.null])
    (field [f_tsUtil JR.null])
    (define/override (jm_reset_0)
    (let ()
      (let/ec jreturn
            (JR.send (JR.get-field f_initialVariables this) jm_reset_0))))))
(define (GDGlobalsGDObjectsFactory_Enemy.jclassValue) GDGlobalsGDObjectsFactory_Enemy%)
(JR.registerType "GDGlobalsGDObjectsFactory_Enemy" GDGlobalsGDObjectsFactory_Enemy%)

(JR.registerClass! GDGlobalsGDObjectsFactory_Enemy% GDObject% #f)

(define (GDGlobalsGDObjectsFactory_Enemy.jinit_5 this _jouter _width _height _name _type)
  (GDObject.jinit_4 this _width _height _name _type)
        
        (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
        (set-field! f_tsUtil this (TsUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GDGlobalsGDObjectsFactory_Enemy.jnew_5 _jouter _width _height _name _type)
  (JR.clinitChain GDObject%)
  (define this (new GDGlobalsGDObjectsFactory_Enemy% [jclass "GDGlobalsGDObjectsFactory_Enemy"]))
  (GDGlobalsGDObjectsFactory_Enemy.jinit_5 this _jouter _width _height _name _type)
  this)




</xsl:text>
</xsl:template>
</xsl:stylesheet>
