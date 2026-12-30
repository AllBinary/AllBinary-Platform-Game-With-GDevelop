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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameSounds</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#lang racket/base
;;game
;; Generated Code Do Not Modify
;; package org.allbinary.media.audio

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./BaseSoundsFactory.rkt")
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["./SelectSound.rkt" (SelectSound.jm_getInstance_0)])
(lazy-require ["./ErrorSound.rkt" (ErrorSound.jm_getInstance_0)])
(lazy-require ["./GD0GameMusicFactory.rkt" (GD0GameMusicFactory.jm_getInstance_0)])
(lazy-require ["./GD0GameSoundsFactory.rkt" (GD0GameSoundsFactory.jm_getInstance_0)])
(lazy-require ["./GD1GameMusicFactory.rkt" (GD1GameMusicFactory.jm_getInstance_0)])
(lazy-require ["./GD1GameSoundsFactory.rkt" (GD1GameSoundsFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./BaseSoundsFactory.rkt"))

(define GDGameSounds%
  (class BaseSoundsFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.audio.GDGameSounds")
    (field [f_soundInterfaceArray JR.null])
    (define/override (jm_init_0)
    (let ([_index JR.null][_list JR.null][_gd0GameMusicFactory JR.null][_gd0GameSoundsFactory JR.null][_gd1GameMusicFactory JR.null][_gd1GameSoundsFactory JR.null][_size JR.null][_index2 JR.null])
      (let/ec jreturn
        (set! _index 0)
        (set! _list (BasicArrayListD.jnew_0))
        (JR.send _list jm_add_1 (SelectSound.jm_getInstance_0))
        (JR.send _list jm_add_1 (ErrorSound.jm_getInstance_0))
        (set! _gd0GameMusicFactory (GD0GameMusicFactory.jm_getInstance_0))
        (JR.send _list jm_addAllList_1 (JR.get-field f_soundList _gd0GameMusicFactory))
        (set! _gd0GameSoundsFactory (GD0GameSoundsFactory.jm_getInstance_0))
        (JR.send _list jm_addAllList_1 (JR.get-field f_soundList _gd0GameSoundsFactory))
        (set! _gd1GameMusicFactory (GD1GameMusicFactory.jm_getInstance_0))
        (JR.send _list jm_addAllList_1 (JR.get-field f_soundList _gd1GameMusicFactory))
        (set! _gd1GameSoundsFactory (GD1GameSoundsFactory.jm_getInstance_0))
        (JR.send _list jm_addAllList_1 (JR.get-field f_soundList _gd1GameSoundsFactory))
        (set! _size (JR.send _list jm_size_0))
        (JR.set-field! f_soundInterfaceArray this (JR.newArray JR.null _size))
        (begin
            (set! _index2 0)
            (let/ec jbreak (let jloop () (when (&lt; _index2 _size)
                (let/ec jcontinue
            (vector-set! (JR.get-field f_soundInterfaceArray this) _index2 (JR.send _list jm_get_1 _index2)))
                (set! _index2 (JR.i32 (+ _index2 1))) (jloop))))))))
    (define/override (jm_getSoundInterfaceArray_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_soundInterfaceArray this)))))))
(define (GDGameSounds.jclassValue) GDGameSounds%)
(JR.registerType "GDGameSounds" GDGameSounds%)

(JR.registerClass! GDGameSounds% BaseSoundsFactory% #f)

(define (GDGameSounds.jinit_0 this)
  (BaseSoundsFactory.jinit_0 this)
    (set-field! f_soundInterfaceArray this (JR.newArray JR.null 0))
  (void))
(define (GDGameSounds.jnew_0)
  (JR.clinitChain BaseSoundsFactory%)
  (define this (new GDGameSounds% [jclass "GDGameSounds"]))
  (GDGameSounds.jinit_0 this)
  this)



</xsl:text>
</xsl:template>
</xsl:stylesheet>
