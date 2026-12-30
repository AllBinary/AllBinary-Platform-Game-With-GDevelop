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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GameSoundsFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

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
(lazy-require ["../../../../org/allbinary/game/gd/resource/GDLowrandomSound.rkt" (GDLowrandomSound.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/gd/resource/GDLaserretro004Sound.rkt" (GDLaserretro004Sound.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/gd/resource/GDBombLaserretro003Sound.rkt" (GDBombLaserretro003Sound.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/gd/resource/GDTwotone2Sound.rkt" (GDTwotone2Sound.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/gd/resource/GDRetroExplosionShort07Sound.rkt" (GDRetroExplosionShort07Sound.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/gd/resource/GDRetroExplosionShort08Sound.rkt" (GDRetroExplosionShort08Sound.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/gd/resource/GDRetroExplosionShort10Sound.rkt" (GDRetroExplosionShort10Sound.jm_getInstance_0)])
(provide (all-defined-out))

;Layout name=Phase1
(define GD0GameSoundsFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.audio.GD0GameSoundsFactory")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_soundList JR.null])))
(define (GD0GameSoundsFactory.jclassValue) GD0GameSoundsFactory%)
(JR.registerType "GD0GameSoundsFactory" GD0GameSoundsFactory%)

(define GD0GameSoundsFactory.jcell_instance 'jnone)
(define (GD0GameSoundsFactory.jstatic_instance)
  (when (eq? GD0GameSoundsFactory.jcell_instance 'jnone) (set! GD0GameSoundsFactory.jcell_instance (GD0GameSoundsFactory.jnew_0)))
  GD0GameSoundsFactory.jcell_instance)
(define (GD0GameSoundsFactory.jsetstatic_instance value) (set! GD0GameSoundsFactory.jcell_instance value))

(define (GD0GameSoundsFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_soundList this (BasicArrayListD.jnew_0))
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
            (JR.send (JR.get-field f_soundList this) jm_add_1 (GDLowrandomSound.jm_getInstance_0))
            (JR.send (JR.get-field f_soundList this) jm_add_1 (GDLaserretro004Sound.jm_getInstance_0))
            (JR.send (JR.get-field f_soundList this) jm_add_1 (GDBombLaserretro003Sound.jm_getInstance_0))
            (JR.send (JR.get-field f_soundList this) jm_add_1 (GDTwotone2Sound.jm_getInstance_0))
            (JR.send (JR.get-field f_soundList this) jm_add_1 (GDRetroExplosionShort07Sound.jm_getInstance_0))
            (JR.send (JR.get-field f_soundList this) jm_add_1 (GDRetroExplosionShort08Sound.jm_getInstance_0))
            (JR.send (JR.get-field f_soundList this) jm_add_1 (GDRetroExplosionShort10Sound.jm_getInstance_0))))))
(define (GD0GameSoundsFactory.jnew_0)
  (define this (new GD0GameSoundsFactory% [jclass "GD0GameSoundsFactory"]))
  (GD0GameSoundsFactory.jinit_0 this)
  this)

(define (GD0GameSoundsFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (GD0GameSoundsFactory.jstatic_instance)))))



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
(define GD1GameSoundsFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.audio.GD1GameSoundsFactory")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_soundList JR.null])))
(define (GD1GameSoundsFactory.jclassValue) GD1GameSoundsFactory%)
(JR.registerType "GD1GameSoundsFactory" GD1GameSoundsFactory%)

(define GD1GameSoundsFactory.jcell_instance 'jnone)
(define (GD1GameSoundsFactory.jstatic_instance)
  (when (eq? GD1GameSoundsFactory.jcell_instance 'jnone) (set! GD1GameSoundsFactory.jcell_instance (GD1GameSoundsFactory.jnew_0)))
  GD1GameSoundsFactory.jcell_instance)
(define (GD1GameSoundsFactory.jsetstatic_instance value) (set! GD1GameSoundsFactory.jcell_instance value))

(define (GD1GameSoundsFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_soundList this (BasicArrayListD.jnew_0))
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))))))
(define (GD1GameSoundsFactory.jnew_0)
  (define this (new GD1GameSoundsFactory% [jclass "GD1GameSoundsFactory"]))
  (GD1GameSoundsFactory.jinit_0 this)
  this)

(define (GD1GameSoundsFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (GD1GameSoundsFactory.jstatic_instance)))))



</xsl:text>
</xsl:template>
</xsl:stylesheet>
