(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layout*)

(*jclass GDInitialVariables extends Object*)
TYPE
  GDInitialVariables* = POINTER TO GDInitialVariablesDesc;
  GDInitialVariablesDesc* = RECORD (ObjectDesc)
  END;
VAR
  GDInitialVariables9090sinit: BOOLEAN;
  GDInitialVariables9090sv90instance*: Object;
PROCEDURE GDInitialVariables9090sget90instance*(): Object; BEGIN GDInitialVariables9090clinit(); RETURN GDInitialVariables9090sv90instance END GDInitialVariables9090sget90instance;
PROCEDURE GDInitialVariables9090sset90instance*(v: Object): Object; BEGIN GDInitialVariables9090clinit(); GDInitialVariables9090sv90instance := v; RETURN v END GDInitialVariables9090sset90instance;
PROCEDURE GDInitialVariables9090clinit*();
BEGIN
    IF GDInitialVariables9090sinit THEN RETURN END;
    GDInitialVariables9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDInitialVariables9090sv90instance := GDInitialVariables9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDInitialVariables9090clinit;
PROCEDURE GDInitialVariables9090initFields*(this: GDInitialVariables);
BEGIN
END GDInitialVariables9090initFields;
PROCEDURE GDInitialVariables9090init9009090p*(this: GDInitialVariables);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDInitialVariables9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDInitialVariables9090init9009090p;
PROCEDURE GDInitialVariables9090new9009090p*(): Object;
  VAR this: GDInitialVariables;
BEGIN
    GDInitialVariables9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDInitialVariables9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDInitialVariables9090new9009090p;
PROCEDURE GDInitialVariables9090s90getInstance9009090p*(): Object;
BEGIN
    GDInitialVariables9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDInitialVariables9090sget90instance();
    RETURN NIL;
END GDInitialVariables9090s90getInstance9009090p;
PROCEDURE (VAR this: GDInitialVariablesDesc) m90reset9009090p90rV*();
BEGIN
END m90reset9009090p90rV;

