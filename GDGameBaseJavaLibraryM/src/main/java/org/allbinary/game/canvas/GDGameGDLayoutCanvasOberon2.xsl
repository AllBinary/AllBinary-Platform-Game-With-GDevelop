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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameGDLayoutCanvas</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDGamePhase1Canvas extends CombatGameCanvas*)
TYPE
  GDGamePhase1Canvas* = POINTER TO GDGamePhase1CanvasDesc;
  GDGamePhase1CanvasDesc* = RECORD (CombatGameCanvasDesc)
    f90basicColorUtil*: Object;
    f90smallBasicColorCacheFactory*: Object;
    f90imageCache*: Object;
    f90GD90LAYOUT90COLOR*: Object;
    f90WAIT*: INTEGER;
    f90portion*: INTEGER;
    f90gdResources*: Object;
    f90gdNodeStatsFactory*: Object;
    f90stringBuilder*: Object;
    f90specialAnimation*: Object;
    f90tileLayerPaintable*: Object;
    f90gdGameInputProcessor*: Object;
    f90downKeyEventHandler*: Object;
    f90upKeyEventHandler*: Object;
    f90smallIntegerSingletonFactory*: Object;
    f90musicManager*: Object;
    f90abeClientInformation*: Object;
    f90initGameProcessor*: Object;
    f90gamePerformanceInitUpdatePaintable*: Object;
    f90gyroOrientationSensor*: Object;
    f90accelerometerOrientationSensor*: Object;
    f90playerTimeDelayHelper*: Object;
    f90primaryPlayerQueue*: Object;
    f90secondaryPlayerQueue*: Object;
    f90features*: Object;
    f90soundGameFeature*: Object;
  END;
VAR
  GDGamePhase1Canvas9090sinit: BOOLEAN;
PROCEDURE GDGamePhase1Canvas9090clinit*();
BEGIN
    IF GDGamePhase1Canvas9090sinit THEN RETURN END;
    GDGamePhase1Canvas9090sinit := TRUE;
    CombatGameCanvas9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDGamePhase1Canvas9090clinit;
PROCEDURE GDGamePhase1Canvas9090initFields*(this: GDGamePhase1Canvas);
BEGIN
    this.f90basicColorUtil := BasicColorUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90smallBasicColorCacheFactory := SmallBasicColorCacheFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90imageCache := ImageCacheFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90GD90LAYOUT90COLOR := jr90str("GDLayout1Color");
    IF jr90exc # NIL THEN RETURN END;
    this.f90WAIT := jm90getDelay9009090h9090cGameSpeed(GameSpeed9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
    this.f90portion := 4;
    this.f90gdResources := GDResources9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdNodeStatsFactory := GDNodeStatsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90stringBuilder := StringMaker9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90specialAnimation := SpecialAnimation9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90tileLayerPaintable := NullPaintable9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdGameInputProcessor := GDGameInputProcessor9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90downKeyEventHandler := DownKeyEventHandler9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90upKeyEventHandler := UpKeyEventHandler9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90smallIntegerSingletonFactory := SmallIntegerSingletonFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90initGameProcessor := InitGameProcessor9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90gamePerformanceInitUpdatePaintable := GamePerformanceInitUpdatePaintable9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gyroOrientationSensor := GyroSensorFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90accelerometerOrientationSensor := AccelerometerSensorFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90playerTimeDelayHelper := TimeDelayHelper9090new9019090hI(2000);
    IF jr90exc # NIL THEN RETURN END;
    this.f90primaryPlayerQueue := PrimaryPlayerQueueFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90secondaryPlayerQueue := SecondaryPlayerQueueFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90features := Features9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90soundGameFeature := jgetf90SOUND9090cGameFeatureFactory(GameFeatureFactory9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GDGamePhase1Canvas9090initFields;
PROCEDURE GDGamePhase1Canvas9090init9039090pOOO*(this: GDGamePhase1Canvas; l90abeClientInformation: Object; l90commandListener: Object; l90allBinaryGameLayerManager: Object);
  VAR
    l90backgroundBasicColor: Object;
    l90foregroundBasicColor: Object;
BEGIN
        CombatGameCanvas9090init9059090hOOOOZ(this, l90commandListener, l90allBinaryGameLayerManager, NoHighScoresFactory9090s90getInstance9009090h(), GDGameStaticInitializerFactory9090new9009090h(), FALSE);
        IF jr90exc # NIL THEN RETURN END;
        GDGamePhase1Canvas9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90currentLayoutRequiredTotal9090cGDResources(this.f90gdResources), 0);
        IF jr90exc # NIL THEN RETURN END;
        this.f90abeClientInformation := l90abeClientInformation;
        this.f90musicManager := MusicManagerFactory9090s90createMusicManager9019090hO(jgetf90soundList9090cGD0GameMusicFactory(GD0GameMusicFactory9090s90getInstance9009090h()));
        IF jr90exc # NIL THEN RETURN END;
        GDGamePhase1Canvas9090u90cleanupGame9009090h(this);
        IF jr90exc # NIL THEN RETURN END;
        jm90addListener9019090hO9090cLayerManagerEventHandler(LayerManagerEventHandler9090s90getInstance9009090h(), GroupLayerManagerListener9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        l90backgroundBasicColor := jm90getAndOrCreate9019090hI9090cSmallBasicColorCacheFactory(this.f90smallBasicColorCacheFactory, jm90getARGB9049090hIIII9090cBasicColorUtil(this.f90basicColorUtil, 255, 99, 99, 99));
        IF jr90exc # NIL THEN RETURN END;
        l90foregroundBasicColor := jm90getAndOrCreate9019090hI9090cSmallBasicColorCacheFactory(this.f90smallBasicColorCacheFactory, jm90getARGB9049090hIIII9090cBasicColorUtil(this.f90basicColorUtil, 255, (255 - jgetf90red9090cBasicColor(l90backgroundBasicColor)), (255 - jgetf90green9090cBasicColor(l90backgroundBasicColor)), (255 - jgetf90blue9090cBasicColor(l90backgroundBasicColor))));
        IF jr90exc # NIL THEN RETURN END;
        jm90setBackgroundBasicColor9019090hO9090cAllBinaryGameLayerManager(this.f90gameLayerManager, l90backgroundBasicColor);
        IF jr90exc # NIL THEN RETURN END;
        jm90setForegroundBasicColor9019090hO9090cAllBinaryGameLayerManager(this.f90gameLayerManager, l90foregroundBasicColor);
        IF jr90exc # NIL THEN RETURN END;
END GDGamePhase1Canvas9090init9039090pOOO;
PROCEDURE GDGamePhase1Canvas9090new9039090pOOO*(l90abeClientInformation: Object; l90commandListener: Object; l90allBinaryGameLayerManager: Object): Object;
  VAR this: GDGamePhase1Canvas;
BEGIN
    GDGamePhase1Canvas9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDGamePhase1Canvas9090init9039090pOOO(this, l90abeClientInformation, l90commandListener, l90allBinaryGameLayerManager);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGamePhase1Canvas9090new9039090pOOO;
PROCEDURE (VAR this: GDGamePhase1CanvasDesc) m90getInGameMenuBehavior9009090p90rO*(): Object;
BEGIN
        RETURN BaseMenuBehavior9090s90getInstance9009090h();
    RETURN NIL;
END m90getInGameMenuBehavior9009090p90rO;
PROCEDURE (VAR this: GDGamePhase1CanvasDesc) m90setProcessGameProcessorInit9009090p90rV*();
BEGIN
        IF jm90isInGame9009090h9090cProgressCanvas(ProgressCanvasFactory9090s90getInstance9009090h()) THEN
            GDGamePhase1Canvas9090u90setProcessGameProcessor9019090hO(this.jself, GameProcessor9090new9019090hO(this.jself));
            IF jr90exc # NIL THEN RETURN END;
            IF (GDGamePhase1Canvas9090u90getMainStateProcessor9009090h(this.jself) = this.f90initGameProcessor) THEN
                IF (GDGamePhase1Canvas9090u90getGameState9009090h(this.jself) = jgetf90PLAYING90GAME90STATE9090cGameStateFactory(this.f90gameStateFactory)) THEN
                    GDGamePhase1Canvas9090u90setMainStateProcessor9019090hO(this.jself, GDGamePhase1Canvas9090u90getProcessGameProcessor9009090h(this.jself));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            GDGamePhase1Canvas9090u90setProcessGameProcessor9019090hO(this.jself, this.f90initGameProcessor);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90setProcessGameProcessorInit9009090p90rV;
PROCEDURE (VAR this: GDGamePhase1CanvasDesc) m90setPlayingGameState9009090p90rV*();
BEGIN
        GDGamePhase1Canvas9090u90setWait9019090hI(this.jself, this.f90WAIT);
        IF jr90exc # NIL THEN RETURN END;
        GDGamePhase1Canvas9090u90setGameSpecificPaintableP9019090hO(this.jself, GDGamePhase1Canvas9019090anew(this.jself));
        IF jr90exc # NIL THEN RETURN END;
END m90setPlayingGameState9009090p90rV;
PROCEDURE (VAR this: GDGamePhase1CanvasDesc) m90open9009090p90rV*();
BEGIN
        GDGamePhase1Canvas9090super90open9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
        jm90open9009090h9090cSpecialAnimation(this.f90specialAnimation);
        IF jr90exc # NIL THEN RETURN END;
END m90open9009090p90rV;
PROCEDURE (VAR this: GDGamePhase1CanvasDesc) m90close9009090p90rV*();
BEGIN
        GDGamePhase1Canvas9090super90close9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
        jm90close9009090h9090cSpecialAnimation(this.f90specialAnimation);
        IF jr90exc # NIL THEN RETURN END;
END m90close9009090p90rV;
PROCEDURE (VAR this: GDGamePhase1CanvasDesc) m90initSpecialPaint9009090p90rV*();
BEGIN
        GDGamePhase1Canvas9090super90initSpecialPaint9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90enabled9090cGameNotificationEventHandler(GameNotificationEventHandler9090s90getInstance9009090h()), FALSE);
        IF jr90exc # NIL THEN RETURN END;
        GDGamePhase1Canvas9090u90setStartIntermissionPaintable9019090hO(this.jself, NullInitUpdatePaintable9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
END m90initSpecialPaint9009090p90rV;
PROCEDURE (VAR this: GDGamePhase1CanvasDesc) m90mediaInit9009090p90rV*();
BEGIN
        jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90START9090cCommonStrings(this.f90commonStrings), this.jself, jr90str("mediaInit"));
        IF jr90exc # NIL THEN RETURN END;
        AllBinaryMediaManager9090s90init9019090hO(GDGameSoundsFactory9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
END m90mediaInit9009090p90rV;
PROCEDURE (VAR this: GDGamePhase1CanvasDesc) m90updateTouch9009090p90rV*();
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>  VAR
    l90gameInfo: Object;
BEGIN
        l90gameInfo := jm90getGameInfo9009090h9090cAllBinaryGameLayerManager(this.f90gameLayerManager);
        IF jr90exc # NIL THEN RETURN END;
END m90updateTouch9009090p90rV;
(*jparams GDGamePhase1Canvas__m_initConfigurable_1__pO_rV AbeClientInformationInterface*)
PROCEDURE (VAR this: GDGamePhase1CanvasDesc) m90initConfigurable9019090pO90rV*(l90abeClientInformation: Object);
  VAR
    l90progressCanvas: Object;
    l90e: Object;
    jres90N1069911: Object;
    jexc90N1069911: Object;
    jtbrk90N1069911: BOOLEAN;
    jtcont90N1069911: BOOLEAN;
    jret: BOOLEAN;
  PROCEDURE jtry90N1069911();
  BEGIN
            l90progressCanvas := ProgressCanvasFactory9090s90getInstance9009090h();
            IF jr90exc # NIL THEN RETURN END;
            IF jm90isChanged9009090h9090cChangedGameFeatureListener(ChangedGameFeatureListener9090s90getInstance9009090h()) THEN
                GDGamePhase1Canvas9090super90initConfigurable9019090hO(this.jself, l90abeClientInformation);
                IF jr90exc # NIL THEN RETURN END;
                AllBinaryVibration9090s90init9009090h();
                IF jr90exc # NIL THEN RETURN END;
                GDGamePhase1Canvas9090super90initConfigurablePortion9019090hI(this.jself, this.f90portion);
                IF jr90exc # NIL THEN RETURN END;
                jm90setChanged9019090hZ9090cChangedGameFeatureListener(ChangedGameFeatureListener9090s90getInstance9009090h(), FALSE);
                IF jr90exc # NIL THEN RETURN END;
                IF (~GDGamePhase1Canvas9090u90isRunning9009090h(this.jself)) THEN
                    jret := TRUE; RETURN;
                END;
                IF jr90exc # NIL THEN RETURN END;
            ELSE
                jm90addNormalPortion9029090hIT9090cProgressCanvas(l90progressCanvas, 4, jr90str("Skipping Configurable"));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N1069911;
BEGIN
        jtbrk90N1069911 := FALSE; jtcont90N1069911 := FALSE; jres90N1069911 := NIL;
        jtry90N1069911(); jres90N1069911 := jr90takeExc();
        IF jres90N1069911 # NIL THEN
            jexc90N1069911 := jr90excObj(jres90N1069911);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N1069911) THEN
                l90e := jexc90N1069911;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this.jself, jr90str("initConfigurable"), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N1069911);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jret THEN RETURN END;
END m90initConfigurable9019090pO90rV;
PROCEDURE (VAR this: GDGamePhase1CanvasDesc) m90threadInit9009090p90rV*();
  VAR
    l90portion: INTEGER;
    l90progressCanvas: Object;
    l90list: Object;
    l90features: Object;
    l90gameFeatureFactory: Object;
    l90e: Object;
    jres90N107358: Object;
    jexc90N107358: Object;
    jtbrk90N107358: BOOLEAN;
    jtcont90N107358: BOOLEAN;
    jret: BOOLEAN;
  PROCEDURE jtry90N107358();
  BEGIN
            l90portion := 60;
            GDGamePhase1Canvas9090super90initApp9019090hO(this.jself, this.f90abeClientInformation);
            IF jr90exc # NIL THEN RETURN END;
            IF (~GDGamePhase1Canvas9090u90isRunning9009090h(this.jself)) THEN
                jret := TRUE; RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (~GDGamePhase1Canvas9090u90isInitialized9009090h(this.jself)) THEN
                IF (~GDGamePhase1Canvas9090u90isRunning9009090h(this.jself)) THEN
                    jret := TRUE; RETURN;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90progressCanvas := ProgressCanvasFactory9090s90getInstance9009090h();
                IF jr90exc # NIL THEN RETURN END;
                jm90addNormalPortion9029090hIT9090cProgressCanvas(l90progressCanvas, this.f90portion, jr90str("Main Processors"));
                IF jr90exc # NIL THEN RETURN END;
                GDGamePhase1Canvas9090u90setWait9019090hI(this.jself, this.f90WAIT);
                IF jr90exc # NIL THEN RETURN END;
                GDGamePhase1Canvas9090u90loadState9009090h(this.jself);
                IF jr90exc # NIL THEN RETURN END;
                l90list := BasicArrayListD9090new9009090h();
                IF jr90exc # NIL THEN RETURN END;
                l90features := Features9090s90getInstance9009090h();
                IF jr90exc # NIL THEN RETURN END;
                l90gameFeatureFactory := GameFeatureFactory9090s90getInstance9009090h();
                IF jr90exc # NIL THEN RETURN END;
                IF jm90isFeature9019090hO9090cFeatures(l90features, jgetf90ARTIFICIAL90INTELLEGENCE90PROCESSOR9090cGameFeatureFactory(l90gameFeatureFactory)) THEN
                    jm90add9019090hO9090cBasicArrayList(l90list, OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                IF jm90isFeature9019090hO9090cFeatures(l90features, jgetf90GAME90INPUT90LAYER90PROCESSOR9090cGameFeatureFactory(l90gameFeatureFactory)) THEN
                    jm90add9019090hO9090cBasicArrayList(l90list, OptimizedGameInputLayerProcessorForCollidableLayer9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                IF jm90isFeature9019090hO9090cFeatures(l90features, jgetf90TICKABLE90LAYER90PROCESSOR9090cGameFeatureFactory(l90gameFeatureFactory)) THEN
                    jm90add9019090hO9090cBasicArrayList(l90list, OptimizedTickableLayerProcessor9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                jm90setLayerProcessorList9019090hO9090cAllBinaryGameLayerManager(this.f90gameLayerManager, l90list);
                IF jr90exc # NIL THEN RETURN END;
                jm90addNormalPortion9029090hIT9090cProgressCanvas(l90progressCanvas, this.f90portion, jr90str("Initializing Game"));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            GDGamePhase1Canvas9090u90addPlayerGameInput9019090hO(this.jself, jm90getPlayerGameInput9009090h9090cGDGameInputProcessor(this.f90gdGameInputProcessor));
            IF jr90exc # NIL THEN RETURN END;
            GDGamePhase1Canvas9090u90buildGame9019090hZ(this.jself, FALSE);
            IF jr90exc # NIL THEN RETURN END;
            jm90initOnRun9029090hOO9090cFullScreenUtil(FullScreenUtil9090s90getInstance9009090h(), this.jself, GDGamePhase1Canvas9090u90getCustomCommandListener9009090h(this.jself));
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N107358;
BEGIN
        jtbrk90N107358 := FALSE; jtcont90N107358 := FALSE; jres90N107358 := NIL;
        jtry90N107358(); jres90N107358 := jr90takeExc();
        IF jres90N107358 # NIL THEN
            jexc90N107358 := jr90excObj(jres90N107358);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N107358) THEN
                l90e := jexc90N107358;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this.jself, jr90str("_init"), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N107358);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jret THEN RETURN END;
END m90threadInit9009090p90rV;
PROCEDURE (VAR this: GDGamePhase1CanvasDesc) m90buildGame9019090pZ90rV*(l90isProgress: BOOLEAN);
  VAR
    l90progressCanvas: Object;
    l90portion: INTEGER;
    l90layerManager: Object;
BEGIN
        this.f90specialAnimation := GD0SpecialAnimation9090s90getInstance9029090hOO(this.jself, this.f90gameLayerManager);
        IF jr90exc # NIL THEN RETURN END;
        GDGamePhase1Canvas9090u90setPlayingGameState9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
        GDGamePhase1Canvas9090u90loadResources9019090hI(this.jself, jm90getCurrentLevel9009090h9090cGameInfo(jm90getGameInfo9009090h9090cAllBinaryGameLayerManager(this.f90gameLayerManager)));
        IF jr90exc # NIL THEN RETURN END;
        l90progressCanvas := ProgressCanvasFactory9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90portion := 30;
        IF (l90isProgress &amp; GDGamePhase1Canvas9090u90isMainCanvas9009090h(this.jself)) THEN
            jm90start9009090h9090cProgressCanvas(l90progressCanvas);
            IF jr90exc # NIL THEN RETURN END;
            jm90commandAction9029090hOO9090cCommandListener(GDGamePhase1Canvas9090u90getCustomCommandListener9009090h(this.jself), jgetf90SET90DISPLAYABLE9090cMyCommandsFactory(MyCommandsFactory9090s90getInstance9009090h()), l90progressCanvas);
            IF jr90exc # NIL THEN RETURN END;
            l90portion := 4;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cPlayerQueue(PrimaryPlayerQueueFactory9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cPlayerQueue(SecondaryPlayerQueueFactory9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        IF (~GDGamePhase1Canvas9090u90isRunning9009090h(this.jself)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90addNormalPortion9029090hIT9090cProgressCanvas(l90progressCanvas, this.f90portion, jr90str("Building Game Level"));
        IF jr90exc # NIL THEN RETURN END;
        l90layerManager := GDGamePhase1Canvas9090u90getLayerManager9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
        jm90build9009090h9090cGDGamePhase1LevelBuilder(GDGamePhase1LevelBuilder9090new9019090hO(l90layerManager));
        IF jr90exc # NIL THEN RETURN END;
        jm90addNormalPortion9029090hIT9090cProgressCanvas(l90progressCanvas, this.f90portion, jr90str("Set Background"));
        IF jr90exc # NIL THEN RETURN END;
        IF (~GDGamePhase1Canvas9090u90isRunning9009090h(this.jself)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90addNormalPortion9029090hIT9090cProgressCanvas(l90progressCanvas, this.f90portion, jr90str("Ending Custom Build"));
        IF jr90exc # NIL THEN RETURN END;
        IF (jm90getGameType9009090h9090cGameInfo(jm90getGameInfo9009090h9090cAllBinaryGameLayerManager(this.f90gameLayerManager)) # jgetf90BOT9090cGameTypeFactory(GameTypeFactory9090s90getInstance9009090h())) THEN
        END;
        IF jr90exc # NIL THEN RETURN END;
        GDGamePhase1Canvas9090super90buildGame9019090hI(this.jself, this.f90portion);
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        IF jr90exc # NIL THEN RETURN END;
        jm90setEnabled9019090hZ9090cIntermissionInterface(GDGamePhase1Canvas9090u90getStartIntermissionInterface9009090h(this.jself), TRUE);
        IF jr90exc # NIL THEN RETURN END;
        jm90setEnabled9019090hZ9090cIntermissionInterface(GDGamePhase1Canvas9090u90getEndLevelIntermissionInterface9009090h(this.jself), FALSE);
        IF jr90exc # NIL THEN RETURN END;
        GDGamePhase1Canvas9090u90setGameState9019090hO(this.jself, jgetf90PLAYING90GAME90STATE9090cGameStateFactory(this.f90gameStateFactory));
        IF jr90exc # NIL THEN RETURN END;
END m90buildGame9019090pZ90rV;
(*jparams GDGamePhase1Canvas__m_setGameState_1__pO_rV GameState*)
PROCEDURE (VAR this: GDGamePhase1CanvasDesc) m90setGameState9019090pO90rV*(l90gameState: Object);
  VAR
    l90intermissionFactory: Object;
BEGIN
        GDGamePhase1Canvas9090super90setGameState9019090hO(this.jself, l90gameState);
        IF jr90exc # NIL THEN RETURN END;
        l90intermissionFactory := IntermissionFactory9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        IF (GDGamePhase1Canvas9090u90getGameState9009090h(this.jself) = jgetf90PLAYING90GAME90STATE9090cGameStateFactory(this.f90gameStateFactory)) THEN
            GDGamePhase1Canvas9090u90setMainStateProcessor9019090hO(this.jself, GDGamePhase1Canvas9090u90getProcessGameProcessor9009090h(this.jself));
            IF jr90exc # NIL THEN RETURN END;
        ELSIF (((GDGamePhase1Canvas9090u90getGameState9009090h(this.jself) = jgetf90WAIT90LEVEL90INTERMISSION90GAME90STATE9090cIntermissionFactory(l90intermissionFactory)) OR (GDGamePhase1Canvas9090u90getGameState9009090h(this.jself) = jgetf90SHOW90RESULTS90LEVEL90INTERMISSION90GAME90STATE9090cIntermissionFactory(l90intermissionFactory))) OR (GDGamePhase1Canvas9090u90getGameState9009090h(this.jself) = jgetf90SHOW90HIGH90SCORE90LEVEL90INTERMISSION90GAME90STATE9090cIntermissionFactory(l90intermissionFactory))) THEN
        ELSE
            GDGamePhase1Canvas9090u90setMainStateProcessor9019090hO(this.jself, GDGamePhase1Canvas9090u90getProcessGameProcessor9009090h(this.jself));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90setGameState9019090pO90rV;
(*jparams GDGamePhase1Canvas__m_draw_1__pO_rV Graphics*)
PROCEDURE (VAR this: GDGamePhase1CanvasDesc) m90draw9019090pO90rV*(l90graphics: Object);
BEGIN
        GDGamePhase1Canvas9090u90clear9019090hO(this.jself, l90graphics);
        IF jr90exc # NIL THEN RETURN END;
        jm90setBasicColorP9029090hOO9090cBasicColorSetUtil(this.f90basicSetColorUtil, l90graphics, jm90getForegroundBasicColor9009090h9090cAllBinaryGameLayerManager(this.f90gameLayerManager));
        IF jr90exc # NIL THEN RETURN END;
        jm90paint9019090hO9090cPaintableInterface(this.f90tileLayerPaintable, l90graphics);
        IF jr90exc # NIL THEN RETURN END;
        jm90paint9039090hOII9090cAllBinaryGameLayerManager(this.f90gameLayerManager, l90graphics, 0, 0);
        IF jr90exc # NIL THEN RETURN END;
        jm90paint9019090hO9090cPaintable(this.f90nonBotPaintable, l90graphics);
        IF jr90exc # NIL THEN RETURN END;
        jm90paint9019090hO9090cPaintable(this.f90gameSpecificPaintable, l90graphics);
        IF jr90exc # NIL THEN RETURN END;
        jm90paint9019090hO9090cPaintable(this.f90touchPaintable, l90graphics);
        IF jr90exc # NIL THEN RETURN END;
        jm90saveFrame9009090h9090cScreenCapture(this.f90screenCapture);
        IF jr90exc # NIL THEN RETURN END;
        jm90paint9019090hO9090cPaintable(GDGamePhase1Canvas9090u90getTouchPaintableP9009090h(this.jself), l90graphics);
        IF jr90exc # NIL THEN RETURN END;
END m90draw9019090pO90rV;
PROCEDURE (VAR this: GDGamePhase1CanvasDesc) m90processGame9009090p90rV*();
BEGIN
        IF jm90isTimeTNT9009090h9090cTimeDelayHelper(this.f90playerTimeDelayHelper) THEN
            IF jm90isFeature9019090hO9090cFeatures(this.f90features, this.f90soundGameFeature) THEN
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        GDGamePhase1Canvas9090super90processGame9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
        jm90update9009090h9090cInitUpdatePaintable(this.f90gamePerformanceInitUpdatePaintable);
        IF jr90exc # NIL THEN RETURN END;
END m90processGame9009090p90rV;
PROCEDURE (VAR this: GDGamePhase1CanvasDesc) m90processPlayingGame9009090p90rV*();
BEGIN
        jm90reset9009090h9090cBaseGDNodeStats(this.f90gdNodeStatsFactory);
        IF jr90exc # NIL THEN RETURN END;
        jm90process9009090h9090cMusicManager(this.f90musicManager);
        IF jr90exc # NIL THEN RETURN END;
        jm90process9029090hOO9090cGDGameInputProcessor(this.f90gdGameInputProcessor, this.f90gameLayerManager, this.f90specialAnimation);
        IF jr90exc # NIL THEN RETURN END;
        GDGamePhase1Canvas9090super90processPlayingGame9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
        jm90process9009090h9090cSpecialAnimation(this.f90specialAnimation);
        IF jr90exc # NIL THEN RETURN END;
        jm90log9029090hOO9090cBaseGDNodeStats(this.f90gdNodeStatsFactory, this.f90stringBuilder, this.jself);
        IF jr90exc # NIL THEN RETURN END;
END m90processPlayingGame9009090p90rV;
(*jparams GDGamePhase1Canvas__m_nextSong_3__pOII_rV Sound,_,_*)
PROCEDURE (VAR this: GDGamePhase1CanvasDesc) m90nextSong9039090pOII90rV*(l90nextSongSound: Object; l90leftVolume: INTEGER; l90rightVolume: INTEGER);
BEGIN
        jm90nextSong9039090hOII9090cMusicManager(this.f90musicManager, l90nextSongSound, l90leftVolume, l90rightVolume);
        IF jr90exc # NIL THEN RETURN END;
END m90nextSong9039090pOII90rV;
PROCEDURE (VAR this: GDGamePhase1CanvasDesc) m90endGameThread9009090p90rV*();
BEGIN
        GDGamePhase1Canvas9090super90endGameThread9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
        jm90stop9009090h9090cMusicManager(this.f90musicManager);
        IF jr90exc # NIL THEN RETURN END;
END m90endGameThread9009090p90rV;
PROCEDURE (VAR this: GDGamePhase1CanvasDesc) m90addCommands9009090p90rV*();
  VAR
    l90gdGameCommandFactory: Object;
    l90gameCommandsFactory: Object;
    l90myCommandsFactory: Object;
BEGIN
        l90gdGameCommandFactory := GDGameCommandFactory9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90gameCommandsFactory := GameCommandsFactory9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90myCommandsFactory := MyCommandsFactory9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        IF (DebugFactory9090s90getInstance9009090h() # NoDebug9090s90getInstance9009090h()) THEN
            GDGamePhase1Canvas9090u90addCommand9019090hO(this.jself, jgetf90START90TRACE9090cGameCommandsFactory(l90gameCommandsFactory));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        GDGamePhase1Canvas9090u90addCommand9019090hO(this.jself, jgetf90RESTART90COMMAND9090cGameCommandsFactory(l90gameCommandsFactory));
        IF jr90exc # NIL THEN RETURN END;
        GDGamePhase1Canvas9090u90addCommand9019090hO(this.jself, jgetf90PAUSE90COMMAND9090cMyCommandsFactory(l90myCommandsFactory));
        IF jr90exc # NIL THEN RETURN END;
        GDGamePhase1Canvas9090u90addCommand9019090hO(this.jself, jgetf90QUIT90COMMAND9090cGameCommandsFactory(l90gameCommandsFactory));
        IF jr90exc # NIL THEN RETURN END;
END m90addCommands9009090p90rV;
PROCEDURE (VAR this: GDGamePhase1CanvasDesc) m90handleRawKey9039090pIIZ90rV*(l90keyCode: INTEGER; l90deviceId: INTEGER; l90repeated: BOOLEAN);
BEGIN
END m90handleRawKey9039090pIIZ90rV;
(*jparams GDGamePhase1Canvas__m_addKeyInputListener_1__pO_rV PlayerGameInput*)
PROCEDURE (VAR this: GDGamePhase1CanvasDesc) m90addKeyInputListener9019090pO90rV*(l90playerGameInput: Object);
BEGIN
        GDGamePhase1Canvas9090super90addKeyInputListener9019090hO(this.jself, l90playerGameInput);
        IF jr90exc # NIL THEN RETURN END;
        jm90addListenerSingleThreaded9019090hO9090cDownKeyEventHandlerBase(jm90getInstanceForPlayer9019090hI9090cDownKeyEventHandler(this.f90downKeyEventHandler, jm90getPlayerInputId9009090h9090cPlayerGameInput(l90playerGameInput)), l90playerGameInput);
        IF jr90exc # NIL THEN RETURN END;
        jm90addListenerSingleThreaded9019090hO9090cUpKeyEventHandlerBase(jm90getInstanceForPlayer9019090hI9090cUpKeyEventHandler(this.f90upKeyEventHandler, jm90getPlayerInputId9009090h9090cPlayerGameInput(l90playerGameInput)), l90playerGameInput);
        IF jr90exc # NIL THEN RETURN END;
END m90addKeyInputListener9019090pO90rV;
PROCEDURE (VAR this: GDGamePhase1CanvasDesc) m90removeAllGameKeyInputListenersOnBuild9009090p90rV*();
BEGIN
END m90removeAllGameKeyInputListenersOnBuild9009090p90rV;
(*jparams GDGamePhase1Canvas__m_removeKeyInputListener_1__pO_rV PlayerGameInput*)
PROCEDURE (VAR this: GDGamePhase1CanvasDesc) m90removeKeyInputListener9019090pO90rV*(l90playerGameInput: Object);
BEGIN
        GDGamePhase1Canvas9090super90removeKeyInputListener9019090hO(this.jself, l90playerGameInput);
        IF jr90exc # NIL THEN RETURN END;
        jm90removeListener9019090hO9090cDownKeyEventHandler(this.f90downKeyEventHandler, l90playerGameInput);
        IF jr90exc # NIL THEN RETURN END;
        jm90removeListener9019090hO9090cUpKeyEventHandler(this.f90upKeyEventHandler, l90playerGameInput);
        IF jr90exc # NIL THEN RETURN END;
END m90removeKeyInputListener9019090pO90rV;
PROCEDURE (VAR this: GDGamePhase1CanvasDesc) m90setRunning9019090pZ90rV*(l90running: BOOLEAN);
  VAR
    l90features: Object;
    l90currentDisplayableFactory: Object;
    l90e: Object;
    jres90N1119928: Object;
    jexc90N1119928: Object;
    jtbrk90N1119928: BOOLEAN;
    jtcont90N1119928: BOOLEAN;
  PROCEDURE jtry90N1119928();
  BEGIN
            l90features := Features9090s90getInstance9009090h();
            IF jr90exc # NIL THEN RETURN END;
            IF (((jm90isDefault9019090hO9090cFeatures(l90features, jgetf90OPENGL9090cOpenGLFeatureFactory(OpenGLFeatureFactory9090s90getInstance9009090h())) OR J2MEUtil9090s90isHTML9009090h())) &amp; (~l90running)) THEN
                l90currentDisplayableFactory := CurrentDisplayableFactory9090s90getInstance9009090h();
                IF jr90exc # NIL THEN RETURN END;
                jm90clearRunnable9009090h9090cCurrentDisplayableFactory(l90currentDisplayableFactory);
                IF jr90exc # NIL THEN RETURN END;
                GDGamePhase1Canvas9090u90end9009090h(this.jself);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N1119928;
BEGIN
        GDGamePhase1Canvas9090super90setRunning9019090hZ(this.jself, l90running);
        IF jr90exc # NIL THEN RETURN END;
        jtbrk90N1119928 := FALSE; jtcont90N1119928 := FALSE; jres90N1119928 := NIL;
        jtry90N1119928(); jres90N1119928 := jr90takeExc();
        IF jres90N1119928 # NIL THEN
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>            jexc90N1119928 := jr90excObj(jres90N1119928);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N1119928) THEN
                l90e := jexc90N1119928;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this.jself, GDGamePhase1Canvas9090uget90SET90RUNNING(this.jself), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N1119928);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90setRunning9019090pZ90rV;
PROCEDURE (VAR this: GDGamePhase1CanvasDesc) m90end29009090p90rV*();
BEGIN
END m90end29009090p90rV;
PROCEDURE (VAR this: GDGamePhase1CanvasDesc) m90end9009090p90rV*();
  VAR
    l90e: Object;
    jres90N112365: Object;
    jexc90N112365: Object;
    jtbrk90N112365: BOOLEAN;
    jtcont90N112365: BOOLEAN;
  PROCEDURE jtry90N112365();
  BEGIN
            GDGamePhase1Canvas9090super90end9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN END;
            jm90stop9009090h9090cMusicManager(this.f90musicManager);
            IF jr90exc # NIL THEN RETURN END;
            GDGamePhase1Canvas9090u90cleanupManager9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN END;
            jm90reset9009090h9090cSpecialAnimation(this.f90specialAnimation);
            IF jr90exc # NIL THEN RETURN END;
            jm90reset9009090h9090cGDGameGlobals(GDGameGlobals9090s90getInstance9009090h());
            IF jr90exc # NIL THEN RETURN END;
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90END9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90END9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N112365;
BEGIN
        jtbrk90N112365 := FALSE; jtcont90N112365 := FALSE; jres90N112365 := NIL;
        jtry90N112365(); jres90N112365 := jr90takeExc();
        IF jres90N112365 # NIL THEN
            jexc90N112365 := jr90excObj(jres90N112365);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N112365) THEN
                l90e := jexc90N112365;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90END9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N112365);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90end9009090p90rV;

(*jclass GDGamePhase1Canvas_1 extends Paintable*)
(*jouter GDGamePhase1Canvas_1 GDGamePhase1Canvas inner*)
TYPE
  GDGamePhase1Canvas901* = POINTER TO GDGamePhase1Canvas901Desc;
  GDGamePhase1Canvas901Desc* = RECORD (PaintableDesc)
    f90jouter90GDGamePhase1Canvas901*: Object;
    f90specialAnimation*: Object;
  END;
VAR
  GDGamePhase1Canvas9019090sinit: BOOLEAN;
PROCEDURE GDGamePhase1Canvas9019090clinit*(); BEGIN END GDGamePhase1Canvas9019090clinit;
PROCEDURE GDGamePhase1Canvas9019090initFields*(this: GDGamePhase1Canvas901);
BEGIN
    this.f90specialAnimation := GD0SpecialAnimation9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDGamePhase1Canvas9019090initFields;
PROCEDURE GDGamePhase1Canvas9019090anew*(l90jouter: Object): Object;
  VAR this: GDGamePhase1Canvas901;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GDGamePhase1Canvas901 := l90jouter;
    Paintable9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    GDGamePhase1Canvas9019090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGamePhase1Canvas9019090anew;
(*jparams GDGamePhase1Canvas_1__m_paint_1__pO_rV Graphics*)
PROCEDURE (VAR this: GDGamePhase1Canvas901Desc) m90paint9019090pO90rV*(l90graphics: Object);
BEGIN
                jm90paintXY9039090hOII9090cSpecialAnimation(this.f90specialAnimation, l90graphics, 0, 0);
                IF jr90exc # NIL THEN RETURN END;
END m90paint9019090pO90rV;
(*jparams GDGamePhase1Canvas_1__m_paintThreed_1__pO_rV Graphics*)
PROCEDURE (VAR this: GDGamePhase1Canvas901Desc) m90paintThreed9019090pO90rV*(l90graphics: Object);
BEGIN
                jm90paintThreedXYZ9049090hOIII9090cSpecialAnimation(this.f90specialAnimation, l90graphics, 0, 0, 0);
                IF jr90exc # NIL THEN RETURN END;
END m90paintThreed9019090pO90rV;

</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDGameTitleCanvas extends CombatGameCanvas*)
TYPE
  GDGameTitleCanvas* = POINTER TO GDGameTitleCanvasDesc;
  GDGameTitleCanvasDesc* = RECORD (CombatGameCanvasDesc)
    f90basicColorUtil*: Object;
    f90smallBasicColorCacheFactory*: Object;
    f90imageCache*: Object;
    f90GD90LAYOUT90COLOR*: Object;
    f90WAIT*: INTEGER;
    f90portion*: INTEGER;
    f90gdResources*: Object;
    f90gdNodeStatsFactory*: Object;
    f90stringBuilder*: Object;
    f90specialAnimation*: Object;
    f90tileLayerPaintable*: Object;
    f90gdGameInputProcessor*: Object;
    f90downKeyEventHandler*: Object;
    f90upKeyEventHandler*: Object;
    f90smallIntegerSingletonFactory*: Object;
    f90musicManager*: Object;
    f90abeClientInformation*: Object;
    f90initGameProcessor*: Object;
    f90gamePerformanceInitUpdatePaintable*: Object;
    f90gyroOrientationSensor*: Object;
    f90accelerometerOrientationSensor*: Object;
    f90playerTimeDelayHelper*: Object;
    f90primaryPlayerQueue*: Object;
    f90secondaryPlayerQueue*: Object;
    f90features*: Object;
    f90soundGameFeature*: Object;
  END;
VAR
  GDGameTitleCanvas9090sinit: BOOLEAN;
PROCEDURE GDGameTitleCanvas9090clinit*();
BEGIN
    IF GDGameTitleCanvas9090sinit THEN RETURN END;
    GDGameTitleCanvas9090sinit := TRUE;
    CombatGameCanvas9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDGameTitleCanvas9090clinit;
PROCEDURE GDGameTitleCanvas9090initFields*(this: GDGameTitleCanvas);
BEGIN
    this.f90basicColorUtil := BasicColorUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90smallBasicColorCacheFactory := SmallBasicColorCacheFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90imageCache := ImageCacheFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90GD90LAYOUT90COLOR := jr90str("GDLayout2Color");
    IF jr90exc # NIL THEN RETURN END;
    this.f90WAIT := jm90getDelay9009090h9090cGameSpeed(GameSpeed9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
    this.f90portion := 4;
    this.f90gdResources := GDResources9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdNodeStatsFactory := GDNodeStatsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90stringBuilder := StringMaker9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90specialAnimation := SpecialAnimation9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90tileLayerPaintable := NullPaintable9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdGameInputProcessor := GDGameInputProcessor9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90downKeyEventHandler := DownKeyEventHandler9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90upKeyEventHandler := UpKeyEventHandler9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90smallIntegerSingletonFactory := SmallIntegerSingletonFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90initGameProcessor := InitGameProcessor9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90gamePerformanceInitUpdatePaintable := GamePerformanceInitUpdatePaintable9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gyroOrientationSensor := GyroSensorFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90accelerometerOrientationSensor := AccelerometerSensorFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90playerTimeDelayHelper := TimeDelayHelper9090new9019090hI(2000);
    IF jr90exc # NIL THEN RETURN END;
    this.f90primaryPlayerQueue := PrimaryPlayerQueueFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90secondaryPlayerQueue := SecondaryPlayerQueueFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90features := Features9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90soundGameFeature := jgetf90SOUND9090cGameFeatureFactory(GameFeatureFactory9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GDGameTitleCanvas9090initFields;
PROCEDURE GDGameTitleCanvas9090init9039090pOOO*(this: GDGameTitleCanvas; l90abeClientInformation: Object; l90commandListener: Object; l90allBinaryGameLayerManager: Object);
  VAR
    l90resourceStringArray: JObjArray;
    l90backgroundBasicColor: Object;
    l90foregroundBasicColor: Object;
BEGIN
        CombatGameCanvas9090init9059090hOOOOZ(this, l90commandListener, l90allBinaryGameLayerManager, NoHighScoresFactory9090s90getInstance9009090h(), GDGameStaticInitializerFactory9090new9009090h(), FALSE);
        IF jr90exc # NIL THEN RETURN END;
        GDGameTitleCanvas9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        jm90initProgress9009090h9090cImageCache(this.f90imageCache);
        IF jr90exc # NIL THEN RETURN END;
        l90resourceStringArray := jgetf90resourceStringArray9090cGDResources(this.f90gdResources);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90currentLayoutRequiredTotal9090cGDResources(this.f90gdResources), jr90alen(l90resourceStringArray));
        IF jr90exc # NIL THEN RETURN END;
        this.f90abeClientInformation := l90abeClientInformation;
        this.f90musicManager := MusicManagerFactory9090s90createMusicManager9019090hO(jgetf90soundList9090cGD1GameMusicFactory(GD1GameMusicFactory9090s90getInstance9009090h()));
        IF jr90exc # NIL THEN RETURN END;
        GDGameTitleCanvas9090u90cleanupGame9009090h(this);
        IF jr90exc # NIL THEN RETURN END;
        jm90addListener9019090hO9090cLayerManagerEventHandler(LayerManagerEventHandler9090s90getInstance9009090h(), GroupLayerManagerListener9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        l90backgroundBasicColor := jm90getAndOrCreate9019090hI9090cSmallBasicColorCacheFactory(this.f90smallBasicColorCacheFactory, jm90getARGB9049090hIIII9090cBasicColorUtil(this.f90basicColorUtil, 255, 209, 209, 209));
        IF jr90exc # NIL THEN RETURN END;
        l90foregroundBasicColor := jm90getAndOrCreate9019090hI9090cSmallBasicColorCacheFactory(this.f90smallBasicColorCacheFactory, jm90getARGB9049090hIIII9090cBasicColorUtil(this.f90basicColorUtil, 255, (255 - jgetf90red9090cBasicColor(l90backgroundBasicColor)), (255 - jgetf90green9090cBasicColor(l90backgroundBasicColor)), (255 - jgetf90blue9090cBasicColor(l90backgroundBasicColor))));
        IF jr90exc # NIL THEN RETURN END;
        jm90setBackgroundBasicColor9019090hO9090cAllBinaryGameLayerManager(this.f90gameLayerManager, l90backgroundBasicColor);
        IF jr90exc # NIL THEN RETURN END;
        jm90setForegroundBasicColor9019090hO9090cAllBinaryGameLayerManager(this.f90gameLayerManager, l90foregroundBasicColor);
        IF jr90exc # NIL THEN RETURN END;
END GDGameTitleCanvas9090init9039090pOOO;
PROCEDURE GDGameTitleCanvas9090new9039090pOOO*(l90abeClientInformation: Object; l90commandListener: Object; l90allBinaryGameLayerManager: Object): Object;
  VAR this: GDGameTitleCanvas;
BEGIN
    GDGameTitleCanvas9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDGameTitleCanvas9090init9039090pOOO(this, l90abeClientInformation, l90commandListener, l90allBinaryGameLayerManager);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGameTitleCanvas9090new9039090pOOO;
PROCEDURE (VAR this: GDGameTitleCanvasDesc) m90getInGameMenuBehavior9009090p90rO*(): Object;
BEGIN
        RETURN BaseMenuBehavior9090s90getInstance9009090h();
    RETURN NIL;
END m90getInGameMenuBehavior9009090p90rO;
PROCEDURE (VAR this: GDGameTitleCanvasDesc) m90setProcessGameProcessorInit9009090p90rV*();
BEGIN
        IF jm90isInGame9009090h9090cProgressCanvas(ProgressCanvasFactory9090s90getInstance9009090h()) THEN
            GDGameTitleCanvas9090u90setProcessGameProcessor9019090hO(this.jself, GameProcessor9090new9019090hO(this.jself));
            IF jr90exc # NIL THEN RETURN END;
            IF (GDGameTitleCanvas9090u90getMainStateProcessor9009090h(this.jself) = this.f90initGameProcessor) THEN
                IF (GDGameTitleCanvas9090u90getGameState9009090h(this.jself) = jgetf90PLAYING90GAME90STATE9090cGameStateFactory(this.f90gameStateFactory)) THEN
                    GDGameTitleCanvas9090u90setMainStateProcessor9019090hO(this.jself, GDGameTitleCanvas9090u90getProcessGameProcessor9009090h(this.jself));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            GDGameTitleCanvas9090u90setProcessGameProcessor9019090hO(this.jself, this.f90initGameProcessor);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90setProcessGameProcessorInit9009090p90rV;
PROCEDURE (VAR this: GDGameTitleCanvasDesc) m90setPlayingGameState9009090p90rV*();
BEGIN
        GDGameTitleCanvas9090u90setWait9019090hI(this.jself, this.f90WAIT);
        IF jr90exc # NIL THEN RETURN END;
        GDGameTitleCanvas9090u90setGameSpecificPaintableP9019090hO(this.jself, GDGameTitleCanvas9019090anew(this.jself));
        IF jr90exc # NIL THEN RETURN END;
END m90setPlayingGameState9009090p90rV;
PROCEDURE (VAR this: GDGameTitleCanvasDesc) m90open9009090p90rV*();
BEGIN
        GDGameTitleCanvas9090super90open9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
        jm90open9009090h9090cSpecialAnimation(this.f90specialAnimation);
        IF jr90exc # NIL THEN RETURN END;
END m90open9009090p90rV;
PROCEDURE (VAR this: GDGameTitleCanvasDesc) m90close9009090p90rV*();
BEGIN
        GDGameTitleCanvas9090super90close9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
        jm90close9009090h9090cSpecialAnimation(this.f90specialAnimation);
        IF jr90exc # NIL THEN RETURN END;
END m90close9009090p90rV;
PROCEDURE (VAR this: GDGameTitleCanvasDesc) m90initSpecialPaint9009090p90rV*();
BEGIN
        GDGameTitleCanvas9090super90initSpecialPaint9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90enabled9090cGameNotificationEventHandler(GameNotificationEventHandler9090s90getInstance9009090h()), FALSE);
        IF jr90exc # NIL THEN RETURN END;
        GDGameTitleCanvas9090u90setStartIntermissionPaintable9019090hO(this.jself, NullInitUpdatePaintable9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
END m90initSpecialPaint9009090p90rV;
PROCEDURE (VAR this: GDGameTitleCanvasDesc) m90mediaInit9009090p90rV*();
BEGIN
        jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90START9090cCommonStrings(this.f90commonStrings), this.jself, jr90str("mediaInit"));
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>        IF jr90exc # NIL THEN RETURN END;
        AllBinaryMediaManager9090s90init9019090hO(GDGameSoundsFactory9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
END m90mediaInit9009090p90rV;
PROCEDURE (VAR this: GDGameTitleCanvasDesc) m90updateTouch9009090p90rV*();
  VAR
    l90gameInfo: Object;
BEGIN
        l90gameInfo := jm90getGameInfo9009090h9090cAllBinaryGameLayerManager(this.f90gameLayerManager);
        IF jr90exc # NIL THEN RETURN END;
END m90updateTouch9009090p90rV;
(*jparams GDGameTitleCanvas__m_initConfigurable_1__pO_rV AbeClientInformationInterface*)
PROCEDURE (VAR this: GDGameTitleCanvasDesc) m90initConfigurable9019090pO90rV*(l90abeClientInformation: Object);
  VAR
    l90progressCanvas: Object;
    l90e: Object;
    jres90N106463: Object;
    jexc90N106463: Object;
    jtbrk90N106463: BOOLEAN;
    jtcont90N106463: BOOLEAN;
    jret: BOOLEAN;
  PROCEDURE jtry90N106463();
  BEGIN
            l90progressCanvas := ProgressCanvasFactory9090s90getInstance9009090h();
            IF jr90exc # NIL THEN RETURN END;
            IF jm90isChanged9009090h9090cChangedGameFeatureListener(ChangedGameFeatureListener9090s90getInstance9009090h()) THEN
                GDGameTitleCanvas9090super90initConfigurable9019090hO(this.jself, l90abeClientInformation);
                IF jr90exc # NIL THEN RETURN END;
                AllBinaryVibration9090s90init9009090h();
                IF jr90exc # NIL THEN RETURN END;
                GDGameTitleCanvas9090super90initConfigurablePortion9019090hI(this.jself, this.f90portion);
                IF jr90exc # NIL THEN RETURN END;
                jm90setChanged9019090hZ9090cChangedGameFeatureListener(ChangedGameFeatureListener9090s90getInstance9009090h(), FALSE);
                IF jr90exc # NIL THEN RETURN END;
                IF (~GDGameTitleCanvas9090u90isRunning9009090h(this.jself)) THEN
                    jret := TRUE; RETURN;
                END;
                IF jr90exc # NIL THEN RETURN END;
            ELSE
                jm90addNormalPortion9029090hIT9090cProgressCanvas(l90progressCanvas, 4, jr90str("Skipping Configurable"));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N106463;
BEGIN
        jtbrk90N106463 := FALSE; jtcont90N106463 := FALSE; jres90N106463 := NIL;
        jtry90N106463(); jres90N106463 := jr90takeExc();
        IF jres90N106463 # NIL THEN
            jexc90N106463 := jr90excObj(jres90N106463);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N106463) THEN
                l90e := jexc90N106463;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this.jself, jr90str("initConfigurable"), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N106463);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jret THEN RETURN END;
END m90initConfigurable9019090pO90rV;
PROCEDURE (VAR this: GDGameTitleCanvasDesc) m90threadInit9009090p90rV*();
  VAR
    l90portion: INTEGER;
    l90progressCanvas: Object;
    l90list: Object;
    l90features: Object;
    l90gameFeatureFactory: Object;
    l90e: Object;
    jres90N1069910: Object;
    jexc90N1069910: Object;
    jtbrk90N1069910: BOOLEAN;
    jtcont90N1069910: BOOLEAN;
    jret: BOOLEAN;
  PROCEDURE jtry90N1069910();
  BEGIN
            l90portion := 60;
            GDGameTitleCanvas9090super90initApp9019090hO(this.jself, this.f90abeClientInformation);
            IF jr90exc # NIL THEN RETURN END;
            IF (~GDGameTitleCanvas9090u90isRunning9009090h(this.jself)) THEN
                jret := TRUE; RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (~GDGameTitleCanvas9090u90isInitialized9009090h(this.jself)) THEN
                IF (~GDGameTitleCanvas9090u90isRunning9009090h(this.jself)) THEN
                    jret := TRUE; RETURN;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90progressCanvas := ProgressCanvasFactory9090s90getInstance9009090h();
                IF jr90exc # NIL THEN RETURN END;
                jm90addNormalPortion9029090hIT9090cProgressCanvas(l90progressCanvas, this.f90portion, jr90str("Main Processors"));
                IF jr90exc # NIL THEN RETURN END;
                GDGameTitleCanvas9090u90setWait9019090hI(this.jself, this.f90WAIT);
                IF jr90exc # NIL THEN RETURN END;
                GDGameTitleCanvas9090u90loadState9009090h(this.jself);
                IF jr90exc # NIL THEN RETURN END;
                l90list := BasicArrayListD9090new9009090h();
                IF jr90exc # NIL THEN RETURN END;
                l90features := Features9090s90getInstance9009090h();
                IF jr90exc # NIL THEN RETURN END;
                l90gameFeatureFactory := GameFeatureFactory9090s90getInstance9009090h();
                IF jr90exc # NIL THEN RETURN END;
                IF jm90isFeature9019090hO9090cFeatures(l90features, jgetf90ARTIFICIAL90INTELLEGENCE90PROCESSOR9090cGameFeatureFactory(l90gameFeatureFactory)) THEN
                    jm90add9019090hO9090cBasicArrayList(l90list, OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                IF jm90isFeature9019090hO9090cFeatures(l90features, jgetf90GAME90INPUT90LAYER90PROCESSOR9090cGameFeatureFactory(l90gameFeatureFactory)) THEN
                    jm90add9019090hO9090cBasicArrayList(l90list, OptimizedGameInputLayerProcessorForCollidableLayer9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                IF jm90isFeature9019090hO9090cFeatures(l90features, jgetf90TICKABLE90LAYER90PROCESSOR9090cGameFeatureFactory(l90gameFeatureFactory)) THEN
                    jm90add9019090hO9090cBasicArrayList(l90list, OptimizedTickableLayerProcessor9090new9009090h());
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                jm90setLayerProcessorList9019090hO9090cAllBinaryGameLayerManager(this.f90gameLayerManager, l90list);
                IF jr90exc # NIL THEN RETURN END;
                jm90addNormalPortion9029090hIT9090cProgressCanvas(l90progressCanvas, this.f90portion, jr90str("Initializing Game"));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            GDGameTitleCanvas9090u90addPlayerGameInput9019090hO(this.jself, jm90getPlayerGameInput9009090h9090cGDGameInputProcessor(this.f90gdGameInputProcessor));
            IF jr90exc # NIL THEN RETURN END;
            GDGameTitleCanvas9090u90buildGame9019090hZ(this.jself, FALSE);
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N1069910;
BEGIN
        jtbrk90N1069910 := FALSE; jtcont90N1069910 := FALSE; jres90N1069910 := NIL;
        jtry90N1069910(); jres90N1069910 := jr90takeExc();
        IF jres90N1069910 # NIL THEN
            jexc90N1069910 := jr90excObj(jres90N1069910);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N1069910) THEN
                l90e := jexc90N1069910;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this.jself, jr90str("_init"), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N1069910);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jret THEN RETURN END;
END m90threadInit9009090p90rV;
PROCEDURE (VAR this: GDGameTitleCanvasDesc) m90buildGame9019090pZ90rV*(l90isProgress: BOOLEAN);
  VAR
    l90progressCanvas: Object;
    l90portion: INTEGER;
    l90layerManager: Object;
BEGIN
        this.f90specialAnimation := GD1SpecialAnimation9090s90getInstance9029090hOO(this.jself, this.f90gameLayerManager);
        IF jr90exc # NIL THEN RETURN END;
        GDGameTitleCanvas9090u90setPlayingGameState9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
        GDGameTitleCanvas9090u90loadResources9019090hI(this.jself, jm90getCurrentLevel9009090h9090cGameInfo(jm90getGameInfo9009090h9090cAllBinaryGameLayerManager(this.f90gameLayerManager)));
        IF jr90exc # NIL THEN RETURN END;
        l90progressCanvas := ProgressCanvasFactory9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90portion := 30;
        IF (l90isProgress &amp; GDGameTitleCanvas9090u90isMainCanvas9009090h(this.jself)) THEN
            jm90start9009090h9090cProgressCanvas(l90progressCanvas);
            IF jr90exc # NIL THEN RETURN END;
            jm90commandAction9029090hOO9090cCommandListener(GDGameTitleCanvas9090u90getCustomCommandListener9009090h(this.jself), jgetf90SET90DISPLAYABLE9090cMyCommandsFactory(MyCommandsFactory9090s90getInstance9009090h()), l90progressCanvas);
            IF jr90exc # NIL THEN RETURN END;
            l90portion := 4;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cPlayerQueue(PrimaryPlayerQueueFactory9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cPlayerQueue(SecondaryPlayerQueueFactory9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        IF (~GDGameTitleCanvas9090u90isRunning9009090h(this.jself)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90addNormalPortion9029090hIT9090cProgressCanvas(l90progressCanvas, this.f90portion, jr90str("Building Game Level"));
        IF jr90exc # NIL THEN RETURN END;
        l90layerManager := GDGameTitleCanvas9090u90getLayerManager9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
        jm90build9009090h9090cGDGameTitleLevelBuilder(GDGameTitleLevelBuilder9090new9019090hO(l90layerManager));
        IF jr90exc # NIL THEN RETURN END;
        jm90addNormalPortion9029090hIT9090cProgressCanvas(l90progressCanvas, this.f90portion, jr90str("Set Background"));
        IF jr90exc # NIL THEN RETURN END;
        IF (~GDGameTitleCanvas9090u90isRunning9009090h(this.jself)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90addNormalPortion9029090hIT9090cProgressCanvas(l90progressCanvas, this.f90portion, jr90str("Ending Custom Build"));
        IF jr90exc # NIL THEN RETURN END;
        IF (jm90getGameType9009090h9090cGameInfo(jm90getGameInfo9009090h9090cAllBinaryGameLayerManager(this.f90gameLayerManager)) # jgetf90BOT9090cGameTypeFactory(GameTypeFactory9090s90getInstance9009090h())) THEN
        END;
        IF jr90exc # NIL THEN RETURN END;
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>        GDGameTitleCanvas9090super90buildGame9019090hI(this.jself, this.f90portion);
        IF jr90exc # NIL THEN RETURN END;
        jm90setEnabled9019090hZ9090cIntermissionInterface(GDGameTitleCanvas9090u90getStartIntermissionInterface9009090h(this.jself), TRUE);
        IF jr90exc # NIL THEN RETURN END;
        jm90setEnabled9019090hZ9090cIntermissionInterface(GDGameTitleCanvas9090u90getEndLevelIntermissionInterface9009090h(this.jself), FALSE);
        IF jr90exc # NIL THEN RETURN END;
        GDGameTitleCanvas9090u90setGameState9019090hO(this.jself, jgetf90PLAYING90GAME90STATE9090cGameStateFactory(this.f90gameStateFactory));
        IF jr90exc # NIL THEN RETURN END;
END m90buildGame9019090pZ90rV;
(*jparams GDGameTitleCanvas__m_setGameState_1__pO_rV GameState*)
PROCEDURE (VAR this: GDGameTitleCanvasDesc) m90setGameState9019090pO90rV*(l90gameState: Object);
  VAR
    l90intermissionFactory: Object;
BEGIN
        GDGameTitleCanvas9090super90setGameState9019090hO(this.jself, l90gameState);
        IF jr90exc # NIL THEN RETURN END;
        l90intermissionFactory := IntermissionFactory9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        IF (GDGameTitleCanvas9090u90getGameState9009090h(this.jself) = jgetf90PLAYING90GAME90STATE9090cGameStateFactory(this.f90gameStateFactory)) THEN
            GDGameTitleCanvas9090u90setMainStateProcessor9019090hO(this.jself, GDGameTitleCanvas9090u90getProcessGameProcessor9009090h(this.jself));
            IF jr90exc # NIL THEN RETURN END;
        ELSIF (((GDGameTitleCanvas9090u90getGameState9009090h(this.jself) = jgetf90WAIT90LEVEL90INTERMISSION90GAME90STATE9090cIntermissionFactory(l90intermissionFactory)) OR (GDGameTitleCanvas9090u90getGameState9009090h(this.jself) = jgetf90SHOW90RESULTS90LEVEL90INTERMISSION90GAME90STATE9090cIntermissionFactory(l90intermissionFactory))) OR (GDGameTitleCanvas9090u90getGameState9009090h(this.jself) = jgetf90SHOW90HIGH90SCORE90LEVEL90INTERMISSION90GAME90STATE9090cIntermissionFactory(l90intermissionFactory))) THEN
        ELSE
            GDGameTitleCanvas9090u90setMainStateProcessor9019090hO(this.jself, GDGameTitleCanvas9090u90getProcessGameProcessor9009090h(this.jself));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90setGameState9019090pO90rV;
(*jparams GDGameTitleCanvas__m_draw_1__pO_rV Graphics*)
PROCEDURE (VAR this: GDGameTitleCanvasDesc) m90draw9019090pO90rV*(l90graphics: Object);
BEGIN
        GDGameTitleCanvas9090u90clear9019090hO(this.jself, l90graphics);
        IF jr90exc # NIL THEN RETURN END;
        jm90setBasicColorP9029090hOO9090cBasicColorSetUtil(this.f90basicSetColorUtil, l90graphics, jm90getForegroundBasicColor9009090h9090cAllBinaryGameLayerManager(this.f90gameLayerManager));
        IF jr90exc # NIL THEN RETURN END;
        jm90paint9019090hO9090cPaintableInterface(this.f90tileLayerPaintable, l90graphics);
        IF jr90exc # NIL THEN RETURN END;
        jm90paint9039090hOII9090cAllBinaryGameLayerManager(this.f90gameLayerManager, l90graphics, 0, 0);
        IF jr90exc # NIL THEN RETURN END;
        jm90paint9019090hO9090cPaintable(this.f90nonBotPaintable, l90graphics);
        IF jr90exc # NIL THEN RETURN END;
        jm90paint9019090hO9090cPaintable(this.f90gameSpecificPaintable, l90graphics);
        IF jr90exc # NIL THEN RETURN END;
        jm90paint9019090hO9090cPaintable(this.f90touchPaintable, l90graphics);
        IF jr90exc # NIL THEN RETURN END;
        jm90saveFrame9009090h9090cScreenCapture(this.f90screenCapture);
        IF jr90exc # NIL THEN RETURN END;
        jm90paint9019090hO9090cPaintable(GDGameTitleCanvas9090u90getTouchPaintableP9009090h(this.jself), l90graphics);
        IF jr90exc # NIL THEN RETURN END;
END m90draw9019090pO90rV;
PROCEDURE (VAR this: GDGameTitleCanvasDesc) m90processGame9009090p90rV*();
BEGIN
        IF jm90isTimeTNT9009090h9090cTimeDelayHelper(this.f90playerTimeDelayHelper) THEN
            IF jm90isFeature9019090hO9090cFeatures(this.f90features, this.f90soundGameFeature) THEN
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        GDGameTitleCanvas9090super90processGame9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
        jm90update9009090h9090cInitUpdatePaintable(this.f90gamePerformanceInitUpdatePaintable);
        IF jr90exc # NIL THEN RETURN END;
END m90processGame9009090p90rV;
PROCEDURE (VAR this: GDGameTitleCanvasDesc) m90processPlayingGame9009090p90rV*();
BEGIN
        jm90reset9009090h9090cBaseGDNodeStats(this.f90gdNodeStatsFactory);
        IF jr90exc # NIL THEN RETURN END;
        jm90process9009090h9090cMusicManager(this.f90musicManager);
        IF jr90exc # NIL THEN RETURN END;
        jm90process9029090hOO9090cGDGameInputProcessor(this.f90gdGameInputProcessor, this.f90gameLayerManager, this.f90specialAnimation);
        IF jr90exc # NIL THEN RETURN END;
        GDGameTitleCanvas9090super90processPlayingGame9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
        jm90process9009090h9090cSpecialAnimation(this.f90specialAnimation);
        IF jr90exc # NIL THEN RETURN END;
        jm90log9029090hOO9090cBaseGDNodeStats(this.f90gdNodeStatsFactory, this.f90stringBuilder, this.jself);
        IF jr90exc # NIL THEN RETURN END;
END m90processPlayingGame9009090p90rV;
(*jparams GDGameTitleCanvas__m_nextSong_3__pOII_rV Sound,_,_*)
PROCEDURE (VAR this: GDGameTitleCanvasDesc) m90nextSong9039090pOII90rV*(l90nextSongSound: Object; l90leftVolume: INTEGER; l90rightVolume: INTEGER);
BEGIN
        jm90nextSong9039090hOII9090cMusicManager(this.f90musicManager, l90nextSongSound, l90leftVolume, l90rightVolume);
        IF jr90exc # NIL THEN RETURN END;
END m90nextSong9039090pOII90rV;
PROCEDURE (VAR this: GDGameTitleCanvasDesc) m90endGameThread9009090p90rV*();
BEGIN
        GDGameTitleCanvas9090super90endGameThread9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
        jm90stop9009090h9090cMusicManager(this.f90musicManager);
        IF jr90exc # NIL THEN RETURN END;
END m90endGameThread9009090p90rV;
PROCEDURE (VAR this: GDGameTitleCanvasDesc) m90addCommands9009090p90rV*();
  VAR
    l90gdGameCommandFactory: Object;
    l90gameCommandsFactory: Object;
    l90myCommandsFactory: Object;
BEGIN
        l90gdGameCommandFactory := GDGameCommandFactory9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90gameCommandsFactory := GameCommandsFactory9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90myCommandsFactory := MyCommandsFactory9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        IF (DebugFactory9090s90getInstance9009090h() # NoDebug9090s90getInstance9009090h()) THEN
            GDGameTitleCanvas9090u90addCommand9019090hO(this.jself, jgetf90START90TRACE9090cGameCommandsFactory(l90gameCommandsFactory));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        GDGameTitleCanvas9090u90addCommand9019090hO(this.jself, jgetf90RESTART90COMMAND9090cGameCommandsFactory(l90gameCommandsFactory));
        IF jr90exc # NIL THEN RETURN END;
        GDGameTitleCanvas9090u90addCommand9019090hO(this.jself, jgetf90PAUSE90COMMAND9090cMyCommandsFactory(l90myCommandsFactory));
        IF jr90exc # NIL THEN RETURN END;
        GDGameTitleCanvas9090u90addCommand9019090hO(this.jself, jgetf90QUIT90COMMAND9090cGameCommandsFactory(l90gameCommandsFactory));
        IF jr90exc # NIL THEN RETURN END;
END m90addCommands9009090p90rV;
PROCEDURE (VAR this: GDGameTitleCanvasDesc) m90handleRawKey9039090pIIZ90rV*(l90keyCode: INTEGER; l90deviceId: INTEGER; l90repeated: BOOLEAN);
BEGIN
END m90handleRawKey9039090pIIZ90rV;
(*jparams GDGameTitleCanvas__m_addKeyInputListener_1__pO_rV PlayerGameInput*)
PROCEDURE (VAR this: GDGameTitleCanvasDesc) m90addKeyInputListener9019090pO90rV*(l90playerGameInput: Object);
BEGIN
        GDGameTitleCanvas9090super90addKeyInputListener9019090hO(this.jself, l90playerGameInput);
        IF jr90exc # NIL THEN RETURN END;
        jm90addListenerSingleThreaded9019090hO9090cDownKeyEventHandlerBase(jm90getInstanceForPlayer9019090hI9090cDownKeyEventHandler(this.f90downKeyEventHandler, jm90getPlayerInputId9009090h9090cPlayerGameInput(l90playerGameInput)), l90playerGameInput);
        IF jr90exc # NIL THEN RETURN END;
        jm90addListenerSingleThreaded9019090hO9090cUpKeyEventHandlerBase(jm90getInstanceForPlayer9019090hI9090cUpKeyEventHandler(this.f90upKeyEventHandler, jm90getPlayerInputId9009090h9090cPlayerGameInput(l90playerGameInput)), l90playerGameInput);
        IF jr90exc # NIL THEN RETURN END;
END m90addKeyInputListener9019090pO90rV;
(*jparams GDGameTitleCanvas__m_removeKeyInputListener_1__pO_rV PlayerGameInput*)
PROCEDURE (VAR this: GDGameTitleCanvasDesc) m90removeKeyInputListener9019090pO90rV*(l90playerGameInput: Object);
BEGIN
        GDGameTitleCanvas9090super90removeKeyInputListener9019090hO(this.jself, l90playerGameInput);
        IF jr90exc # NIL THEN RETURN END;
        jm90removeListener9019090hO9090cDownKeyEventHandler(this.f90downKeyEventHandler, l90playerGameInput);
        IF jr90exc # NIL THEN RETURN END;
        jm90removeListener9019090hO9090cUpKeyEventHandler(this.f90upKeyEventHandler, l90playerGameInput);
        IF jr90exc # NIL THEN RETURN END;
END m90removeKeyInputListener9019090pO90rV;
PROCEDURE (VAR this: GDGameTitleCanvasDesc) m90setRunning9019090pZ90rV*(l90running: BOOLEAN);
  VAR
    l90features: Object;
    l90currentDisplayableFactory: Object;
    l90e: Object;
    jres90N11139999: Object;
    jexc90N11139999: Object;
    jtbrk90N11139999: BOOLEAN;
    jtcont90N11139999: BOOLEAN;
  PROCEDURE jtry90N11139999();
  BEGIN
            l90features := Features9090s90getInstance9009090h();
            IF jr90exc # NIL THEN RETURN END;
            IF (((jm90isDefault9019090hO9090cFeatures(l90features, jgetf90OPENGL9090cOpenGLFeatureFactory(OpenGLFeatureFactory9090s90getInstance9009090h())) OR J2MEUtil9090s90isHTML9009090h())) &amp; (~l90running)) THEN
                l90currentDisplayableFactory := CurrentDisplayableFactory9090s90getInstance9009090h();
                IF jr90exc # NIL THEN RETURN END;
                jm90clearRunnable9009090h9090cCurrentDisplayableFactory(l90currentDisplayableFactory);
                IF jr90exc # NIL THEN RETURN END;
                GDGameTitleCanvas9090u90end9009090h(this.jself);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N11139999;
BEGIN
        GDGameTitleCanvas9090super90setRunning9019090hZ(this.jself, l90running);
        IF jr90exc # NIL THEN RETURN END;
        jtbrk90N11139999 := FALSE; jtcont90N11139999 := FALSE; jres90N11139999 := NIL;
        jtry90N11139999(); jres90N11139999 := jr90takeExc();
        IF jres90N11139999 # NIL THEN
            jexc90N11139999 := jr90excObj(jres90N11139999);
            IF jr90exc # NIL THEN RETURN END;
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>            IF jisa90Exception(jexc90N11139999) THEN
                l90e := jexc90N11139999;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this.jself, GDGameTitleCanvas9090uget90SET90RUNNING(this.jself), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N11139999);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90setRunning9019090pZ90rV;
PROCEDURE (VAR this: GDGameTitleCanvasDesc) m90end29009090p90rV*();
BEGIN
END m90end29009090p90rV;
PROCEDURE (VAR this: GDGameTitleCanvasDesc) m90end9009090p90rV*();
  VAR
    l90e: Object;
    jres90N111836: Object;
    jexc90N111836: Object;
    jtbrk90N111836: BOOLEAN;
    jtcont90N111836: BOOLEAN;
  PROCEDURE jtry90N111836();
  BEGIN
            GDGameTitleCanvas9090super90end9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN END;
            jm90stop9009090h9090cMusicManager(this.f90musicManager);
            IF jr90exc # NIL THEN RETURN END;
            GDGameTitleCanvas9090u90cleanupManager9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN END;
            jm90reset9009090h9090cSpecialAnimation(this.f90specialAnimation);
            IF jr90exc # NIL THEN RETURN END;
            jm90reset9009090h9090cGDGameGlobals(GDGameGlobals9090s90getInstance9009090h());
            IF jr90exc # NIL THEN RETURN END;
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90END9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90END9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N111836;
BEGIN
        jtbrk90N111836 := FALSE; jtcont90N111836 := FALSE; jres90N111836 := NIL;
        jtry90N111836(); jres90N111836 := jr90takeExc();
        IF jres90N111836 # NIL THEN
            jexc90N111836 := jr90excObj(jres90N111836);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N111836) THEN
                l90e := jexc90N111836;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90END9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N111836);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90end9009090p90rV;

(*jclass GDGameTitleCanvas_1 extends Paintable*)
(*jouter GDGameTitleCanvas_1 GDGameTitleCanvas inner*)
TYPE
  GDGameTitleCanvas901* = POINTER TO GDGameTitleCanvas901Desc;
  GDGameTitleCanvas901Desc* = RECORD (PaintableDesc)
    f90jouter90GDGameTitleCanvas901*: Object;
    f90specialAnimation*: Object;
  END;
VAR
  GDGameTitleCanvas9019090sinit: BOOLEAN;
PROCEDURE GDGameTitleCanvas9019090clinit*(); BEGIN END GDGameTitleCanvas9019090clinit;
PROCEDURE GDGameTitleCanvas9019090initFields*(this: GDGameTitleCanvas901);
BEGIN
    this.f90specialAnimation := GD1SpecialAnimation9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDGameTitleCanvas9019090initFields;
PROCEDURE GDGameTitleCanvas9019090anew*(l90jouter: Object): Object;
  VAR this: GDGameTitleCanvas901;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GDGameTitleCanvas901 := l90jouter;
    Paintable9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    GDGameTitleCanvas9019090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGameTitleCanvas9019090anew;
(*jparams GDGameTitleCanvas_1__m_paint_1__pO_rV Graphics*)
PROCEDURE (VAR this: GDGameTitleCanvas901Desc) m90paint9019090pO90rV*(l90graphics: Object);
BEGIN
                jm90paintXY9039090hOII9090cSpecialAnimation(this.f90specialAnimation, l90graphics, 0, 0);
                IF jr90exc # NIL THEN RETURN END;
END m90paint9019090pO90rV;
(*jparams GDGameTitleCanvas_1__m_paintThreed_1__pO_rV Graphics*)
PROCEDURE (VAR this: GDGameTitleCanvas901Desc) m90paintThreed9019090pO90rV*(l90graphics: Object);
BEGIN
                jm90paintThreedXYZ9049090hOIII9090cSpecialAnimation(this.f90specialAnimation, l90graphics, 0, 0, 0);
                IF jr90exc # NIL THEN RETURN END;
END m90paintThreed9019090pO90rV;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
