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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDExtensionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/animation/special/SpecialAnimation.rkt")
(lazy-require ["../../../../org/allbinary/game/layout/GDUtil.rkt" (GDUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/animation/AnimationBehavior.rkt" (AnimationBehavior.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layout/GDNodeStatsFactory.rkt" (GDNodeStatsFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/ArrayUtil.rkt" (ArrayUtil.jm_getInstance_0)])
(lazy-require ["./GDGameGlobals.rkt" (GDGameGlobals.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/special/SpecialAnimation.rkt"))

;Current exclusion list (Used by RPG) - TextInputVirtualKeyboard, TouchScreen, PanelSpriteSlider, MirrorFillBarExtension, SpriteMultitouchJoystick'
(define GDExtensionGDNodes%
  (class SpecialAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDExtensionGDNodes")
    (field [f_stringUtil JR.null])
    (field [f_nullUtil JR.null])
    (field [f_arrayUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdNodeStatsFactory JR.null])
    (define/public (jm_mod_2 _value _mod)
    (let ()
      (let/ec jreturn
        (jreturn (JR.irem _value _mod)))))
    (define/public (jm_round_1 jp1)
      (cond
        [(and (exact-integer? jp1))
         ((lambda (_value)
    (let ()
      (let/ec jreturn
        (jreturn _value)))) jp1)]
        [(and (exact-integer? jp1))
         ((lambda (_value)
    (let ()
      (let/ec jreturn
        (jreturn _value)))) jp1)]
        [else
         ((lambda (_value)
    (let ()
      (let/ec jreturn
        (jreturn (JR.f32 (JR.round JR.d2i _value)))))) jp1)]))
    (define/public (jm_GetArgumentAsNumber_1 _value)
    (let ()
      (let/ec jreturn
        (jreturn _value))))))
(define (GDExtensionGDNodes.jclassValue) GDExtensionGDNodes%)
(JR.registerType "GDExtensionGDNodes" GDExtensionGDNodes%)

(JR.registerClass! GDExtensionGDNodes% SpecialAnimation% #f)

(define GDExtensionGDNodes.jcell_instance 'jnone)
(define (GDExtensionGDNodes.jstatic_instance)
  (JR.clinitChain SpecialAnimation%)
  (when (eq? GDExtensionGDNodes.jcell_instance 'jnone) (set! GDExtensionGDNodes.jcell_instance (GDExtensionGDNodes.jnew_0)))
  GDExtensionGDNodes.jcell_instance)
(define (GDExtensionGDNodes.jsetstatic_instance value)
  (JR.clinitChain SpecialAnimation%) (set! GDExtensionGDNodes.jcell_instance value))

(define (GDExtensionGDNodes.jinit_0 this)
  (SpecialAnimation.jinit_1 this (AnimationBehavior.jm_getInstance_0))
    (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
    (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
    (set-field! f_arrayUtil this (ArrayUtil.jm_getInstance_0))
    (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
    (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
    (set-field! f_gdNodeStatsFactory this (GDNodeStatsFactory.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void)
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_END (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))))))
(define (GDExtensionGDNodes.jnew_0)
  (JR.clinitChain SpecialAnimation%)
  (define this (new GDExtensionGDNodes% [jclass "GDExtensionGDNodes"]))
  (GDExtensionGDNodes.jinit_0 this)
  this)

(define (GDExtensionGDNodes.jm_getInstance_0)
  (JR.clinitChain SpecialAnimation%)
    (let ()
      (let/ec jreturn
        (jreturn (GDExtensionGDNodes.jstatic_instance)))))



</xsl:text>
</xsl:template>
</xsl:stylesheet>
