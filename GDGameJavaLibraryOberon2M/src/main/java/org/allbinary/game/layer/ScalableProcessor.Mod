(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer*)

(*jclass ScalableProcessor extends ScalableBaseProcessor*)
TYPE
  ScalableProcessor* = POINTER TO ScalableProcessorDesc;
  ScalableProcessorDesc* = RECORD (ScalableBaseProcessorDesc)
  END;
VAR
  ScalableProcessor9090sinit: BOOLEAN;
  ScalableProcessor9090sv90instance*: Object;
PROCEDURE ScalableProcessor9090sget90instance*(): Object; BEGIN ScalableProcessor9090clinit(); RETURN ScalableProcessor9090sv90instance END ScalableProcessor9090sget90instance;
PROCEDURE ScalableProcessor9090sset90instance*(v: Object): Object; BEGIN ScalableProcessor9090clinit(); ScalableProcessor9090sv90instance := v; RETURN v END ScalableProcessor9090sset90instance;
PROCEDURE ScalableProcessor9090clinit*();
BEGIN
    IF ScalableProcessor9090sinit THEN RETURN END;
    ScalableProcessor9090sinit := TRUE;
    ScalableBaseProcessor9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    ScalableProcessor9090sv90instance := ScalableProcessor9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END ScalableProcessor9090clinit;
PROCEDURE ScalableProcessor9090initFields*(this: ScalableProcessor);
BEGIN
END ScalableProcessor9090initFields;
PROCEDURE ScalableProcessor9090init9009090p*(this: ScalableProcessor);
BEGIN
    ScalableBaseProcessor9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    ScalableProcessor9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END ScalableProcessor9090init9009090p;
PROCEDURE ScalableProcessor9090new9009090p*(): Object;
  VAR this: ScalableProcessor;
BEGIN
    ScalableProcessor9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    ScalableProcessor9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END ScalableProcessor9090new9009090p;
PROCEDURE ScalableProcessor9090s90getInstance9009090p*(): Object;
BEGIN
    ScalableProcessor9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN ScalableProcessor9090sget90instance();
    RETURN NIL;
END ScalableProcessor9090s90getInstance9009090p;
(*jparams ScalableProcessor__m_process_2__pOO_rV GDGameLayer,IndexedAnimation*)
PROCEDURE (VAR this: ScalableProcessorDesc) m90process9029090pOO90rV*(l90gameLayer: Object; l90initIndexedAnimationInterface: Object);
  VAR
    l90gdObject: Object;
BEGIN
        l90gdObject := jgetf90gdObject9090cGDGameLayer(l90gameLayer);
        IF jr90exc # NIL THEN RETURN END;
        jm90setScale9029090hFF9090cIndexedAnimation(l90initIndexedAnimationInterface, jgetf90scaleX9090cGDObject(l90gdObject), jgetf90scaleY9090cGDObject(l90gdObject));
        IF jr90exc # NIL THEN RETURN END;
END m90process9029090pOO90rV;

