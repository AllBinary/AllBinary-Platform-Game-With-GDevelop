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
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game*)

(*jclass GDGameMIDlet extends SpecialDemoGameMidlet*)
TYPE
  GDGameMIDlet* = POINTER TO RECORD (SpecialDemoGameMidlet)
    f_gameTickTimeDelayHelper*: Object
    f_gameGlobalsFactory*: Object
  END
VAR
  GDGameMIDlet__sinit: BOOLEAN
PROCEDURE GDGameMIDlet__clinit*();
BEGIN
    IF GDGameMIDlet__sinit THEN RETURN END
    GDGameMIDlet__sinit := TRUE
    SpecialDemoGameMidlet__clinit()
END GDGameMIDlet__clinit;
PROCEDURE GDGameMIDlet__initFields*(this: GDGameMIDlet);
BEGIN
    this.f_gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory__s_getInstance_0__h()
    this.f_gameGlobalsFactory := GameGlobalsFactory__s_getInstance_0__h()
END GDGameMIDlet__initFields;
PROCEDURE GDGameMIDlet__init_1__pO*(this: GDGameMIDlet; l_clientInformationFactory: Object);
  VAR
    l_SIZE: INT32
    l_groupNames: JObjArray
    l_GROUP_: Object
    l_stringBuilder: Object
    l_index: INT32
    l_openGLESImageExclusionUtil: Object
BEGIN
        SpecialDemoGameMidlet__init_4__hOOOO(this, l_clientInformationFactory, jgetf_OTHER__cLicenseLoadingTypeFactory(LicenseLoadingTypeFactory__s_getIntance_0__h()), LicensedDemoSetupFactory__new_0__h(), LicenseCheckRunnableFactory__new_0__h())
        GDGameMIDlet__initFields(this)
        l_SIZE := 26
        l_groupNames := jr_newObjArray(l_SIZE)
        l_GROUP_ := jr_str("Group ")
        l_stringBuilder := StringMaker__new_0__h()
        l_index := 0
        WHILE (l_index &lt; l_SIZE) DO
            jm_delete_2__hII__cStringMaker(l_stringBuilder, 0, jm_length_0__h__cStringMaker(l_stringBuilder))
            l_groupNames.a[l_index] := jm_toString_0__h__cStringMaker(jm_appendint_1__hI__cStringMaker(jm_append_1__hT__cStringMaker(l_stringBuilder, l_GROUP_), l_index))
            l_index := l_index + 1
        END
        jm_init_2__hIAT__cGroupFactory(GroupFactory__s_getInstance_0__h(), jr_i16(l_SIZE), l_groupNames)
        jm_init_1__hI__cGroupLayerManagerListener(GroupLayerManagerListener__s_getInstance_0__h(), l_SIZE)
        l_openGLESImageExclusionUtil := OpenGLESImageExclusionUtil__s_getInstance_0__h()
END GDGameMIDlet__init_1__pO;
PROCEDURE GDGameMIDlet__new_1__pO*(l_clientInformationFactory: Object): Object;
  VAR this: GDGameMIDlet
BEGIN
    GDGameMIDlet__clinit()
    NEW(this)
    GDGameMIDlet__init_1__pO(this, l_clientInformationFactory)
    RETURN this
END GDGameMIDlet__new_1__pO;
PROCEDURE (this: GDGameMIDlet) m_getHelpPaintable_0__p_rO*(): Object;
BEGIN
        RETURN GDGameInputMappingHelpPaintable__s_getInstance_0__h()
    RETURN NIL
END m_getHelpPaintable_0__p_rO;
PROCEDURE (this: GDGameMIDlet) m_createDemoGameCanvasRunnableInterface_0__p_rO*(): Object;
BEGIN
        RETURN GDGameMIDlet__u_createGDGamePhase1CanvasRunnableInterface_0__h(this)
    RETURN NIL
END m_createDemoGameCanvasRunnableInterface_0__p_rO;
PROCEDURE (this: GDGameMIDlet) m_createGDGamePhase1CanvasRunnableInterface_0__p_rO*(): Object;
BEGIN
        RETURN GDGamePhase1Canvas__new_3__hOOO(this.f_abeClientInformation, this, GDGameMIDlet__u_createGameLayerManager_0__h(this))
    RETURN NIL
END m_createGDGamePhase1CanvasRunnableInterface_0__p_rO;
(*jparams GDGameMIDlet__m_createGDGamePhase1CanvasRunnableInterface_1__pO_rO AllBinaryGameLayerManager*)
PROCEDURE (this: GDGameMIDlet) m_createGDGamePhase1CanvasRunnableInterface_1__pO_rO*(l_allBinaryGameLayerManager: Object): Object;
BEGIN
        RETURN GDGamePhase1Canvas__new_3__hOOO(this.f_abeClientInformation, this, l_allBinaryGameLayerManager)
    RETURN NIL
END m_createGDGamePhase1CanvasRunnableInterface_1__pO_rO;
PROCEDURE (this: GDGameMIDlet) m_setGDGamePhase1CanvasRunnableInterface_0__p_rV*();
  VAR
    l_hashtable: Object
BEGIN
        jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_START__cCommonStrings(this.f_commonStrings), this, jr_str("setGDGamePhase1Canvas"))
        jm_start_0__h__cProgressCanvas(ProgressCanvasFactory__s_getInstance_0__h())
        l_hashtable := GDGameMIDlet__u_getStartStateHashtable_0__h(this)
        GDGameMIDlet__u_setStartStateHashtable_1__hO(this, jgetf_NULL_TABLE__cStdUtil(StdUtil__s_getInstance_0__h()))
        jm_runTask_1__hO__cThreadPool(PrimaryThreadPool__s_getInstance_0__h(), GDGamePhase1CanvasRunnable__new_2__hOO(this, l_hashtable))
END m_setGDGamePhase1CanvasRunnableInterface_0__p_rV;
(*jparams GDGameMIDlet__m_createGameCanvasRunnable_1__pO_rO AllBinaryGameLayerManager*)
PROCEDURE (this: GDGameMIDlet) m_createGameCanvasRunnable_1__pO_rO*(l_allBinaryGameLayerManager: Object): Object;
BEGIN
        RETURN GDGameMIDlet__u_createGDGameTitleCanvasRunnableInterface_1__hO(this, l_allBinaryGameLayerManager)
    RETURN NIL
END m_createGameCanvasRunnable_1__pO_rO;
PROCEDURE (this: GDGameMIDlet) m_createGDGameTitleCanvasRunnableInterface_0__p_rO*(): Object;
BEGIN
        RETURN GDGameTitleCanvas__new_3__hOOO(this.f_abeClientInformation, this, GDGameMIDlet__u_createGameLayerManager_0__h(this))
    RETURN NIL
END m_createGDGameTitleCanvasRunnableInterface_0__p_rO;
(*jparams GDGameMIDlet__m_createGDGameTitleCanvasRunnableInterface_1__pO_rO AllBinaryGameLayerManager*)
PROCEDURE (this: GDGameMIDlet) m_createGDGameTitleCanvasRunnableInterface_1__pO_rO*(l_allBinaryGameLayerManager: Object): Object;
BEGIN
        RETURN GDGameTitleCanvas__new_3__hOOO(this.f_abeClientInformation, this, l_allBinaryGameLayerManager)
    RETURN NIL
END m_createGDGameTitleCanvasRunnableInterface_1__pO_rO;
PROCEDURE (this: GDGameMIDlet) m_setGDGameTitleCanvasRunnableInterface_0__p_rV*();
  VAR
    l_hashtable: Object
BEGIN
        jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_START__cCommonStrings(this.f_commonStrings), this, jr_str("setGDGameTitleCanvas"))
        jm_start_0__h__cProgressCanvas(ProgressCanvasFactory__s_getInstance_0__h())
        l_hashtable := GDGameMIDlet__u_getStartStateHashtable_0__h(this)
        GDGameMIDlet__u_setStartStateHashtable_1__hO(this, jgetf_NULL_TABLE__cStdUtil(StdUtil__s_getInstance_0__h()))
        jm_runTask_1__hO__cThreadPool(PrimaryThreadPool__s_getInstance_0__h(), GDGameTitleCanvasRunnable__new_2__hOO(this, l_hashtable))
END m_setGDGameTitleCanvasRunnableInterface_0__p_rV;
PROCEDURE (this: GDGameMIDlet) m_createHighScoresCanvas_0__p_rO*(): Object;
  VAR
    l_layerManager: Object
BEGIN
        l_layerManager := GDGameMIDlet__u_createGameLayerManager_0__h(this)
        RETURN HighScoresCanvas__new_6__hOOOOOO(this, l_layerManager, jm_getGameInfo_0__h__cAllBinaryGameLayerManager(l_layerManager), HighScoresPaintable__new_0__h(), NoHighScoresFactory__s_getInstance_0__h(), HighScoresCanvasNoInputProcessorFactory__new_0__h())
    RETURN NIL
END m_createHighScoresCanvas_0__p_rO;
PROCEDURE (this: GDGameMIDlet) m_getHighestLevel_0__p_rI*(): INT32;
BEGIN
        PreLogUtil__s_put_3__hTOT(jr_str("******************Demo Level Limited To: 6"), this, jr_str("getMaxLevel"))
        RETURN jm_getMaxLevel_2__hII__cLicenseLevelUtil(LicenseLevelUtil__s_getInstance_0__h(), GDGameLayerManager__sget_MAX_LEVEL(), 6)
    RETURN 0
END m_getHighestLevel_0__p_rI;
PROCEDURE (this: GDGameMIDlet) m_createGameLayerManager_0__p_rO*(): Object;
  VAR
    l_gameInfo: Object
    l_basicColorFactory: Object
    l_backgroundBasicColor: Object
    l_foregroundBasicColor: Object
BEGIN
        l_gameInfo := GameInfo__new_5__hOOOII(jgetf_SINGLE_PLAYER__cGameTypeFactory(GameTypeFactory__s_getInstance_0__h()), GameMode__sget_SERVER(), jgetf_PLAYER_TYPE_ONE__cPlayerTypesFactory(PlayerTypesFactory__s_getInstance_0__h()), GDGameMIDlet__u_getHighestLevel_0__h(this), 1)
        l_basicColorFactory := BasicColorFactory__s_getInstance_0__h()
        l_backgroundBasicColor := jgetf_BLACK__cBasicColorFactory(l_basicColorFactory)
        l_foregroundBasicColor := jgetf_WHITE__cBasicColorFactory(l_basicColorFactory)
        RETURN GDGameLayerManager__new_3__hOOO(l_backgroundBasicColor, l_foregroundBasicColor, l_gameInfo)
    RETURN NIL
END m_createGameLayerManager_0__p_rO;
PROCEDURE (this: GDGameMIDlet) m_mediaShutdown_0__p_rV*();
BEGIN
        jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_START__cCommonStrings(this.f_commonStrings), this, jr_str("mediaShutdown - postStopGameCanvasRunnableInterface"))
        AllBinaryMediaManagerShutdown__s_shutdown_1__hO(EarlySoundsFactory__s_getInstance_0__h())
        AllBinaryMediaManagerShutdown__s_shutdown_1__hO(GDGameSoundsFactory__s_getInstance_0__h())
        jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_END__cCommonStrings(this.f_commonStrings), this, jr_str("mediaShutdown - postStopGameCanvasRunnableInterface"))
END m_mediaShutdown_0__p_rV;
(*jparams GDGameMIDlet__m_setDisplay_1__pO_rV Displayable*)
PROCEDURE (this: GDGameMIDlet) m_setDisplay_1__pO_rV*(l_newDisplay: Object);
BEGIN
        jgetf_newDisplaybleTime__cGameGlobalsFactory(this.f_gameGlobalsFactory) := System__s_currentTimeMillis_0__h()
        GDGameMIDlet__super_setDisplay_1__hO(this, l_newDisplay)
END m_setDisplay_1__pO_rV;
PROCEDURE (this: GDGameMIDlet) m_startGameCanvasRunnableInterface_0__p_rV*();
BEGIN
        jgetf_newCanvas__cGameGlobalsFactory(this.f_gameGlobalsFactory) := TRUE
        GDGameMIDlet__super_startGameCanvasRunnableInterface_0__h(this)
END m_startGameCanvasRunnableInterface_0__p_rV;
(*jparams GDGameMIDlet__m_commandAction_2__pOO_rV Command,Displayable*)
PROCEDURE (this: GDGameMIDlet) m_commandAction_2__pOO_rV*(l_command: Object; l_displayable2: Object);
  VAR
    l_gdGameCommandFactory: Object
    l_displayable: Object
    l_runnableCanvas: Object
    l_e: Object
    jres_N98007: JAny
    jexc_N98007: Object
    jtbrk_N98007: BOOLEAN
    jtcont_N98007: BOOLEAN
  PROCEDURE jtry_N98007();
  BEGIN
            l_gdGameCommandFactory := GDGameCommandFactory__s_getInstance_0__h()
            l_displayable := GDGameMIDlet__u_getCurrentDisplayable_0__h(this)
            IF jisa_RunnableCanvas(l_displayable) THEN
                l_runnableCanvas := jcast_RunnableCanvas(l_displayable)
                jm_end2_0__h__cRunnableCanvas(l_runnableCanvas)
            END
            IF jm_equals_1__hO__cCommand(l_command, jgetf_PHASE1_GD_LAYOUT__cGDGameCommandFactory(l_gdGameCommandFactory)) THEN
                IF jm_isTimeTNT_0__h__cTimeDelayHelper(this.f_gameStartTimeHelper) THEN
                    GDGameMIDlet__u_setGDGamePhase1CanvasRunnableInterface_0__h(this)
                ELSE
                    jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jr_str("Starting Game Too Often"), this, jgetf_COMMAND_ACTION__cMidletStrings(MidletStrings__s_getInstance_0__h()))
                END
            ELSIF jm_equals_1__hO__cCommand(l_command, jgetf_TITLE_GD_LAYOUT__cGDGameCommandFactory(l_gdGameCommandFactory)) THEN
                IF jm_isTimeTNT_0__h__cTimeDelayHelper(this.f_gameStartTimeHelper) THEN
                    GDGameMIDlet__u_setGDGameTitleCanvasRunnableInterface_0__h(this)
                ELSE
                    jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jr_str("Starting Game Too Often"), this, jgetf_COMMAND_ACTION__cMidletStrings(MidletStrings__s_getInstance_0__h()))
                END
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>            ELSE
                GDGameMIDlet__super_commandAction_2__hOO(this, l_command, l_displayable2)
            END
  END jtry_N98007;
BEGIN
        jtbrk_N98007 := FALSE; jtcont_N98007 := FALSE; jres_N98007 := NIL
        PCALL(jres_N98007, jtry_N98007)
        IF jres_N98007 # NIL THEN
            jexc_N98007 := jr_excObj(jres_N98007)
            IF jisa_Exception(jexc_N98007) THEN
                l_e := jexc_N98007
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_COMMAND_ACTION__cMidletStrings(MidletStrings__s_getInstance_0__h()), l_e)
            IF (l_command # jgetf_EXIT_COMMAND__cGameCommandsFactory(GameCommandsFactory__s_getInstance_0__h())) THEN
                GDGameMIDlet__u_exitProgress_1__hZ(this, FALSE)
            END
            ELSE
                RAISE(jres_N98007)
            END
        END
END m_commandAction_2__pOO_rV;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
