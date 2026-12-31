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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGlobalsGDResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDGlobalsGDResources extends SpecialAnimation*)
TYPE
  GDGlobalsGDResources* = POINTER TO GDGlobalsGDResourcesDesc;
  GDGlobalsGDResourcesDesc* = RECORD (SpecialAnimationDesc)
    f90basicColorUtil*: Object;
    f90pointFactory*: Object;
    f90smallBasicColorCacheFactory*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90specialAnimationResources*: Object;
    f90animationInterfaceFactoryInterfaceFactory*: Object;
  END;
VAR
  GDGlobalsGDResources9090sinit: BOOLEAN;
  GDGlobalsGDResources9090sv90instance*: Object;
PROCEDURE GDGlobalsGDResources9090sget90instance*(): Object; BEGIN GDGlobalsGDResources9090clinit(); RETURN GDGlobalsGDResources9090sv90instance END GDGlobalsGDResources9090sget90instance;
PROCEDURE GDGlobalsGDResources9090sset90instance*(v: Object): Object; BEGIN GDGlobalsGDResources9090clinit(); GDGlobalsGDResources9090sv90instance := v; RETURN v END GDGlobalsGDResources9090sset90instance;
PROCEDURE GDGlobalsGDResources9090clinit*();
BEGIN
    IF GDGlobalsGDResources9090sinit THEN RETURN END;
    GDGlobalsGDResources9090sinit := TRUE;
    SpecialAnimation9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDGlobalsGDResources9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GDGlobalsGDResources9090clinit;
PROCEDURE GDGlobalsGDResources9090initFields*(this: GDGlobalsGDResources);
BEGIN
    this.f90basicColorUtil := BasicColorUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90pointFactory := PointFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90smallBasicColorCacheFactory := SmallBasicColorCacheFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90specialAnimationResources := GDGlobalSpecialAnimationResources9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90animationInterfaceFactoryInterfaceFactory := GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDGlobalsGDResources9090initFields;
PROCEDURE GDGlobalsGDResources9090s90getInstanceOrCreate9009090p*(): Object;
BEGIN
    GDGlobalsGDResources9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GDGlobalsGDResources9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GDGlobalsGDResources9090sget90instance(), GDGlobalsGDResources9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GDGlobalsGDResources(GDGlobalsGDResources9090sget90instance());
    RETURN NIL;
END GDGlobalsGDResources9090s90getInstanceOrCreate9009090p;
PROCEDURE GDGlobalsGDResources9090s90getInstance9009090p*(): Object;
BEGIN
    GDGlobalsGDResources9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GDGlobalsGDResources(GDGlobalsGDResources9090sget90instance());
    RETURN NIL;
END GDGlobalsGDResources9090s90getInstance9009090p;
PROCEDURE GDGlobalsGDResources9090init9009090p*(this: GDGlobalsGDResources);
  VAR
    l90features: Object;
    l90openGLFeatureFactory: Object;
    l90isThreed: BOOLEAN;
    l90scale: REAL;
    l90colorAsInt: INTEGER;
    l90basicColor: Object;
    l90size: INTEGER;
BEGIN
        SpecialAnimation9090init9019090hO(this, AnimationBehavior9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        GDGlobalsGDResources9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90START9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
        IF jr90exc # NIL THEN RETURN END;
        l90features := Features9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90openGLFeatureFactory := OpenGLFeatureFactory9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90isThreed := FALSE;
        IF (jm90isFeature9019090hO9090cFeatures(l90features, jgetf90OPENGL902D90AND903D9090cOpenGLFeatureFactory(l90openGLFeatureFactory)) OR jm90isFeature9019090hO9090cFeatures(l90features, jgetf90OPENGL903D9090cOpenGLFeatureFactory(l90openGLFeatureFactory))) THEN
            l90isThreed := TRUE;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90init9019090hI9090cGDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f90animationInterfaceFactoryInterfaceFactory, (-1));
        IF jr90exc # NIL THEN RETURN END;
        l90scale := jm90getGameScale9039090hFFF9090cGDConfig(GDConfig9090s90getInstance9009090h(), 1.0E0, 1.0E0, 1.0E0);
        IF jr90exc # NIL THEN RETURN END;
        l90colorAsInt := 0;
        
        l90size := 0;
        jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90END9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
        IF jr90exc # NIL THEN RETURN END;
END GDGlobalsGDResources9090init9009090p;
PROCEDURE GDGlobalsGDResources9090new9009090p*(): Object;
  VAR this: GDGlobalsGDResources;
BEGIN
    GDGlobalsGDResources9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDGlobalsGDResources9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGlobalsGDResources9090new9009090p;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
