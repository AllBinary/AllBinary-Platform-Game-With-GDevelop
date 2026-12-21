<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:template match="/"><xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position()=$index+1]"/>
<xsl:variable name="instance" select="number($GD_CREATE_INSTANCE_INDEX)"/>
<xsl:variable name="external" select="number($GD_EXTERNAL_LAYOUT_INDEX)"/>
<xsl:text>;;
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

(ns GDGameMIDlet)

(JR/register 'GDGameMIDlet 'SpecialDemoGameMidlet '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :gameTickTimeDelayHelper nil)
  (JR/fdefault this :gameGlobalsFactory nil)
    (JR/fset this :gameTickTimeDelayHelper (JR/scall 'GameTickTimeDelayHelperFactory :jm_getInstance_0))
    (JR/fset this :gameGlobalsFactory (JR/scall 'GameGlobalsFactory :jm_getInstance_0))
  this)

    
(defn jinit_1 [this p_clientInformationFactory]
  (let [ l_clientInformationFactory p_clientInformationFactory l_SIZE (volatile! nil) l_groupNames (volatile! nil) l_GROUP_ (volatile! nil) l_stringBuilder (volatile! nil) l_index (volatile! nil) l_openGLESImageExclusionUtil (volatile! nil)]
        (SpecialDemoGameMidlet/jinit_4 this l_clientInformationFactory (JR/fget (JR/scall 'LicenseLoadingTypeFactory :jm_getIntance_0) :OTHER) (LicensedDemoSetupFactory/jnew_0) (LicenseCheckRunnableFactory/jnew_0)) (jinitfields this)
        (vreset! l_SIZE 26)
        (vreset! l_groupNames (JR/anew "String" 1 @l_SIZE))
        (vreset! l_GROUP_ "Group ")
        (vreset! l_stringBuilder (StringMaker/jnew_0))
        (do (vreset! l_index 0)
            (JR/jfor false false (&lt; @l_index @l_SIZE) (do (JR/vinc l_index 1 :int false))
            (JR/invoke @l_stringBuilder :jm_delete_2 0 (JR/invoke @l_stringBuilder :jm_length_0))
            (JR/aset* @l_groupNames @l_index (JR/to-string-of (JR/invoke (JR/invoke @l_stringBuilder :jm_append_1 @l_GROUP_) :jm_appendint_1 @l_index)))))
        (JR/invoke (JR/scall 'GroupFactory :jm_getInstance_0) :jm_init_2 (JR/i16 @l_SIZE) @l_groupNames)
        (JR/invoke (JR/scall 'GroupLayerManagerListener :jm_getInstance_0) :jm_init_1 @l_SIZE)
        (vreset! l_openGLESImageExclusionUtil (JR/scall 'OpenGLESImageExclusionUtil :jm_getInstance_0)))
  this)

(defn jnew_1 [p_clientInformationFactory ]
  (let [o (JR/alloc 'GDGameMIDlet)] (jinit_1 o p_clientInformationFactory) o))

    
(defn jm_getHelpPaintable_0 [this]
  (let []
        (JR/scall 'GDGameInputMappingHelpPaintable :jm_getInstance_0)))

    
(defn jm_createDemoGameCanvasRunnableInterface_0 [this]
  (let []
        (JR/invoke this :jm_createGDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>CanvasRunnableInterface_0)))

    
(defn jm_createGDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>CanvasRunnableInterface_0 [this]
  (let []
        (GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas/jnew_3 (JR/fget this :abeClientInformation) this (JR/invoke this :jm_createGameLayerManager_0))))

    
(defn jm_createGDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>CanvasRunnableInterface_1 [this p_allBinaryGameLayerManager]
  (let [ l_allBinaryGameLayerManager p_allBinaryGameLayerManager]
        (GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas/jnew_3 (JR/fget this :abeClientInformation) this l_allBinaryGameLayerManager)))
(JR/signature 'GDGameMIDlet :jm_createGDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>CanvasRunnableInterface_1 "Lorg/allbinary/game/layer/AllBinaryGameLayerManager;" 'jm_createGDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>CanvasRunnableInterface_1)

    
(defn jm_setGDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>CanvasRunnableInterface_0 [this]
  (locking this (let [ l_hashtable (volatile! nil)]
        (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :START) this "setGDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas")
        (JR/invoke (JR/scall 'ProgressCanvasFactory :jm_getInstance_0) :jm_start_0)
        (vreset! l_hashtable (JR/invoke this :jm_getStartStateHashtable_0))
        (JR/invoke this :jm_setStartStateHashtable_1 (JR/fget (JR/scall 'StdUtil :jm_getInstance_0) :NULL_TABLE))
        (JR/invoke (JR/scall 'PrimaryThreadPool :jm_getInstance_0) :jm_runTask_1 (GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>CanvasRunnable/jnew_2 this @l_hashtable)))))

    
(defn jm_createGameCanvasRunnable_1 [this p_allBinaryGameLayerManager]
  (let [ l_allBinaryGameLayerManager p_allBinaryGameLayerManager]
        (JR/invoke this :jm_createGDGameTitleCanvasRunnableInterface_1 l_allBinaryGameLayerManager)))
(JR/signature 'GDGameMIDlet :jm_createGameCanvasRunnable_1 "Lorg/allbinary/game/layer/AllBinaryGameLayerManager;" 'jm_createGameCanvasRunnable_1)

    
(defn jm_createGDGameTitleCanvasRunnableInterface_0 [this]
  (let []
        (GDGameTitleCanvas/jnew_3 (JR/fget this :abeClientInformation) this (JR/invoke this :jm_createGameLayerManager_0))))

    
(defn jm_createGDGameTitleCanvasRunnableInterface_1 [this p_allBinaryGameLayerManager]
  (let [ l_allBinaryGameLayerManager p_allBinaryGameLayerManager]
        (GDGameTitleCanvas/jnew_3 (JR/fget this :abeClientInformation) this l_allBinaryGameLayerManager)))
(JR/signature 'GDGameMIDlet :jm_createGDGameTitleCanvasRunnableInterface_1 "Lorg/allbinary/game/layer/AllBinaryGameLayerManager;" 'jm_createGDGameTitleCanvasRunnableInterface_1)

    
(defn jm_setGDGameTitleCanvasRunnableInterface_0 [this]
  (locking this (let [ l_hashtable (volatile! nil)]
        (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :START) this "setGDGameTitleCanvas")
        (JR/invoke (JR/scall 'ProgressCanvasFactory :jm_getInstance_0) :jm_start_0)
        (vreset! l_hashtable (JR/invoke this :jm_getStartStateHashtable_0))
        (JR/invoke this :jm_setStartStateHashtable_1 (JR/fget (JR/scall 'StdUtil :jm_getInstance_0) :NULL_TABLE))
        (JR/invoke (JR/scall 'PrimaryThreadPool :jm_getInstance_0) :jm_runTask_1 (GDGameTitleCanvasRunnable/jnew_2 this @l_hashtable)))))

    
(defn jm_createHighScoresCanvas_0 [this]
  (let [ l_layerManager (volatile! nil)]
        (vreset! l_layerManager (JR/invoke this :jm_createGameLayerManager_0))
        (HighScoresCanvas/jnew_6 this @l_layerManager (JR/invoke @l_layerManager :jm_getGameInfo_0) (HighScoresPaintable/jnew_0) (JR/scall 'NoHighScoresFactory :jm_getInstance_0) (HighScoresCanvasNoInputProcessorFactory/jnew_0))))

    
(defn jm_getHighestLevel_0 [this]
  (let []
        (JR/scall 'PreLogUtil :jm_put_3 "******************Demo Level Limited To: 6" this "getMaxLevel")
        (JR/invoke (JR/scall 'LicenseLevelUtil :jm_getInstance_0) :jm_getMaxLevel_2 (JR/sget 'GDGameLayerManager "MAX_LEVEL") 6)))

    
(defn jm_createGameLayerManager_0 [this]
  (let [ l_gameInfo (volatile! nil) l_basicColorFactory (volatile! nil) l_backgroundBasicColor (volatile! nil) l_foregroundBasicColor (volatile! nil)]
        (vreset! l_gameInfo (GameInfo/jnew_5 (JR/fget (JR/scall 'GameTypeFactory :jm_getInstance_0) :SINGLE_PLAYER) (JR/sget 'GameMode "SERVER") (JR/fget (JR/scall 'PlayerTypesFactory :jm_getInstance_0) :PLAYER_TYPE_ONE) (JR/invoke this :jm_getHighestLevel_0) 1))
        (vreset! l_basicColorFactory (JR/scall 'BasicColorFactory :jm_getInstance_0))
        (vreset! l_backgroundBasicColor (JR/fget @l_basicColorFactory :BLACK))
        (vreset! l_foregroundBasicColor (JR/fget @l_basicColorFactory :WHITE))
        (GDGameLayerManager/jnew_3 @l_backgroundBasicColor @l_foregroundBasicColor @l_gameInfo)))

    
(defn jm_mediaShutdown_0 [this]
  (let []
        (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :START) this "mediaShutdown - postStopGameCanvasRunnableInterface")
        (JR/scall 'AllBinaryMediaManagerShutdown :jm_shutdown_1 (JR/scall 'EarlySoundsFactory :jm_getInstance_0))
        (JR/scall 'AllBinaryMediaManagerShutdown :jm_shutdown_1 (JR/scall 'GDGameSoundsFactory :jm_getInstance_0))
        (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :END) this "mediaShutdown - postStopGameCanvasRunnableInterface")))

    
(defn jm_setDisplay_1 [this p_newDisplay]
  (let [ l_newDisplay p_newDisplay]
        (JR/fset (JR/fget this :gameGlobalsFactory) :newDisplaybleTime (java.lang.System/currentTimeMillis))
        (JR/invoke-super 'SpecialDemoGameMidlet this :jm_setDisplay_1 l_newDisplay)))
(JR/signature 'GDGameMIDlet :jm_setDisplay_1 "Ljavax/microedition/lcdui/Displayable;" 'jm_setDisplay_1)

    
(defn jm_startGameCanvasRunnableInterface_0 [this]
  (let []
        (JR/fset (JR/fget this :gameGlobalsFactory) :newCanvas true)
        (JR/invoke-super 'SpecialDemoGameMidlet this :jm_startGameCanvasRunnableInterface_0)))

    
(defn jm_commandAction_2 [this p_command p_displayable2]
  (locking this (let [ l_command p_command l_displayable2 p_displayable2 l_gdGameCommandFactory (volatile! nil) l_displayable (volatile! nil) l_runnableCanvas (volatile! nil) l_e (volatile! nil)]
        (try (do
            (vreset! l_gdGameCommandFactory (JR/scall 'GDGameCommandFactory :jm_getInstance_0))
            (vreset! l_displayable (JR/invoke this :jm_getCurrentDisplayable_0))
            (if (JR/instance-of @l_displayable 'RunnableCanvas)
                (do
                (vreset! l_runnableCanvas @l_displayable)
                (JR/invoke @l_runnableCanvas :jm_end2_0)))
            (if (JR/invoke l_command :jm_equals_1 (JR/fget @l_gdGameCommandFactory :PHASE1_GD_LAYOUT))</xsl:text>
<xsl:text>
                (do
                (if (JR/invoke (JR/fget this :gameStartTimeHelper) :jm_isTimeTNT_0)
                    (do
                    (JR/invoke this :jm_setGDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>CanvasRunnableInterface_0))
                    (do
                    (JR/invoke (JR/fget this :logUtil) :jm_putF_3 "Starting Game Too Often" this (JR/fget (JR/scall 'MidletStrings :jm_getInstance_0) :COMMAND_ACTION)))))
                (if (JR/invoke l_command :jm_equals_1 (JR/fget @l_gdGameCommandFactory :TITLE_GD_LAYOUT))
                (do
                (if (JR/invoke (JR/fget this :gameStartTimeHelper) :jm_isTimeTNT_0)
                    (do
                    (JR/invoke this :jm_setGDGameTitleCanvasRunnableInterface_0))
                    (do
                    (JR/invoke (JR/fget this :logUtil) :jm_putF_3 "Starting Game Too Often" this (JR/fget (JR/scall 'MidletStrings :jm_getInstance_0) :COMMAND_ACTION)))))
                (do
                (JR/invoke-super 'SpecialDemoGameMidlet this :jm_commandAction_2 l_command l_displayable2)))))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this (JR/fget (JR/scall 'MidletStrings :jm_getInstance_0) :COMMAND_ACTION) @l_e)
            (if (not (JR/eq l_command (JR/fget (JR/scall 'GameCommandsFactory :jm_getInstance_0) :EXIT_COMMAND)))
                (do
                (JR/invoke this :jm_exitProgress_1 false)))) :else (throw jt))))))))
(JR/signature 'GDGameMIDlet :jm_commandAction_2 "Ljavax/microedition/lcdui/Command;Ljavax/microedition/lcdui/Displayable;" 'jm_commandAction_2)



</xsl:text>
</xsl:template>
</xsl:stylesheet>
