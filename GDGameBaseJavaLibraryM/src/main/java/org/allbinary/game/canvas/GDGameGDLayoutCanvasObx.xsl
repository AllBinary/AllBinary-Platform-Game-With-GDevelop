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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameGDLayoutCanvas</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDGamePhase1Canvas extends CombatGameCanvas*)
TYPE
  GDGamePhase1Canvas* = POINTER TO RECORD (CombatGameCanvas)
    f_basicColorUtil*: Object
    f_smallBasicColorCacheFactory*: Object
    f_imageCache*: Object
    f_GD_LAYOUT_COLOR*: Object
    f_WAIT*: INT32
    f_portion*: INT32
    f_gdResources*: Object
    f_gdNodeStatsFactory*: Object
    f_stringBuilder*: Object
    f_specialAnimation*: Object
    f_tileLayerPaintable*: Object
    f_gdGameInputProcessor*: Object
    f_downKeyEventHandler*: Object
    f_upKeyEventHandler*: Object
    f_smallIntegerSingletonFactory*: Object
    f_musicManager*: Object
    f_abeClientInformation*: Object
    f_initGameProcessor*: Object
    f_gamePerformanceInitUpdatePaintable*: Object
    f_gyroOrientationSensor*: Object
    f_accelerometerOrientationSensor*: Object
    f_playerTimeDelayHelper*: Object
    f_primaryPlayerQueue*: Object
    f_secondaryPlayerQueue*: Object
    f_features*: Object
    f_soundGameFeature*: Object
  END
VAR
  GDGamePhase1Canvas__sinit: BOOLEAN
PROCEDURE GDGamePhase1Canvas__clinit*();
BEGIN
    IF GDGamePhase1Canvas__sinit THEN RETURN END
    GDGamePhase1Canvas__sinit := TRUE
    CombatGameCanvas__clinit()
END GDGamePhase1Canvas__clinit;
PROCEDURE GDGamePhase1Canvas__initFields*(this: GDGamePhase1Canvas);
BEGIN
    this.f_basicColorUtil := BasicColorUtil__s_getInstance_0__h()
    this.f_smallBasicColorCacheFactory := SmallBasicColorCacheFactory__s_getInstance_0__h()
    this.f_imageCache := ImageCacheFactory__s_getInstance_0__h()
    this.f_GD_LAYOUT_COLOR := jr_str("GDLayout1Color")
    this.f_WAIT := jm_getDelay_0__h__cGameSpeed(GameSpeed__s_getInstance_0__h())
    this.f_portion := 4
    this.f_gdResources := GDResources__s_getInstance_0__h()
    this.f_gdNodeStatsFactory := GDNodeStatsFactory__s_getInstance_0__h()
    this.f_stringBuilder := StringMaker__new_0__h()
    this.f_specialAnimation := SpecialAnimation__s_getInstance_0__h()
    this.f_tileLayerPaintable := NullPaintable__s_getInstance_0__h()
    this.f_gdGameInputProcessor := GDGameInputProcessor__new_0__h()
    this.f_downKeyEventHandler := DownKeyEventHandler__s_getInstance_0__h()
    this.f_upKeyEventHandler := UpKeyEventHandler__s_getInstance_0__h()
    this.f_smallIntegerSingletonFactory := SmallIntegerSingletonFactory__s_getInstance_0__h()
    this.f_initGameProcessor := InitGameProcessor__new_1__hO(this)
    this.f_gamePerformanceInitUpdatePaintable := GamePerformanceInitUpdatePaintable__new_0__h()
    this.f_gyroOrientationSensor := GyroSensorFactory__s_getInstance_0__h()
    this.f_accelerometerOrientationSensor := AccelerometerSensorFactory__s_getInstance_0__h()
    this.f_playerTimeDelayHelper := TimeDelayHelper__new_1__hI(2000)
    this.f_primaryPlayerQueue := PrimaryPlayerQueueFactory__s_getInstance_0__h()
    this.f_secondaryPlayerQueue := SecondaryPlayerQueueFactory__s_getInstance_0__h()
    this.f_features := Features__s_getInstance_0__h()
    this.f_soundGameFeature := jgetf_SOUND__cGameFeatureFactory(GameFeatureFactory__s_getInstance_0__h())
END GDGamePhase1Canvas__initFields;
PROCEDURE GDGamePhase1Canvas__init_3__pOOO*(this: GDGamePhase1Canvas; l_abeClientInformation: Object; l_commandListener: Object; l_allBinaryGameLayerManager: Object);
  VAR
    l_backgroundBasicColor: Object
    l_foregroundBasicColor: Object
BEGIN
        CombatGameCanvas__init_5__hOOOOZ(this, l_commandListener, l_allBinaryGameLayerManager, NoHighScoresFactory__s_getInstance_0__h(), GDGameStaticInitializerFactory__new_0__h(), FALSE)
        GDGamePhase1Canvas__initFields(this)
        jgetf_currentLayoutRequiredTotal__cGDResources(this.f_gdResources) := 0
        this.f_abeClientInformation := l_abeClientInformation
        this.f_musicManager := MusicManagerFactory__s_createMusicManager_1__hO(jgetf_soundList__cGD0GameMusicFactory(GD0GameMusicFactory__s_getInstance_0__h()))
        GDGamePhase1Canvas__u_cleanupGame_0__h(this)
        jm_addListener_1__hO__cLayerManagerEventHandler(LayerManagerEventHandler__s_getInstance_0__h(), GroupLayerManagerListener__s_getInstance_0__h())
        l_backgroundBasicColor := jm_getAndOrCreate_1__hI__cSmallBasicColorCacheFactory(this.f_smallBasicColorCacheFactory, jm_getARGB_4__hIIII__cBasicColorUtil(this.f_basicColorUtil, 255, 99, 99, 99))
        l_foregroundBasicColor := jm_getAndOrCreate_1__hI__cSmallBasicColorCacheFactory(this.f_smallBasicColorCacheFactory, jm_getARGB_4__hIIII__cBasicColorUtil(this.f_basicColorUtil, 255, (255 - jgetf_red__cBasicColor(l_backgroundBasicColor)), (255 - jgetf_green__cBasicColor(l_backgroundBasicColor)), (255 - jgetf_blue__cBasicColor(l_backgroundBasicColor))))
        jm_setBackgroundBasicColor_1__hO__cAllBinaryGameLayerManager(this.f_gameLayerManager, l_backgroundBasicColor)
        jm_setForegroundBasicColor_1__hO__cAllBinaryGameLayerManager(this.f_gameLayerManager, l_foregroundBasicColor)
END GDGamePhase1Canvas__init_3__pOOO;
PROCEDURE GDGamePhase1Canvas__new_3__pOOO*(l_abeClientInformation: Object; l_commandListener: Object; l_allBinaryGameLayerManager: Object): Object;
  VAR this: GDGamePhase1Canvas
BEGIN
    GDGamePhase1Canvas__clinit()
    NEW(this)
    GDGamePhase1Canvas__init_3__pOOO(this, l_abeClientInformation, l_commandListener, l_allBinaryGameLayerManager)
    RETURN this
END GDGamePhase1Canvas__new_3__pOOO;
PROCEDURE (this: GDGamePhase1Canvas) m_getInGameMenuBehavior_0__p_rO*(): Object;
BEGIN
        RETURN BaseMenuBehavior__s_getInstance_0__h()
    RETURN NIL
END m_getInGameMenuBehavior_0__p_rO;
PROCEDURE (this: GDGamePhase1Canvas) m_setProcessGameProcessorInit_0__p_rV*();
BEGIN
        IF jm_isInGame_0__h__cProgressCanvas(ProgressCanvasFactory__s_getInstance_0__h()) THEN
            GDGamePhase1Canvas__u_setProcessGameProcessor_1__hO(this, GameProcessor__new_1__hO(this))
            IF (GDGamePhase1Canvas__u_getMainStateProcessor_0__h(this) = this.f_initGameProcessor) THEN
                IF (GDGamePhase1Canvas__u_getGameState_0__h(this) = jgetf_PLAYING_GAME_STATE__cGameStateFactory(this.f_gameStateFactory)) THEN
                    GDGamePhase1Canvas__u_setMainStateProcessor_1__hO(this, GDGamePhase1Canvas__u_getProcessGameProcessor_0__h(this))
                END
            END
        ELSE
            GDGamePhase1Canvas__u_setProcessGameProcessor_1__hO(this, this.f_initGameProcessor)
        END
END m_setProcessGameProcessorInit_0__p_rV;
PROCEDURE (this: GDGamePhase1Canvas) m_setPlayingGameState_0__p_rV*();
BEGIN
        GDGamePhase1Canvas__u_setWait_1__hI(this, this.f_WAIT)
        GDGamePhase1Canvas__u_setGameSpecificPaintableP_1__hO(this, GDGamePhase1Canvas_1__anew(this))
END m_setPlayingGameState_0__p_rV;
PROCEDURE (this: GDGamePhase1Canvas) m_open_0__p_rV*();
BEGIN
        GDGamePhase1Canvas__super_open_0__h(this)
        jm_open_0__h__cSpecialAnimation(this.f_specialAnimation)
END m_open_0__p_rV;
PROCEDURE (this: GDGamePhase1Canvas) m_close_0__p_rV*();
BEGIN
        GDGamePhase1Canvas__super_close_0__h(this)
        jm_close_0__h__cSpecialAnimation(this.f_specialAnimation)
END m_close_0__p_rV;
PROCEDURE (this: GDGamePhase1Canvas) m_initSpecialPaint_0__p_rV*();
BEGIN
        GDGamePhase1Canvas__super_initSpecialPaint_0__h(this)
        jgetf_enabled__cGameNotificationEventHandler(GameNotificationEventHandler__s_getInstance_0__h()) := FALSE
        GDGamePhase1Canvas__u_setStartIntermissionPaintable_1__hO(this, NullInitUpdatePaintable__s_getInstance_0__h())
END m_initSpecialPaint_0__p_rV;
PROCEDURE (this: GDGamePhase1Canvas) m_mediaInit_0__p_rV*();
BEGIN
        jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_START__cCommonStrings(this.f_commonStrings), this, jr_str("mediaInit"))
        AllBinaryMediaManager__s_init_1__hO(GDGameSoundsFactory__s_getInstance_0__h())
END m_mediaInit_0__p_rV;
PROCEDURE (this: GDGamePhase1Canvas) m_updateTouch_0__p_rV*();
  VAR
    l_gameInfo: Object
BEGIN
        l_gameInfo := jm_getGameInfo_0__h__cAllBinaryGameLayerManager(this.f_gameLayerManager)
END m_updateTouch_0__p_rV;
(*jparams GDGamePhase1Canvas__m_initConfigurable_1__pO_rV AbeClientInformationInterface*)
PROCEDURE (this: GDGamePhase1Canvas) m_initConfigurable_1__pO_rV*(l_abeClientInformation: Object);
  VAR
    l_progressCanvas: Object
    l_e: Object
    jres_N106911: JAny
    jexc_N106911: Object
    jtbrk_N106911: BOOLEAN
    jtcont_N106911: BOOLEAN
    jret: BOOLEAN
  PROCEDURE jtry_N106911();
  BEGIN
            l_progressCanvas := ProgressCanvasFactory__s_getInstance_0__h()
            IF jm_isChanged_0__h__cChangedGameFeatureListener(ChangedGameFeatureListener__s_getInstance_0__h()) THEN
                GDGamePhase1Canvas__super_initConfigurable_1__hO(this, l_abeClientInformation)
                AllBinaryVibration__s_init_0__h()
                GDGamePhase1Canvas__super_initConfigurablePortion_1__hI(this, this.f_portion)
                jm_setChanged_1__hZ__cChangedGameFeatureListener(ChangedGameFeatureListener__s_getInstance_0__h(), FALSE)
                IF (~GDGamePhase1Canvas__u_isRunning_0__h(this)) THEN
                    jret := TRUE; RETURN
                END
            ELSE
                jm_addNormalPortion_2__hIT__cProgressCanvas(l_progressCanvas, 4, jr_str("Skipping Configurable"))
            END
  END jtry_N106911;
BEGIN
        jtbrk_N106911 := FALSE; jtcont_N106911 := FALSE; jres_N106911 := NIL
        PCALL(jres_N106911, jtry_N106911)
        IF jres_N106911 # NIL THEN
            jexc_N106911 := jr_excObj(jres_N106911)
            IF jisa_Exception(jexc_N106911) THEN
                l_e := jexc_N106911
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jr_str("initConfigurable"), l_e)
            ELSE
                RAISE(jres_N106911)
            END
        END
        IF jret THEN RETURN END
END m_initConfigurable_1__pO_rV;
PROCEDURE (this: GDGamePhase1Canvas) m_threadInit_0__p_rV*();
  VAR
    l_portion: INT32
    l_progressCanvas: Object
    l_list: Object
    l_features: Object
    l_gameFeatureFactory: Object
    l_e: Object
    jres_N107358: JAny
    jexc_N107358: Object
    jtbrk_N107358: BOOLEAN
    jtcont_N107358: BOOLEAN
    jret: BOOLEAN
  PROCEDURE jtry_N107358();
  BEGIN
            l_portion := 60
            GDGamePhase1Canvas__super_initApp_1__hO(this, this.f_abeClientInformation)
            IF (~GDGamePhase1Canvas__u_isRunning_0__h(this)) THEN
                jret := TRUE; RETURN
            END
            IF (~GDGamePhase1Canvas__u_isInitialized_0__h(this)) THEN
                IF (~GDGamePhase1Canvas__u_isRunning_0__h(this)) THEN
                    jret := TRUE; RETURN
                END
                l_progressCanvas := ProgressCanvasFactory__s_getInstance_0__h()
                jm_addNormalPortion_2__hIT__cProgressCanvas(l_progressCanvas, this.f_portion, jr_str("Main Processors"))
                GDGamePhase1Canvas__u_setWait_1__hI(this, this.f_WAIT)
                GDGamePhase1Canvas__u_loadState_0__h(this)
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>                l_list := BasicArrayListD__new_0__h()
                l_features := Features__s_getInstance_0__h()
                l_gameFeatureFactory := GameFeatureFactory__s_getInstance_0__h()
                IF jm_isFeature_1__hO__cFeatures(l_features, jgetf_ARTIFICIAL_INTELLEGENCE_PROCESSOR__cGameFeatureFactory(l_gameFeatureFactory)) THEN
                    jm_add_1__hO__cBasicArrayList(l_list, OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer__new_0__h())
                END
                IF jm_isFeature_1__hO__cFeatures(l_features, jgetf_GAME_INPUT_LAYER_PROCESSOR__cGameFeatureFactory(l_gameFeatureFactory)) THEN
                    jm_add_1__hO__cBasicArrayList(l_list, OptimizedGameInputLayerProcessorForCollidableLayer__new_0__h())
                END
                IF jm_isFeature_1__hO__cFeatures(l_features, jgetf_TICKABLE_LAYER_PROCESSOR__cGameFeatureFactory(l_gameFeatureFactory)) THEN
                    jm_add_1__hO__cBasicArrayList(l_list, OptimizedTickableLayerProcessor__new_0__h())
                END
                jm_setLayerProcessorList_1__hO__cAllBinaryGameLayerManager(this.f_gameLayerManager, l_list)
                jm_addNormalPortion_2__hIT__cProgressCanvas(l_progressCanvas, this.f_portion, jr_str("Initializing Game"))
            END
            GDGamePhase1Canvas__u_addPlayerGameInput_1__hO(this, jm_getPlayerGameInput_0__h__cGDGameInputProcessor(this.f_gdGameInputProcessor))
            GDGamePhase1Canvas__u_buildGame_1__hZ(this, FALSE)
            jm_initOnRun_2__hOO__cFullScreenUtil(FullScreenUtil__s_getInstance_0__h(), this, GDGamePhase1Canvas__u_getCustomCommandListener_0__h(this))
  END jtry_N107358;
BEGIN
        jtbrk_N107358 := FALSE; jtcont_N107358 := FALSE; jres_N107358 := NIL
        PCALL(jres_N107358, jtry_N107358)
        IF jres_N107358 # NIL THEN
            jexc_N107358 := jr_excObj(jres_N107358)
            IF jisa_Exception(jexc_N107358) THEN
                l_e := jexc_N107358
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jr_str("_init"), l_e)
            ELSE
                RAISE(jres_N107358)
            END
        END
        IF jret THEN RETURN END
END m_threadInit_0__p_rV;
PROCEDURE (this: GDGamePhase1Canvas) m_buildGame_1__pZ_rV*(l_isProgress: BOOLEAN);
  VAR
    l_progressCanvas: Object
    l_portion: INT32
    l_layerManager: Object
BEGIN
        this.f_specialAnimation := GD0SpecialAnimation__s_getInstance_2__hOO(this, this.f_gameLayerManager)
        GDGamePhase1Canvas__u_setPlayingGameState_0__h(this)
        GDGamePhase1Canvas__u_loadResources_1__hI(this, jm_getCurrentLevel_0__h__cGameInfo(jm_getGameInfo_0__h__cAllBinaryGameLayerManager(this.f_gameLayerManager)))
        l_progressCanvas := ProgressCanvasFactory__s_getInstance_0__h()
        l_portion := 30
        IF (l_isProgress &amp; GDGamePhase1Canvas__u_isMainCanvas_0__h(this)) THEN
            jm_start_0__h__cProgressCanvas(l_progressCanvas)
            jm_commandAction_2__hOO__cCommandListener(GDGamePhase1Canvas__u_getCustomCommandListener_0__h(this), jgetf_SET_DISPLAYABLE__cMyCommandsFactory(MyCommandsFactory__s_getInstance_0__h()), l_progressCanvas)
            l_portion := 4
        END
        jm_clear_0__h__cPlayerQueue(PrimaryPlayerQueueFactory__s_getInstance_0__h())
        jm_clear_0__h__cPlayerQueue(SecondaryPlayerQueueFactory__s_getInstance_0__h())
        IF (~GDGamePhase1Canvas__u_isRunning_0__h(this)) THEN
            RETURN
        END
        jm_addNormalPortion_2__hIT__cProgressCanvas(l_progressCanvas, this.f_portion, jr_str("Building Game Level"))
        l_layerManager := GDGamePhase1Canvas__u_getLayerManager_0__h(this)
        jm_build_0__h__cGDGamePhase1LevelBuilder(GDGamePhase1LevelBuilder__new_1__hO(l_layerManager))
        jm_addNormalPortion_2__hIT__cProgressCanvas(l_progressCanvas, this.f_portion, jr_str("Set Background"))
        IF (~GDGamePhase1Canvas__u_isRunning_0__h(this)) THEN
            RETURN
        END
        jm_addNormalPortion_2__hIT__cProgressCanvas(l_progressCanvas, this.f_portion, jr_str("Ending Custom Build"))
        IF (jm_getGameType_0__h__cGameInfo(jm_getGameInfo_0__h__cAllBinaryGameLayerManager(this.f_gameLayerManager)) # jgetf_BOT__cGameTypeFactory(GameTypeFactory__s_getInstance_0__h())) THEN
        END
        GDGamePhase1Canvas__super_buildGame_1__hI(this, this.f_portion)
        jm_setEnabled_1__hZ__cIntermissionInterface(GDGamePhase1Canvas__u_getStartIntermissionInterface_0__h(this), TRUE)
        jm_setEnabled_1__hZ__cIntermissionInterface(GDGamePhase1Canvas__u_getEndLevelIntermissionInterface_0__h(this), FALSE)
        GDGamePhase1Canvas__u_setGameState_1__hO(this, jgetf_PLAYING_GAME_STATE__cGameStateFactory(this.f_gameStateFactory))
END m_buildGame_1__pZ_rV;
(*jparams GDGamePhase1Canvas__m_setGameState_1__pO_rV GameState*)
PROCEDURE (this: GDGamePhase1Canvas) m_setGameState_1__pO_rV*(l_gameState: Object);
  VAR
    l_intermissionFactory: Object
BEGIN
        GDGamePhase1Canvas__super_setGameState_1__hO(this, l_gameState)
        l_intermissionFactory := IntermissionFactory__s_getInstance_0__h()
        IF (GDGamePhase1Canvas__u_getGameState_0__h(this) = jgetf_PLAYING_GAME_STATE__cGameStateFactory(this.f_gameStateFactory)) THEN
            GDGamePhase1Canvas__u_setMainStateProcessor_1__hO(this, GDGamePhase1Canvas__u_getProcessGameProcessor_0__h(this))
        ELSIF (((GDGamePhase1Canvas__u_getGameState_0__h(this) = jgetf_WAIT_LEVEL_INTERMISSION_GAME_STATE__cIntermissionFactory(l_intermissionFactory)) OR (GDGamePhase1Canvas__u_getGameState_0__h(this) = jgetf_SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE__cIntermissionFactory(l_intermissionFactory))) OR (GDGamePhase1Canvas__u_getGameState_0__h(this) = jgetf_SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE__cIntermissionFactory(l_intermissionFactory))) THEN
        ELSE
            GDGamePhase1Canvas__u_setMainStateProcessor_1__hO(this, GDGamePhase1Canvas__u_getProcessGameProcessor_0__h(this))
        END
END m_setGameState_1__pO_rV;
(*jparams GDGamePhase1Canvas__m_draw_1__pO_rV Graphics*)
PROCEDURE (this: GDGamePhase1Canvas) m_draw_1__pO_rV*(l_graphics: Object);
BEGIN
        GDGamePhase1Canvas__u_clear_1__hO(this, l_graphics)
        jm_setBasicColorP_2__hOO__cBasicColorSetUtil(this.f_basicSetColorUtil, l_graphics, jm_getForegroundBasicColor_0__h__cAllBinaryGameLayerManager(this.f_gameLayerManager))
        jm_paint_1__hO__cPaintableInterface(this.f_tileLayerPaintable, l_graphics)
        jm_paint_3__hOII__cAllBinaryGameLayerManager(this.f_gameLayerManager, l_graphics, 0, 0)
        jm_paint_1__hO__cPaintable(this.f_nonBotPaintable, l_graphics)
        jm_paint_1__hO__cPaintable(this.f_gameSpecificPaintable, l_graphics)
        jm_paint_1__hO__cPaintable(this.f_touchPaintable, l_graphics)
        jm_saveFrame_0__h__cScreenCapture(this.f_screenCapture)
        jm_paint_1__hO__cPaintable(GDGamePhase1Canvas__u_getTouchPaintableP_0__h(this), l_graphics)
END m_draw_1__pO_rV;
PROCEDURE (this: GDGamePhase1Canvas) m_processGame_0__p_rV*();
BEGIN
        IF jm_isTimeTNT_0__h__cTimeDelayHelper(this.f_playerTimeDelayHelper) THEN
            IF jm_isFeature_1__hO__cFeatures(this.f_features, this.f_soundGameFeature) THEN
            END
        END
        GDGamePhase1Canvas__super_processGame_0__h(this)
        jm_update_0__h__cInitUpdatePaintable(this.f_gamePerformanceInitUpdatePaintable)
END m_processGame_0__p_rV;
PROCEDURE (this: GDGamePhase1Canvas) m_processPlayingGame_0__p_rV*();
BEGIN
        jm_reset_0__h__cBaseGDNodeStats(this.f_gdNodeStatsFactory)
        jm_process_0__h__cMusicManager(this.f_musicManager)
        jm_process_2__hOO__cGDGameInputProcessor(this.f_gdGameInputProcessor, this.f_gameLayerManager, this.f_specialAnimation)
        GDGamePhase1Canvas__super_processPlayingGame_0__h(this)
        jm_process_0__h__cSpecialAnimation(this.f_specialAnimation)
        jm_log_2__hOO__cBaseGDNodeStats(this.f_gdNodeStatsFactory, this.f_stringBuilder, this)
END m_processPlayingGame_0__p_rV;
(*jparams GDGamePhase1Canvas__m_nextSong_3__pOII_rV Sound,_,_*)
PROCEDURE (this: GDGamePhase1Canvas) m_nextSong_3__pOII_rV*(l_nextSongSound: Object; l_leftVolume: INT32; l_rightVolume: INT32);
BEGIN
        jm_nextSong_3__hOII__cMusicManager(this.f_musicManager, l_nextSongSound, l_leftVolume, l_rightVolume)
END m_nextSong_3__pOII_rV;
PROCEDURE (this: GDGamePhase1Canvas) m_endGameThread_0__p_rV*();
BEGIN
        GDGamePhase1Canvas__super_endGameThread_0__h(this)
        jm_stop_0__h__cMusicManager(this.f_musicManager)
END m_endGameThread_0__p_rV;
PROCEDURE (this: GDGamePhase1Canvas) m_addCommands_0__p_rV*();
  VAR
    l_gdGameCommandFactory: Object
    l_gameCommandsFactory: Object
    l_myCommandsFactory: Object
BEGIN
        l_gdGameCommandFactory := GDGameCommandFactory__s_getInstance_0__h()
        l_gameCommandsFactory := GameCommandsFactory__s_getInstance_0__h()
        l_myCommandsFactory := MyCommandsFactory__s_getInstance_0__h()
        IF (DebugFactory__s_getInstance_0__h() # NoDebug__s_getInstance_0__h()) THEN
            GDGamePhase1Canvas__u_addCommand_1__hO(this, jgetf_START_TRACE__cGameCommandsFactory(l_gameCommandsFactory))
        END
        GDGamePhase1Canvas__u_addCommand_1__hO(this, jgetf_RESTART_COMMAND__cGameCommandsFactory(l_gameCommandsFactory))
        GDGamePhase1Canvas__u_addCommand_1__hO(this, jgetf_PAUSE_COMMAND__cMyCommandsFactory(l_myCommandsFactory))
        GDGamePhase1Canvas__u_addCommand_1__hO(this, jgetf_QUIT_COMMAND__cGameCommandsFactory(l_gameCommandsFactory))
END m_addCommands_0__p_rV;
PROCEDURE (this: GDGamePhase1Canvas) m_handleRawKey_3__pIIZ_rV*(l_keyCode: INT32; l_deviceId: INT32; l_repeated: BOOLEAN);
BEGIN
END m_handleRawKey_3__pIIZ_rV;
(*jparams GDGamePhase1Canvas__m_addKeyInputListener_1__pO_rV PlayerGameInput*)
PROCEDURE (this: GDGamePhase1Canvas) m_addKeyInputListener_1__pO_rV*(l_playerGameInput: Object);
BEGIN
        GDGamePhase1Canvas__super_addKeyInputListener_1__hO(this, l_playerGameInput)
        jm_addListenerSingleThreaded_1__hO__cDownKeyEventHandlerBase(jm_getInstanceForPlayer_1__hI__cDownKeyEventHandler(this.f_downKeyEventHandler, jm_getPlayerInputId_0__h__cPlayerGameInput(l_playerGameInput)), l_playerGameInput)
        jm_addListenerSingleThreaded_1__hO__cUpKeyEventHandlerBase(jm_getInstanceForPlayer_1__hI__cUpKeyEventHandler(this.f_upKeyEventHandler, jm_getPlayerInputId_0__h__cPlayerGameInput(l_playerGameInput)), l_playerGameInput)
END m_addKeyInputListener_1__pO_rV;
PROCEDURE (this: GDGamePhase1Canvas) m_removeAllGameKeyInputListenersOnBuild_0__p_rV*();
BEGIN
END m_removeAllGameKeyInputListenersOnBuild_0__p_rV;
(*jparams GDGamePhase1Canvas__m_removeKeyInputListener_1__pO_rV PlayerGameInput*)
PROCEDURE (this: GDGamePhase1Canvas) m_removeKeyInputListener_1__pO_rV*(l_playerGameInput: Object);
BEGIN
        GDGamePhase1Canvas__super_removeKeyInputListener_1__hO(this, l_playerGameInput)
        jm_removeListener_1__hO__cDownKeyEventHandler(this.f_downKeyEventHandler, l_playerGameInput)
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        jm_removeListener_1__hO__cUpKeyEventHandler(this.f_upKeyEventHandler, l_playerGameInput)
END m_removeKeyInputListener_1__pO_rV;
PROCEDURE (this: GDGamePhase1Canvas) m_setRunning_1__pZ_rV*(l_running: BOOLEAN);
  VAR
    l_features: Object
    l_currentDisplayableFactory: Object
    l_e: Object
    jres_N111928: JAny
    jexc_N111928: Object
    jtbrk_N111928: BOOLEAN
    jtcont_N111928: BOOLEAN
  PROCEDURE jtry_N111928();
  BEGIN
            l_features := Features__s_getInstance_0__h()
            IF (((jm_isDefault_1__hO__cFeatures(l_features, jgetf_OPENGL__cOpenGLFeatureFactory(OpenGLFeatureFactory__s_getInstance_0__h())) OR J2MEUtil__s_isHTML_0__h())) &amp; (~l_running)) THEN
                l_currentDisplayableFactory := CurrentDisplayableFactory__s_getInstance_0__h()
                jm_clearRunnable_0__h__cCurrentDisplayableFactory(l_currentDisplayableFactory)
                GDGamePhase1Canvas__u_end_0__h(this)
            END
  END jtry_N111928;
BEGIN
        GDGamePhase1Canvas__super_setRunning_1__hZ(this, l_running)
        jtbrk_N111928 := FALSE; jtcont_N111928 := FALSE; jres_N111928 := NIL
        PCALL(jres_N111928, jtry_N111928)
        IF jres_N111928 # NIL THEN
            jexc_N111928 := jr_excObj(jres_N111928)
            IF jisa_Exception(jexc_N111928) THEN
                l_e := jexc_N111928
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, GDGamePhase1Canvas__uget_SET_RUNNING(this), l_e)
            ELSE
                RAISE(jres_N111928)
            END
        END
END m_setRunning_1__pZ_rV;
PROCEDURE (this: GDGamePhase1Canvas) m_end2_0__p_rV*();
BEGIN
END m_end2_0__p_rV;
PROCEDURE (this: GDGamePhase1Canvas) m_end_0__p_rV*();
  VAR
    l_e: Object
    jres_N112365: JAny
    jexc_N112365: Object
    jtbrk_N112365: BOOLEAN
    jtcont_N112365: BOOLEAN
  PROCEDURE jtry_N112365();
  BEGIN
            GDGamePhase1Canvas__super_end_0__h(this)
            jm_stop_0__h__cMusicManager(this.f_musicManager)
            GDGamePhase1Canvas__u_cleanupManager_0__h(this)
            jm_reset_0__h__cSpecialAnimation(this.f_specialAnimation)
            jm_reset_0__h__cGDGameGlobals(GDGameGlobals__s_getInstance_0__h())
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_END__cCommonStrings(this.f_commonStrings), this, jgetf_END__cCommonStrings(this.f_commonStrings))
  END jtry_N112365;
BEGIN
        jtbrk_N112365 := FALSE; jtcont_N112365 := FALSE; jres_N112365 := NIL
        PCALL(jres_N112365, jtry_N112365)
        IF jres_N112365 # NIL THEN
            jexc_N112365 := jr_excObj(jres_N112365)
            IF jisa_Exception(jexc_N112365) THEN
                l_e := jexc_N112365
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_END__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N112365)
            END
        END
END m_end_0__p_rV;

(*jclass GDGamePhase1Canvas_1 extends Paintable*)
(*jouter GDGamePhase1Canvas_1 GDGamePhase1Canvas inner*)
TYPE
  GDGamePhase1Canvas_1* = POINTER TO RECORD (Paintable)
    f_jouter_GDGamePhase1Canvas_1*: Object
    f_specialAnimation*: Object
  END
VAR
  GDGamePhase1Canvas_1__sinit: BOOLEAN
PROCEDURE GDGamePhase1Canvas_1__clinit*(); BEGIN END GDGamePhase1Canvas_1__clinit;
PROCEDURE GDGamePhase1Canvas_1__initFields*(this: GDGamePhase1Canvas_1);
BEGIN
    this.f_specialAnimation := GD0SpecialAnimation__s_getInstance_0__h()
END GDGamePhase1Canvas_1__initFields;
PROCEDURE GDGamePhase1Canvas_1__anew*(l_jouter: Object): Object;
  VAR this: GDGamePhase1Canvas_1
BEGIN
    NEW(this)
    this.f_jouter_GDGamePhase1Canvas_1 := l_jouter
    Paintable__init_0__h(this)
    GDGamePhase1Canvas_1__initFields(this)
    RETURN this
END GDGamePhase1Canvas_1__anew;
(*jparams GDGamePhase1Canvas_1__m_paint_1__pO_rV Graphics*)
PROCEDURE (this: GDGamePhase1Canvas_1) m_paint_1__pO_rV*(l_graphics: Object);
BEGIN
                jm_paintXY_3__hOII__cSpecialAnimation(this.f_specialAnimation, l_graphics, 0, 0)
END m_paint_1__pO_rV;
(*jparams GDGamePhase1Canvas_1__m_paintThreed_1__pO_rV Graphics*)
PROCEDURE (this: GDGamePhase1Canvas_1) m_paintThreed_1__pO_rV*(l_graphics: Object);
BEGIN
                jm_paintThreedXYZ_4__hOIII__cSpecialAnimation(this.f_specialAnimation, l_graphics, 0, 0, 0)
END m_paintThreed_1__pO_rV;

</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDGameTitleCanvas extends CombatGameCanvas*)
TYPE
  GDGameTitleCanvas* = POINTER TO RECORD (CombatGameCanvas)
    f_basicColorUtil*: Object
    f_smallBasicColorCacheFactory*: Object
    f_imageCache*: Object
    f_GD_LAYOUT_COLOR*: Object
    f_WAIT*: INT32
    f_portion*: INT32
    f_gdResources*: Object
    f_gdNodeStatsFactory*: Object
    f_stringBuilder*: Object
    f_specialAnimation*: Object
    f_tileLayerPaintable*: Object
    f_gdGameInputProcessor*: Object
    f_downKeyEventHandler*: Object
    f_upKeyEventHandler*: Object
    f_smallIntegerSingletonFactory*: Object
    f_musicManager*: Object
    f_abeClientInformation*: Object
    f_initGameProcessor*: Object
    f_gamePerformanceInitUpdatePaintable*: Object
    f_gyroOrientationSensor*: Object
    f_accelerometerOrientationSensor*: Object
    f_playerTimeDelayHelper*: Object
    f_primaryPlayerQueue*: Object
    f_secondaryPlayerQueue*: Object
    f_features*: Object
    f_soundGameFeature*: Object
  END
VAR
  GDGameTitleCanvas__sinit: BOOLEAN
PROCEDURE GDGameTitleCanvas__clinit*();
BEGIN
    IF GDGameTitleCanvas__sinit THEN RETURN END
    GDGameTitleCanvas__sinit := TRUE
    CombatGameCanvas__clinit()
END GDGameTitleCanvas__clinit;
PROCEDURE GDGameTitleCanvas__initFields*(this: GDGameTitleCanvas);
BEGIN
    this.f_basicColorUtil := BasicColorUtil__s_getInstance_0__h()
    this.f_smallBasicColorCacheFactory := SmallBasicColorCacheFactory__s_getInstance_0__h()
    this.f_imageCache := ImageCacheFactory__s_getInstance_0__h()
    this.f_GD_LAYOUT_COLOR := jr_str("GDLayout2Color")
    this.f_WAIT := jm_getDelay_0__h__cGameSpeed(GameSpeed__s_getInstance_0__h())
    this.f_portion := 4
    this.f_gdResources := GDResources__s_getInstance_0__h()
    this.f_gdNodeStatsFactory := GDNodeStatsFactory__s_getInstance_0__h()
    this.f_stringBuilder := StringMaker__new_0__h()
    this.f_specialAnimation := SpecialAnimation__s_getInstance_0__h()
    this.f_tileLayerPaintable := NullPaintable__s_getInstance_0__h()
    this.f_gdGameInputProcessor := GDGameInputProcessor__new_0__h()
    this.f_downKeyEventHandler := DownKeyEventHandler__s_getInstance_0__h()
    this.f_upKeyEventHandler := UpKeyEventHandler__s_getInstance_0__h()
    this.f_smallIntegerSingletonFactory := SmallIntegerSingletonFactory__s_getInstance_0__h()
    this.f_initGameProcessor := InitGameProcessor__new_1__hO(this)
    this.f_gamePerformanceInitUpdatePaintable := GamePerformanceInitUpdatePaintable__new_0__h()
    this.f_gyroOrientationSensor := GyroSensorFactory__s_getInstance_0__h()
    this.f_accelerometerOrientationSensor := AccelerometerSensorFactory__s_getInstance_0__h()
    this.f_playerTimeDelayHelper := TimeDelayHelper__new_1__hI(2000)
    this.f_primaryPlayerQueue := PrimaryPlayerQueueFactory__s_getInstance_0__h()
    this.f_secondaryPlayerQueue := SecondaryPlayerQueueFactory__s_getInstance_0__h()
    this.f_features := Features__s_getInstance_0__h()
    this.f_soundGameFeature := jgetf_SOUND__cGameFeatureFactory(GameFeatureFactory__s_getInstance_0__h())
END GDGameTitleCanvas__initFields;
PROCEDURE GDGameTitleCanvas__init_3__pOOO*(this: GDGameTitleCanvas; l_abeClientInformation: Object; l_commandListener: Object; l_allBinaryGameLayerManager: Object);
  VAR
    l_resourceStringArray: JObjArray
    l_backgroundBasicColor: Object
    l_foregroundBasicColor: Object
BEGIN
        CombatGameCanvas__init_5__hOOOOZ(this, l_commandListener, l_allBinaryGameLayerManager, NoHighScoresFactory__s_getInstance_0__h(), GDGameStaticInitializerFactory__new_0__h(), FALSE)
        GDGameTitleCanvas__initFields(this)
        jm_initProgress_0__h__cImageCache(this.f_imageCache)
        l_resourceStringArray := jgetf_resourceStringArray__cGDResources(this.f_gdResources)
        jgetf_currentLayoutRequiredTotal__cGDResources(this.f_gdResources) := jr_alen(l_resourceStringArray)
        this.f_abeClientInformation := l_abeClientInformation
        this.f_musicManager := MusicManagerFactory__s_createMusicManager_1__hO(jgetf_soundList__cGD1GameMusicFactory(GD1GameMusicFactory__s_getInstance_0__h()))
        GDGameTitleCanvas__u_cleanupGame_0__h(this)
        jm_addListener_1__hO__cLayerManagerEventHandler(LayerManagerEventHandler__s_getInstance_0__h(), GroupLayerManagerListener__s_getInstance_0__h())
        l_backgroundBasicColor := jm_getAndOrCreate_1__hI__cSmallBasicColorCacheFactory(this.f_smallBasicColorCacheFactory, jm_getARGB_4__hIIII__cBasicColorUtil(this.f_basicColorUtil, 255, 209, 209, 209))
        l_foregroundBasicColor := jm_getAndOrCreate_1__hI__cSmallBasicColorCacheFactory(this.f_smallBasicColorCacheFactory, jm_getARGB_4__hIIII__cBasicColorUtil(this.f_basicColorUtil, 255, (255 - jgetf_red__cBasicColor(l_backgroundBasicColor)), (255 - jgetf_green__cBasicColor(l_backgroundBasicColor)), (255 - jgetf_blue__cBasicColor(l_backgroundBasicColor))))
        jm_setBackgroundBasicColor_1__hO__cAllBinaryGameLayerManager(this.f_gameLayerManager, l_backgroundBasicColor)
        jm_setForegroundBasicColor_1__hO__cAllBinaryGameLayerManager(this.f_gameLayerManager, l_foregroundBasicColor)
END GDGameTitleCanvas__init_3__pOOO;
PROCEDURE GDGameTitleCanvas__new_3__pOOO*(l_abeClientInformation: Object; l_commandListener: Object; l_allBinaryGameLayerManager: Object): Object;
  VAR this: GDGameTitleCanvas
BEGIN
    GDGameTitleCanvas__clinit()
    NEW(this)
    GDGameTitleCanvas__init_3__pOOO(this, l_abeClientInformation, l_commandListener, l_allBinaryGameLayerManager)
    RETURN this
END GDGameTitleCanvas__new_3__pOOO;
PROCEDURE (this: GDGameTitleCanvas) m_getInGameMenuBehavior_0__p_rO*(): Object;
BEGIN
        RETURN BaseMenuBehavior__s_getInstance_0__h()
    RETURN NIL
END m_getInGameMenuBehavior_0__p_rO;
PROCEDURE (this: GDGameTitleCanvas) m_setProcessGameProcessorInit_0__p_rV*();
BEGIN
        IF jm_isInGame_0__h__cProgressCanvas(ProgressCanvasFactory__s_getInstance_0__h()) THEN
            GDGameTitleCanvas__u_setProcessGameProcessor_1__hO(this, GameProcessor__new_1__hO(this))
            IF (GDGameTitleCanvas__u_getMainStateProcessor_0__h(this) = this.f_initGameProcessor) THEN
                IF (GDGameTitleCanvas__u_getGameState_0__h(this) = jgetf_PLAYING_GAME_STATE__cGameStateFactory(this.f_gameStateFactory)) THEN
                    GDGameTitleCanvas__u_setMainStateProcessor_1__hO(this, GDGameTitleCanvas__u_getProcessGameProcessor_0__h(this))
                END
            END
        ELSE
            GDGameTitleCanvas__u_setProcessGameProcessor_1__hO(this, this.f_initGameProcessor)
        END
END m_setProcessGameProcessorInit_0__p_rV;
PROCEDURE (this: GDGameTitleCanvas) m_setPlayingGameState_0__p_rV*();
BEGIN
        GDGameTitleCanvas__u_setWait_1__hI(this, this.f_WAIT)
        GDGameTitleCanvas__u_setGameSpecificPaintableP_1__hO(this, GDGameTitleCanvas_1__anew(this))
END m_setPlayingGameState_0__p_rV;
PROCEDURE (this: GDGameTitleCanvas) m_open_0__p_rV*();
BEGIN
        GDGameTitleCanvas__super_open_0__h(this)
        jm_open_0__h__cSpecialAnimation(this.f_specialAnimation)
END m_open_0__p_rV;
PROCEDURE (this: GDGameTitleCanvas) m_close_0__p_rV*();
BEGIN
        GDGameTitleCanvas__super_close_0__h(this)
        jm_close_0__h__cSpecialAnimation(this.f_specialAnimation)
END m_close_0__p_rV;
PROCEDURE (this: GDGameTitleCanvas) m_initSpecialPaint_0__p_rV*();
BEGIN
        GDGameTitleCanvas__super_initSpecialPaint_0__h(this)
        jgetf_enabled__cGameNotificationEventHandler(GameNotificationEventHandler__s_getInstance_0__h()) := FALSE
        GDGameTitleCanvas__u_setStartIntermissionPaintable_1__hO(this, NullInitUpdatePaintable__s_getInstance_0__h())
END m_initSpecialPaint_0__p_rV;
PROCEDURE (this: GDGameTitleCanvas) m_mediaInit_0__p_rV*();
BEGIN
        jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_START__cCommonStrings(this.f_commonStrings), this, jr_str("mediaInit"))
        AllBinaryMediaManager__s_init_1__hO(GDGameSoundsFactory__s_getInstance_0__h())
END m_mediaInit_0__p_rV;
PROCEDURE (this: GDGameTitleCanvas) m_updateTouch_0__p_rV*();
  VAR
    l_gameInfo: Object
BEGIN
        l_gameInfo := jm_getGameInfo_0__h__cAllBinaryGameLayerManager(this.f_gameLayerManager)
END m_updateTouch_0__p_rV;
(*jparams GDGameTitleCanvas__m_initConfigurable_1__pO_rV AbeClientInformationInterface*)
PROCEDURE (this: GDGameTitleCanvas) m_initConfigurable_1__pO_rV*(l_abeClientInformation: Object);
  VAR
    l_progressCanvas: Object
    l_e: Object
    jres_N106463: JAny
    jexc_N106463: Object
    jtbrk_N106463: BOOLEAN
    jtcont_N106463: BOOLEAN
    jret: BOOLEAN
  PROCEDURE jtry_N106463();
  BEGIN
            l_progressCanvas := ProgressCanvasFactory__s_getInstance_0__h()
            IF jm_isChanged_0__h__cChangedGameFeatureListener(ChangedGameFeatureListener__s_getInstance_0__h()) THEN
                GDGameTitleCanvas__super_initConfigurable_1__hO(this, l_abeClientInformation)
                AllBinaryVibration__s_init_0__h()
                GDGameTitleCanvas__super_initConfigurablePortion_1__hI(this, this.f_portion)
                jm_setChanged_1__hZ__cChangedGameFeatureListener(ChangedGameFeatureListener__s_getInstance_0__h(), FALSE)
                IF (~GDGameTitleCanvas__u_isRunning_0__h(this)) THEN
                    jret := TRUE; RETURN
                END
            ELSE
                jm_addNormalPortion_2__hIT__cProgressCanvas(l_progressCanvas, 4, jr_str("Skipping Configurable"))
            END
  END jtry_N106463;
BEGIN
        jtbrk_N106463 := FALSE; jtcont_N106463 := FALSE; jres_N106463 := NIL
        PCALL(jres_N106463, jtry_N106463)
        IF jres_N106463 # NIL THEN
            jexc_N106463 := jr_excObj(jres_N106463)
            IF jisa_Exception(jexc_N106463) THEN
                l_e := jexc_N106463
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jr_str("initConfigurable"), l_e)
            ELSE
                RAISE(jres_N106463)
            END
        END
        IF jret THEN RETURN END
END m_initConfigurable_1__pO_rV;
PROCEDURE (this: GDGameTitleCanvas) m_threadInit_0__p_rV*();
  VAR
    l_portion: INT32
    l_progressCanvas: Object
    l_list: Object
    l_features: Object
    l_gameFeatureFactory: Object
    l_e: Object
    jres_N106910: JAny
    jexc_N106910: Object
    jtbrk_N106910: BOOLEAN
    jtcont_N106910: BOOLEAN
    jret: BOOLEAN
  PROCEDURE jtry_N106910();
  BEGIN
            l_portion := 60
            GDGameTitleCanvas__super_initApp_1__hO(this, this.f_abeClientInformation)
            IF (~GDGameTitleCanvas__u_isRunning_0__h(this)) THEN
                jret := TRUE; RETURN
            END
            IF (~GDGameTitleCanvas__u_isInitialized_0__h(this)) THEN
                IF (~GDGameTitleCanvas__u_isRunning_0__h(this)) THEN
                    jret := TRUE; RETURN
                END
                l_progressCanvas := ProgressCanvasFactory__s_getInstance_0__h()
                jm_addNormalPortion_2__hIT__cProgressCanvas(l_progressCanvas, this.f_portion, jr_str("Main Processors"))
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>                GDGameTitleCanvas__u_setWait_1__hI(this, this.f_WAIT)
                GDGameTitleCanvas__u_loadState_0__h(this)
                l_list := BasicArrayListD__new_0__h()
                l_features := Features__s_getInstance_0__h()
                l_gameFeatureFactory := GameFeatureFactory__s_getInstance_0__h()
                IF jm_isFeature_1__hO__cFeatures(l_features, jgetf_ARTIFICIAL_INTELLEGENCE_PROCESSOR__cGameFeatureFactory(l_gameFeatureFactory)) THEN
                    jm_add_1__hO__cBasicArrayList(l_list, OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer__new_0__h())
                END
                IF jm_isFeature_1__hO__cFeatures(l_features, jgetf_GAME_INPUT_LAYER_PROCESSOR__cGameFeatureFactory(l_gameFeatureFactory)) THEN
                    jm_add_1__hO__cBasicArrayList(l_list, OptimizedGameInputLayerProcessorForCollidableLayer__new_0__h())
                END
                IF jm_isFeature_1__hO__cFeatures(l_features, jgetf_TICKABLE_LAYER_PROCESSOR__cGameFeatureFactory(l_gameFeatureFactory)) THEN
                    jm_add_1__hO__cBasicArrayList(l_list, OptimizedTickableLayerProcessor__new_0__h())
                END
                jm_setLayerProcessorList_1__hO__cAllBinaryGameLayerManager(this.f_gameLayerManager, l_list)
                jm_addNormalPortion_2__hIT__cProgressCanvas(l_progressCanvas, this.f_portion, jr_str("Initializing Game"))
            END
            GDGameTitleCanvas__u_addPlayerGameInput_1__hO(this, jm_getPlayerGameInput_0__h__cGDGameInputProcessor(this.f_gdGameInputProcessor))
            GDGameTitleCanvas__u_buildGame_1__hZ(this, FALSE)
  END jtry_N106910;
BEGIN
        jtbrk_N106910 := FALSE; jtcont_N106910 := FALSE; jres_N106910 := NIL
        PCALL(jres_N106910, jtry_N106910)
        IF jres_N106910 # NIL THEN
            jexc_N106910 := jr_excObj(jres_N106910)
            IF jisa_Exception(jexc_N106910) THEN
                l_e := jexc_N106910
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jr_str("_init"), l_e)
            ELSE
                RAISE(jres_N106910)
            END
        END
        IF jret THEN RETURN END
END m_threadInit_0__p_rV;
PROCEDURE (this: GDGameTitleCanvas) m_buildGame_1__pZ_rV*(l_isProgress: BOOLEAN);
  VAR
    l_progressCanvas: Object
    l_portion: INT32
    l_layerManager: Object
BEGIN
        this.f_specialAnimation := GD1SpecialAnimation__s_getInstance_2__hOO(this, this.f_gameLayerManager)
        GDGameTitleCanvas__u_setPlayingGameState_0__h(this)
        GDGameTitleCanvas__u_loadResources_1__hI(this, jm_getCurrentLevel_0__h__cGameInfo(jm_getGameInfo_0__h__cAllBinaryGameLayerManager(this.f_gameLayerManager)))
        l_progressCanvas := ProgressCanvasFactory__s_getInstance_0__h()
        l_portion := 30
        IF (l_isProgress &amp; GDGameTitleCanvas__u_isMainCanvas_0__h(this)) THEN
            jm_start_0__h__cProgressCanvas(l_progressCanvas)
            jm_commandAction_2__hOO__cCommandListener(GDGameTitleCanvas__u_getCustomCommandListener_0__h(this), jgetf_SET_DISPLAYABLE__cMyCommandsFactory(MyCommandsFactory__s_getInstance_0__h()), l_progressCanvas)
            l_portion := 4
        END
        jm_clear_0__h__cPlayerQueue(PrimaryPlayerQueueFactory__s_getInstance_0__h())
        jm_clear_0__h__cPlayerQueue(SecondaryPlayerQueueFactory__s_getInstance_0__h())
        IF (~GDGameTitleCanvas__u_isRunning_0__h(this)) THEN
            RETURN
        END
        jm_addNormalPortion_2__hIT__cProgressCanvas(l_progressCanvas, this.f_portion, jr_str("Building Game Level"))
        l_layerManager := GDGameTitleCanvas__u_getLayerManager_0__h(this)
        jm_build_0__h__cGDGameTitleLevelBuilder(GDGameTitleLevelBuilder__new_1__hO(l_layerManager))
        jm_addNormalPortion_2__hIT__cProgressCanvas(l_progressCanvas, this.f_portion, jr_str("Set Background"))
        IF (~GDGameTitleCanvas__u_isRunning_0__h(this)) THEN
            RETURN
        END
        jm_addNormalPortion_2__hIT__cProgressCanvas(l_progressCanvas, this.f_portion, jr_str("Ending Custom Build"))
        IF (jm_getGameType_0__h__cGameInfo(jm_getGameInfo_0__h__cAllBinaryGameLayerManager(this.f_gameLayerManager)) # jgetf_BOT__cGameTypeFactory(GameTypeFactory__s_getInstance_0__h())) THEN
        END
        GDGameTitleCanvas__super_buildGame_1__hI(this, this.f_portion)
        jm_setEnabled_1__hZ__cIntermissionInterface(GDGameTitleCanvas__u_getStartIntermissionInterface_0__h(this), TRUE)
        jm_setEnabled_1__hZ__cIntermissionInterface(GDGameTitleCanvas__u_getEndLevelIntermissionInterface_0__h(this), FALSE)
        GDGameTitleCanvas__u_setGameState_1__hO(this, jgetf_PLAYING_GAME_STATE__cGameStateFactory(this.f_gameStateFactory))
END m_buildGame_1__pZ_rV;
(*jparams GDGameTitleCanvas__m_setGameState_1__pO_rV GameState*)
PROCEDURE (this: GDGameTitleCanvas) m_setGameState_1__pO_rV*(l_gameState: Object);
  VAR
    l_intermissionFactory: Object
BEGIN
        GDGameTitleCanvas__super_setGameState_1__hO(this, l_gameState)
        l_intermissionFactory := IntermissionFactory__s_getInstance_0__h()
        IF (GDGameTitleCanvas__u_getGameState_0__h(this) = jgetf_PLAYING_GAME_STATE__cGameStateFactory(this.f_gameStateFactory)) THEN
            GDGameTitleCanvas__u_setMainStateProcessor_1__hO(this, GDGameTitleCanvas__u_getProcessGameProcessor_0__h(this))
        ELSIF (((GDGameTitleCanvas__u_getGameState_0__h(this) = jgetf_WAIT_LEVEL_INTERMISSION_GAME_STATE__cIntermissionFactory(l_intermissionFactory)) OR (GDGameTitleCanvas__u_getGameState_0__h(this) = jgetf_SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE__cIntermissionFactory(l_intermissionFactory))) OR (GDGameTitleCanvas__u_getGameState_0__h(this) = jgetf_SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE__cIntermissionFactory(l_intermissionFactory))) THEN
        ELSE
            GDGameTitleCanvas__u_setMainStateProcessor_1__hO(this, GDGameTitleCanvas__u_getProcessGameProcessor_0__h(this))
        END
END m_setGameState_1__pO_rV;
(*jparams GDGameTitleCanvas__m_draw_1__pO_rV Graphics*)
PROCEDURE (this: GDGameTitleCanvas) m_draw_1__pO_rV*(l_graphics: Object);
BEGIN
        GDGameTitleCanvas__u_clear_1__hO(this, l_graphics)
        jm_setBasicColorP_2__hOO__cBasicColorSetUtil(this.f_basicSetColorUtil, l_graphics, jm_getForegroundBasicColor_0__h__cAllBinaryGameLayerManager(this.f_gameLayerManager))
        jm_paint_1__hO__cPaintableInterface(this.f_tileLayerPaintable, l_graphics)
        jm_paint_3__hOII__cAllBinaryGameLayerManager(this.f_gameLayerManager, l_graphics, 0, 0)
        jm_paint_1__hO__cPaintable(this.f_nonBotPaintable, l_graphics)
        jm_paint_1__hO__cPaintable(this.f_gameSpecificPaintable, l_graphics)
        jm_paint_1__hO__cPaintable(this.f_touchPaintable, l_graphics)
        jm_saveFrame_0__h__cScreenCapture(this.f_screenCapture)
        jm_paint_1__hO__cPaintable(GDGameTitleCanvas__u_getTouchPaintableP_0__h(this), l_graphics)
END m_draw_1__pO_rV;
PROCEDURE (this: GDGameTitleCanvas) m_processGame_0__p_rV*();
BEGIN
        IF jm_isTimeTNT_0__h__cTimeDelayHelper(this.f_playerTimeDelayHelper) THEN
            IF jm_isFeature_1__hO__cFeatures(this.f_features, this.f_soundGameFeature) THEN
            END
        END
        GDGameTitleCanvas__super_processGame_0__h(this)
        jm_update_0__h__cInitUpdatePaintable(this.f_gamePerformanceInitUpdatePaintable)
END m_processGame_0__p_rV;
PROCEDURE (this: GDGameTitleCanvas) m_processPlayingGame_0__p_rV*();
BEGIN
        jm_reset_0__h__cBaseGDNodeStats(this.f_gdNodeStatsFactory)
        jm_process_0__h__cMusicManager(this.f_musicManager)
        jm_process_2__hOO__cGDGameInputProcessor(this.f_gdGameInputProcessor, this.f_gameLayerManager, this.f_specialAnimation)
        GDGameTitleCanvas__super_processPlayingGame_0__h(this)
        jm_process_0__h__cSpecialAnimation(this.f_specialAnimation)
        jm_log_2__hOO__cBaseGDNodeStats(this.f_gdNodeStatsFactory, this.f_stringBuilder, this)
END m_processPlayingGame_0__p_rV;
(*jparams GDGameTitleCanvas__m_nextSong_3__pOII_rV Sound,_,_*)
PROCEDURE (this: GDGameTitleCanvas) m_nextSong_3__pOII_rV*(l_nextSongSound: Object; l_leftVolume: INT32; l_rightVolume: INT32);
BEGIN
        jm_nextSong_3__hOII__cMusicManager(this.f_musicManager, l_nextSongSound, l_leftVolume, l_rightVolume)
END m_nextSong_3__pOII_rV;
PROCEDURE (this: GDGameTitleCanvas) m_endGameThread_0__p_rV*();
BEGIN
        GDGameTitleCanvas__super_endGameThread_0__h(this)
        jm_stop_0__h__cMusicManager(this.f_musicManager)
END m_endGameThread_0__p_rV;
PROCEDURE (this: GDGameTitleCanvas) m_addCommands_0__p_rV*();
  VAR
    l_gdGameCommandFactory: Object
    l_gameCommandsFactory: Object
    l_myCommandsFactory: Object
BEGIN
        l_gdGameCommandFactory := GDGameCommandFactory__s_getInstance_0__h()
        l_gameCommandsFactory := GameCommandsFactory__s_getInstance_0__h()
        l_myCommandsFactory := MyCommandsFactory__s_getInstance_0__h()
        IF (DebugFactory__s_getInstance_0__h() # NoDebug__s_getInstance_0__h()) THEN
            GDGameTitleCanvas__u_addCommand_1__hO(this, jgetf_START_TRACE__cGameCommandsFactory(l_gameCommandsFactory))
        END
        GDGameTitleCanvas__u_addCommand_1__hO(this, jgetf_RESTART_COMMAND__cGameCommandsFactory(l_gameCommandsFactory))
        GDGameTitleCanvas__u_addCommand_1__hO(this, jgetf_PAUSE_COMMAND__cMyCommandsFactory(l_myCommandsFactory))
        GDGameTitleCanvas__u_addCommand_1__hO(this, jgetf_QUIT_COMMAND__cGameCommandsFactory(l_gameCommandsFactory))
END m_addCommands_0__p_rV;
PROCEDURE (this: GDGameTitleCanvas) m_handleRawKey_3__pIIZ_rV*(l_keyCode: INT32; l_deviceId: INT32; l_repeated: BOOLEAN);
BEGIN
END m_handleRawKey_3__pIIZ_rV;
(*jparams GDGameTitleCanvas__m_addKeyInputListener_1__pO_rV PlayerGameInput*)
PROCEDURE (this: GDGameTitleCanvas) m_addKeyInputListener_1__pO_rV*(l_playerGameInput: Object);
BEGIN
        GDGameTitleCanvas__super_addKeyInputListener_1__hO(this, l_playerGameInput)
        jm_addListenerSingleThreaded_1__hO__cDownKeyEventHandlerBase(jm_getInstanceForPlayer_1__hI__cDownKeyEventHandler(this.f_downKeyEventHandler, jm_getPlayerInputId_0__h__cPlayerGameInput(l_playerGameInput)), l_playerGameInput)
        jm_addListenerSingleThreaded_1__hO__cUpKeyEventHandlerBase(jm_getInstanceForPlayer_1__hI__cUpKeyEventHandler(this.f_upKeyEventHandler, jm_getPlayerInputId_0__h__cPlayerGameInput(l_playerGameInput)), l_playerGameInput)
END m_addKeyInputListener_1__pO_rV;
(*jparams GDGameTitleCanvas__m_removeKeyInputListener_1__pO_rV PlayerGameInput*)
PROCEDURE (this: GDGameTitleCanvas) m_removeKeyInputListener_1__pO_rV*(l_playerGameInput: Object);
BEGIN
        GDGameTitleCanvas__super_removeKeyInputListener_1__hO(this, l_playerGameInput)
        jm_removeListener_1__hO__cDownKeyEventHandler(this.f_downKeyEventHandler, l_playerGameInput)
        jm_removeListener_1__hO__cUpKeyEventHandler(this.f_upKeyEventHandler, l_playerGameInput)
END m_removeKeyInputListener_1__pO_rV;
PROCEDURE (this: GDGameTitleCanvas) m_setRunning_1__pZ_rV*(l_running: BOOLEAN);
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>  VAR
    l_features: Object
    l_currentDisplayableFactory: Object
    l_e: Object
    jres_N111399: JAny
    jexc_N111399: Object
    jtbrk_N111399: BOOLEAN
    jtcont_N111399: BOOLEAN
  PROCEDURE jtry_N111399();
  BEGIN
            l_features := Features__s_getInstance_0__h()
            IF (((jm_isDefault_1__hO__cFeatures(l_features, jgetf_OPENGL__cOpenGLFeatureFactory(OpenGLFeatureFactory__s_getInstance_0__h())) OR J2MEUtil__s_isHTML_0__h())) &amp; (~l_running)) THEN
                l_currentDisplayableFactory := CurrentDisplayableFactory__s_getInstance_0__h()
                jm_clearRunnable_0__h__cCurrentDisplayableFactory(l_currentDisplayableFactory)
                GDGameTitleCanvas__u_end_0__h(this)
            END
  END jtry_N111399;
BEGIN
        GDGameTitleCanvas__super_setRunning_1__hZ(this, l_running)
        jtbrk_N111399 := FALSE; jtcont_N111399 := FALSE; jres_N111399 := NIL
        PCALL(jres_N111399, jtry_N111399)
        IF jres_N111399 # NIL THEN
            jexc_N111399 := jr_excObj(jres_N111399)
            IF jisa_Exception(jexc_N111399) THEN
                l_e := jexc_N111399
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, GDGameTitleCanvas__uget_SET_RUNNING(this), l_e)
            ELSE
                RAISE(jres_N111399)
            END
        END
END m_setRunning_1__pZ_rV;
PROCEDURE (this: GDGameTitleCanvas) m_end2_0__p_rV*();
BEGIN
END m_end2_0__p_rV;
PROCEDURE (this: GDGameTitleCanvas) m_end_0__p_rV*();
  VAR
    l_e: Object
    jres_N111836: JAny
    jexc_N111836: Object
    jtbrk_N111836: BOOLEAN
    jtcont_N111836: BOOLEAN
  PROCEDURE jtry_N111836();
  BEGIN
            GDGameTitleCanvas__super_end_0__h(this)
            jm_stop_0__h__cMusicManager(this.f_musicManager)
            GDGameTitleCanvas__u_cleanupManager_0__h(this)
            jm_reset_0__h__cSpecialAnimation(this.f_specialAnimation)
            jm_reset_0__h__cGDGameGlobals(GDGameGlobals__s_getInstance_0__h())
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_END__cCommonStrings(this.f_commonStrings), this, jgetf_END__cCommonStrings(this.f_commonStrings))
  END jtry_N111836;
BEGIN
        jtbrk_N111836 := FALSE; jtcont_N111836 := FALSE; jres_N111836 := NIL
        PCALL(jres_N111836, jtry_N111836)
        IF jres_N111836 # NIL THEN
            jexc_N111836 := jr_excObj(jres_N111836)
            IF jisa_Exception(jexc_N111836) THEN
                l_e := jexc_N111836
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_END__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N111836)
            END
        END
END m_end_0__p_rV;

(*jclass GDGameTitleCanvas_1 extends Paintable*)
(*jouter GDGameTitleCanvas_1 GDGameTitleCanvas inner*)
TYPE
  GDGameTitleCanvas_1* = POINTER TO RECORD (Paintable)
    f_jouter_GDGameTitleCanvas_1*: Object
    f_specialAnimation*: Object
  END
VAR
  GDGameTitleCanvas_1__sinit: BOOLEAN
PROCEDURE GDGameTitleCanvas_1__clinit*(); BEGIN END GDGameTitleCanvas_1__clinit;
PROCEDURE GDGameTitleCanvas_1__initFields*(this: GDGameTitleCanvas_1);
BEGIN
    this.f_specialAnimation := GD1SpecialAnimation__s_getInstance_0__h()
END GDGameTitleCanvas_1__initFields;
PROCEDURE GDGameTitleCanvas_1__anew*(l_jouter: Object): Object;
  VAR this: GDGameTitleCanvas_1
BEGIN
    NEW(this)
    this.f_jouter_GDGameTitleCanvas_1 := l_jouter
    Paintable__init_0__h(this)
    GDGameTitleCanvas_1__initFields(this)
    RETURN this
END GDGameTitleCanvas_1__anew;
(*jparams GDGameTitleCanvas_1__m_paint_1__pO_rV Graphics*)
PROCEDURE (this: GDGameTitleCanvas_1) m_paint_1__pO_rV*(l_graphics: Object);
BEGIN
                jm_paintXY_3__hOII__cSpecialAnimation(this.f_specialAnimation, l_graphics, 0, 0)
END m_paint_1__pO_rV;
(*jparams GDGameTitleCanvas_1__m_paintThreed_1__pO_rV Graphics*)
PROCEDURE (this: GDGameTitleCanvas_1) m_paintThreed_1__pO_rV*(l_graphics: Object);
BEGIN
                jm_paintThreedXYZ_4__hOIII__cSpecialAnimation(this.f_specialAnimation, l_graphics, 0, 0, 0)
END m_paintThreed_1__pO_rV;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
