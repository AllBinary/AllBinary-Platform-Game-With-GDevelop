(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.animation.image*)

(*jclass GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory extends GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory*)
TYPE
  GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory* = POINTER TO GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc;
  GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc* = RECORD (GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc)
  END;
VAR
  GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory9090sinit: BOOLEAN;
PROCEDURE GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory9090clinit*();
BEGIN
    IF GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory9090sinit THEN RETURN END;
    GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory9090sinit := TRUE;
    GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory9090clinit;
PROCEDURE GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory9090initFields*(this: GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory);
BEGIN
END GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory9090initFields;
PROCEDURE GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory9090init9009090p*(this: GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory);
BEGIN
        GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090init9019090hT(this, jr90str("Early OpenGL Image Animations"));
        IF jr90exc # NIL THEN RETURN END;
        GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
END GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory9090init9009090p;
PROCEDURE GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory9090new9009090p*(): Object;
  VAR this: GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory;
BEGIN
    GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory9090new9009090p;
PROCEDURE (VAR this: GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90init9019090pI90rV*(l90level: INTEGER);
BEGIN
        GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory9090super90initImageCache9029090hOI(this.jself, OpenGLImageCacheFactory9090s90getInstance9009090h(), l90level);
        IF jr90exc # NIL THEN RETURN END;
END m90init9019090pI90rV;
PROCEDURE (VAR this: GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90isFeature9009090p90rZ*(): BOOLEAN;
  VAR
    l90features: Object;
BEGIN
        l90features := Features9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF ((jm90isFeature9019090hO9090cFeatures(l90features, jgetf90IMAGE90GRAPHICS9090cGraphicsFeatureFactory(GraphicsFeatureFactory9090s90getInstance9009090h())) & jm90isFeature9019090hO9090cFeatures(l90features, jgetf90IMAGE90TO90ARRAY90GRAPHICS9090cGraphicsFeatureFactory(GraphicsFeatureFactory9090s90getInstance9009090h()))) & jm90isDefault9019090hO9090cFeatures(l90features, jgetf90OPENGL9090cOpenGLFeatureFactory(OpenGLFeatureFactory9090s90getInstance9009090h()))) THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
    RETURN FALSE;
END m90isFeature9009090p90rZ;

