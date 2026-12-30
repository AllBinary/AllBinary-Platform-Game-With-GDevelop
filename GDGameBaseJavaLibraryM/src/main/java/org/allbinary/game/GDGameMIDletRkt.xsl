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
<xsl:when test="true()"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameMIDlet</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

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
;; package org.allbinary.game

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../org/allbinary/game/midlet/SpecialDemoGameMidlet.rkt"
  "../../../java/lang/System.rkt")
(lazy-require ["../../../org/allbinary/game/canvas/GDGamePhase1Canvas.rkt" (GDGamePhase1Canvas.jnew_3)])
(lazy-require ["../../../org/allbinary/game/midlet/GDGamePhase1CanvasRunnable.rkt" (GDGamePhase1CanvasRunnable.jnew_2)])
(lazy-require ["../../../org/allbinary/game/canvas/GDGameTitleCanvas.rkt" (GDGameTitleCanvas.jnew_3)])
(lazy-require ["../../../org/allbinary/game/midlet/GDGameTitleCanvasRunnable.rkt" (GDGameTitleCanvasRunnable.jnew_2)])
(lazy-require ["../../../org/allbinary/canvas/RunnableCanvas.rkt" (RunnableCanvas.jclassValue)])
(lazy-require ["../../../org/allbinary/game/canvas/GDGameInputMappingHelpPaintable.rkt" (GDGameInputMappingHelpPaintable.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/game/commands/GameCommandsFactory.rkt" (GameCommandsFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/game/layer/GDGameLayerManager.rkt" (GDGameLayerManager.jnew_3 GDGameLayerManager.jstatic_MAX_LEVEL)])
(lazy-require ["../../../org/allbinary/media/audio/GDGameSoundsFactory.rkt" (GDGameSoundsFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/PreLogUtil.rkt" (PreLogUtil.jm_put_3)])
(lazy-require ["../../../org/allbinary/canvas/GameGlobalsFactory.rkt" (GameGlobalsFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/game/GameInfo.rkt" (GameInfo.jnew_5)])
(lazy-require ["../../../org/allbinary/game/GameMode.rkt" (GameMode.jstatic_SERVER)])
(lazy-require ["../../../org/allbinary/game/GameTypeFactory.rkt" (GameTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/game/midlet/LicenseCheckRunnableFactory.rkt" (LicenseCheckRunnableFactory.jnew_0)])
(lazy-require ["../../../org/allbinary/game/midlet/LicensedDemoSetupFactory.rkt" (LicensedDemoSetupFactory.jnew_0)])
(lazy-require ["../../../org/allbinary/game/PlayerTypesFactory.rkt" (PlayerTypesFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/game/score/HighScoresCanvasNoInputProcessorFactory.rkt" (HighScoresCanvasNoInputProcessorFactory.jnew_0)])
(lazy-require ["../../../org/allbinary/game/identification/GroupFactory.rkt" (GroupFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/game/layer/identification/GroupLayerManagerListener.rkt" (GroupLayerManagerListener.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/game/midlet/LicenseLevelUtil.rkt" (LicenseLevelUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/game/midlet/LicenseLoadingTypeFactory.rkt" (LicenseLoadingTypeFactory.jm_getIntance_0)])
(lazy-require ["../../../org/allbinary/game/score/NoHighScoresFactory.rkt" (NoHighScoresFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/game/score/HighScoresPaintable.rkt" (HighScoresPaintable.jnew_0)])
(lazy-require ["../../../org/allbinary/game/score/displayable/HighScoresCanvas.rkt" (HighScoresCanvas.jnew_6)])
(lazy-require ["../../../org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.rkt" (ProgressCanvasFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/image/opengles/OpenGLESImageExclusionUtil.rkt" (OpenGLESImageExclusionUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../org/allbinary/media/audio/AllBinaryMediaManagerShutdown.rkt" (AllBinaryMediaManagerShutdown.jm_shutdown_1)])
(lazy-require ["../../../org/allbinary/media/audio/EarlySoundsFactory.rkt" (EarlySoundsFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/midlet/MidletStrings.rkt" (MidletStrings.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/thread/PrimaryThreadPool.rkt" (PrimaryThreadPool.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/time/GameTickTimeDelayHelperFactory.rkt" (GameTickTimeDelayHelperFactory.jm_getInstance_0)])
(lazy-require ["./GDGameCommandFactory.rkt" (GDGameCommandFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../org/allbinary/game/midlet/SpecialDemoGameMidlet.rkt"))

(define GDGameMIDlet%
  (class SpecialDemoGameMidlet%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.GDGameMIDlet")
    (field [f_gameTickTimeDelayHelper JR.null])
    (field [f_gameGlobalsFactory JR.null])
    (define/override (jm_getHelpPaintable_0)
    (let ()
      (let/ec jreturn
        (jreturn (GDGameInputMappingHelpPaintable.jm_getInstance_0)))))
    (define/override (jm_createDemoGameCanvasRunnableInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_createGDGamePhase1CanvasRunnableInterface_0)))))
    (define/public (jm_createGDGamePhase1CanvasRunnableInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (GDGamePhase1Canvas.jnew_3 (JR.get-field f_abeClientInformation this) this (JR.send this jm_createGameLayerManager_0))))))
    (define/public (jm_createGDGamePhase1CanvasRunnableInterface_1 _allBinaryGameLayerManager)
    (let ()
      (let/ec jreturn
        (jreturn (GDGamePhase1Canvas.jnew_3 (JR.get-field f_abeClientInformation this) this _allBinaryGameLayerManager)))))
    (define/public (jm_setGDGamePhase1CanvasRunnableInterface_0)
    (let ([_hashtable JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "setGDGamePhase1Canvas")
        (JR.send (ProgressCanvasFactory.jm_getInstance_0) jm_start_0)
        (set! _hashtable (JR.send this jm_getStartStateHashtable_0))
        (JR.send this jm_setStartStateHashtable_1 (JR.get-field f_NULL_TABLE (StdUtil.jm_getInstance_0)))
        (JR.send (PrimaryThreadPool.jm_getInstance_0) jm_runTask_1 (GDGamePhase1CanvasRunnable.jnew_2 this _hashtable)))))
    (define/override (jm_createGameCanvasRunnable_1 _allBinaryGameLayerManager)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_createGDGameTitleCanvasRunnableInterface_1 _allBinaryGameLayerManager)))))
    (define/public (jm_createGDGameTitleCanvasRunnableInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (GDGameTitleCanvas.jnew_3 (JR.get-field f_abeClientInformation this) this (JR.send this jm_createGameLayerManager_0))))))
    (define/public (jm_createGDGameTitleCanvasRunnableInterface_1 _allBinaryGameLayerManager)
    (let ()
      (let/ec jreturn
        (jreturn (GDGameTitleCanvas.jnew_3 (JR.get-field f_abeClientInformation this) this _allBinaryGameLayerManager)))))
    (define/public (jm_setGDGameTitleCanvasRunnableInterface_0)
    (let ([_hashtable JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "setGDGameTitleCanvas")
        (JR.send (ProgressCanvasFactory.jm_getInstance_0) jm_start_0)
        (set! _hashtable (JR.send this jm_getStartStateHashtable_0))
        (JR.send this jm_setStartStateHashtable_1 (JR.get-field f_NULL_TABLE (StdUtil.jm_getInstance_0)))
        (JR.send (PrimaryThreadPool.jm_getInstance_0) jm_runTask_1 (GDGameTitleCanvasRunnable.jnew_2 this _hashtable)))))
    (define/override (jm_createHighScoresCanvas_0)
    (let ([_layerManager JR.null])
      (let/ec jreturn
        (set! _layerManager (JR.send this jm_createGameLayerManager_0))
        (jreturn (HighScoresCanvas.jnew_6 this _layerManager (JR.send _layerManager jm_getGameInfo_0) (HighScoresPaintable.jnew_0) (NoHighScoresFactory.jm_getInstance_0) (HighScoresCanvasNoInputProcessorFactory.jnew_0))))))
    (define/override (jm_getHighestLevel_0)
    (let ()
      (let/ec jreturn
        (PreLogUtil.jm_put_3 "******************Demo Level Limited To: 6" this "getMaxLevel")
        (jreturn (JR.send (LicenseLevelUtil.jm_getInstance_0) jm_getMaxLevel_2 (GDGameLayerManager.jstatic_MAX_LEVEL) 6)))))
    (define/override (jm_createGameLayerManager_0)
    (let ([_gameInfo JR.null][_basicColorFactory JR.null][_backgroundBasicColor JR.null][_foregroundBasicColor JR.null])
      (let/ec jreturn
        (set! _gameInfo (GameInfo.jnew_5 (JR.get-field f_SINGLE_PLAYER (GameTypeFactory.jm_getInstance_0)) (GameMode.jstatic_SERVER) (JR.get-field f_PLAYER_TYPE_ONE (PlayerTypesFactory.jm_getInstance_0)) (JR.send this jm_getHighestLevel_0) 1))
        (set! _basicColorFactory (BasicColorFactory.jm_getInstance_0))
        (set! _backgroundBasicColor (JR.get-field f_BLACK _basicColorFactory))
        (set! _foregroundBasicColor (JR.get-field f_WHITE _basicColorFactory))
        (jreturn (GDGameLayerManager.jnew_3 _backgroundBasicColor _foregroundBasicColor _gameInfo)))))
    (define/override (jm_mediaShutdown_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "mediaShutdown - postStopGameCanvasRunnableInterface")
        (AllBinaryMediaManagerShutdown.jm_shutdown_1 (EarlySoundsFactory.jm_getInstance_0))
        (AllBinaryMediaManagerShutdown.jm_shutdown_1 (GDGameSoundsFactory.jm_getInstance_0))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_END (JR.get-field f_commonStrings this)) this "mediaShutdown - postStopGameCanvasRunnableInterface"))))
    (define/override (jm_setDisplay_1 _newDisplay)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_newDisplaybleTime (JR.get-field f_gameGlobalsFactory this) (JR.currentTimeMillis))
        (super jm_setDisplay_1 _newDisplay))))
    (define/override (jm_startGameCanvasRunnableInterface_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_newCanvas (JR.get-field f_gameGlobalsFactory this) #t)
        (super jm_startGameCanvasRunnableInterface_0))))
    (define/override (jm_commandAction_2 _command _displayable2)
    (let ([_gdGameCommandFactory JR.null][_displayable JR.null][_runnableCanvas JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_COMMAND_ACTION (MidletStrings.jm_getInstance_0)) _e)
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>            (when (not (eq? _command (JR.get-field f_EXIT_COMMAND (GameCommandsFactory.jm_getInstance_0))))
                (begin
                (JR.send this jm_exitProgress_1 #f)))))])
            (set! _gdGameCommandFactory (GDGameCommandFactory.jm_getInstance_0))
            (set! _displayable (JR.send this jm_getCurrentDisplayable_0))
            (when (is-a? _displayable (RunnableCanvas.jclassValue))
                (begin
                (set! _runnableCanvas _displayable)
                (JR.send _runnableCanvas jm_end2_0)))
            (if (JR.send _command jm_equals_1 (JR.get-field f_PHASE1_GD_LAYOUT _gdGameCommandFactory))
                (begin
                (if (JR.send (JR.get-field f_gameStartTimeHelper this) jm_isTimeTNT_0)
                    (begin
                    (JR.send this jm_setGDGamePhase1CanvasRunnableInterface_0))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Starting Game Too Often" this (JR.get-field f_COMMAND_ACTION (MidletStrings.jm_getInstance_0))))))
                (if (JR.send _command jm_equals_1 (JR.get-field f_TITLE_GD_LAYOUT _gdGameCommandFactory))
                (begin
                (if (JR.send (JR.get-field f_gameStartTimeHelper this) jm_isTimeTNT_0)
                    (begin
                    (JR.send this jm_setGDGameTitleCanvasRunnableInterface_0))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Starting Game Too Often" this (JR.get-field f_COMMAND_ACTION (MidletStrings.jm_getInstance_0))))))
                (begin
                (super jm_commandAction_2 _command _displayable2))))))))))
(define (GDGameMIDlet.jclassValue) GDGameMIDlet%)
(JR.registerType "GDGameMIDlet" GDGameMIDlet%)

(JR.registerClass! GDGameMIDlet% SpecialDemoGameMidlet% #f)

(define (GDGameMIDlet.jinit_1 this _clientInformationFactory)
  (SpecialDemoGameMidlet.jinit_4 this _clientInformationFactory (JR.get-field f_OTHER (LicenseLoadingTypeFactory.jm_getIntance_0)) (LicensedDemoSetupFactory.jnew_0) (LicenseCheckRunnableFactory.jnew_0))
    (set-field! f_gameTickTimeDelayHelper this (GameTickTimeDelayHelperFactory.jm_getInstance_0))
    (set-field! f_gameGlobalsFactory this (GameGlobalsFactory.jm_getInstance_0))
    (let ([_SIZE JR.null][_groupNames JR.null][_GROUP_ JR.null][_stringBuilder JR.null][_index JR.null][_openGLESImageExclusionUtil JR.null])
      (let/ec jreturn
        (void)
        (set! _SIZE 26)
        (set! _groupNames (JR.newArray JR.null _SIZE))
        (set! _GROUP_ "Group ")
        (set! _stringBuilder (StringMaker.jnew_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (&lt; _index _SIZE)
                (let/ec jcontinue
            (JR.send _stringBuilder jm_delete_2 0 (JR.valueCall _stringBuilder 'jm_length_0))
            (vector-set! _groupNames _index (JR.send (JR.send (JR.send _stringBuilder jm_append_1 _GROUP_) jm_appendint_1 _index) jm_toString_0)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send (GroupFactory.jm_getInstance_0) jm_init_2 (JR.castIntegral 'SHORT _SIZE) _groupNames)
        (JR.send (GroupLayerManagerListener.jm_getInstance_0) jm_init_1 _SIZE)
        (set! _openGLESImageExclusionUtil (OpenGLESImageExclusionUtil.jm_getInstance_0)))))
(define (GDGameMIDlet.jnew_1 _clientInformationFactory)
  (JR.clinitChain SpecialDemoGameMidlet%)
  (define this (new GDGameMIDlet% [jclass "GDGameMIDlet"]))
  (GDGameMIDlet.jinit_1 this _clientInformationFactory)
  this)



</xsl:text>
</xsl:template>
</xsl:stylesheet>
