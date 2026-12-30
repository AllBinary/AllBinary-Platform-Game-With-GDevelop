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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GameMusicFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#lang racket/base
;;game
;; Generated Code Do Not Modify
;; package org.allbinary.media.audio

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(provide (all-defined-out))

;Layout name=Phase1
(define GD0GameMusicFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.audio.GD0GameMusicFactory")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_soundList JR.null])))
(define (GD0GameMusicFactory.jclassValue) GD0GameMusicFactory%)
(JR.registerType "GD0GameMusicFactory" GD0GameMusicFactory%)

(define GD0GameMusicFactory.jcell_instance 'jnone)
(define (GD0GameMusicFactory.jstatic_instance)
  (when (eq? GD0GameMusicFactory.jcell_instance 'jnone) (set! GD0GameMusicFactory.jcell_instance (GD0GameMusicFactory.jnew_0)))
  GD0GameMusicFactory.jcell_instance)
(define (GD0GameMusicFactory.jsetstatic_instance value) (set! GD0GameMusicFactory.jcell_instance value))

(define (GD0GameMusicFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_soundList this (BasicArrayListD.jnew_0))
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))))))
(define (GD0GameMusicFactory.jnew_0)
  (define this (new GD0GameMusicFactory% [jclass "GD0GameMusicFactory"]))
  (GD0GameMusicFactory.jinit_0 this)
  this)

(define (GD0GameMusicFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (GD0GameMusicFactory.jstatic_instance)))))



</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>#lang racket/base
;;game
;; Generated Code Do Not Modify
;; package org.allbinary.media.audio

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(provide (all-defined-out))

;Layout name=Title
(define GD1GameMusicFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.audio.GD1GameMusicFactory")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_soundList JR.null])))
(define (GD1GameMusicFactory.jclassValue) GD1GameMusicFactory%)
(JR.registerType "GD1GameMusicFactory" GD1GameMusicFactory%)

(define GD1GameMusicFactory.jcell_instance 'jnone)
(define (GD1GameMusicFactory.jstatic_instance)
  (when (eq? GD1GameMusicFactory.jcell_instance 'jnone) (set! GD1GameMusicFactory.jcell_instance (GD1GameMusicFactory.jnew_0)))
  GD1GameMusicFactory.jcell_instance)
(define (GD1GameMusicFactory.jsetstatic_instance value) (set! GD1GameMusicFactory.jcell_instance value))

(define (GD1GameMusicFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_soundList this (BasicArrayListD.jnew_0))
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))))))
(define (GD1GameMusicFactory.jnew_0)
  (define this (new GD1GameMusicFactory% [jclass "GD1GameMusicFactory"]))
  (GD1GameMusicFactory.jinit_0 this)
  this)

(define (GD1GameMusicFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (GD1GameMusicFactory.jstatic_instance)))))



</xsl:text>
</xsl:template>
</xsl:stylesheet>
