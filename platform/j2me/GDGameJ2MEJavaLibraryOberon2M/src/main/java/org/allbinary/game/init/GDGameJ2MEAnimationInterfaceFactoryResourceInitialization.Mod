(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.init*)

(*jclass GDGameJ2MEAnimationInterfaceFactoryResourceInitialization extends ResourceInitialization*)
TYPE
  GDGameJ2MEAnimationInterfaceFactoryResourceInitialization* = POINTER TO GDGameJ2MEAnimationInterfaceFactoryResourceInitializationDesc;
  GDGameJ2MEAnimationInterfaceFactoryResourceInitializationDesc* = RECORD (ResourceInitializationDesc)
  END;
VAR
  GDGameJ2MEAnimationInterfaceFactoryResourceInitialization9090sinit: BOOLEAN;
PROCEDURE GDGameJ2MEAnimationInterfaceFactoryResourceInitialization9090clinit*();
BEGIN
    IF GDGameJ2MEAnimationInterfaceFactoryResourceInitialization9090sinit THEN RETURN END;
    GDGameJ2MEAnimationInterfaceFactoryResourceInitialization9090sinit := TRUE;
    ResourceInitialization9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDGameJ2MEAnimationInterfaceFactoryResourceInitialization9090clinit;
PROCEDURE GDGameJ2MEAnimationInterfaceFactoryResourceInitialization9090initFields*(this: GDGameJ2MEAnimationInterfaceFactoryResourceInitialization);
BEGIN
END GDGameJ2MEAnimationInterfaceFactoryResourceInitialization9090initFields;
PROCEDURE GDGameJ2MEAnimationInterfaceFactoryResourceInitialization9090init9009090p*(this: GDGameJ2MEAnimationInterfaceFactoryResourceInitialization);
BEGIN
    ResourceInitialization9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDGameJ2MEAnimationInterfaceFactoryResourceInitialization9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDGameJ2MEAnimationInterfaceFactoryResourceInitialization9090init9009090p;
PROCEDURE GDGameJ2MEAnimationInterfaceFactoryResourceInitialization9090new9009090p*(): Object;
  VAR this: GDGameJ2MEAnimationInterfaceFactoryResourceInitialization;
BEGIN
    GDGameJ2MEAnimationInterfaceFactoryResourceInitialization9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDGameJ2MEAnimationInterfaceFactoryResourceInitialization9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGameJ2MEAnimationInterfaceFactoryResourceInitialization9090new9009090p;
PROCEDURE (VAR this: GDGameJ2MEAnimationInterfaceFactoryResourceInitializationDesc) m90init9009090p90rV*();
BEGIN
        jm90add9019090hO9090cFeaturedAnimationInterfaceFactoryInterfaceFactory(FeaturedAnimationInterfaceFactoryInterfaceFactory9090s90getInstance9009090h(), TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory9090s90createFactory9009090h());
        IF jr90exc # NIL THEN RETURN END;
        jm90add9019090hO9090cFeaturedAnimationInterfaceFactoryInterfaceFactory(FeaturedAnimationInterfaceFactoryInterfaceFactory9090s90getInstance9009090h(), GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory9090new9019090hT(GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090sget90DEFAULT90EARLY90IMAGE90ANIMATIONS()));
        IF jr90exc # NIL THEN RETURN END;
        jm90add9019090hO9090cFeaturedAnimationInterfaceFactoryInterfaceFactory(FeaturedAnimationInterfaceFactoryInterfaceFactory9090s90getInstance9009090h(), TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory9090new9009090h());
        IF jr90exc # NIL THEN RETURN END;
        jm90add9019090hO9090cFeaturedAnimationInterfaceFactoryInterfaceFactory(FeaturedAnimationInterfaceFactoryInterfaceFactory9090s90getInstance9009090h(), GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory9090new9009090h());
        IF jr90exc # NIL THEN RETURN END;
END m90init9009090p90rV;

