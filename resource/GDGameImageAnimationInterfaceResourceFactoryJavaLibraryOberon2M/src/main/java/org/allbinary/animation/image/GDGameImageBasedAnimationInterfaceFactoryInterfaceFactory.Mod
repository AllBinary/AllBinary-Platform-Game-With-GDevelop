(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.animation.image*)

(*jclass GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory extends BaseResourceAnimationInterfaceFactoryInterfaceFactory*)
TYPE
  GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory* = POINTER TO GDGameImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc;
  GDGameImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc* = RECORD (BaseResourceAnimationInterfaceFactoryInterfaceFactoryDesc)
  END;
VAR
  GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory9090sinit: BOOLEAN;
  GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory9090sv90DEFAULT90IMAGE90ANIMATIONS*: Object;
PROCEDURE GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory9090sget90DEFAULT90IMAGE90ANIMATIONS*(): Object; BEGIN GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory9090clinit(); RETURN GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory9090sv90DEFAULT90IMAGE90ANIMATIONS END GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory9090sget90DEFAULT90IMAGE90ANIMATIONS;
PROCEDURE GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory9090sset90DEFAULT90IMAGE90ANIMATIONS*(v: Object): Object; BEGIN GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory9090clinit(); GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory9090sv90DEFAULT90IMAGE90ANIMATIONS := v; RETURN v END GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory9090sset90DEFAULT90IMAGE90ANIMATIONS;
PROCEDURE GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory9090clinit*();
BEGIN
    IF GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory9090sinit THEN RETURN END;
    GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory9090sinit := TRUE;
    BaseResourceAnimationInterfaceFactoryInterfaceFactory9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory9090sv90DEFAULT90IMAGE90ANIMATIONS := jr90str("Image Animations");
    IF jr90exc # NIL THEN RETURN END;
END GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory9090clinit;
PROCEDURE GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory9090initFields*(this: GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory);
BEGIN
END GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory9090initFields;
PROCEDURE GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory9090init9019090pT*(this: GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory; l90name: Object);
BEGIN
        BaseResourceAnimationInterfaceFactoryInterfaceFactory9090init9049090hTOOO(this, l90name, jm90createHashtable9009090h9090cStdUtil(StdUtil9090s90getInstance9009090h()), jm90createHashtable9009090h9090cStdUtil(StdUtil9090s90getInstance9009090h()), jm90createHashtable9009090h9090cStdUtil(StdUtil9090s90getInstance9009090h()));
        IF jr90exc # NIL THEN RETURN END;
        GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
END GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory9090init9019090pT;
PROCEDURE GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory9090new9019090pT*(l90name: Object): Object;
  VAR this: GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory;
BEGIN
    GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory9090init9019090pT(this, l90name);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory9090new9019090pT;
PROCEDURE (VAR this: GDGameImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90init9019090pI90rV*(l90level: INTEGER);
BEGIN
        GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90initImageCache9029090hOI(this.jself, ImageCacheFactory9090s90getInstance9009090h(), l90level);
        IF jr90exc # NIL THEN RETURN END;
END m90init9019090pI90rV;
(*jparams GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory__m_initImageCache_2__pOI_rV ImageCache,_*)
PROCEDURE (VAR this: GDGameImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90initImageCache9029090pOI90rV*(l90imageCache: Object; l90level: INTEGER);
  VAR
    l90portion: INTEGER;
    l90loadingString: Object;
    l90index: INTEGER;
    l90progressCanvas: Object;
BEGIN
        IF GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90isInitialized9009090h(this.jself) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90portion := 120;
        l90loadingString := jr90concat(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90toString9009090h(this.jself), jr90str(" Loading: "));
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        l90progressCanvas := ProgressCanvasFactory9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        jm90addNormalPortion9029090hIT9090cProgressCanvas(l90progressCanvas, l90portion, jr90concat(l90loadingString, jr90strI(jr90postincI(l90index))));
        IF jr90exc # NIL THEN RETURN END;
        GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90addRectangles9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
        jm90addNormalPortion9029090hIT9090cProgressCanvas(l90progressCanvas, l90portion, jr90concat(l90loadingString, jr90strI(jr90postincI(l90index))));
        IF jr90exc # NIL THEN RETURN END;
        GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory9090super90init9019090hI(this.jself, l90level);
        IF jr90exc # NIL THEN RETURN END;
END m90initImageCache9029090pOI90rV;
PROCEDURE (VAR this: GDGameImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90isLoadingLevel9019090pI90rZ*(l90level: INTEGER): BOOLEAN;
BEGIN
        IF ((l90level > 0) & (l90level < (Integer9090sget90MAX90VALUE() - 100))) THEN
            RETURN TRUE;
        ELSE
            RETURN GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory9090super90isLoadingLevel9019090hI(this.jself, l90level);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
    RETURN FALSE;
END m90isLoadingLevel9019090pI90rZ;
PROCEDURE (VAR this: GDGameImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90isFeature9009090p90rZ*(): BOOLEAN;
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
PROCEDURE (VAR this: GDGameImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90addRectangles9009090p90rV*();
BEGIN
END m90addRectangles9009090p90rV;

