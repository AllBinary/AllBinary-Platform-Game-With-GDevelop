<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text>#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
#
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
#
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
#
# Created By: Travis Berthelot
# 
# Generated Code Do Not Modify
# package org.allbinary.game

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
</xsl:text><xsl:for-each select="layouts">
<xsl:variable name="camel"><xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name, '_', ' ')"/></xsl:call-template></xsl:variable>
<xsl:variable name="sceneName" select="translate($camel,' ','')"/>
<xsl:text>(defn- GDGame</xsl:text><xsl:value-of select="$sceneName"/><xsl:text>Canvas/jnew_3 [&amp; args] (JR/call jfile "../../../org/allbinary/game/canvas/GDGame</xsl:text><xsl:value-of select="$sceneName"/><xsl:text>Canvas" "jnew_3" args))
(defn- GDGame</xsl:text><xsl:value-of select="$sceneName"/><xsl:text>CanvasRunnable/jnew_2 [&amp; args] (JR/call jfile "../../../org/allbinary/game/midlet/GDGame</xsl:text><xsl:value-of select="$sceneName"/><xsl:text>CanvasRunnable" "jnew_2" args))
</xsl:text></xsl:for-each><xsl:text>(defn- GDGameInputMappingHelpPaintable/jm_getInstance [&amp; args] (JR/call jfile "../../../org/allbinary/game/canvas/GDGameInputMappingHelpPaintable" "jm_getInstance" args))
(defn- GameCommandsFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../org/allbinary/game/commands/GameCommandsFactory" "jm_getInstance" args))
(defn- GDGameLayerManager/jnew_3 [&amp; args] (JR/call jfile "../../../org/allbinary/game/layer/GDGameLayerManager" "jnew_3" args))
(defn- GDGameLayerManager/jstatic_MAX_LEVEL [&amp; args] (JR/call jfile "../../../org/allbinary/game/layer/GDGameLayerManager" "jstatic_MAX_LEVEL" args))
(defn- GDGameSoundsFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../org/allbinary/media/audio/GDGameSoundsFactory" "jm_getInstance" args))
(defn- PreLogUtil/jm_put [&amp; args] (JR/call jfile "../../../org/allbinary/logic/communication/log/PreLogUtil" "jm_put" args))
(defn- GameGlobalsFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../org/allbinary/canvas/GameGlobalsFactory" "jm_getInstance" args))
(defn- GameInfo/jnew_5 [&amp; args] (JR/call jfile "../../../org/allbinary/game/GameInfo" "jnew_5" args))
(defn- GameMode/jstatic_SERVER [&amp; args] (JR/call jfile "../../../org/allbinary/game/GameMode" "jstatic_SERVER" args))
(defn- GameTypeFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../org/allbinary/game/GameTypeFactory" "jm_getInstance" args))
(defn- LicenseCheckRunnableFactory/jnew_0 [&amp; args] (JR/call jfile "../../../org/allbinary/game/midlet/LicenseCheckRunnableFactory" "jnew_0" args))
(defn- LicensedDemoSetupFactory/jnew_0 [&amp; args] (JR/call jfile "../../../org/allbinary/game/midlet/LicensedDemoSetupFactory" "jnew_0" args))
(defn- PlayerTypesFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../org/allbinary/game/PlayerTypesFactory" "jm_getInstance" args))
(defn- HighScoresCanvasNoInputProcessorFactory/jnew_0 [&amp; args] (JR/call jfile "../../../org/allbinary/game/score/HighScoresCanvasNoInputProcessorFactory" "jnew_0" args))
(defn- GroupFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../org/allbinary/game/identification/GroupFactory" "jm_getInstance" args))
(defn- GroupLayerManagerListener/jm_getInstance [&amp; args] (JR/call jfile "../../../org/allbinary/game/layer/identification/GroupLayerManagerListener" "jm_getInstance" args))
(defn- LicenseLevelUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../org/allbinary/game/midlet/LicenseLevelUtil" "jm_getInstance" args))
(defn- LicenseLoadingTypeFactory/jm_getIntance [&amp; args] (JR/call jfile "../../../org/allbinary/game/midlet/LicenseLoadingTypeFactory" "jm_getIntance" args))
(import ../../../org/allbinary/game/midlet/SpecialDemoGameMidlet :as SpecialDemoGameMidlet)
(defn- NoHighScoresFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../org/allbinary/game/score/NoHighScoresFactory" "jm_getInstance" args))
(defn- HighScoresPaintable/jnew_0 [&amp; args] (JR/call jfile "../../../org/allbinary/game/score/HighScoresPaintable" "jnew_0" args))
(defn- HighScoresCanvas/jnew_6 [&amp; args] (JR/call jfile "../../../org/allbinary/game/score/displayable/HighScoresCanvas" "jnew_6" args))
(defn- ProgressCanvasFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory" "jm_getInstance" args))
(defn- BasicColorFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))
(defn- OpenGLESImageExclusionUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../org/allbinary/image/opengles/OpenGLESImageExclusionUtil" "jm_getInstance" args))
(defn- StdUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../org/allbinary/logic/StdUtil" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [&amp; args] (JR/call jfile "../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- AllBinaryMediaManagerShutdown/jm_shutdown [&amp; args] (JR/call jfile "../../../org/allbinary/media/audio/AllBinaryMediaManagerShutdown" "jm_shutdown" args))
(defn- EarlySoundsFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../org/allbinary/media/audio/EarlySoundsFactory" "jm_getInstance" args))
(defn- MidletStrings/jm_getInstance [&amp; args] (JR/call jfile "../../../org/allbinary/midlet/MidletStrings" "jm_getInstance" args))
(defn- PrimaryThreadPool/jm_getInstance [&amp; args] (JR/call jfile "../../../org/allbinary/thread/PrimaryThreadPool" "jm_getInstance" args))
(defn- GameTickTimeDelayHelperFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../org/allbinary/time/GameTickTimeDelayHelperFactory" "jm_getInstance" args))
(import ../../../java/lang/System :as System)
(defn- GDGameCommandFactory/jm_getInstance [&amp; args] (JR/call jfile "./GDGameCommandFactory" "jm_getInstance" args))

# Java class GDGameMIDlet
(var jproto nil)
(var jnew_1 nil)
(var jm_getHelpPaintable nil)
</xsl:text><xsl:for-each select="layouts">
<xsl:variable name="camel"><xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name, '_', ' ')"/></xsl:call-template></xsl:variable>
<xsl:variable name="sceneName" select="translate($camel,' ','')"/>
<xsl:text></xsl:text><xsl:choose><xsl:when test="position()=1"><xsl:text>(var jm_createDemoGameCanvasRunnableInterface nil)
</xsl:text></xsl:when><xsl:otherwise><xsl:text></xsl:text></xsl:otherwise></xsl:choose><xsl:text></xsl:text><xsl:choose><xsl:when test="position()=2 or last()=1"><xsl:text>(var jm_createGameCanvasRunnable nil)
</xsl:text></xsl:when><xsl:otherwise><xsl:text></xsl:text></xsl:otherwise></xsl:choose><xsl:text>(var jm_createGDGame</xsl:text><xsl:value-of select="$sceneName"/><xsl:text>CanvasRunnableInterface_0 nil)
(var jm_createGDGame</xsl:text><xsl:value-of select="$sceneName"/><xsl:text>CanvasRunnableInterface_1 nil)
(var jm_setGDGame</xsl:text><xsl:value-of select="$sceneName"/><xsl:text>CanvasRunnableInterface nil)
</xsl:text></xsl:for-each><xsl:text>(var jm_createHighScoresCanvas nil)
(var jm_getHighestLevel nil)
(var jm_createGameLayerManager nil)
(var jm_mediaShutdown nil)
(var jm_setDisplay nil)
(var jm_startGameCanvasRunnableInterface nil)
(var jm_commandAction nil)

    
(set jnew_1 (fn jnew_1 [_clientInformationFactory]
    (var this (JR/constructorTable @{:jclass "GDGameMIDlet" :jname "org.allbinary.game.GDGameMIDlet" :f_gameTickTimeDelayHelper nil :f_gameGlobalsFactory nil} jproto))
        (JR/initReceiver this SpecialDemoGameMidlet/jproto SpecialDemoGameMidlet/jnew_4 _clientInformationFactory ((LicenseLoadingTypeFactory/jm_getIntance) :f_OTHER) (LicensedDemoSetupFactory/jnew_0) (LicenseCheckRunnableFactory/jnew_0))
    (put this :f_gameTickTimeDelayHelper (GameTickTimeDelayHelperFactory/jm_getInstance))
    (put this :f_gameGlobalsFactory (GameGlobalsFactory/jm_getInstance))
        (var _SIZE 26)
        (var _groupNames (array/new-filled _SIZE nil))
        (var _GROUP_ "Group ")
        (var _stringBuilder (StringMaker/jnew_0))
        (do
            (var _index 0)
            (while (&lt; _index _SIZE)
                (do
            (JR/invoke _stringBuilder :jm_delete 0 (JR/invoke _stringBuilder :jm_length))
            (set (_groupNames _index) (JR/invoke (JR/invoke (JR/invoke _stringBuilder :jm_append _GROUP_) :jm_appendint _index) :jm_toString)))
                (do (set _index (JR/i32 (+ _index 1))))))
        (JR/invoke (GroupFactory/jm_getInstance) :jm_init (JR/i16 _SIZE) _groupNames)
        (JR/invoke (GroupLayerManagerListener/jm_getInstance) :jm_init _SIZE)
        (var _openGLESImageExclusionUtil (OpenGLESImageExclusionUtil/jm_getInstance))
    this))
    
(set jm_getHelpPaintable (fn jm_getHelpPaintable [this]
        (GDGameInputMappingHelpPaintable/jm_getInstance)))
    
</xsl:text><xsl:for-each select="layouts">
<xsl:variable name="camel"><xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name, '_', ' ')"/></xsl:call-template></xsl:variable>
<xsl:variable name="sceneName" select="translate($camel,' ','')"/>
<xsl:text></xsl:text><xsl:choose><xsl:when test="position()=1"><xsl:text>(set jm_createDemoGameCanvasRunnableInterface (fn jm_createDemoGameCanvasRunnableInterface [this]
        (JR/invoke this :jm_createGDGame</xsl:text><xsl:value-of select="$sceneName"/><xsl:text>CanvasRunnableInterface)))
    
</xsl:text></xsl:when><xsl:otherwise><xsl:text></xsl:text></xsl:otherwise></xsl:choose><xsl:text></xsl:text><xsl:choose><xsl:when test="position()=2 or last()=1"><xsl:text>(set jm_createGameCanvasRunnable (fn jm_createGameCanvasRunnable [this _allBinaryGameLayerManager]
        (JR/invoke this :jm_createGDGame</xsl:text><xsl:value-of select="$sceneName"/><xsl:text>CanvasRunnableInterface _allBinaryGameLayerManager)))
    
</xsl:text></xsl:when><xsl:otherwise><xsl:text></xsl:text></xsl:otherwise></xsl:choose><xsl:text>(set jm_createGDGame</xsl:text><xsl:value-of select="$sceneName"/><xsl:text>CanvasRunnableInterface_0 (fn jm_createGDGame</xsl:text><xsl:value-of select="$sceneName"/><xsl:text>CanvasRunnableInterface_0 [this]
        (GDGame</xsl:text><xsl:value-of select="$sceneName"/><xsl:text>Canvas/jnew_3 (this :f_abeClientInformation) this (JR/invoke this :jm_createGameLayerManager))))
    
(set jm_createGDGame</xsl:text><xsl:value-of select="$sceneName"/><xsl:text>CanvasRunnableInterface_1 (fn jm_createGDGame</xsl:text><xsl:value-of select="$sceneName"/><xsl:text>CanvasRunnableInterface_1 [this _allBinaryGameLayerManager]
        (GDGame</xsl:text><xsl:value-of select="$sceneName"/><xsl:text>Canvas/jnew_3 (this :f_abeClientInformation) this _allBinaryGameLayerManager)))
    
(set jm_setGDGame</xsl:text><xsl:value-of select="$sceneName"/><xsl:text>CanvasRunnableInterface (fn jm_setGDGame</xsl:text><xsl:value-of select="$sceneName"/><xsl:text>CanvasRunnableInterface [this]
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_START) this "setGDGame</xsl:text><xsl:value-of select="$sceneName"/><xsl:text>Canvas")
        (JR/invoke (ProgressCanvasFactory/jm_getInstance) :jm_start)
        (var _hashtable (JR/invoke this :jm_getStartStateHashtable))
        (JR/invoke this :jm_setStartStateHashtable ((StdUtil/jm_getInstance) :f_NULL_TABLE))
        (JR/invoke (PrimaryThreadPool/jm_getInstance) :jm_runTask (GDGame</xsl:text><xsl:value-of select="$sceneName"/><xsl:text>CanvasRunnable/jnew_2 this _hashtable))))
    
</xsl:text></xsl:for-each><xsl:text>(set jm_createHighScoresCanvas (fn jm_createHighScoresCanvas [this]
        (var _layerManager (JR/invoke this :jm_createGameLayerManager))
        (HighScoresCanvas/jnew_6 this _layerManager (JR/invoke _layerManager :jm_getGameInfo) (HighScoresPaintable/jnew_0) (NoHighScoresFactory/jm_getInstance) (HighScoresCanvasNoInputProcessorFactory/jnew_0))))
    
(set jm_getHighestLevel (fn jm_getHighestLevel [this]
        (PreLogUtil/jm_put "******************Demo Level Limited To: 6" this "getMaxLevel")
        (JR/invoke (LicenseLevelUtil/jm_getInstance) :jm_getMaxLevel (GDGameLayerManager/jstatic_MAX_LEVEL) 6)))
    
(set jm_createGameLayerManager (fn jm_createGameLayerManager [this]
        (var _gameInfo (GameInfo/jnew_5 ((GameTypeFactory/jm_getInstance) :f_SINGLE_PLAYER) (GameMode/jstatic_SERVER) ((PlayerTypesFactory/jm_getInstance) :f_PLAYER_TYPE_ONE) (JR/invoke this :jm_getHighestLevel) 1))
        (var _basicColorFactory (BasicColorFactory/jm_getInstance))
        (var _backgroundBasicColor (_basicColorFactory :f_BLACK))
        (var _foregroundBasicColor (_basicColorFactory :f_WHITE))
        (GDGameLayerManager/jnew_3 _backgroundBasicColor _foregroundBasicColor _gameInfo)))
    
(set jm_mediaShutdown (fn jm_mediaShutdown [this]
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_START) this "mediaShutdown - postStopGameCanvasRunnableInterface")
        (AllBinaryMediaManagerShutdown/jm_shutdown (EarlySoundsFactory/jm_getInstance))
        (AllBinaryMediaManagerShutdown/jm_shutdown (GDGameSoundsFactory/jm_getInstance))
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_END) this "mediaShutdown - postStopGameCanvasRunnableInterface")))
    
(set jm_setDisplay (fn jm_setDisplay [this _newDisplay]
        (set ((this :f_gameGlobalsFactory) :f_newDisplaybleTime) (JR/currentTimeMillis))
        (JR/invokeFrom SpecialDemoGameMidlet/jproto this :jm_setDisplay _newDisplay)))
    
(set jm_startGameCanvasRunnableInterface (fn jm_startGameCanvasRunnableInterface [this]
        (set ((this :f_gameGlobalsFactory) :f_newCanvas) true)
        (JR/invokeFrom SpecialDemoGameMidlet/jproto this :jm_startGameCanvasRunnableInterface)))
    
(set jm_commandAction (fn jm_commandAction [this _command _displayable2]
        (try
            (do
            (var _gdGameCommandFactory (GDGameCommandFactory/jm_getInstance))
            (var _displayable (JR/invoke this :jm_getCurrentDisplayable))
            (if (JR/instanceOf _displayable "RunnableCanvas")
                (do
                (var _runnableCanvas _displayable)
                (JR/invoke _runnableCanvas :jm_end2)))
</xsl:text><xsl:for-each select="layouts">
<xsl:variable name="camel"><xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name, '_', ' ')"/></xsl:call-template></xsl:variable>
<xsl:variable name="sceneName" select="translate($camel,' ','')"/>
<xsl:text>            (if (JR/invoke _command :jm_equals (_gdGameCommandFactory :f_</xsl:text><xsl:value-of select="translate(name,'abcdefghijklmnopqrstuvwxyz ','ABCDEFGHIJKLMNOPQRSTUVWXYZ_')"/><xsl:text>_GD_LAYOUT))
                (do
                (if (JR/invoke (this :f_gameStartTimeHelper) :jm_isTimeTNT)
                    (do
                    (JR/invoke this :jm_setGDGame</xsl:text><xsl:value-of select="$sceneName"/><xsl:text>CanvasRunnableInterface))
                    (do
                    (JR/invoke (this :f_logUtil) :jm_putF "Starting Game Too Often" this ((MidletStrings/jm_getInstance) :f_COMMAND_ACTION)))))
</xsl:text></xsl:for-each><xsl:text>                (do
                (JR/invokeFrom SpecialDemoGameMidlet/jproto this :jm_commandAction _command _displayable2)))</xsl:text><xsl:for-each select="layouts"><xsl:text>)</xsl:text></xsl:for-each><xsl:text>
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((MidletStrings/jm_getInstance) :f_COMMAND_ACTION) _e)
            (if (not= _command ((GameCommandsFactory/jm_getInstance) :f_EXIT_COMMAND))
                (do
                (JR/invoke this :jm_exitProgress false))))))))

(set jproto (table/setproto @{:java-type "GDGameMIDlet" :java-interfaces [] :jm_getHelpPaintable jm_getHelpPaintable :jm_getHelpPaintable_0 jm_getHelpPaintable</xsl:text><xsl:for-each select="layouts">
<xsl:variable name="camel"><xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name, '_', ' ')"/></xsl:call-template></xsl:variable>
<xsl:variable name="sceneName" select="translate($camel,' ','')"/>
<xsl:text></xsl:text><xsl:choose><xsl:when test="position()=1"><xsl:text> :jm_createDemoGameCanvasRunnableInterface jm_createDemoGameCanvasRunnableInterface :jm_createDemoGameCanvasRunnableInterface_0 jm_createDemoGameCanvasRunnableInterface</xsl:text></xsl:when><xsl:otherwise><xsl:text></xsl:text></xsl:otherwise></xsl:choose><xsl:text></xsl:text><xsl:choose><xsl:when test="position()=2 or last()=1"><xsl:text> :jm_createGameCanvasRunnable jm_createGameCanvasRunnable :types_jm_createGameCanvasRunnable_1 ["Any" "AllBinaryGameLayerManager" ]  :jm_createGameCanvasRunnable_1 jm_createGameCanvasRunnable</xsl:text></xsl:when><xsl:otherwise><xsl:text></xsl:text></xsl:otherwise></xsl:choose><xsl:text> :jm_createGDGame</xsl:text><xsl:value-of select="$sceneName"/><xsl:text>CanvasRunnableInterface_0 jm_createGDGame</xsl:text><xsl:value-of select="$sceneName"/><xsl:text>CanvasRunnableInterface_0 :jm_createGDGame</xsl:text><xsl:value-of select="$sceneName"/><xsl:text>CanvasRunnableInterface_1 jm_createGDGame</xsl:text><xsl:value-of select="$sceneName"/><xsl:text>CanvasRunnableInterface_1 :types_jm_createGDGame</xsl:text><xsl:value-of select="$sceneName"/><xsl:text>CanvasRunnableInterface_1 ["Any" "AllBinaryGameLayerManager" ]  :jm_setGDGame</xsl:text><xsl:value-of select="$sceneName"/><xsl:text>CanvasRunnableInterface jm_setGDGame</xsl:text><xsl:value-of select="$sceneName"/><xsl:text>CanvasRunnableInterface :jm_setGDGame</xsl:text><xsl:value-of select="$sceneName"/><xsl:text>CanvasRunnableInterface_0 jm_setGDGame</xsl:text><xsl:value-of select="$sceneName"/><xsl:text>CanvasRunnableInterface</xsl:text></xsl:for-each><xsl:text> :jm_createHighScoresCanvas jm_createHighScoresCanvas :jm_createHighScoresCanvas_0 jm_createHighScoresCanvas :jm_getHighestLevel jm_getHighestLevel :jm_getHighestLevel_0 jm_getHighestLevel :jm_createGameLayerManager jm_createGameLayerManager :jm_createGameLayerManager_0 jm_createGameLayerManager :jm_mediaShutdown jm_mediaShutdown :jm_mediaShutdown_0 jm_mediaShutdown :jm_setDisplay jm_setDisplay :types_jm_setDisplay_1 ["Any" "Displayable" ]  :jm_setDisplay_1 jm_setDisplay :jm_startGameCanvasRunnableInterface jm_startGameCanvasRunnableInterface :jm_startGameCanvasRunnableInterface_0 jm_startGameCanvasRunnableInterface :jm_commandAction jm_commandAction :types_jm_commandAction_2 ["Any" "Command" "Displayable" ]  :jm_commandAction_2 jm_commandAction} SpecialDemoGameMidlet/jproto))


</xsl:text>
</xsl:template>
</xsl:stylesheet>
