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
<xsl:when test="$GDNAME='BombLaserretro003'"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$GDNAME='Laserretro004'"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:when test="$GDNAME='Lowrandom'"><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$GDNAME='RetroExplosionShort07'"><xsl:call-template name="fragment3"/></xsl:when>
<xsl:when test="$GDNAME='RetroExplosionShort08'"><xsl:call-template name="fragment4"/></xsl:when>
<xsl:when test="$GDNAME='RetroExplosionShort10'"><xsl:call-template name="fragment5"/></xsl:when>
<xsl:when test="$GDNAME='Twotone2'"><xsl:call-template name="fragment6"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDSound</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.gd.resource

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/media/audio/CompositeSound.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/media/audio/CompositeSound.rkt"))

(define GDBombLaserretro003Sound%
  (class CompositeSound%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.gd.resource.GDBombLaserretro003Sound")
    (define/override (jm_getDuration_0)
    (let ()
      (let/ec jreturn
        (jreturn 0))))))
(define (GDBombLaserretro003Sound.jclassValue) GDBombLaserretro003Sound%)
(JR.registerType "GDBombLaserretro003Sound" GDBombLaserretro003Sound%)

(JR.registerClass! GDBombLaserretro003Sound% CompositeSound% #f)

(define GDBombLaserretro003Sound.jcell_soundInterface 'jnone)
(define (GDBombLaserretro003Sound.jstatic_soundInterface)
  (JR.clinitChain CompositeSound%)
  (when (eq? GDBombLaserretro003Sound.jcell_soundInterface 'jnone) (set! GDBombLaserretro003Sound.jcell_soundInterface (GDBombLaserretro003Sound.jnew_0)))
  GDBombLaserretro003Sound.jcell_soundInterface)
(define (GDBombLaserretro003Sound.jsetstatic_soundInterface value)
  (JR.clinitChain CompositeSound%) (set! GDBombLaserretro003Sound.jcell_soundInterface value))

(define (GDBombLaserretro003Sound.jinit_0 this)
  (CompositeSound.jinit_1 this "resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")
    (let ()
      (let/ec jreturn
        (void))))
(define (GDBombLaserretro003Sound.jnew_0)
  (JR.clinitChain CompositeSound%)
  (define this (new GDBombLaserretro003Sound% [jclass "GDBombLaserretro003Sound"]))
  (GDBombLaserretro003Sound.jinit_0 this)
  this)

(define (GDBombLaserretro003Sound.jm_getInstance_0)
  (JR.clinitChain CompositeSound%)
    (let ()
      (let/ec jreturn
        (jreturn (GDBombLaserretro003Sound.jstatic_soundInterface)))))



</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.gd.resource

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/media/audio/CompositeSound.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/media/audio/CompositeSound.rkt"))

(define GDLaserretro004Sound%
  (class CompositeSound%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.gd.resource.GDLaserretro004Sound")
    (define/override (jm_getDuration_0)
    (let ()
      (let/ec jreturn
        (jreturn 0))))))
(define (GDLaserretro004Sound.jclassValue) GDLaserretro004Sound%)
(JR.registerType "GDLaserretro004Sound" GDLaserretro004Sound%)

(JR.registerClass! GDLaserretro004Sound% CompositeSound% #f)

(define GDLaserretro004Sound.jcell_soundInterface 'jnone)
(define (GDLaserretro004Sound.jstatic_soundInterface)
  (JR.clinitChain CompositeSound%)
  (when (eq? GDLaserretro004Sound.jcell_soundInterface 'jnone) (set! GDLaserretro004Sound.jcell_soundInterface (GDLaserretro004Sound.jnew_0)))
  GDLaserretro004Sound.jcell_soundInterface)
(define (GDLaserretro004Sound.jsetstatic_soundInterface value)
  (JR.clinitChain CompositeSound%) (set! GDLaserretro004Sound.jcell_soundInterface value))

(define (GDLaserretro004Sound.jinit_0 this)
  (CompositeSound.jinit_1 this "resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")
    (let ()
      (let/ec jreturn
        (void))))
(define (GDLaserretro004Sound.jnew_0)
  (JR.clinitChain CompositeSound%)
  (define this (new GDLaserretro004Sound% [jclass "GDLaserretro004Sound"]))
  (GDLaserretro004Sound.jinit_0 this)
  this)

(define (GDLaserretro004Sound.jm_getInstance_0)
  (JR.clinitChain CompositeSound%)
    (let ()
      (let/ec jreturn
        (jreturn (GDLaserretro004Sound.jstatic_soundInterface)))))



</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.gd.resource

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/media/audio/CompositeSound.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/media/audio/CompositeSound.rkt"))

(define GDLowrandomSound%
  (class CompositeSound%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.gd.resource.GDLowrandomSound")
    (define/override (jm_getDuration_0)
    (let ()
      (let/ec jreturn
        (jreturn 0))))))
(define (GDLowrandomSound.jclassValue) GDLowrandomSound%)
(JR.registerType "GDLowrandomSound" GDLowrandomSound%)

(JR.registerClass! GDLowrandomSound% CompositeSound% #f)

(define GDLowrandomSound.jcell_soundInterface 'jnone)
(define (GDLowrandomSound.jstatic_soundInterface)
  (JR.clinitChain CompositeSound%)
  (when (eq? GDLowrandomSound.jcell_soundInterface 'jnone) (set! GDLowrandomSound.jcell_soundInterface (GDLowrandomSound.jnew_0)))
  GDLowrandomSound.jcell_soundInterface)
(define (GDLowrandomSound.jsetstatic_soundInterface value)
  (JR.clinitChain CompositeSound%) (set! GDLowrandomSound.jcell_soundInterface value))

(define (GDLowrandomSound.jinit_0 this)
  (CompositeSound.jinit_1 this "resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")
    (let ()
      (let/ec jreturn
        (void))))
(define (GDLowrandomSound.jnew_0)
  (JR.clinitChain CompositeSound%)
  (define this (new GDLowrandomSound% [jclass "GDLowrandomSound"]))
  (GDLowrandomSound.jinit_0 this)
  this)

(define (GDLowrandomSound.jm_getInstance_0)
  (JR.clinitChain CompositeSound%)
    (let ()
      (let/ec jreturn
        (jreturn (GDLowrandomSound.jstatic_soundInterface)))))



</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.gd.resource

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/media/audio/CompositeSound.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/media/audio/CompositeSound.rkt"))

(define GDRetroExplosionShort07Sound%
  (class CompositeSound%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.gd.resource.GDRetroExplosionShort07Sound")
    (define/override (jm_getDuration_0)
    (let ()
      (let/ec jreturn
        (jreturn 0))))))
(define (GDRetroExplosionShort07Sound.jclassValue) GDRetroExplosionShort07Sound%)
(JR.registerType "GDRetroExplosionShort07Sound" GDRetroExplosionShort07Sound%)

(JR.registerClass! GDRetroExplosionShort07Sound% CompositeSound% #f)

(define GDRetroExplosionShort07Sound.jcell_soundInterface 'jnone)
(define (GDRetroExplosionShort07Sound.jstatic_soundInterface)
  (JR.clinitChain CompositeSound%)
  (when (eq? GDRetroExplosionShort07Sound.jcell_soundInterface 'jnone) (set! GDRetroExplosionShort07Sound.jcell_soundInterface (GDRetroExplosionShort07Sound.jnew_0)))
  GDRetroExplosionShort07Sound.jcell_soundInterface)
(define (GDRetroExplosionShort07Sound.jsetstatic_soundInterface value)
  (JR.clinitChain CompositeSound%) (set! GDRetroExplosionShort07Sound.jcell_soundInterface value))

(define (GDRetroExplosionShort07Sound.jinit_0 this)
  (CompositeSound.jinit_1 this "resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")
    (let ()
      (let/ec jreturn
        (void))))
(define (GDRetroExplosionShort07Sound.jnew_0)
  (JR.clinitChain CompositeSound%)
  (define this (new GDRetroExplosionShort07Sound% [jclass "GDRetroExplosionShort07Sound"]))
  (GDRetroExplosionShort07Sound.jinit_0 this)
  this)

(define (GDRetroExplosionShort07Sound.jm_getInstance_0)
  (JR.clinitChain CompositeSound%)
    (let ()
      (let/ec jreturn
        (jreturn (GDRetroExplosionShort07Sound.jstatic_soundInterface)))))



</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.gd.resource

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/media/audio/CompositeSound.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/media/audio/CompositeSound.rkt"))

(define GDRetroExplosionShort08Sound%
  (class CompositeSound%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.gd.resource.GDRetroExplosionShort08Sound")
    (define/override (jm_getDuration_0)
    (let ()
      (let/ec jreturn
        (jreturn 0))))))
(define (GDRetroExplosionShort08Sound.jclassValue) GDRetroExplosionShort08Sound%)
(JR.registerType "GDRetroExplosionShort08Sound" GDRetroExplosionShort08Sound%)

(JR.registerClass! GDRetroExplosionShort08Sound% CompositeSound% #f)

(define GDRetroExplosionShort08Sound.jcell_soundInterface 'jnone)
(define (GDRetroExplosionShort08Sound.jstatic_soundInterface)
  (JR.clinitChain CompositeSound%)
  (when (eq? GDRetroExplosionShort08Sound.jcell_soundInterface 'jnone) (set! GDRetroExplosionShort08Sound.jcell_soundInterface (GDRetroExplosionShort08Sound.jnew_0)))
  GDRetroExplosionShort08Sound.jcell_soundInterface)
(define (GDRetroExplosionShort08Sound.jsetstatic_soundInterface value)
  (JR.clinitChain CompositeSound%) (set! GDRetroExplosionShort08Sound.jcell_soundInterface value))

(define (GDRetroExplosionShort08Sound.jinit_0 this)
  (CompositeSound.jinit_1 this "resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")
    (let ()
      (let/ec jreturn
        (void))))
(define (GDRetroExplosionShort08Sound.jnew_0)
  (JR.clinitChain CompositeSound%)
  (define this (new GDRetroExplosionShort08Sound% [jclass "GDRetroExplosionShort08Sound"]))
  (GDRetroExplosionShort08Sound.jinit_0 this)
  this)

(define (GDRetroExplosionShort08Sound.jm_getInstance_0)
  (JR.clinitChain CompositeSound%)
    (let ()
      (let/ec jreturn
        (jreturn (GDRetroExplosionShort08Sound.jstatic_soundInterface)))))



</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.gd.resource

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/media/audio/CompositeSound.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/media/audio/CompositeSound.rkt"))

(define GDRetroExplosionShort10Sound%
  (class CompositeSound%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.gd.resource.GDRetroExplosionShort10Sound")
    (define/override (jm_getDuration_0)
    (let ()
      (let/ec jreturn
        (jreturn 0))))))
(define (GDRetroExplosionShort10Sound.jclassValue) GDRetroExplosionShort10Sound%)
(JR.registerType "GDRetroExplosionShort10Sound" GDRetroExplosionShort10Sound%)

(JR.registerClass! GDRetroExplosionShort10Sound% CompositeSound% #f)

(define GDRetroExplosionShort10Sound.jcell_soundInterface 'jnone)
(define (GDRetroExplosionShort10Sound.jstatic_soundInterface)
  (JR.clinitChain CompositeSound%)
  (when (eq? GDRetroExplosionShort10Sound.jcell_soundInterface 'jnone) (set! GDRetroExplosionShort10Sound.jcell_soundInterface (GDRetroExplosionShort10Sound.jnew_0)))
  GDRetroExplosionShort10Sound.jcell_soundInterface)
(define (GDRetroExplosionShort10Sound.jsetstatic_soundInterface value)
  (JR.clinitChain CompositeSound%) (set! GDRetroExplosionShort10Sound.jcell_soundInterface value))

(define (GDRetroExplosionShort10Sound.jinit_0 this)
  (CompositeSound.jinit_1 this "resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")
    (let ()
      (let/ec jreturn
        (void))))
(define (GDRetroExplosionShort10Sound.jnew_0)
  (JR.clinitChain CompositeSound%)
  (define this (new GDRetroExplosionShort10Sound% [jclass "GDRetroExplosionShort10Sound"]))
  (GDRetroExplosionShort10Sound.jinit_0 this)
  this)

(define (GDRetroExplosionShort10Sound.jm_getInstance_0)
  (JR.clinitChain CompositeSound%)
    (let ()
      (let/ec jreturn
        (jreturn (GDRetroExplosionShort10Sound.jstatic_soundInterface)))))



</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.gd.resource

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/media/audio/CompositeSound.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/media/audio/CompositeSound.rkt"))

(define GDTwotone2Sound%
  (class CompositeSound%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.gd.resource.GDTwotone2Sound")
    (define/override (jm_getDuration_0)
    (let ()
      (let/ec jreturn
        (jreturn 0))))))
(define (GDTwotone2Sound.jclassValue) GDTwotone2Sound%)
(JR.registerType "GDTwotone2Sound" GDTwotone2Sound%)

(JR.registerClass! GDTwotone2Sound% CompositeSound% #f)

(define GDTwotone2Sound.jcell_soundInterface 'jnone)
(define (GDTwotone2Sound.jstatic_soundInterface)
  (JR.clinitChain CompositeSound%)
  (when (eq? GDTwotone2Sound.jcell_soundInterface 'jnone) (set! GDTwotone2Sound.jcell_soundInterface (GDTwotone2Sound.jnew_0)))
  GDTwotone2Sound.jcell_soundInterface)
(define (GDTwotone2Sound.jsetstatic_soundInterface value)
  (JR.clinitChain CompositeSound%) (set! GDTwotone2Sound.jcell_soundInterface value))

(define (GDTwotone2Sound.jinit_0 this)
  (CompositeSound.jinit_1 this "resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")
    (let ()
      (let/ec jreturn
        (void))))
(define (GDTwotone2Sound.jnew_0)
  (JR.clinitChain CompositeSound%)
  (define this (new GDTwotone2Sound% [jclass "GDTwotone2Sound"]))
  (GDTwotone2Sound.jinit_0 this)
  this)

(define (GDTwotone2Sound.jm_getInstance_0)
  (JR.clinitChain CompositeSound%)
    (let ()
      (let/ec jreturn
        (jreturn (GDTwotone2Sound.jstatic_soundInterface)))))



</xsl:text>
</xsl:template>
</xsl:stylesheet>
