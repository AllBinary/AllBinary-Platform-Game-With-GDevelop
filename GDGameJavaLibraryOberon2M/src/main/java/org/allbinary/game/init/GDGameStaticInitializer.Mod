(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.init*)

(*jclass GDGameStaticInitializer extends CommonGameInitialization*)
TYPE
  GDGameStaticInitializer* = POINTER TO GDGameStaticInitializerDesc;
  GDGameStaticInitializerDesc* = RECORD (CommonGameInitializationDesc)
  END;
VAR
  GDGameStaticInitializer9090sinit: BOOLEAN;
PROCEDURE GDGameStaticInitializer9090clinit*();
BEGIN
    IF GDGameStaticInitializer9090sinit THEN RETURN END;
    GDGameStaticInitializer9090sinit := TRUE;
    CommonGameInitialization9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDGameStaticInitializer9090clinit;
PROCEDURE GDGameStaticInitializer9090initFields*(this: GDGameStaticInitializer);
BEGIN
END GDGameStaticInitializer9090initFields;
PROCEDURE GDGameStaticInitializer9090init9029090pAOI*(this: GDGameStaticInitializer; l90resourceInitializationArray: JObjArray; l90portion: INTEGER);
BEGIN
        CommonGameInitialization9090init9029090hAOI(this, l90resourceInitializationArray, l90portion);
        IF jr90exc # NIL THEN RETURN END;
        GDGameStaticInitializer9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
END GDGameStaticInitializer9090init9029090pAOI;
PROCEDURE GDGameStaticInitializer9090new9029090pAOI*(l90resourceInitializationArray: JObjArray; l90portion: INTEGER): Object;
  VAR this: GDGameStaticInitializer;
BEGIN
    GDGameStaticInitializer9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDGameStaticInitializer9090init9029090pAOI(this, l90resourceInitializationArray, l90portion);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGameStaticInitializer9090new9029090pAOI;
PROCEDURE (VAR this: GDGameStaticInitializerDesc) m90initGame9009090p90rV*();
BEGIN
END m90initGame9009090p90rV;

