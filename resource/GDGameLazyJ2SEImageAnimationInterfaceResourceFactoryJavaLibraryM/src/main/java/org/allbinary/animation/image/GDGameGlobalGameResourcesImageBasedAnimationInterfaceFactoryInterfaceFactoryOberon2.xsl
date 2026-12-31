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
<xsl:when test="true()"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.animation.image*)

(*jclass GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory extends BaseResourceAnimationInterfaceFactoryInterfaceFactory*)
TYPE
  GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory* = POINTER TO GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc;
  GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc* = RECORD (BaseResourceAnimationInterfaceFactoryInterfaceFactoryDesc)
    f90pointFactory*: Object;
    f90specialAnimationResources*: Object;
    f90scale*: REAL;
    f90NaN*: INTEGER;
    f90angleIncrement*: INTEGER;
    f90sequenceArray*: JIntArray;
  END;
VAR
  GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090sinit: BOOLEAN;
PROCEDURE GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090clinit*();
BEGIN
    IF GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090sinit THEN RETURN END;
    GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090sinit := TRUE;
    BaseResourceAnimationInterfaceFactoryInterfaceFactory9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090clinit;
PROCEDURE GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090initFields*(this: GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory);
BEGIN
    this.f90pointFactory := PointFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90specialAnimationResources := GDGlobalSpecialAnimationResources9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90scale := jm90getGameScale9039090hFFF9090cGDConfig(GDConfig9090s90getInstance9009090h(), 1.0E0, 1.0E0, 1.0E0);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NaN := 0;
    this.f90angleIncrement := 1;
    this.f90sequenceArray := jr90putInt(jr90newIntArray(1), 0, (-1));
    IF jr90exc # NIL THEN RETURN END;
END GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090initFields;
PROCEDURE GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090init9009090p*(this: GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory);
BEGIN
        BaseResourceAnimationInterfaceFactoryInterfaceFactory9090init9049090hTOOO(this, jr90str("Game Image Animations"), jm90createHashtable9009090h9090cStdUtil(StdUtil9090s90getInstance9009090h()), jm90createHashtable9009090h9090cStdUtil(StdUtil9090s90getInstance9009090h()), jm90createHashtable9009090h9090cStdUtil(StdUtil9090s90getInstance9009090h()));
        IF jr90exc # NIL THEN RETURN END;
        GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
END GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090init9009090p;
PROCEDURE GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090new9009090p*(): Object;
  VAR this: GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory;
BEGIN
    GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090new9009090p;
PROCEDURE (VAR this: GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90init9019090pI90rV*(l90level: INTEGER);
BEGIN
        GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90init9029090hOI(this.jself, ImageCacheFactory9090s90getInstance9009090h(), l90level);
        IF jr90exc # NIL THEN RETURN END;
END m90init9019090pI90rV;
(*jparams GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_init_2__pOI_rV ImageCache,_*)
PROCEDURE (VAR this: GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90init9029090pOI90rV*(l90imageCache: Object; l90level: INTEGER);
  VAR
    l90e: Object;
    jres90N77283: Object;
    jexc90N77283: Object;
    jtbrk90N77283: BOOLEAN;
    jtcont90N77283: BOOLEAN;
  PROCEDURE jtry90N77283();
  BEGIN
  END jtry90N77283;
BEGIN
        IF GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090u90isInitialized9009090h(this.jself) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jtbrk90N77283 := FALSE; jtcont90N77283 := FALSE; jres90N77283 := NIL;
        jtry90N77283(); jres90N77283 := jr90takeExc();
        IF jres90N77283 # NIL THEN
            jexc90N77283 := jr90excObj(jres90N77283);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N77283) THEN
                l90e := jexc90N77283;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N77283);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090super90init9019090hI(this.jself, l90level);
        IF jr90exc # NIL THEN RETURN END;
END m90init9029090pOI90rV;
PROCEDURE (VAR this: GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90isLoadingLevel9019090pI90rZ*(l90level: INTEGER): BOOLEAN;
BEGIN
        IF (l90level = jm90getLevel9009090h9090cResourceLoadingLevel(jgetf90LOAD90GAME9090cResourceLoadingLevelFactory(ResourceLoadingLevelFactory9090s90getInstance9009090h()))) THEN
            RETURN TRUE;
        ELSE
            RETURN GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090super90isLoadingLevel9019090hI(this.jself, l90level);
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
    RETURN FALSE;
END m90isLoadingLevel9019090pI90rZ;
PROCEDURE (VAR this: GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90isFeature9009090p90rZ*(): BOOLEAN;
  VAR
    l90features: Object;
BEGIN
        l90features := Features9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF ((jm90isFeature9019090hO9090cFeatures(l90features, jgetf90IMAGE90GRAPHICS9090cGraphicsFeatureFactory(GraphicsFeatureFactory9090s90getInstance9009090h())) &amp; jm90isFeature9019090hO9090cFeatures(l90features, jgetf90IMAGE90TO90ARRAY90GRAPHICS9090cGraphicsFeatureFactory(GraphicsFeatureFactory9090s90getInstance9009090h()))) &amp; (~jm90isDefault9019090hO9090cFeatures(l90features, jgetf90OPENGL9090cOpenGLFeatureFactory(OpenGLFeatureFactory9090s90getInstance9009090h())))) THEN
            RETURN TRUE;
        ELSE
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
    RETURN FALSE;
END m90isFeature9009090p90rZ;
PROCEDURE (VAR this: GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDesc) m90addRectangles9009090p90rV*();
BEGIN
END m90addRectangles9009090p90rV;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
