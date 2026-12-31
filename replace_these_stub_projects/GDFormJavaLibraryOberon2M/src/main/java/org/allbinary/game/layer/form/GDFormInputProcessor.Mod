(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer.form*)

(*jclass GDFormInputProcessor extends Object*)
TYPE
  GDFormInputProcessor* = POINTER TO GDFormInputProcessorDesc;
  GDFormInputProcessorDesc* = RECORD (ObjectDesc)
  END;
VAR
  GDFormInputProcessor9090sinit: BOOLEAN;
  GDFormInputProcessor9090sv90instance*: Object;
PROCEDURE GDFormInputProcessor9090sget90instance*(): Object; BEGIN GDFormInputProcessor9090clinit(); RETURN GDFormInputProcessor9090sv90instance END GDFormInputProcessor9090sget90instance;
PROCEDURE GDFormInputProcessor9090sset90instance*(v: Object): Object; BEGIN GDFormInputProcessor9090clinit(); GDFormInputProcessor9090sv90instance := v; RETURN v END GDFormInputProcessor9090sset90instance;
PROCEDURE GDFormInputProcessor9090clinit*();
BEGIN
    IF GDFormInputProcessor9090sinit THEN RETURN END;
    GDFormInputProcessor9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDFormInputProcessor9090sv90instance := GDFormInputProcessor9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDFormInputProcessor9090clinit;
PROCEDURE GDFormInputProcessor9090initFields*(this: GDFormInputProcessor);
BEGIN
END GDFormInputProcessor9090initFields;
PROCEDURE GDFormInputProcessor9090init9009090p*(this: GDFormInputProcessor);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDFormInputProcessor9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDFormInputProcessor9090init9009090p;
PROCEDURE GDFormInputProcessor9090new9009090p*(): Object;
  VAR this: GDFormInputProcessor;
BEGIN
    GDFormInputProcessor9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDFormInputProcessor9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDFormInputProcessor9090new9009090p;
PROCEDURE GDFormInputProcessor9090s90getInstance9009090p*(): Object;
BEGIN
    GDFormInputProcessor9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDFormInputProcessor9090sget90instance();
    RETURN NIL;
END GDFormInputProcessor9090s90getInstance9009090p;
(*jparams GDFormInputProcessor__m_append_1__pO_rV GDFormInput*)
PROCEDURE (VAR this: GDFormInputProcessorDesc) m90append9019090pO90rV*(l90gdFormInput: Object);
BEGIN
END m90append9019090pO90rV;
PROCEDURE (VAR this: GDFormInputProcessorDesc) m90open9009090p90rV*();
BEGIN
END m90open9009090p90rV;
PROCEDURE (VAR this: GDFormInputProcessorDesc) m90close9009090p90rV*();
BEGIN
END m90close9009090p90rV;
PROCEDURE (VAR this: GDFormInputProcessorDesc) m90reset9009090p90rV*();
BEGIN
END m90reset9009090p90rV;

