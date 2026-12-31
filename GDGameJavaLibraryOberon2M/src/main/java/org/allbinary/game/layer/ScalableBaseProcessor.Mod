(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer*)

(*jclass ScalableBaseProcessor extends Object*)
TYPE
  ScalableBaseProcessor* = POINTER TO ScalableBaseProcessorDesc;
  ScalableBaseProcessorDesc* = RECORD (ObjectDesc)
  END;
VAR
  ScalableBaseProcessor9090sinit: BOOLEAN;
  ScalableBaseProcessor9090sv90instance*: Object;
PROCEDURE ScalableBaseProcessor9090sget90instance*(): Object; BEGIN ScalableBaseProcessor9090clinit(); RETURN ScalableBaseProcessor9090sv90instance END ScalableBaseProcessor9090sget90instance;
PROCEDURE ScalableBaseProcessor9090sset90instance*(v: Object): Object; BEGIN ScalableBaseProcessor9090clinit(); ScalableBaseProcessor9090sv90instance := v; RETURN v END ScalableBaseProcessor9090sset90instance;
PROCEDURE ScalableBaseProcessor9090clinit*();
BEGIN
    IF ScalableBaseProcessor9090sinit THEN RETURN END;
    ScalableBaseProcessor9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    ScalableBaseProcessor9090sv90instance := ScalableBaseProcessor9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END ScalableBaseProcessor9090clinit;
PROCEDURE ScalableBaseProcessor9090initFields*(this: ScalableBaseProcessor);
BEGIN
END ScalableBaseProcessor9090initFields;
PROCEDURE ScalableBaseProcessor9090init9009090p*(this: ScalableBaseProcessor);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    ScalableBaseProcessor9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END ScalableBaseProcessor9090init9009090p;
PROCEDURE ScalableBaseProcessor9090new9009090p*(): Object;
  VAR this: ScalableBaseProcessor;
BEGIN
    ScalableBaseProcessor9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    ScalableBaseProcessor9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END ScalableBaseProcessor9090new9009090p;
PROCEDURE ScalableBaseProcessor9090s90getInstance9009090p*(): Object;
BEGIN
    ScalableBaseProcessor9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN ScalableBaseProcessor9090sget90instance();
    RETURN NIL;
END ScalableBaseProcessor9090s90getInstance9009090p;
(*jparams ScalableBaseProcessor__m_process_2__pOO_rV GDGameLayer,IndexedAnimation*)
PROCEDURE (VAR this: ScalableBaseProcessorDesc) m90process9029090pOO90rV*(l90gameLayer: Object; l90initIndexedAnimationInterface: Object);
BEGIN
END m90process9029090pOO90rV;

