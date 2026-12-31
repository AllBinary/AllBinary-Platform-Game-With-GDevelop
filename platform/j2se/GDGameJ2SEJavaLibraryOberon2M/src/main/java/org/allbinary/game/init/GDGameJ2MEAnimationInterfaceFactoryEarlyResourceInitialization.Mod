(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.init*)

(*jclass GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization extends ResourceInitialization*)
TYPE
  GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization* = POINTER TO GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitializationDesc;
  GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitializationDesc* = RECORD (ResourceInitializationDesc)
  END;
VAR
  GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization9090sinit: BOOLEAN;
PROCEDURE GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization9090clinit*();
BEGIN
    IF GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization9090sinit THEN RETURN END;
    GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization9090sinit := TRUE;
    ResourceInitialization9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization9090clinit;
PROCEDURE GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization9090initFields*(this: GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization);
BEGIN
END GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization9090initFields;
PROCEDURE GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization9090init9009090p*(this: GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization);
BEGIN
    ResourceInitialization9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization9090init9009090p;
PROCEDURE GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization9090new9009090p*(): Object;
  VAR this: GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization;
BEGIN
    GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization9090new9009090p;
PROCEDURE (VAR this: GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitializationDesc) m90init9009090p90rV*();
  VAR
    l90featuredAnimationInterfaceFactoryInterfaceFactory: Object;
BEGIN
        l90featuredAnimationInterfaceFactoryInterfaceFactory := FeaturedAnimationInterfaceFactoryInterfaceFactory9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        jm90add9019090hO9090cFeaturedAnimationInterfaceFactoryInterfaceFactory(l90featuredAnimationInterfaceFactoryInterfaceFactory, GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090new9019090hT(GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090sget90DEFAULT90EARLY90IMAGE90ANIMATIONS()));
        IF jr90exc # NIL THEN RETURN END;
        jm90add9019090hO9090cFeaturedAnimationInterfaceFactoryInterfaceFactory(l90featuredAnimationInterfaceFactoryInterfaceFactory, GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory9090new9009090h());
        IF jr90exc # NIL THEN RETURN END;
END m90init9009090p90rV;

