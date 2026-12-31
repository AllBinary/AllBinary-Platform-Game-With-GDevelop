(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.animation.image*)

(*jclass GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory extends GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory*)
TYPE
  GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory* = POINTER TO GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc;
  GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc* = RECORD (GDGameImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc)
  END;
VAR
  GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory9090sinit: BOOLEAN;
PROCEDURE GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory9090clinit*();
BEGIN
    IF GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory9090sinit THEN RETURN END;
    GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory9090sinit := TRUE;
    GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory9090clinit;
PROCEDURE GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory9090initFields*(this: GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory);
BEGIN
END GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory9090initFields;
PROCEDURE GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory9090init9009090p*(this: GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory);
BEGIN
        GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory9090init9019090hT(this, jr90str("OpenGL Image Animations"));
        IF jr90exc # NIL THEN RETURN END;
        GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
END GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory9090init9009090p;
PROCEDURE GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory9090new9009090p*(): Object;
  VAR this: GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory;
BEGIN
    GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory9090new9009090p;
PROCEDURE (VAR this: GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90init9019090pI90rV*(l90level: INTEGER);
BEGIN
        GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory9090super90initImageCache9029090hOI(this.jself, OpenGLImageCacheFactory9090s90getInstance9009090h(), l90level);
        IF jr90exc # NIL THEN RETURN END;
END m90init9019090pI90rV;
PROCEDURE (VAR this: GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90isFeature9009090p90rZ*(): BOOLEAN;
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

