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
  GDGameMIDlet* = POINTER TO GDGameMIDletDesc;
  GDGameMIDletDesc* = RECORD (SpecialDemoGameMidletDesc)
    f90gameTickTimeDelayHelper*: Object;
    f90gameGlobalsFactory*: Object;
  END;
VAR
  GDGameMIDlet9090sinit: BOOLEAN;
PROCEDURE GDGameMIDlet9090clinit*();
BEGIN
    IF GDGameMIDlet9090sinit THEN RETURN END;
    GDGameMIDlet9090sinit := TRUE;
    SpecialDemoGameMidlet9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDGameMIDlet9090clinit;
PROCEDURE GDGameMIDlet9090initFields*(this: GDGameMIDlet);
BEGIN
    this.f90gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobalsFactory := GameGlobalsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDGameMIDlet9090initFields;
PROCEDURE GDGameMIDlet9090init9019090pO*(this: GDGameMIDlet; l90clientInformationFactory: Object);
  VAR
    l90SIZE: INTEGER;
    l90groupNames: JObjArray;
    l90GROUP90: Object;
    l90stringBuilder: Object;
    l90index: INTEGER;
    l90openGLESImageExclusionUtil: Object;
BEGIN
        SpecialDemoGameMidlet9090init9049090hOOOO(this, l90clientInformationFactory, jgetf90OTHER9090cLicenseLoadingTypeFactory(LicenseLoadingTypeFactory9090s90getIntance9009090h()), LicensedDemoSetupFactory9090new9009090h(), LicenseCheckRunnableFactory9090new9009090h());
        IF jr90exc # NIL THEN RETURN END;
        GDGameMIDlet9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        l90SIZE := 26;
        l90groupNames := jr90newObjArray(l90SIZE);
        IF jr90exc # NIL THEN RETURN END;
        l90GROUP90 := jr90str("Group ");
        IF jr90exc # NIL THEN RETURN END;
        l90stringBuilder := StringMaker9090new9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        WHILE (l90index &lt; l90SIZE) DO
            IF jr90exc # NIL THEN RETURN END;
            jm90delete9029090hII9090cStringMaker(l90stringBuilder, 0, jm90length9009090h9090cStringMaker(l90stringBuilder));
            IF jr90exc # NIL THEN RETURN END;
            l90groupNames.a[l90index] := jm90toString9009090h9090cStringMaker(jm90appendint9019090hI9090cStringMaker(jm90append9019090hT9090cStringMaker(l90stringBuilder, l90GROUP90), l90index));
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90init9029090hIAT9090cGroupFactory(GroupFactory9090s90getInstance9009090h(), jr90i16(l90SIZE), l90groupNames);
        IF jr90exc # NIL THEN RETURN END;
        jm90init9019090hI9090cGroupLayerManagerListener(GroupLayerManagerListener9090s90getInstance9009090h(), l90SIZE);
        IF jr90exc # NIL THEN RETURN END;
        l90openGLESImageExclusionUtil := OpenGLESImageExclusionUtil9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
END GDGameMIDlet9090init9019090pO;
PROCEDURE GDGameMIDlet9090new9019090pO*(l90clientInformationFactory: Object): Object;
  VAR this: GDGameMIDlet;
BEGIN
    GDGameMIDlet9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDGameMIDlet9090init9019090pO(this, l90clientInformationFactory);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGameMIDlet9090new9019090pO;
PROCEDURE (VAR this: GDGameMIDletDesc) m90getHelpPaintable9009090p90rO*(): Object;
BEGIN
        RETURN GDGameInputMappingHelpPaintable9090s90getInstance9009090h();
    RETURN NIL;
END m90getHelpPaintable9009090p90rO;
PROCEDURE (VAR this: GDGameMIDletDesc) m90createDemoGameCanvasRunnableInterface9009090p90rO*(): Object;
BEGIN
        RETURN GDGameMIDlet9090u90createGDGamePhase1CanvasRunnableInterface9009090h(this.jself);
    RETURN NIL;
END m90createDemoGameCanvasRunnableInterface9009090p90rO;
PROCEDURE (VAR this: GDGameMIDletDesc) m90createGDGamePhase1CanvasRunnableInterface9009090p90rO*(): Object;
BEGIN
        RETURN GDGamePhase1Canvas9090new9039090hOOO(this.f90abeClientInformation, this.jself, GDGameMIDlet9090u90createGameLayerManager9009090h(this.jself));
    RETURN NIL;
END m90createGDGamePhase1CanvasRunnableInterface9009090p90rO;
(*jparams GDGameMIDlet__m_createGDGamePhase1CanvasRunnableInterface_1__pO_rO AllBinaryGameLayerManager*)
PROCEDURE (VAR this: GDGameMIDletDesc) m90createGDGamePhase1CanvasRunnableInterface9019090pO90rO*(l90allBinaryGameLayerManager: Object): Object;
BEGIN
        RETURN GDGamePhase1Canvas9090new9039090hOOO(this.f90abeClientInformation, this.jself, l90allBinaryGameLayerManager);
    RETURN NIL;
END m90createGDGamePhase1CanvasRunnableInterface9019090pO90rO;
PROCEDURE (VAR this: GDGameMIDletDesc) m90setGDGamePhase1CanvasRunnableInterface9009090p90rV*();
  VAR
    l90hashtable: Object;
BEGIN
        jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90START9090cCommonStrings(this.f90commonStrings), this.jself, jr90str("setGDGamePhase1Canvas"));
        IF jr90exc # NIL THEN RETURN END;
        jm90start9009090h9090cProgressCanvas(ProgressCanvasFactory9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        l90hashtable := GDGameMIDlet9090u90getStartStateHashtable9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
        GDGameMIDlet9090u90setStartStateHashtable9019090hO(this.jself, jgetf90NULL90TABLE9090cStdUtil(StdUtil9090s90getInstance9009090h()));
        IF jr90exc # NIL THEN RETURN END;
        jm90runTask9019090hO9090cThreadPool(PrimaryThreadPool9090s90getInstance9009090h(), GDGamePhase1CanvasRunnable9090new9029090hOO(this.jself, l90hashtable));
        IF jr90exc # NIL THEN RETURN END;
END m90setGDGamePhase1CanvasRunnableInterface9009090p90rV;
(*jparams GDGameMIDlet__m_createGameCanvasRunnable_1__pO_rO AllBinaryGameLayerManager*)
PROCEDURE (VAR this: GDGameMIDletDesc) m90createGameCanvasRunnable9019090pO90rO*(l90allBinaryGameLayerManager: Object): Object;
BEGIN
        RETURN GDGameMIDlet9090u90createGDGameTitleCanvasRunnableInterface9019090hO(this.jself, l90allBinaryGameLayerManager);
    RETURN NIL;
END m90createGameCanvasRunnable9019090pO90rO;
PROCEDURE (VAR this: GDGameMIDletDesc) m90createGDGameTitleCanvasRunnableInterface9009090p90rO*(): Object;
BEGIN
        RETURN GDGameTitleCanvas9090new9039090hOOO(this.f90abeClientInformation, this.jself, GDGameMIDlet9090u90createGameLayerManager9009090h(this.jself));
    RETURN NIL;
END m90createGDGameTitleCanvasRunnableInterface9009090p90rO;
(*jparams GDGameMIDlet__m_createGDGameTitleCanvasRunnableInterface_1__pO_rO AllBinaryGameLayerManager*)
PROCEDURE (VAR this: GDGameMIDletDesc) m90createGDGameTitleCanvasRunnableInterface9019090pO90rO*(l90allBinaryGameLayerManager: Object): Object;
BEGIN
        RETURN GDGameTitleCanvas9090new9039090hOOO(this.f90abeClientInformation, this.jself, l90allBinaryGameLayerManager);
    RETURN NIL;
END m90createGDGameTitleCanvasRunnableInterface9019090pO90rO;
PROCEDURE (VAR this: GDGameMIDletDesc) m90setGDGameTitleCanvasRunnableInterface9009090p90rV*();
  VAR
    l90hashtable: Object;
BEGIN
        jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90START9090cCommonStrings(this.f90commonStrings), this.jself, jr90str("setGDGameTitleCanvas"));
        IF jr90exc # NIL THEN RETURN END;
        jm90start9009090h9090cProgressCanvas(ProgressCanvasFactory9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        l90hashtable := GDGameMIDlet9090u90getStartStateHashtable9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
        GDGameMIDlet9090u90setStartStateHashtable9019090hO(this.jself, jgetf90NULL90TABLE9090cStdUtil(StdUtil9090s90getInstance9009090h()));
        IF jr90exc # NIL THEN RETURN END;
        jm90runTask9019090hO9090cThreadPool(PrimaryThreadPool9090s90getInstance9009090h(), GDGameTitleCanvasRunnable9090new9029090hOO(this.jself, l90hashtable));
        IF jr90exc # NIL THEN RETURN END;
END m90setGDGameTitleCanvasRunnableInterface9009090p90rV;
PROCEDURE (VAR this: GDGameMIDletDesc) m90createHighScoresCanvas9009090p90rO*(): Object;
  VAR
    l90layerManager: Object;
BEGIN
        l90layerManager := GDGameMIDlet9090u90createGameLayerManager9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN HighScoresCanvas9090new9069090hOOOOOO(this.jself, l90layerManager, jm90getGameInfo9009090h9090cAllBinaryGameLayerManager(l90layerManager), HighScoresPaintable9090new9009090h(), NoHighScoresFactory9090s90getInstance9009090h(), HighScoresCanvasNoInputProcessorFactory9090new9009090h());
    RETURN NIL;
END m90createHighScoresCanvas9009090p90rO;
PROCEDURE (VAR this: GDGameMIDletDesc) m90getHighestLevel9009090p90rI*(): INTEGER;
BEGIN
        PreLogUtil9090s90put9039090hTOT(jr90str("******************Demo Level Limited To: 6"), this.jself, jr90str("getMaxLevel"));
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN jm90getMaxLevel9029090hII9090cLicenseLevelUtil(LicenseLevelUtil9090s90getInstance9009090h(), GDGameLayerManager9090sget90MAX90LEVEL(), 6);
    RETURN 0;
END m90getHighestLevel9009090p90rI;
PROCEDURE (VAR this: GDGameMIDletDesc) m90createGameLayerManager9009090p90rO*(): Object;
  VAR
    l90gameInfo: Object;
    l90basicColorFactory: Object;
    l90backgroundBasicColor: Object;
    l90foregroundBasicColor: Object;
BEGIN
        l90gameInfo := GameInfo9090new9059090hOOOII(jgetf90SINGLE90PLAYER9090cGameTypeFactory(GameTypeFactory9090s90getInstance9009090h()), GameMode9090sget90SERVER(), jgetf90PLAYER90TYPE90ONE9090cPlayerTypesFactory(PlayerTypesFactory9090s90getInstance9009090h()), GDGameMIDlet9090u90getHighestLevel9009090h(this.jself), 1);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90basicColorFactory := BasicColorFactory9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN NIL END;
        l90backgroundBasicColor := jgetf90BLACK9090cBasicColorFactory(l90basicColorFactory);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90foregroundBasicColor := jgetf90WHITE9090cBasicColorFactory(l90basicColorFactory);
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDGameLayerManager9090new9039090hOOO(l90backgroundBasicColor, l90foregroundBasicColor, l90gameInfo);
    RETURN NIL;
END m90createGameLayerManager9009090p90rO;
PROCEDURE (VAR this: GDGameMIDletDesc) m90mediaShutdown9009090p90rV*();
BEGIN
        jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90START9090cCommonStrings(this.f90commonStrings), this.jself, jr90str("mediaShutdown - postStopGameCanvasRunnableInterface"));
        IF jr90exc # NIL THEN RETURN END;
        AllBinaryMediaManagerShutdown9090s90shutdown9019090hO(EarlySoundsFactory9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        AllBinaryMediaManagerShutdown9090s90shutdown9019090hO(GDGameSoundsFactory9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90END9090cCommonStrings(this.f90commonStrings), this.jself, jr90str("mediaShutdown - postStopGameCanvasRunnableInterface"));
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        IF jr90exc # NIL THEN RETURN END;
END m90mediaShutdown9009090p90rV;
(*jparams GDGameMIDlet__m_setDisplay_1__pO_rV Displayable*)
PROCEDURE (VAR this: GDGameMIDletDesc) m90setDisplay9019090pO90rV*(l90newDisplay: Object);
BEGIN
        jr90setget(jgetf90newDisplaybleTime9090cGameGlobalsFactory(this.f90gameGlobalsFactory), System9090s90currentTimeMillis9009090h());
        IF jr90exc # NIL THEN RETURN END;
        GDGameMIDlet9090super90setDisplay9019090hO(this.jself, l90newDisplay);
        IF jr90exc # NIL THEN RETURN END;
END m90setDisplay9019090pO90rV;
PROCEDURE (VAR this: GDGameMIDletDesc) m90startGameCanvasRunnableInterface9009090p90rV*();
BEGIN
        jr90setget(jgetf90newCanvas9090cGameGlobalsFactory(this.f90gameGlobalsFactory), TRUE);
        IF jr90exc # NIL THEN RETURN END;
        GDGameMIDlet9090super90startGameCanvasRunnableInterface9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
END m90startGameCanvasRunnableInterface9009090p90rV;
(*jparams GDGameMIDlet__m_commandAction_2__pOO_rV Command,Displayable*)
PROCEDURE (VAR this: GDGameMIDletDesc) m90commandAction9029090pOO90rV*(l90command: Object; l90displayable2: Object);
  VAR
    l90gdGameCommandFactory: Object;
    l90displayable: Object;
    l90runnableCanvas: Object;
    l90e: Object;
    jres90N998007: Object;
    jexc90N998007: Object;
    jtbrk90N998007: BOOLEAN;
    jtcont90N998007: BOOLEAN;
  PROCEDURE jtry90N998007();
  BEGIN
            l90gdGameCommandFactory := GDGameCommandFactory9090s90getInstance9009090h();
            IF jr90exc # NIL THEN RETURN END;
            l90displayable := GDGameMIDlet9090u90getCurrentDisplayable9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90RunnableCanvas(l90displayable) THEN
                l90runnableCanvas := jcast90RunnableCanvas(l90displayable);
                IF jr90exc # NIL THEN RETURN END;
                jm90end29009090h9090cRunnableCanvas(l90runnableCanvas);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF jm90equals9019090hO9090cCommand(l90command, jgetf90PHASE190GD90LAYOUT9090cGDGameCommandFactory(l90gdGameCommandFactory)) THEN
                IF jm90isTimeTNT9009090h9090cTimeDelayHelper(this.f90gameStartTimeHelper) THEN
                    GDGameMIDlet9090u90setGDGamePhase1CanvasRunnableInterface9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN END;
                ELSE
                    jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90str("Starting Game Too Often"), this.jself, jgetf90COMMAND90ACTION9090cMidletStrings(MidletStrings9090s90getInstance9009090h()));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
            ELSIF jm90equals9019090hO9090cCommand(l90command, jgetf90TITLE90GD90LAYOUT9090cGDGameCommandFactory(l90gdGameCommandFactory)) THEN
                IF jm90isTimeTNT9009090h9090cTimeDelayHelper(this.f90gameStartTimeHelper) THEN
                    GDGameMIDlet9090u90setGDGameTitleCanvasRunnableInterface9009090h(this.jself);
                    IF jr90exc # NIL THEN RETURN END;
                ELSE
                    jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90str("Starting Game Too Often"), this.jself, jgetf90COMMAND90ACTION9090cMidletStrings(MidletStrings9090s90getInstance9009090h()));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
            ELSE
                GDGameMIDlet9090super90commandAction9029090hOO(this.jself, l90command, l90displayable2);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N998007;
BEGIN
        jtbrk90N998007 := FALSE; jtcont90N998007 := FALSE; jres90N998007 := NIL;
        jtry90N998007(); jres90N998007 := jr90takeExc();
        IF jres90N998007 # NIL THEN
            jexc90N998007 := jr90excObj(jres90N998007);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N998007) THEN
                l90e := jexc90N998007;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90COMMAND90ACTION9090cMidletStrings(MidletStrings9090s90getInstance9009090h()), l90e);
            IF jr90exc # NIL THEN RETURN END;
            IF (l90command # jgetf90EXIT90COMMAND9090cGameCommandsFactory(GameCommandsFactory9090s90getInstance9009090h())) THEN
                GDGameMIDlet9090u90exitProgress9019090hZ(this.jself, FALSE);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N998007);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90commandAction9029090pOO90rV;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
