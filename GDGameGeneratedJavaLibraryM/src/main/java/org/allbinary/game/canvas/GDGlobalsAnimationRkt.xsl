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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGlobalsAnimation</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#lang racket/base
;;objectsGroupsAsString=,
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./GDSpecialAnimation.rkt")
(lazy-require ["../../../../org/allbinary/game/canvas/GDExtensionGDNodes.rkt" (GDExtensionGDNodes.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layout/GDUtil.rkt" (GDUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/color/BasicColorSetUtil.rkt" (BasicColorSetUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/ArrayUtil.rkt" (ArrayUtil.jm_getInstance_0)])
(lazy-require ["./GDGameGlobals.rkt" (GDGameGlobals.jm_getInstance_0)])
(provide (all-defined-out))

;Game name=</xsl:text><xsl:value-of select="/game/properties/name"/><xsl:text>
(define GDGlobalsSpecialAnimation%
  (class GDSpecialAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDGlobalsSpecialAnimation")
    (field [f_nullUtil JR.null])
    (field [f_arrayUtil JR.null])
    (field [f_pointFactory JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (define/public (jm_process_1 _timeDelta)
    (let ([_size JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)) _e)))])
            (set! _size 0)))))
    (define/public (jm_paint_3 _graphics _x _y)
    (let ([_basicColorUtil JR.null])
      (let/ec jreturn
        (set! _basicColorUtil (BasicColorSetUtil.jm_getInstance_0))
        (JR.send _basicColorUtil jm_setBasicColorP3_3 _graphics (JR.get-field f_RED (BasicColorFactory.jm_getInstance_0)) (JR.valueCall (JR.get-field f_RED (BasicColorFactory.jm_getInstance_0)) 'jm_intValue_0)))))))
(define (GDGlobalsSpecialAnimation.jclassValue) GDGlobalsSpecialAnimation%)
(JR.registerType "GDGlobalsSpecialAnimation" GDGlobalsSpecialAnimation%)

(JR.registerClass! GDGlobalsSpecialAnimation% GDSpecialAnimation% #f)

(define GDGlobalsSpecialAnimation.jcell_instance 'jnone)
(define (GDGlobalsSpecialAnimation.jstatic_instance)
  (JR.clinitChain GDSpecialAnimation%)
  (when (eq? GDGlobalsSpecialAnimation.jcell_instance 'jnone) (set! GDGlobalsSpecialAnimation.jcell_instance (GDGlobalsSpecialAnimation.jnew_0)))
  GDGlobalsSpecialAnimation.jcell_instance)
(define (GDGlobalsSpecialAnimation.jsetstatic_instance value)
  (JR.clinitChain GDSpecialAnimation%) (set! GDGlobalsSpecialAnimation.jcell_instance value))

(define (GDGlobalsSpecialAnimation.jinit_0 this)
  (GDSpecialAnimation.jinit_0 this)
    (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
    (set-field! f_arrayUtil this (ArrayUtil.jm_getInstance_0))
    (set-field! f_pointFactory this (PointFactory.jm_getInstance_0))
    (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
    (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
    (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this))))))
(define (GDGlobalsSpecialAnimation.jnew_0)
  (JR.clinitChain GDSpecialAnimation%)
  (define this (new GDGlobalsSpecialAnimation% [jclass "GDGlobalsSpecialAnimation"]))
  (GDGlobalsSpecialAnimation.jinit_0 this)
  this)

(define (GDGlobalsSpecialAnimation.jm_getInstance_0)
  (JR.clinitChain GDSpecialAnimation%)
    (let ()
      (let/ec jreturn
        (jreturn (GDGlobalsSpecialAnimation.jstatic_instance)))))



</xsl:text>
</xsl:template>
</xsl:stylesheet>
