(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDGameGameCanvas extends AllBinaryGameCanvas*)
TYPE
  GDGameGameCanvas* = POINTER TO GDGameGameCanvasDesc;
  GDGameGameCanvasDesc* = RECORD (AllBinaryGameCanvasDesc)
    f90WAIT*: INTEGER;
    f90portion*: INTEGER;
    f90abeClientInformation*: Object;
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
  GDGameGameCanvas9090sinit: BOOLEAN;
PROCEDURE GDGameGameCanvas9090clinit*();
BEGIN
    IF GDGameGameCanvas9090sinit THEN RETURN END;
    GDGameGameCanvas9090sinit := TRUE;
    AllBinaryGameCanvas9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDGameGameCanvas9090clinit;
PROCEDURE GDGameGameCanvas9090initFields*(this: GDGameGameCanvas);
BEGIN
    this.f90WAIT := jm90getDelay9009090h9090cGameSpeed(GameSpeed9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
    this.f90portion := 4;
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
END GDGameGameCanvas9090initFields;
PROCEDURE GDGameGameCanvas9090init9039090pOOO*(this: GDGameGameCanvas; l90abeClientInformation: Object; l90commandListener: Object; l90allBinaryGameLayerManager: Object);
BEGIN
        AllBinaryGameCanvas9090init9059090hOOOOZ(this, l90commandListener, l90allBinaryGameLayerManager, BasicHighScoresFactory9090new9029090hOO(l90abeClientInformation, GDGameSoftwareInfo9090s90getInstance9009090h()), GDGameStaticInitializerFactory9090new9009090h(), FALSE);
        IF jr90exc # NIL THEN RETURN END;
        GDGameGameCanvas9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        this.f90abeClientInformation := l90abeClientInformation;
END GDGameGameCanvas9090init9039090pOOO;
PROCEDURE GDGameGameCanvas9090new9039090pOOO*(l90abeClientInformation: Object; l90commandListener: Object; l90allBinaryGameLayerManager: Object): Object;
  VAR this: GDGameGameCanvas;
BEGIN
    GDGameGameCanvas9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDGameGameCanvas9090init9039090pOOO(this, l90abeClientInformation, l90commandListener, l90allBinaryGameLayerManager);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGameGameCanvas9090new9039090pOOO;
PROCEDURE (VAR this: GDGameGameCanvasDesc) m90initSpecialPaint9009090p90rV*();
BEGIN
        GDGameGameCanvas9090super90initSpecialPaint9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
        (* local class GDStartIntermissionPaintable *)
        GDGameGameCanvas9090u90setStartIntermissionPaintable9019090hO(this.jself, GDStartIntermissionPaintable9090new9019090hO(this.jself));
        IF jr90exc # NIL THEN RETURN END;
END m90initSpecialPaint9009090p90rV;
PROCEDURE (VAR this: GDGameGameCanvasDesc) m90mediaInit9009090p90rV*();
BEGIN
        jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90START9090cCommonStrings(this.f90commonStrings), this.jself, jr90str("mediaInit"));
        IF jr90exc # NIL THEN RETURN END;
        AllBinaryMediaManager9090s90init9019090hO(GDGameSoundsFactory9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
END m90mediaInit9009090p90rV;
PROCEDURE (VAR this: GDGameGameCanvasDesc) m90updateTouch9009090p90rV*();
  VAR
    l90gameInfo: Object;
    l90nextTouchInputFactory: Object;
BEGIN
        l90gameInfo := jm90getGameInfo9009090h9090cAllBinaryGameLayerManager(this.f90gameLayerManager);
        IF jr90exc # NIL THEN RETURN END;
        IF (jm90getGameType9009090h9090cGameInfo(l90gameInfo) # jgetf90BOT9090cGameTypeFactory(GameTypeFactory9090s90getInstance9009090h())) THEN
            l90nextTouchInputFactory := GDGameTouchButtonsBuilder9090s90getInstance9019090hO(GDGameGameCanvas9090u90getSensorGameUpdateProcessor9009090h(this.jself));
            IF jr90exc # NIL THEN RETURN END;
            IF jm90isFeature9019090hO9090cFeatures(Features9090s90getInstance9009090h(), jgetf90AUTO90HIDE90SHOW90SCREEN90BUTTONS9090cTouchFeatureFactory(TouchFeatureFactory9090s90getInstance9009090h())) THEN
                IF ((jm90getCurrentLevel9009090h9090cGameInfo(l90gameInfo) - GDGameGameCanvas9090u90getStartLevel9009090h(this.jself)) >= 1) THEN
                    l90nextTouchInputFactory := GDGameNeededTouchButtonsBuilder9090s90getInstance9019090hO(GDGameGameCanvas9090u90getSensorGameUpdateProcessor9009090h(this.jself));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            GDGameGameCanvas9090u90updateCurrentTouchInputFactory9019090hO(this.jself, l90nextTouchInputFactory);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90updateTouch9009090p90rV;
(*jparams GDGameGameCanvas__m_initConfigurable_1__pO_rV AbeClientInformationInterface*)
PROCEDURE (VAR this: GDGameGameCanvasDesc) m90initConfigurable9019090pO90rV*(l90abeClientInformation: Object);
  VAR
    l90progressCanvas: Object;
    l90e: Object;
    jres90N884199: Object;
    jexc90N884199: Object;
    jtbrk90N884199: BOOLEAN;
    jtcont90N884199: BOOLEAN;
    jret: BOOLEAN;
  PROCEDURE jtry90N884199();
  BEGIN
            l90progressCanvas := ProgressCanvasFactory9090s90getInstance9009090h();
            IF jr90exc # NIL THEN RETURN END;
            IF jm90isChanged9009090h9090cChangedGameFeatureListener(ChangedGameFeatureListener9090s90getInstance9009090h()) THEN
                GDGameGameCanvas9090super90initConfigurable9019090hO(this.jself, l90abeClientInformation);
                IF jr90exc # NIL THEN RETURN END;
                jm90addNormalPortion9029090hIT9090cProgressCanvas(l90progressCanvas, this.f90portion, jr90str("Group Manager"));
                IF jr90exc # NIL THEN RETURN END;
                jm90init9019090hI9090cGroupLayerManagerListener(GroupLayerManagerListener9090s90getInstance9009090h(), 3);
                IF jr90exc # NIL THEN RETURN END;
                AllBinaryVibration9090s90init9009090h();
                IF jr90exc # NIL THEN RETURN END;
                jm90setChanged9019090hZ9090cChangedGameFeatureListener(ChangedGameFeatureListener9090s90getInstance9009090h(), FALSE);
                IF jr90exc # NIL THEN RETURN END;
                IF (~GDGameGameCanvas9090u90isRunning9009090h(this.jself)) THEN
                    jret := TRUE; RETURN;
                END;
                IF jr90exc # NIL THEN RETURN END;
            ELSE
                jm90addNormalPortion9029090hIT9090cProgressCanvas(l90progressCanvas, 4, jr90str("Skipping Configurable"));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N884199;
BEGIN
        jtbrk90N884199 := FALSE; jtcont90N884199 := FALSE; jres90N884199 := NIL;
        jtry90N884199(); jres90N884199 := jr90takeExc();
        IF jres90N884199 # NIL THEN
            jexc90N884199 := jr90excObj(jres90N884199);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N884199) THEN
                l90e := jexc90N884199;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this.jself, jr90str("initConfigurable"), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N884199);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jret THEN RETURN END;
END m90initConfigurable9019090pO90rV;
PROCEDURE (VAR this: GDGameGameCanvasDesc) m90threadInit9009090p90rV*();
  VAR
    l90portion: INTEGER;
    l90progressCanvas: Object;
    l90list: Object;
    l90features: Object;
    l90gameFeatureFactory: Object;
    l90e: Object;
    jres90N889910: Object;
    jexc90N889910: Object;
    jtbrk90N889910: BOOLEAN;
    jtcont90N889910: BOOLEAN;
    jret: BOOLEAN;
  PROCEDURE jtry90N889910();
  BEGIN
            l90portion := 60;
            GDGameGameCanvas9090super90initApp9019090hO(this.jself, this.f90abeClientInformation);
            IF jr90exc # NIL THEN RETURN END;
            IF (~GDGameGameCanvas9090u90isRunning9009090h(this.jself)) THEN
                jret := TRUE; RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (~GDGameGameCanvas9090u90isInitialized9009090h(this.jself)) THEN
                IF (~GDGameGameCanvas9090u90isRunning9009090h(this.jself)) THEN
                    jret := TRUE; RETURN;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90progressCanvas := ProgressCanvasFactory9090s90getInstance9009090h();
                IF jr90exc # NIL THEN RETURN END;
                jm90addNormalPortion9029090hIT9090cProgressCanvas(l90progressCanvas, this.f90portion, jr90str("Main Processors"));
                IF jr90exc # NIL THEN RETURN END;
                GDGameGameCanvas9090u90setWait9019090hI(this.jself, this.f90WAIT);
                IF jr90exc # NIL THEN RETURN END;
                GDGameGameCanvas9090u90loadState9009090h(this.jself);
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
                IF jm90isFeature9019090hO9090cFeatures(l90features, jgetf90COLLIDABLE90INTERFACE90LAYER90PROCESSOR9090cGameFeatureFactory(l90gameFeatureFactory)) THEN
                    jm90add9019090hO9090cBasicArrayList(l90list, OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer9090new9009090h());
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
            GDGameGameCanvas9090u90buildGameInit9019090hZ(this.jself, FALSE);
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N889910;
BEGIN
        jtbrk90N889910 := FALSE; jtcont90N889910 := FALSE; jres90N889910 := NIL;
        jtry90N889910(); jres90N889910 := jr90takeExc();
        IF jres90N889910 # NIL THEN
            jexc90N889910 := jr90excObj(jres90N889910);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N889910) THEN
                l90e := jexc90N889910;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this.jself, jr90str("_init"), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N889910);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jret THEN RETURN END;
END m90threadInit9009090p90rV;
PROCEDURE (VAR this: GDGameGameCanvasDesc) m90buildGameInit9019090pZ90rV*(l90isProgress: BOOLEAN);
  VAR
    l90progressCanvas: Object;
    l90portion: INTEGER;
BEGIN
        GDGameGameCanvas9090u90loadResources9019090hI(this.jself, jm90getCurrentLevel9009090h9090cGameInfo(jm90getGameInfo9009090h9090cAllBinaryGameLayerManager(this.f90gameLayerManager)));
        IF jr90exc # NIL THEN RETURN END;
        l90progressCanvas := ProgressCanvasFactory9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90portion := 30;
        IF (l90isProgress & GDGameGameCanvas9090u90isMainCanvas9009090h(this.jself)) THEN
            jm90start9009090h9090cProgressCanvas(l90progressCanvas);
            IF jr90exc # NIL THEN RETURN END;
            jm90commandAction9029090hOO9090cCommandListener(GDGameGameCanvas9090u90getCustomCommandListener9009090h(this.jself), jgetf90SET90DISPLAYABLE9090cMyCommandsFactory(MyCommandsFactory9090s90getInstance9009090h()), l90progressCanvas);
            IF jr90exc # NIL THEN RETURN END;
            l90portion := 4;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cPlayerQueue(PrimaryPlayerQueueFactory9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cPlayerQueue(SecondaryPlayerQueueFactory9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        jm90cleanup9009090h9090cAllBinaryGameLayerManager(this.f90gameLayerManager);
        IF jr90exc # NIL THEN RETURN END;
        IF (~GDGameGameCanvas9090u90isRunning9009090h(this.jself)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90addNormalPortion9029090hIT9090cProgressCanvas(l90progressCanvas, this.f90portion, jr90str("Building Game Level"));
        IF jr90exc # NIL THEN RETURN END;
        jm90addNormalPortion9029090hIT9090cProgressCanvas(l90progressCanvas, this.f90portion, jr90str("Set Background"));
        IF jr90exc # NIL THEN RETURN END;
        IF (~GDGameGameCanvas9090u90isRunning9009090h(this.jself)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90append9019090hO9090cAllBinaryGameLayerManager(this.f90gameLayerManager, PlayerGameInputGameLayer9090new9019090hI(0));
        IF jr90exc # NIL THEN RETURN END;
        jm90addNormalPortion9029090hIT9090cProgressCanvas(l90progressCanvas, this.f90portion, jr90str("Ending Custom Build"));
        IF jr90exc # NIL THEN RETURN END;
        IF (jm90getGameType9009090h9090cGameInfo(jm90getGameInfo9009090h9090cAllBinaryGameLayerManager(this.f90gameLayerManager)) # jgetf90BOT9090cGameTypeFactory(GameTypeFactory9090s90getInstance9009090h())) THEN
        END;
        IF jr90exc # NIL THEN RETURN END;
        GDGameGameCanvas9090super90buildGame9019090hI(this.jself, this.f90portion);
        IF jr90exc # NIL THEN RETURN END;
        jm90setEnabled9019090hZ9090cIntermissionInterface(GDGameGameCanvas9090u90getStartIntermissionInterface9009090h(this.jself), TRUE);
        IF jr90exc # NIL THEN RETURN END;
        jm90setEnabled9019090hZ9090cIntermissionInterface(GDGameGameCanvas9090u90getEndLevelIntermissionInterface9009090h(this.jself), FALSE);
        IF jr90exc # NIL THEN RETURN END;
        GDGameGameCanvas9090u90setGameState9019090hO(this.jself, jgetf90PLAYING90GAME90STATE9090cGameStateFactory(this.f90gameStateFactory));
        IF jr90exc # NIL THEN RETURN END;
END m90buildGameInit9019090pZ90rV;
(*jparams GDGameGameCanvas__m_setGameState_1__pO_rV GameState*)
PROCEDURE (VAR this: GDGameGameCanvasDesc) m90setGameState9019090pO90rV*(l90gameState: Object);
  VAR
    l90intermissionFactory: Object;
BEGIN
        GDGameGameCanvas9090super90setGameState9019090hO(this.jself, l90gameState);
        IF jr90exc # NIL THEN RETURN END;
        l90intermissionFactory := IntermissionFactory9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        IF (GDGameGameCanvas9090u90getGameState9009090h(this.jself) = jgetf90PLAYING90GAME90STATE9090cGameStateFactory(this.f90gameStateFactory)) THEN
            GDGameGameCanvas9090u90setMainStateProcessor9019090hO(this.jself, GDGameGameCanvas9090u90getProcessGameProcessor9009090h(this.jself));
            IF jr90exc # NIL THEN RETURN END;
        ELSIF (((GDGameGameCanvas9090u90getGameState9009090h(this.jself) = jgetf90WAIT90LEVEL90INTERMISSION90GAME90STATE9090cIntermissionFactory(l90intermissionFactory)) OR (GDGameGameCanvas9090u90getGameState9009090h(this.jself) = jgetf90SHOW90RESULTS90LEVEL90INTERMISSION90GAME90STATE9090cIntermissionFactory(l90intermissionFactory))) OR (GDGameGameCanvas9090u90getGameState9009090h(this.jself) = jgetf90SHOW90HIGH90SCORE90LEVEL90INTERMISSION90GAME90STATE9090cIntermissionFactory(l90intermissionFactory))) THEN
        ELSE
            GDGameGameCanvas9090u90setMainStateProcessor9019090hO(this.jself, GDGameGameCanvas9090u90getProcessGameProcessor9009090h(this.jself));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90setGameState9019090pO90rV;
(*jparams GDGameGameCanvas__m_draw_1__pO_rV Graphics*)
PROCEDURE (VAR this: GDGameGameCanvasDesc) m90draw9019090pO90rV*(l90graphics: Object);
  VAR
    l90halfHeight: INTEGER;
BEGIN
        GDGameGameCanvas9090u90clear9019090hO(this.jself, l90graphics);
        IF jr90exc # NIL THEN RETURN END;
        jm90setBasicColorP9029090hOO9090cBasicColorSetUtil(this.f90basicSetColorUtil, l90graphics, jm90getForegroundBasicColor9009090h9090cAllBinaryGameLayerManager(this.f90gameLayerManager));
        IF jr90exc # NIL THEN RETURN END;
        jm90paint9039090hOII9090cAllBinaryGameLayerManager(this.f90gameLayerManager, l90graphics, 0, 0);
        IF jr90exc # NIL THEN RETURN END;
        jm90paint9019090hO9090cPaintable(this.f90nonBotPaintable, l90graphics);
        IF jr90exc # NIL THEN RETURN END;
        jm90paint9019090hO9090cPaintable(this.f90gameSpecificPaintable, l90graphics);
        IF jr90exc # NIL THEN RETURN END;
        jm90paint9019090hO9090cGamePerformanceInitUpdatePaintable(this.f90gamePerformanceInitUpdatePaintable, l90graphics);
        IF jr90exc # NIL THEN RETURN END;
        jm90paint9019090hO9090cPaintable(this.f90touchPaintable, l90graphics);
        IF jr90exc # NIL THEN RETURN END;
        jm90saveFrame9009090h9090cScreenCapture(this.f90screenCapture);
        IF jr90exc # NIL THEN RETURN END;
        l90halfHeight := jm90getLastHalfHeight9009090h9090cGameTickDisplayInfoSingleton(GameTickDisplayInfoSingleton9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        jm90drawString9049090hTIII9090cGraphics(l90graphics, jm90toString9009090h9090cAllBinaryOrientationSensor(this.f90gyroOrientationSensor), 0, ((l90halfHeight + 30) + 60), 0);
        IF jr90exc # NIL THEN RETURN END;
        jm90drawString9049090hTIII9090cGraphics(l90graphics, jm90toString9009090h9090cAllBinaryOrientationSensor(this.f90accelerometerOrientationSensor), 0, ((l90halfHeight + 30) + 75), 0);
        IF jr90exc # NIL THEN RETURN END;
        jm90paint9019090hO9090cPaintable(GDGameGameCanvas9090u90getTouchPaintableP9009090h(this.jself), l90graphics);
        IF jr90exc # NIL THEN RETURN END;
END m90draw9019090pO90rV;
PROCEDURE (VAR this: GDGameGameCanvasDesc) m90processGame9009090p90rV*();
BEGIN
        IF jm90isTimeTNT9009090h9090cTimeDelayHelper(this.f90playerTimeDelayHelper) THEN
            IF jm90isFeature9019090hO9090cFeatures(this.f90features, this.f90soundGameFeature) THEN
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        GDGameGameCanvas9090super90processGame9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
        jm90update9009090h9090cGamePerformanceInitUpdatePaintable(this.f90gamePerformanceInitUpdatePaintable);
        IF jr90exc # NIL THEN RETURN END;
END m90processGame9009090p90rV;

(*jclass GDStartIntermissionPaintable extends StartIntermissionPaintable*)
(*jouter GDStartIntermissionPaintable GDGameGameCanvas static*)
TYPE
  GDStartIntermissionPaintable* = POINTER TO GDStartIntermissionPaintableDesc;
  GDStartIntermissionPaintableDesc* = RECORD (StartIntermissionPaintableDesc)
  END;
VAR
  GDStartIntermissionPaintable9090sinit: BOOLEAN;
PROCEDURE GDStartIntermissionPaintable9090clinit*();
BEGIN
    IF GDStartIntermissionPaintable9090sinit THEN RETURN END;
    GDStartIntermissionPaintable9090sinit := TRUE;
    StartIntermissionPaintable9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDStartIntermissionPaintable9090clinit;
PROCEDURE GDStartIntermissionPaintable9090initFields*(this: GDStartIntermissionPaintable);
BEGIN
END GDStartIntermissionPaintable9090initFields;
PROCEDURE GDStartIntermissionPaintable9090init9019090pO*(this: GDStartIntermissionPaintable; l90combatGameCanvas: Object);
BEGIN
                StartIntermissionPaintable9090init9049090hOATOO(this, l90combatGameCanvas, jr90putObj(jr90newObjArray(1), 0, jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h())), jgetf90RED9090cBasicColorFactory(BasicColorFactory9090s90getInstance9009090h()), Font9090s90getDefaultFont9009090h());
                IF jr90exc # NIL THEN RETURN END;
                GDStartIntermissionPaintable9090initFields(this);
                IF jr90exc # NIL THEN RETURN END;
                this.f90lineYOffsetArray := jr90putInt(jr90newIntArray(1), 0, 0);
                IF jr90exc # NIL THEN RETURN END;
END GDStartIntermissionPaintable9090init9019090pO;
PROCEDURE GDStartIntermissionPaintable9090new9019090pO*(l90combatGameCanvas: Object): Object;
  VAR this: GDStartIntermissionPaintable;
BEGIN
    GDStartIntermissionPaintable9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDStartIntermissionPaintable9090init9019090pO(this, l90combatGameCanvas);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDStartIntermissionPaintable9090new9019090pO;

