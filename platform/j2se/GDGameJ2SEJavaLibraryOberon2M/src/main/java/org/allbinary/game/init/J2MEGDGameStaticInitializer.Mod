(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.init*)

(*jclass J2MEGDGameStaticInitializer extends GDGameStaticInitializer*)
TYPE
  J2MEGDGameStaticInitializer* = POINTER TO J2MEGDGameStaticInitializerDesc;
  J2MEGDGameStaticInitializerDesc* = RECORD (GDGameStaticInitializerDesc)
  END;
VAR
  J2MEGDGameStaticInitializer9090sinit: BOOLEAN;
PROCEDURE J2MEGDGameStaticInitializer9090clinit*();
BEGIN
    IF J2MEGDGameStaticInitializer9090sinit THEN RETURN END;
    J2MEGDGameStaticInitializer9090sinit := TRUE;
    GDGameStaticInitializer9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END J2MEGDGameStaticInitializer9090clinit;
PROCEDURE J2MEGDGameStaticInitializer9090initFields*(this: J2MEGDGameStaticInitializer);
BEGIN
END J2MEGDGameStaticInitializer9090initFields;
PROCEDURE J2MEGDGameStaticInitializer9090init9029090pAOI*(this: J2MEGDGameStaticInitializer; l90resourceInitializationArray: JObjArray; l90portion: INTEGER);
BEGIN
        GDGameStaticInitializer9090init9029090hAOI(this, l90resourceInitializationArray, l90portion);
        IF jr90exc # NIL THEN RETURN END;
        J2MEGDGameStaticInitializer9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
END J2MEGDGameStaticInitializer9090init9029090pAOI;
PROCEDURE J2MEGDGameStaticInitializer9090new9029090pAOI*(l90resourceInitializationArray: JObjArray; l90portion: INTEGER): Object;
  VAR this: J2MEGDGameStaticInitializer;
BEGIN
    J2MEGDGameStaticInitializer9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    J2MEGDGameStaticInitializer9090init9029090pAOI(this, l90resourceInitializationArray, l90portion);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END J2MEGDGameStaticInitializer9090new9029090pAOI;
PROCEDURE (VAR this: J2MEGDGameStaticInitializerDesc) m90initFeatureResources9009090p90rV*();
BEGIN
        jm90add9019090hO9090cFeaturedAnimationInterfaceFactoryInterfaceFactory(FeaturedAnimationInterfaceFactoryInterfaceFactory9090s90getInstance9009090h(), GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory9090new9019090hT(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory9090sget90DEFAULT90IMAGE90ANIMATIONS()));
        IF jr90exc # NIL THEN RETURN END;
END m90initFeatureResources9009090p90rV;

