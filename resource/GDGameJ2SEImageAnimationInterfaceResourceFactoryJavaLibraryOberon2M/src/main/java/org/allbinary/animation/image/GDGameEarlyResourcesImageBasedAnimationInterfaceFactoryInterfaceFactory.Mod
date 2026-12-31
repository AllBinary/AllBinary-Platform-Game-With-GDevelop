(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.animation.image*)

(*jclass GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory extends BaseResourceAnimationInterfaceFactoryInterfaceFactory*)
TYPE
  GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory* = POINTER TO GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc;
  GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc* = RECORD (BaseResourceAnimationInterfaceFactoryInterfaceFactoryDesc)
  END;
VAR
  GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090sinit: BOOLEAN;
  GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090sv90DEFAULT90EARLY90IMAGE90ANIMATIONS*: Object;
PROCEDURE GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090sget90DEFAULT90EARLY90IMAGE90ANIMATIONS*(): Object; BEGIN GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090clinit(); RETURN GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090sv90DEFAULT90EARLY90IMAGE90ANIMATIONS END GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090sget90DEFAULT90EARLY90IMAGE90ANIMATIONS;
PROCEDURE GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090sset90DEFAULT90EARLY90IMAGE90ANIMATIONS*(v: Object): Object; BEGIN GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090clinit(); GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090sv90DEFAULT90EARLY90IMAGE90ANIMATIONS := v; RETURN v END GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090sset90DEFAULT90EARLY90IMAGE90ANIMATIONS;
PROCEDURE GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090clinit*();
BEGIN
    IF GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090sinit THEN RETURN END;
    GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090sinit := TRUE;
    BaseResourceAnimationInterfaceFactoryInterfaceFactory9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090sv90DEFAULT90EARLY90IMAGE90ANIMATIONS := jr90str("Early Image Animations");
    IF jr90exc # NIL THEN RETURN END;
END GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090clinit;
PROCEDURE GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090initFields*(this: GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory);
BEGIN
END GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090initFields;
PROCEDURE GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090init9019090pT*(this: GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory; l90name: Object);
BEGIN
        BaseResourceAnimationInterfaceFactoryInterfaceFactory9090init9049090hTOOO(this, l90name, jm90createHashtable9009090h9090cStdUtil(StdUtil9090s90getInstance9009090h()), jm90createHashtable9009090h9090cStdUtil(StdUtil9090s90getInstance9009090h()), jm90createHashtable9009090h9090cStdUtil(StdUtil9090s90getInstance9009090h()));
        IF jr90exc # NIL THEN RETURN END;
        GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
END GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090init9019090pT;
PROCEDURE GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090new9019090pT*(l90name: Object): Object;
  VAR this: GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory;
BEGIN
    GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090init9019090pT(this, l90name);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090new9019090pT;
PROCEDURE (VAR this: GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90init9019090pI90rV*(l90level: INTEGER);
BEGIN
        GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90initImageCache9029090hOI(this.jself, ImageCacheFactory9090s90getInstance9009090h(), l90level);
        IF jr90exc # NIL THEN RETURN END;
END m90init9019090pI90rV;
(*jparams GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_initImageCache_2__pOI_rV ImageCache,_*)
PROCEDURE (VAR this: GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90initImageCache9029090pOI90rV*(l90imageCache: Object; l90level: INTEGER);
BEGIN
        IF GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90isInitialized9009090h(this.jself) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090super90init9019090hI(this.jself, l90level);
        IF jr90exc # NIL THEN RETURN END;
END m90initImageCache9029090pOI90rV;
PROCEDURE (VAR this: GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90isFeature9009090p90rZ*(): BOOLEAN;
  VAR
    l90features: Object;
BEGIN
        l90features := Features9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF ((jm90isFeature9019090hO9090cFeatures(l90features, jgetf90IMAGE90GRAPHICS9090cGraphicsFeatureFactory(GraphicsFeatureFactory9090s90getInstance9009090h())) & jm90isFeature9019090hO9090cFeatures(l90features, jgetf90IMAGE90TO90ARRAY90GRAPHICS9090cGraphicsFeatureFactory(GraphicsFeatureFactory9090s90getInstance9009090h()))) & (~jm90isDefault9019090hO9090cFeatures(l90features, jgetf90OPENGL9090cOpenGLFeatureFactory(OpenGLFeatureFactory9090s90getInstance9009090h())))) THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
    RETURN FALSE;
END m90isFeature9009090p90rZ;
PROCEDURE (VAR this: GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90isLoadingLevel9019090pI90rZ*(l90level: INTEGER): BOOLEAN;
BEGIN
        IF (l90level = jm90getLevel9009090h9090cResourceLoadingLevel(jgetf90LOAD90EARLY9090cResourceLoadingLevelFactory(ResourceLoadingLevelFactory9090s90getInstance9009090h()))) THEN
            RETURN TRUE;
        ELSE
            RETURN GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090super90isLoadingLevel9019090hI(this.jself, l90level);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
    RETURN FALSE;
END m90isLoadingLevel9019090pI90rZ;
PROCEDURE (VAR this: GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90addRectangles9009090p90rV*();
BEGIN
END m90addRectangles9009090p90rV;

