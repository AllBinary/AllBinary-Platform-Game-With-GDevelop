(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.init*)

(*jclass GDGameStaticInitializerFactory extends BasicBuildGameInitializerFactory*)
TYPE
  GDGameStaticInitializerFactory* = POINTER TO GDGameStaticInitializerFactoryDesc;
  GDGameStaticInitializerFactoryDesc* = RECORD (BasicBuildGameInitializerFactoryDesc)
  END;
VAR
  GDGameStaticInitializerFactory9090sinit: BOOLEAN;
  GDGameStaticInitializerFactory9090sv90STATIC*: Object;
PROCEDURE GDGameStaticInitializerFactory9090sget90STATIC*(): Object; BEGIN GDGameStaticInitializerFactory9090clinit(); RETURN GDGameStaticInitializerFactory9090sv90STATIC END GDGameStaticInitializerFactory9090sget90STATIC;
PROCEDURE GDGameStaticInitializerFactory9090sset90STATIC*(v: Object): Object; BEGIN GDGameStaticInitializerFactory9090clinit(); GDGameStaticInitializerFactory9090sv90STATIC := v; RETURN v END GDGameStaticInitializerFactory9090sset90STATIC;
PROCEDURE GDGameStaticInitializerFactory9090clinit*();
BEGIN
    IF GDGameStaticInitializerFactory9090sinit THEN RETURN END;
    GDGameStaticInitializerFactory9090sinit := TRUE;
    BasicBuildGameInitializerFactory9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDGameStaticInitializerFactory9090sv90STATIC := J2MEGDGameStaticInitializer9090new9029090hAOI(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90newObjArray(4), 0, GDGameJ2MEEarlyResourceInitialization9090new9009090h()), 1, GDGameResourceInitialization9090new9009090h()), 2, GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization9090new9009090h()), 3, GDGameJ2MEAnimationInterfaceFactoryResourceInitialization9090new9009090h()), 15);
    IF jr90exc # NIL THEN RETURN END;
END GDGameStaticInitializerFactory9090clinit;
PROCEDURE GDGameStaticInitializerFactory9090initFields*(this: GDGameStaticInitializerFactory);
BEGIN
END GDGameStaticInitializerFactory9090initFields;
PROCEDURE GDGameStaticInitializerFactory9090init9009090p*(this: GDGameStaticInitializerFactory);
BEGIN
    BasicBuildGameInitializerFactory9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDGameStaticInitializerFactory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDGameStaticInitializerFactory9090init9009090p;
PROCEDURE GDGameStaticInitializerFactory9090new9009090p*(): Object;
  VAR this: GDGameStaticInitializerFactory;
BEGIN
    GDGameStaticInitializerFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDGameStaticInitializerFactory9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGameStaticInitializerFactory9090new9009090p;
PROCEDURE (VAR this: GDGameStaticInitializerFactoryDesc) m90getInstance9009090p90rO*(): Object;
BEGIN
        RETURN GDGameStaticInitializerFactory9090sget90STATIC();
    RETURN NIL;
END m90getInstance9009090p90rO;

