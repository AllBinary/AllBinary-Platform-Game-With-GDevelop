<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="roots" select="$scene | /game/externalLayouts[associatedLayout = $scene/name] | /game/externalEvents[associatedLayout = $scene/name]"/>
<xsl:variable name="events" select="$roots//events"/>
<xsl:variable name="actions" select="$events/actions"/>
<xsl:variable name="conditions" select="$events/conditions | $events/whileConditions | $events/conditions//subInstructions"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.animation.image*)

(*jclass GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory extends BaseResourceAnimationInterfaceFactoryInterfaceFactory*)
TYPE
  GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory* = POINTER TO GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc;
  GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc* = RECORD (BaseResourceAnimationInterfaceFactoryInterfaceFactoryDesc)
    f90pointFactory*: Object;
    f90specialAnimationResources*: Object;
    f90scale*: REAL;
    f90halfScale*: REAL;
    f90scaleTouchButtons*: REAL;
    f90animationScale*: INTEGER;
  END;
VAR
  GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090sinit: BOOLEAN;
PROCEDURE GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090clinit*();
BEGIN
    IF GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090sinit THEN RETURN END;
    GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090sinit := TRUE;
    BaseResourceAnimationInterfaceFactoryInterfaceFactory9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090clinit;
PROCEDURE GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090initFields*(this: GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory);
BEGIN
    this.f90pointFactory := PointFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90specialAnimationResources := GD0SpecialAnimationResources9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90scale := jgetf90scale9090cGD0LayoutUtil(GD0LayoutUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
    this.f90halfScale := ((this.f90scale) / jr90d2f(jr90d(2.0E0)));
    IF jr90exc # NIL THEN RETURN END;
    this.f90scaleTouchButtons := 1.0E0;
    this.f90animationScale := 1;
END GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090initFields;
PROCEDURE GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090init9039090pOOO*(this: GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory; l90hashtable: Object; l90rectangleHashtable: Object; l90rectangleArrayHashtable: Object);
BEGIN
        BaseResourceAnimationInterfaceFactoryInterfaceFactory9090init9049090hTOOO(this, jr90str("Game Image Animations"), l90hashtable, l90rectangleHashtable, l90rectangleArrayHashtable);
        IF jr90exc # NIL THEN RETURN END;
        GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
END GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090init9039090pOOO;
PROCEDURE GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090new9039090pOOO*(l90hashtable: Object; l90rectangleHashtable: Object; l90rectangleArrayHashtable: Object): Object;
  VAR this: GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory;
BEGIN
    GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090init9039090pOOO(this, l90hashtable, l90rectangleHashtable, l90rectangleArrayHashtable);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090new9039090pOOO;
PROCEDURE (VAR this: GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90init9019090pI90rV*(l90level: INTEGER);
BEGIN
        GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90init9029090hOI(this.jself, ImageCacheFactory9090s90getInstance9009090h(), l90level);
        IF jr90exc # NIL THEN RETURN END;
END m90init9019090pI90rV;
(*jparams GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_init_2__pOI_rV ImageCache,_*)
PROCEDURE (VAR this: GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90init9029090pOI90rV*(l90imageCache: Object; l90level: INTEGER);
  VAR
    l90NaN: INTEGER;
    l90angleIncrement: INTEGER;
    l90e: Object;
    jres90N76675: Object;
    jexc90N76675: Object;
    jtbrk90N76675: BOOLEAN;
    jtcont90N76675: BOOLEAN;
  PROCEDURE jtry90N76675();
  BEGIN
            l90NaN := 0;
            l90angleIncrement := 1;
  END jtry90N76675;
BEGIN
        IF GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90isInitialized9009090h(this.jself) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jtbrk90N76675 := FALSE; jtcont90N76675 := FALSE; jres90N76675 := NIL;
        jtry90N76675(); jres90N76675 := jr90takeExc();
        IF jres90N76675 # NIL THEN
            jexc90N76675 := jr90excObj(jres90N76675);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N76675) THEN
                l90e := jexc90N76675;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N76675);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090super90init9019090hI(this.jself, l90level);
        IF jr90exc # NIL THEN RETURN END;
END m90init9029090pOI90rV;
PROCEDURE (VAR this: GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90isLoadingLevel9019090pI90rZ*(l90level: INTEGER): BOOLEAN;
BEGIN
        IF (l90level = 1) THEN
            RETURN TRUE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN FALSE;
    RETURN FALSE;
END m90isLoadingLevel9019090pI90rZ;
PROCEDURE (VAR this: GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90isFeature9009090p90rZ*(): BOOLEAN;
  VAR
    l90features: Object;
    l90graphicsFeatureFactory: Object;
    l90openGLFeatureFactory: Object;
BEGIN
        l90features := Features9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90graphicsFeatureFactory := GraphicsFeatureFactory9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90openGLFeatureFactory := OpenGLFeatureFactory9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (((jm90isFeature9019090hO9090cFeatures(l90features, jgetf90IMAGE90GRAPHICS9090cGraphicsFeatureFactory(l90graphicsFeatureFactory)) &amp; jm90isFeature9019090hO9090cFeatures(l90features, jgetf90IMAGE90TO90ARRAY90GRAPHICS9090cGraphicsFeatureFactory(l90graphicsFeatureFactory))) &amp; jm90isDefault9019090hO9090cFeatures(l90features, jgetf90OPENGL9090cOpenGLFeatureFactory(l90openGLFeatureFactory))) &amp; ((jm90isFeature9019090hO9090cFeatures(l90features, jgetf90OPENGL902D90AND903D9090cOpenGLFeatureFactory(l90openGLFeatureFactory)) OR jm90isFeature9019090hO9090cFeatures(l90features, jgetf90OPENGL903D9090cOpenGLFeatureFactory(l90openGLFeatureFactory))))) THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
    RETURN FALSE;
END m90isFeature9009090p90rZ;
PROCEDURE (VAR this: GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90addRectangles9009090p90rV*();
BEGIN
END m90addRectangles9009090p90rV;

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.animation.image*)

(*jclass GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory extends BaseResourceAnimationInterfaceFactoryInterfaceFactory*)
TYPE
  GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory* = POINTER TO GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc;
  GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc* = RECORD (BaseResourceAnimationInterfaceFactoryInterfaceFactoryDesc)
    f90pointFactory*: Object;
    f90specialAnimationResources*: Object;
    f90scale*: REAL;
    f90halfScale*: REAL;
    f90scaleTouchButtons*: REAL;
    f90animationScale*: INTEGER;
  END;
VAR
  GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090sinit: BOOLEAN;
PROCEDURE GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090clinit*();
BEGIN
    IF GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090sinit THEN RETURN END;
    GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090sinit := TRUE;
    BaseResourceAnimationInterfaceFactoryInterfaceFactory9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090clinit;
PROCEDURE GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090initFields*(this: GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory);
BEGIN
    this.f90pointFactory := PointFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90specialAnimationResources := GD1SpecialAnimationResources9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90scale := jgetf90scale9090cGD1LayoutUtil(GD1LayoutUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
    this.f90halfScale := ((this.f90scale) / jr90d2f(jr90d(2.0E0)));
    IF jr90exc # NIL THEN RETURN END;
    this.f90scaleTouchButtons := jm90getGameScale9039090hFFF9090cGDConfig(GDConfig9090s90getInstance9009090h(), 1.0E0, 1.0E0, 1.0E0);
    IF jr90exc # NIL THEN RETURN END;
    this.f90animationScale := 1;
END GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090initFields;
PROCEDURE GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090init9039090pOOO*(this: GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory; l90hashtable: Object; l90rectangleHashtable: Object; l90rectangleArrayHashtable: Object);
BEGIN
        BaseResourceAnimationInterfaceFactoryInterfaceFactory9090init9049090hTOOO(this, jr90str("Game Image Animations"), l90hashtable, l90rectangleHashtable, l90rectangleArrayHashtable);
        IF jr90exc # NIL THEN RETURN END;
        GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
END GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090init9039090pOOO;
PROCEDURE GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090new9039090pOOO*(l90hashtable: Object; l90rectangleHashtable: Object; l90rectangleArrayHashtable: Object): Object;
  VAR this: GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory;
BEGIN
    GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090init9039090pOOO(this, l90hashtable, l90rectangleHashtable, l90rectangleArrayHashtable);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090new9039090pOOO;
PROCEDURE (VAR this: GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90init9019090pI90rV*(l90level: INTEGER);
BEGIN
        GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90init9029090hOI(this.jself, ImageCacheFactory9090s90getInstance9009090h(), l90level);
        IF jr90exc # NIL THEN RETURN END;
END m90init9019090pI90rV;
(*jparams GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_init_2__pOI_rV ImageCache,_*)
PROCEDURE (VAR this: GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90init9029090pOI90rV*(l90imageCache: Object; l90level: INTEGER);
  VAR
    l90NaN: INTEGER;
    l90angleIncrement: INTEGER;
    l90e: Object;
    jres90N76486: Object;
    jexc90N76486: Object;
    jtbrk90N76486: BOOLEAN;
    jtcont90N76486: BOOLEAN;
  PROCEDURE jtry90N76486();
  BEGIN
            l90NaN := 0;
            l90angleIncrement := 1;
  END jtry90N76486;
BEGIN
        IF GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90isInitialized9009090h(this.jself) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jtbrk90N76486 := FALSE; jtcont90N76486 := FALSE; jres90N76486 := NIL;
        jtry90N76486(); jres90N76486 := jr90takeExc();
        IF jres90N76486 # NIL THEN
            jexc90N76486 := jr90excObj(jres90N76486);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N76486) THEN
                l90e := jexc90N76486;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N76486);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090super90init9019090hI(this.jself, l90level);
        IF jr90exc # NIL THEN RETURN END;
END m90init9029090pOI90rV;
PROCEDURE (VAR this: GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90isLoadingLevel9019090pI90rZ*(l90level: INTEGER): BOOLEAN;
BEGIN
        IF (l90level = 1) THEN
            RETURN TRUE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN FALSE;
    RETURN FALSE;
END m90isLoadingLevel9019090pI90rZ;
PROCEDURE (VAR this: GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90isFeature9009090p90rZ*(): BOOLEAN;
  VAR
    l90features: Object;
    l90graphicsFeatureFactory: Object;
    l90openGLFeatureFactory: Object;
BEGIN
        l90features := Features9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90graphicsFeatureFactory := GraphicsFeatureFactory9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90openGLFeatureFactory := OpenGLFeatureFactory9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (((jm90isFeature9019090hO9090cFeatures(l90features, jgetf90IMAGE90GRAPHICS9090cGraphicsFeatureFactory(l90graphicsFeatureFactory)) &amp; jm90isFeature9019090hO9090cFeatures(l90features, jgetf90IMAGE90TO90ARRAY90GRAPHICS9090cGraphicsFeatureFactory(l90graphicsFeatureFactory))) &amp; jm90isDefault9019090hO9090cFeatures(l90features, jgetf90OPENGL9090cOpenGLFeatureFactory(l90openGLFeatureFactory))) &amp; ((jm90isFeature9019090hO9090cFeatures(l90features, jgetf90OPENGL902D90AND903D9090cOpenGLFeatureFactory(l90openGLFeatureFactory)) OR jm90isFeature9019090hO9090cFeatures(l90features, jgetf90OPENGL903D9090cOpenGLFeatureFactory(l90openGLFeatureFactory))))) THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
    RETURN FALSE;
END m90isFeature9009090p90rZ;
PROCEDURE (VAR this: GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90addRectangles9009090p90rV*();
BEGIN
END m90addRectangles9009090p90rV;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
