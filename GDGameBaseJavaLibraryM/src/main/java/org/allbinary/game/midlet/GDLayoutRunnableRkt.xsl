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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutRunnable</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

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
;; package org.allbinary.game.midlet

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/lang/Runnable.rkt")
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.rkt" (ProgressCanvasFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/displayable/command/MyCommandsFactory.rkt" (MyCommandsFactory.jm_getInstance_0)])
(lazy-require ["./DemoGameMidletEvent.rkt" (DemoGameMidletEvent.jnew_2)])
(lazy-require ["./DemoGameMidletStateFactory.rkt" (DemoGameMidletStateFactory.jm_getInstance_0)])
(lazy-require ["./DemoGameMidletEventHandler.rkt" (DemoGameMidletEventHandler.jm_getInstance_0)])
(provide (all-defined-out))

(define GDGamePhase1CanvasRunnable%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.midlet.GDGamePhase1CanvasRunnable")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_demoGameMidlet JR.null])
    (field [f_hashtable JR.null])
    (field [f_startGameMidletEvent JR.null])
    (define/public (jm_run_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)) _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START_RUNNABLE (JR.get-field f_commonStrings this)) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)))
            (JR.send (JR.get-field f_demoGameMidlet this) jm_commandAction_2 (JR.get-field f_SET_DISPLAYABLE (MyCommandsFactory.jm_getInstance_0)) (ProgressCanvasFactory.jm_getInstance_0))
            (JR.send (JR.get-field f_demoGameMidlet this) jm_stopGameCanvasRunnableInterface_0)
            (JR.send (JR.get-field f_demoGameMidlet this) jm_setGameCanvasRunnableInterface_1 (JR.send (JR.get-field f_demoGameMidlet this) jm_createGDGamePhase1CanvasRunnableInterface_0))
            (JR.send (JR.send (JR.get-field f_demoGameMidlet this) jm_getGameCanvasRunnableInterface_0) jm_setLoadStateHashtable_1 (JR.get-field f_hashtable this))
            (JR.send (JR.get-field f_demoGameMidlet this) jm_startGameCanvasRunnableInterface_0)
            (JR.send (DemoGameMidletEventHandler.jm_getInstance_0) jm_fireEvent_1 (JR.get-field f_startGameMidletEvent this))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_END_RUNNABLE (JR.get-field f_commonStrings this)) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)))))))))
(define (GDGamePhase1CanvasRunnable.jclassValue) GDGamePhase1CanvasRunnable%)
(JR.registerType "GDGamePhase1CanvasRunnable" GDGamePhase1CanvasRunnable%)

(define (GDGamePhase1CanvasRunnable.jinit_2 this _demoGameMidlet _hashtable)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_demoGameMidlet this _demoGameMidlet)
        (JR.set-field! f_hashtable this _hashtable)
        (JR.set-field! f_startGameMidletEvent this (DemoGameMidletEvent.jnew_2 this (JR.get-field f_START_GAME (DemoGameMidletStateFactory.jm_getInstance_0)))))))
(define (GDGamePhase1CanvasRunnable.jnew_2 _demoGameMidlet _hashtable)
  (define this (new GDGamePhase1CanvasRunnable% [jclass "GDGamePhase1CanvasRunnable"]))
  (GDGamePhase1CanvasRunnable.jinit_2 this _demoGameMidlet _hashtable)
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
;; package org.allbinary.game.midlet

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/lang/Runnable.rkt")
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.rkt" (ProgressCanvasFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/displayable/command/MyCommandsFactory.rkt" (MyCommandsFactory.jm_getInstance_0)])
(lazy-require ["./DemoGameMidletEvent.rkt" (DemoGameMidletEvent.jnew_2)])
(lazy-require ["./DemoGameMidletStateFactory.rkt" (DemoGameMidletStateFactory.jm_getInstance_0)])
(lazy-require ["./DemoGameMidletEventHandler.rkt" (DemoGameMidletEventHandler.jm_getInstance_0)])
(provide (all-defined-out))

(define GDGameTitleCanvasRunnable%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.midlet.GDGameTitleCanvasRunnable")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_demoGameMidlet JR.null])
    (field [f_hashtable JR.null])
    (field [f_startGameMidletEvent JR.null])
    (define/public (jm_run_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)) _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START_RUNNABLE (JR.get-field f_commonStrings this)) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)))
            (JR.send (JR.get-field f_demoGameMidlet this) jm_commandAction_2 (JR.get-field f_SET_DISPLAYABLE (MyCommandsFactory.jm_getInstance_0)) (ProgressCanvasFactory.jm_getInstance_0))
            (JR.send (JR.get-field f_demoGameMidlet this) jm_stopGameCanvasRunnableInterface_0)
            (JR.send (JR.get-field f_demoGameMidlet this) jm_setGameCanvasRunnableInterface_1 (JR.send (JR.get-field f_demoGameMidlet this) jm_createGDGameTitleCanvasRunnableInterface_0))
            (JR.send (JR.send (JR.get-field f_demoGameMidlet this) jm_getGameCanvasRunnableInterface_0) jm_setLoadStateHashtable_1 (JR.get-field f_hashtable this))
            (JR.send (JR.get-field f_demoGameMidlet this) jm_startGameCanvasRunnableInterface_0)
            (JR.send (DemoGameMidletEventHandler.jm_getInstance_0) jm_fireEvent_1 (JR.get-field f_startGameMidletEvent this))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_END_RUNNABLE (JR.get-field f_commonStrings this)) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)))))))))
(define (GDGameTitleCanvasRunnable.jclassValue) GDGameTitleCanvasRunnable%)
(JR.registerType "GDGameTitleCanvasRunnable" GDGameTitleCanvasRunnable%)

(define (GDGameTitleCanvasRunnable.jinit_2 this _demoGameMidlet _hashtable)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_demoGameMidlet this _demoGameMidlet)
        (JR.set-field! f_hashtable this _hashtable)
        (JR.set-field! f_startGameMidletEvent this (DemoGameMidletEvent.jnew_2 this (JR.get-field f_START_GAME (DemoGameMidletStateFactory.jm_getInstance_0)))))))
(define (GDGameTitleCanvasRunnable.jnew_2 _demoGameMidlet _hashtable)
  (define this (new GDGameTitleCanvasRunnable% [jclass "GDGameTitleCanvasRunnable"]))
  (GDGameTitleCanvasRunnable.jinit_2 this _demoGameMidlet _hashtable)
  this)



</xsl:text>
</xsl:template>
</xsl:stylesheet>
