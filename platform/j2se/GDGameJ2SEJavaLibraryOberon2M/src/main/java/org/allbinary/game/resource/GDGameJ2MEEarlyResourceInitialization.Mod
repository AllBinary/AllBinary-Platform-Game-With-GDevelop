(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.resource*)

(*jclass GDGameJ2MEEarlyResourceInitialization extends ResourceInitialization*)
TYPE
  GDGameJ2MEEarlyResourceInitialization* = POINTER TO GDGameJ2MEEarlyResourceInitializationDesc;
  GDGameJ2MEEarlyResourceInitializationDesc* = RECORD (ResourceInitializationDesc)
  END;
VAR
  GDGameJ2MEEarlyResourceInitialization9090sinit: BOOLEAN;
PROCEDURE GDGameJ2MEEarlyResourceInitialization9090clinit*();
BEGIN
    IF GDGameJ2MEEarlyResourceInitialization9090sinit THEN RETURN END;
    GDGameJ2MEEarlyResourceInitialization9090sinit := TRUE;
    ResourceInitialization9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDGameJ2MEEarlyResourceInitialization9090clinit;
PROCEDURE GDGameJ2MEEarlyResourceInitialization9090initFields*(this: GDGameJ2MEEarlyResourceInitialization);
BEGIN
END GDGameJ2MEEarlyResourceInitialization9090initFields;
PROCEDURE GDGameJ2MEEarlyResourceInitialization9090init9009090p*(this: GDGameJ2MEEarlyResourceInitialization);
BEGIN
    ResourceInitialization9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDGameJ2MEEarlyResourceInitialization9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDGameJ2MEEarlyResourceInitialization9090init9009090p;
PROCEDURE GDGameJ2MEEarlyResourceInitialization9090new9009090p*(): Object;
  VAR this: GDGameJ2MEEarlyResourceInitialization;
BEGIN
    GDGameJ2MEEarlyResourceInitialization9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDGameJ2MEEarlyResourceInitialization9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGameJ2MEEarlyResourceInitialization9090new9009090p;
PROCEDURE (VAR this: GDGameJ2MEEarlyResourceInitializationDesc) m90init9009090p90rV*();
BEGIN
        GDGameJ2MEEarlyResourceInitialization9090super90init9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
END m90init9009090p90rV;

