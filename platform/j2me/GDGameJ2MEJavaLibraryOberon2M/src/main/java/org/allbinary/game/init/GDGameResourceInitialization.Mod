(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.init*)

(*jclass GDGameResourceInitialization extends ResourceInitialization*)
TYPE
  GDGameResourceInitialization* = POINTER TO GDGameResourceInitializationDesc;
  GDGameResourceInitializationDesc* = RECORD (ResourceInitializationDesc)
  END;
VAR
  GDGameResourceInitialization9090sinit: BOOLEAN;
PROCEDURE GDGameResourceInitialization9090clinit*();
BEGIN
    IF GDGameResourceInitialization9090sinit THEN RETURN END;
    GDGameResourceInitialization9090sinit := TRUE;
    ResourceInitialization9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDGameResourceInitialization9090clinit;
PROCEDURE GDGameResourceInitialization9090initFields*(this: GDGameResourceInitialization);
BEGIN
END GDGameResourceInitialization9090initFields;
PROCEDURE GDGameResourceInitialization9090init9009090p*(this: GDGameResourceInitialization);
BEGIN
    ResourceInitialization9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDGameResourceInitialization9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDGameResourceInitialization9090init9009090p;
PROCEDURE GDGameResourceInitialization9090new9009090p*(): Object;
  VAR this: GDGameResourceInitialization;
BEGIN
    GDGameResourceInitialization9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDGameResourceInitialization9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGameResourceInitialization9090new9009090p;
PROCEDURE (VAR this: GDGameResourceInitializationDesc) m90init9009090p90rV*();
BEGIN
        GDGameResourceInitialization9090super90init9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
END m90init9009090p90rV;

