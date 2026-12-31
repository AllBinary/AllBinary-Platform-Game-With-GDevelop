(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.resource*)

(*jclass GDGameJ2MEResourceInitialization extends GDGameResourceInitialization*)
TYPE
  GDGameJ2MEResourceInitialization* = POINTER TO GDGameJ2MEResourceInitializationDesc;
  GDGameJ2MEResourceInitializationDesc* = RECORD (GDGameResourceInitializationDesc)
  END;
VAR
  GDGameJ2MEResourceInitialization9090sinit: BOOLEAN;
PROCEDURE GDGameJ2MEResourceInitialization9090clinit*();
BEGIN
    IF GDGameJ2MEResourceInitialization9090sinit THEN RETURN END;
    GDGameJ2MEResourceInitialization9090sinit := TRUE;
    GDGameResourceInitialization9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDGameJ2MEResourceInitialization9090clinit;
PROCEDURE GDGameJ2MEResourceInitialization9090initFields*(this: GDGameJ2MEResourceInitialization);
BEGIN
END GDGameJ2MEResourceInitialization9090initFields;
PROCEDURE GDGameJ2MEResourceInitialization9090init9009090p*(this: GDGameJ2MEResourceInitialization);
BEGIN
    GDGameResourceInitialization9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDGameJ2MEResourceInitialization9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDGameJ2MEResourceInitialization9090init9009090p;
PROCEDURE GDGameJ2MEResourceInitialization9090new9009090p*(): Object;
  VAR this: GDGameJ2MEResourceInitialization;
BEGIN
    GDGameJ2MEResourceInitialization9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDGameJ2MEResourceInitialization9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGameJ2MEResourceInitialization9090new9009090p;
PROCEDURE (VAR this: GDGameJ2MEResourceInitializationDesc) m90init9009090p90rV*();
BEGIN
        GDGameJ2MEResourceInitialization9090super90init9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
END m90init9009090p90rV;

