(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDGameStartCanvas extends DemoCanvas*)
TYPE
  GDGameStartCanvas* = POINTER TO GDGameStartCanvasDesc;
  GDGameStartCanvasDesc* = RECORD (DemoCanvasDesc)
    f90WAIT*: INTEGER;
  END;
VAR
  GDGameStartCanvas9090sinit: BOOLEAN;
PROCEDURE GDGameStartCanvas9090clinit*();
BEGIN
    IF GDGameStartCanvas9090sinit THEN RETURN END;
    GDGameStartCanvas9090sinit := TRUE;
    DemoCanvas9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDGameStartCanvas9090clinit;
PROCEDURE GDGameStartCanvas9090initFields*(this: GDGameStartCanvas);
BEGIN
    this.f90WAIT := (jr90ishr(((jm90getDelay9009090h9090cGameSpeed(GameSpeed9090s90getInstance9009090h()) * 3)), 1));
    IF jr90exc # NIL THEN RETURN END;
END GDGameStartCanvas9090initFields;
PROCEDURE GDGameStartCanvas9090init9029090pOO*(this: GDGameStartCanvas; l90abeClientInformation: Object; l90commandListener: Object);
BEGIN
        DemoCanvas9090init9079090hOOOOOOZ(this, l90abeClientInformation, l90commandListener, BasicHighScoresFactory9090new9029090hOO(l90abeClientInformation, GDGameSoftwareInfo9090s90getInstance9009090h()), NullPaintable9090s90getInstance9009090h(), NullInitUpdatePaintable9090s90getInstance9009090h(), GDGameStaticInitializerFactory9090new9009090h(), FALSE);
        IF jr90exc # NIL THEN RETURN END;
        GDGameStartCanvas9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        GDGameStartCanvas9090u90setWait9019090hI(this, this.f90WAIT);
        IF jr90exc # NIL THEN RETURN END;
        GD0SpecialAnimation9090s90getInstance9029090hOO(this, AllBinaryGameLayerManager9090s90getNullInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
END GDGameStartCanvas9090init9029090pOO;
PROCEDURE GDGameStartCanvas9090new9029090pOO*(l90abeClientInformation: Object; l90commandListener: Object): Object;
  VAR this: GDGameStartCanvas;
BEGIN
    GDGameStartCanvas9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDGameStartCanvas9090init9029090pOO(this, l90abeClientInformation, l90commandListener);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGameStartCanvas9090new9029090pOO;
PROCEDURE (VAR this: GDGameStartCanvasDesc) m90initPostPaint9009090p90rV*();
BEGIN
        GDGameStartCanvas9090u90setBasicGameDemoPaintable9019090hO(this.jself, GDGameMenuPaintable9090new9019090hO(FormPaintable9090new9019090hO(GDGameStartCanvas9090u90getMenuForm9009090h(this.jself))));
        IF jr90exc # NIL THEN RETURN END;
        GDGameStartCanvas9090u90setSpecialAnimationInterface9019090hO(this.jself, GD0SpecialAnimation9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        GDGameStartCanvas9090u90setDefaultPaintableInterface9019090hO(this.jself, jm90getInstance9029090hOZ9090cColorFillPaintableFactory(ColorFillPaintableFactory9090s90getInstance9009090h(), jgetf90RED9090cBasicColorFactory(BasicColorFactory9090s90getInstance9009090h()), FALSE));
        IF jr90exc # NIL THEN RETURN END;
END m90initPostPaint9009090p90rV;
PROCEDURE (VAR this: GDGameStartCanvasDesc) m90getNextRandom9009090p90rI*(): INTEGER;
BEGIN
        PreLogUtil9090s90put9039090hTOT(jr90str("******************Demo Next Random Is Always 1"), this.jself, jr90str("getNextRandom"));
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN 1;
    RETURN 0;
END m90getNextRandom9009090p90rI;
PROCEDURE (VAR this: GDGameStartCanvasDesc) m90createGameLayerManager9019090pI90rO*(l90randomValue: INTEGER): Object;
  VAR
    l90gameInfo: Object;
    l90basicColorFactory: Object;
BEGIN
        l90gameInfo := GameInfo9090new9059090hOOOII(jgetf90BOT9090cGameTypeFactory(GameTypeFactory9090s90getInstance9009090h()), GameMode9090sget90SERVER(), jgetf90PLAYER90TYPE90ONE9090cPlayerTypesFactory(PlayerTypesFactory9090s90getInstance9009090h()), GDGameLayerManager9090sget90MAX90LEVEL(), l90randomValue);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90basicColorFactory := BasicColorFactory9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDGameLayerManager9090new9039090hOOO(jgetf90NULL90COLOR9090cBasicColorFactory(l90basicColorFactory), jgetf90NULL90COLOR9090cBasicColorFactory(l90basicColorFactory), l90gameInfo);
    RETURN NIL;
END m90createGameLayerManager9019090pI90rO;
PROCEDURE (VAR this: GDGameStartCanvasDesc) m90createRunnable9019090pI90rO*(l90randomValue: INTEGER): Object;
BEGIN
        RETURN GDGameGameCanvas9090new9039090hOOO(this.f90abeClientInformation, NullCommandListener9090sget90NULL90COMMAND90LISTENER(), GDGameStartCanvas9090u90createGameLayerManager9019090hI(this.jself, GDGameStartCanvas9090u90getNextRandom9009090h(this.jself)));
    RETURN NIL;
END m90createRunnable9019090pI90rO;

