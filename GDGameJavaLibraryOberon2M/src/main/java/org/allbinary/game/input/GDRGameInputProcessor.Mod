(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.input*)

(*jclass GDRGameInputProcessor extends GameInputProcessor*)
TYPE
  GDRGameInputProcessor* = POINTER TO GDRGameInputProcessorDesc;
  GDRGameInputProcessorDesc* = RECORD (GameInputProcessorDesc)
    f90releasedGameInputProcessor*: Object;
  END;
VAR
  GDRGameInputProcessor9090sinit: BOOLEAN;
PROCEDURE GDRGameInputProcessor9090clinit*();
BEGIN
    IF GDRGameInputProcessor9090sinit THEN RETURN END;
    GDRGameInputProcessor9090sinit := TRUE;
    GameInputProcessor9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDRGameInputProcessor9090clinit;
PROCEDURE GDRGameInputProcessor9090initFields*(this: GDRGameInputProcessor);
BEGIN
    this.f90releasedGameInputProcessor := GameInputProcessor9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDRGameInputProcessor9090initFields;
PROCEDURE GDRGameInputProcessor9090init9009090p*(this: GDRGameInputProcessor);
BEGIN
    GameInputProcessor9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDRGameInputProcessor9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDRGameInputProcessor9090init9009090p;
PROCEDURE GDRGameInputProcessor9090new9009090p*(): Object;
  VAR this: GDRGameInputProcessor;
BEGIN
    GDRGameInputProcessor9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDRGameInputProcessor9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDRGameInputProcessor9090new9009090p;
(*jparams GDRGameInputProcessor__m_processReleasedEvent_2__pOO_rV AllBinaryLayerManager,GameKeyEvent*)
PROCEDURE (VAR this: GDRGameInputProcessorDesc) m90processReleasedEvent9029090pOO90rV*(l90allbinaryLayerManager: Object; l90gameKeyEvent: Object);
BEGIN
END m90processReleasedEvent9029090pOO90rV;

