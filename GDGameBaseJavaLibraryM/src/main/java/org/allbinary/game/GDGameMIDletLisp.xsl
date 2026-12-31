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
<xsl:text>;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;;
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;;
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;;
;;;; Created By: Travis Berthelot
;;;; 
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDGameMIDlet (SpecialDemoGameMidlet)
  ((f_gameTickTimeDelayHelper :initform nil)
   (f_gameGlobalsFactory :initform nil)))

    
(defun GDGameMIDlet.jnew_1 (_clientInformationFactory)
  (declare (ignorable _clientInformationFactory))
  (let ((this (make-instance 'GDGameMIDlet)))
    (GDGameMIDlet.jinit_1 this _clientInformationFactory)
    this))

(defun GDGameMIDlet.jinit_1 (this _clientInformationFactory)
  (declare (ignorable this _clientInformationFactory))
  (let (_SIZE _groupNames _GROUP_ _stringBuilder _index _openGLESImageExclusionUtil)
  (declare (ignorable _SIZE _groupNames _GROUP_ _stringBuilder _index _openGLESImageExclusionUtil))
    (block jreturn
        (progn (JR.superInit "SpecialDemoGameMidlet" 4 this _clientInformationFactory (slot-value (LicenseLoadingTypeFactory.jm_getIntance_0) 'f_OTHER) (LicensedDemoSetupFactory.jnew_0) (LicenseCheckRunnableFactory.jnew_0))
    (setf (slot-value this 'f_gameTickTimeDelayHelper) (GameTickTimeDelayHelperFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobalsFactory) (GameGlobalsFactory.jm_getInstance_0)) nil)
        (setf _SIZE 26)
        (setf _groupNames (JR.newArray nil _SIZE))
        (setf _GROUP_ "Group ")
        (setf _stringBuilder (StringMaker.jnew_0))
        (progn
            (setf _index 0)
            (block jbreak (loop while (&lt; _index _SIZE) do
                (block jcontinue
            (jm_delete_2 _stringBuilder 0 (jm_length_0 _stringBuilder))
            (setf (aref _groupNames _index) (jm_toString_0 (jm_appendint_1 (jm_append_1 _stringBuilder _GROUP_) _index))))
                (setf _index (JR.i32 (+ _index 1))))))
        (jm_init_2 (GroupFactory.jm_getInstance_0) (JR.i16 _SIZE) _groupNames)
        (jm_init_1 (GroupLayerManagerListener.jm_getInstance_0) _SIZE)
        (setf _openGLESImageExclusionUtil (OpenGLESImageExclusionUtil.jm_getInstance_0))))
  this)

    
(unless (fboundp 'jm_getHelpPaintable_0) (defgeneric jm_getHelpPaintable_0 (this)))
(defmethod jm_getHelpPaintable_0 ((this GDGameMIDlet))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (GDGameInputMappingHelpPaintable.jm_getInstance_0)))))

    
(unless (fboundp 'jm_createDemoGameCanvasRunnableInterface_0) (defgeneric jm_createDemoGameCanvasRunnableInterface_0 (this)))
(defmethod jm_createDemoGameCanvasRunnableInterface_0 ((this GDGameMIDlet))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_createGDGamePhase1CanvasRunnableInterface_0 this)))))

    
(unless (fboundp 'jm_createGDGamePhase1CanvasRunnableInterface_0) (defgeneric jm_createGDGamePhase1CanvasRunnableInterface_0 (this)))
(defmethod jm_createGDGamePhase1CanvasRunnableInterface_0 ((this GDGameMIDlet))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (GDGamePhase1Canvas.jnew_3 (JR.lexicalField this 'f_abeClientInformation) this (jm_createGameLayerManager_0 this))))))

    
(unless (fboundp 'jm_createGDGamePhase1CanvasRunnableInterface_1) (defgeneric jm_createGDGamePhase1CanvasRunnableInterface_1 (this p1)))
(defmethod jm_createGDGamePhase1CanvasRunnableInterface_1 ((this GDGameMIDlet) _allBinaryGameLayerManager)
  (declare (ignorable this _allBinaryGameLayerManager))
  (let ()
    (block jreturn
        (return-from jreturn (GDGamePhase1Canvas.jnew_3 (JR.lexicalField this 'f_abeClientInformation) this _allBinaryGameLayerManager)))))

    
(unless (fboundp 'jm_setGDGamePhase1CanvasRunnableInterface_0) (defgeneric jm_setGDGamePhase1CanvasRunnableInterface_0 (this)))
(defmethod jm_setGDGamePhase1CanvasRunnableInterface_0 ((this GDGameMIDlet))
  (declare (ignorable this))
  (let (_hashtable)
  (declare (ignorable _hashtable))
    (block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "setGDGamePhase1Canvas")
        (jm_start_0 (ProgressCanvasFactory.jm_getInstance_0))
        (setf _hashtable (jm_getStartStateHashtable_0 this))
        (jm_setStartStateHashtable_1 this (slot-value (StdUtil.jm_getInstance_0) 'f_NULL_TABLE))
        (jm_runTask_1 (PrimaryThreadPool.jm_getInstance_0) (GDGamePhase1CanvasRunnable.jnew_2 this _hashtable)))))

    
(unless (fboundp 'jm_createGameCanvasRunnable_1) (defgeneric jm_createGameCanvasRunnable_1 (this p1)))
(defmethod jm_createGameCanvasRunnable_1 ((this GDGameMIDlet) _allBinaryGameLayerManager)
  (declare (ignorable this _allBinaryGameLayerManager))
  (let ()
    (block jreturn
        (return-from jreturn (jm_createGDGameTitleCanvasRunnableInterface_1 this _allBinaryGameLayerManager)))))

    
(unless (fboundp 'jm_createGDGameTitleCanvasRunnableInterface_0) (defgeneric jm_createGDGameTitleCanvasRunnableInterface_0 (this)))
(defmethod jm_createGDGameTitleCanvasRunnableInterface_0 ((this GDGameMIDlet))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (GDGameTitleCanvas.jnew_3 (JR.lexicalField this 'f_abeClientInformation) this (jm_createGameLayerManager_0 this))))))

    
(unless (fboundp 'jm_createGDGameTitleCanvasRunnableInterface_1) (defgeneric jm_createGDGameTitleCanvasRunnableInterface_1 (this p1)))
(defmethod jm_createGDGameTitleCanvasRunnableInterface_1 ((this GDGameMIDlet) _allBinaryGameLayerManager)
  (declare (ignorable this _allBinaryGameLayerManager))
  (let ()
    (block jreturn
        (return-from jreturn (GDGameTitleCanvas.jnew_3 (JR.lexicalField this 'f_abeClientInformation) this _allBinaryGameLayerManager)))))

    
(unless (fboundp 'jm_setGDGameTitleCanvasRunnableInterface_0) (defgeneric jm_setGDGameTitleCanvasRunnableInterface_0 (this)))
(defmethod jm_setGDGameTitleCanvasRunnableInterface_0 ((this GDGameMIDlet))
  (declare (ignorable this))
  (let (_hashtable)
  (declare (ignorable _hashtable))
    (block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "setGDGameTitleCanvas")
        (jm_start_0 (ProgressCanvasFactory.jm_getInstance_0))
        (setf _hashtable (jm_getStartStateHashtable_0 this))
        (jm_setStartStateHashtable_1 this (slot-value (StdUtil.jm_getInstance_0) 'f_NULL_TABLE))
        (jm_runTask_1 (PrimaryThreadPool.jm_getInstance_0) (GDGameTitleCanvasRunnable.jnew_2 this _hashtable)))))

    
(unless (fboundp 'jm_createHighScoresCanvas_0) (defgeneric jm_createHighScoresCanvas_0 (this)))
(defmethod jm_createHighScoresCanvas_0 ((this GDGameMIDlet))
  (declare (ignorable this))
  (let (_layerManager)
  (declare (ignorable _layerManager))
    (block jreturn
        (setf _layerManager (jm_createGameLayerManager_0 this))
        (return-from jreturn (HighScoresCanvas.jnew_6 this _layerManager (jm_getGameInfo_0 _layerManager) (HighScoresPaintable.jnew_0) (NoHighScoresFactory.jm_getInstance_0) (HighScoresCanvasNoInputProcessorFactory.jnew_0))))))

    
(unless (fboundp 'jm_getHighestLevel_0) (defgeneric jm_getHighestLevel_0 (this)))
(defmethod jm_getHighestLevel_0 ((this GDGameMIDlet))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (PreLogUtil.jm_put_3 "******************Demo Level Limited To: 6" this "getMaxLevel")
        (return-from jreturn (jm_getMaxLevel_2 (LicenseLevelUtil.jm_getInstance_0) (GDGameLayerManager.jstatic_MAX_LEVEL) 6)))))

    
(unless (fboundp 'jm_createGameLayerManager_0) (defgeneric jm_createGameLayerManager_0 (this)))
(defmethod jm_createGameLayerManager_0 ((this GDGameMIDlet))
  (declare (ignorable this))
  (let (_gameInfo _basicColorFactory _backgroundBasicColor _foregroundBasicColor)
  (declare (ignorable _gameInfo _basicColorFactory _backgroundBasicColor _foregroundBasicColor))
    (block jreturn
        (setf _gameInfo (GameInfo.jnew_5 (slot-value (GameTypeFactory.jm_getInstance_0) 'f_SINGLE_PLAYER) (GameMode.jstatic_SERVER) (slot-value (PlayerTypesFactory.jm_getInstance_0) 'f_PLAYER_TYPE_ONE) (jm_getHighestLevel_0 this) 1))
        (setf _basicColorFactory (BasicColorFactory.jm_getInstance_0))
        (setf _backgroundBasicColor (slot-value _basicColorFactory 'f_BLACK))
        (setf _foregroundBasicColor (slot-value _basicColorFactory 'f_WHITE))
        (return-from jreturn (GDGameLayerManager.jnew_3 _backgroundBasicColor _foregroundBasicColor _gameInfo)))))

    
(unless (fboundp 'jm_mediaShutdown_0) (defgeneric jm_mediaShutdown_0 (this)))
(defmethod jm_mediaShutdown_0 ((this GDGameMIDlet))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "mediaShutdown - postStopGameCanvasRunnableInterface")
        (AllBinaryMediaManagerShutdown.jm_shutdown_1 (EarlySoundsFactory.jm_getInstance_0))
        (AllBinaryMediaManagerShutdown.jm_shutdown_1 (GDGameSoundsFactory.jm_getInstance_0))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END) this "mediaShutdown - postStopGameCanvasRunnableInterface"))))

    
(unless (fboundp 'jm_setDisplay_1) (defgeneric jm_setDisplay_1 (this p1)))
(defmethod jm_setDisplay_1 ((this GDGameMIDlet) _newDisplay)
  (declare (ignorable this _newDisplay))
  (let ()
    (block jreturn
        (setf (slot-value (JR.lexicalField this 'f_gameGlobalsFactory) 'f_newDisplaybleTime) (JR.currentTimeMillis))
        (JR.superCall (quote SpecialDemoGameMidlet) (function jm_setDisplay_1) this _newDisplay))))

    
(unless (fboundp 'jm_startGameCanvasRunnableInterface_0) (defgeneric jm_startGameCanvasRunnableInterface_0 (this)))
(defmethod jm_startGameCanvasRunnableInterface_0 ((this GDGameMIDlet))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (slot-value (JR.lexicalField this 'f_gameGlobalsFactory) 'f_newCanvas) t)
        (JR.superCall (quote SpecialDemoGameMidlet) (function jm_startGameCanvasRunnableInterface_0) this))))

    
(unless (fboundp 'jm_commandAction_2) (defgeneric jm_commandAction_2 (this p1 p2)))
(defmethod jm_commandAction_2 ((this GDGameMIDlet) _command _displayable2)
  (declare (ignorable this _command _displayable2))
  (let (_gdGameCommandFactory _displayable _runnableCanvas)
  (declare (ignorable _gdGameCommandFactory _displayable _runnableCanvas))
    (block jreturn
        (handler-case (progn
            (setf _gdGameCommandFactory (GDGameCommandFactory.jm_getInstance_0))
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>            (setf _displayable (jm_getCurrentDisplayable_0 this))
            (if (typep _displayable 'RunnableCanvas)
                (progn
                (setf _runnableCanvas _displayable)
                (jm_end2_0 _runnableCanvas)))
            (if (jm_equals_1 _command (slot-value _gdGameCommandFactory 'f_PHASE1_GD_LAYOUT))
                (progn
                (if (jm_isTimeTNT_0 (JR.lexicalField this 'f_gameStartTimeHelper))
                    (progn
                    (jm_setGDGamePhase1CanvasRunnableInterface_0 this))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Starting Game Too Often" this (slot-value (MidletStrings.jm_getInstance_0) 'f_COMMAND_ACTION)))))
                (if (jm_equals_1 _command (slot-value _gdGameCommandFactory 'f_TITLE_GD_LAYOUT))
                (progn
                (if (jm_isTimeTNT_0 (JR.lexicalField this 'f_gameStartTimeHelper))
                    (progn
                    (jm_setGDGameTitleCanvasRunnableInterface_0 this))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Starting Game Too Often" this (slot-value (MidletStrings.jm_getInstance_0) 'f_COMMAND_ACTION)))))
                (progn
                (JR.superCall (quote SpecialDemoGameMidlet) (function jm_commandAction_2) this _command _displayable2))))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (MidletStrings.jm_getInstance_0) 'f_COMMAND_ACTION) _e)
            (if (not (eq _command (slot-value (GameCommandsFactory.jm_getInstance_0) 'f_EXIT_COMMAND)))
                (progn
                (jm_exitProgress_1 this nil))))) (t (error jcaught))))))))
(JR.inheritStatics "GDGameMIDlet" "SpecialDemoGameMidlet")


(JR.classPackage "GDGameMIDlet" "org.allbinary.game")

</xsl:text>
</xsl:template>
</xsl:stylesheet>
