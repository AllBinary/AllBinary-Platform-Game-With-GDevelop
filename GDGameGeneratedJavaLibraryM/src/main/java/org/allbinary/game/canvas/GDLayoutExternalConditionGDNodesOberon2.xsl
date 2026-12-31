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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutExternalConditionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0SpecialAnimationExternalConditionGDNodes extends SpecialAnimation*)
TYPE
  GD0SpecialAnimationExternalConditionGDNodes* = POINTER TO GD0SpecialAnimationExternalConditionGDNodesDesc;
  GD0SpecialAnimationExternalConditionGDNodesDesc* = RECORD (SpecialAnimationDesc)
    f90stringUtil*: Object;
    f90nullUtil*: Object;
    f90arrayUtil*: Object;
    f90rectangleCollisionUtil*: Object;
    f90basicColorUtil*: Object;
    f90smallBasicColorCacheFactory*: Object;
    f90touchScreenFactory*: Object;
    f90touchMotionGestureFactory*: Object;
    f90gameTickDisplayInfoSingleton*: Object;
    f90gameTickTimeDelayHelper*: Object;
    f90smallIntegerSingletonFactory*: Object;
    f90groupLayerManagerListener*: Object;
    f90gameGlobalsFactory*: Object;
    f90gdNodes*: Object;
    f90gdNodeStatsFactory*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90gdObjectsFactory*: Object;
    f90imageResources*: Object;
  END;
VAR
  GD0SpecialAnimationExternalConditionGDNodes9090sinit: BOOLEAN;
  GD0SpecialAnimationExternalConditionGDNodes9090sv90instance*: Object;
PROCEDURE GD0SpecialAnimationExternalConditionGDNodes9090sget90instance*(): Object; BEGIN GD0SpecialAnimationExternalConditionGDNodes9090clinit(); RETURN GD0SpecialAnimationExternalConditionGDNodes9090sv90instance END GD0SpecialAnimationExternalConditionGDNodes9090sget90instance;
PROCEDURE GD0SpecialAnimationExternalConditionGDNodes9090sset90instance*(v: Object): Object; BEGIN GD0SpecialAnimationExternalConditionGDNodes9090clinit(); GD0SpecialAnimationExternalConditionGDNodes9090sv90instance := v; RETURN v END GD0SpecialAnimationExternalConditionGDNodes9090sset90instance;
PROCEDURE GD0SpecialAnimationExternalConditionGDNodes9090clinit*();
BEGIN
    IF GD0SpecialAnimationExternalConditionGDNodes9090sinit THEN RETURN END;
    GD0SpecialAnimationExternalConditionGDNodes9090sinit := TRUE;
    SpecialAnimation9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD0SpecialAnimationExternalConditionGDNodes9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationExternalConditionGDNodes9090clinit;
PROCEDURE GD0SpecialAnimationExternalConditionGDNodes9090initFields*(this: GD0SpecialAnimationExternalConditionGDNodes);
BEGIN
    this.f90stringUtil := StringUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90arrayUtil := ArrayUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90rectangleCollisionUtil := RectangleCollisionUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90basicColorUtil := BasicColorUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90smallBasicColorCacheFactory := SmallBasicColorCacheFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90touchScreenFactory := TouchScreenFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90touchMotionGestureFactory := TouchMotionGestureFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameTickDisplayInfoSingleton := GameTickDisplayInfoSingleton9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90smallIntegerSingletonFactory := SmallIntegerSingletonFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90groupLayerManagerListener := GroupLayerManagerListener9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobalsFactory := GameGlobalsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdNodes := jm90getOrCreateInstance9019090hI9090cGDNodeUtil(GDNodeUtil9090s90getInstance9009090h(), 0);
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdNodeStatsFactory := GDNodeStatsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdObjectsFactory := GD0GDObjectsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90imageResources := GD0SpecialAnimationImageResources9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationExternalConditionGDNodes9090initFields;
PROCEDURE GD0SpecialAnimationExternalConditionGDNodes9090s90getInstance9009090p*(): Object;
BEGIN
    GD0SpecialAnimationExternalConditionGDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD0SpecialAnimationExternalConditionGDNodes9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD0SpecialAnimationExternalConditionGDNodes9090sget90instance(), GD0SpecialAnimationExternalConditionGDNodes9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD0SpecialAnimationExternalConditionGDNodes(GD0SpecialAnimationExternalConditionGDNodes9090sget90instance());
    RETURN NIL;
END GD0SpecialAnimationExternalConditionGDNodes9090s90getInstance9009090p;
PROCEDURE GD0SpecialAnimationExternalConditionGDNodes9090init9009090p*(this: GD0SpecialAnimationExternalConditionGDNodes);
  VAR
    l90scale: REAL;
    l90scaleLayout: INTEGER;
    l90scaleTouchButtons: REAL;
    l90e: Object;
    jres90N100705: Object;
    jexc90N100705: Object;
    jtbrk90N100705: BOOLEAN;
    jtcont90N100705: BOOLEAN;
  PROCEDURE jtry90N100705();
  BEGIN
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90START9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
            l90scale := jgetf90scale9090cGD0LayoutUtil(GD0LayoutUtil9090s90getInstance9009090h());
            IF jr90exc # NIL THEN RETURN END;
            l90scaleLayout := 1;
            l90scaleTouchButtons := 1.0E0;
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90END9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N100705;
BEGIN
        SpecialAnimation9090init9019090hO(this, AnimationBehavior9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        GD0SpecialAnimationExternalConditionGDNodes9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        jtbrk90N100705 := FALSE; jtcont90N100705 := FALSE; jres90N100705 := NIL;
        jtry90N100705(); jres90N100705 := jr90takeExc();
        IF jres90N100705 # NIL THEN
            jexc90N100705 := jr90excObj(jres90N100705);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N100705) THEN
                l90e := jexc90N100705;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N100705);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END GD0SpecialAnimationExternalConditionGDNodes9090init9009090p;
PROCEDURE GD0SpecialAnimationExternalConditionGDNodes9090new9009090p*(): Object;
  VAR this: GD0SpecialAnimationExternalConditionGDNodes;
BEGIN
    GD0SpecialAnimationExternalConditionGDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD0SpecialAnimationExternalConditionGDNodes9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationExternalConditionGDNodes9090new9009090p;

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD1SpecialAnimationExternalConditionGDNodes extends SpecialAnimation*)
TYPE
  GD1SpecialAnimationExternalConditionGDNodes* = POINTER TO GD1SpecialAnimationExternalConditionGDNodesDesc;
  GD1SpecialAnimationExternalConditionGDNodesDesc* = RECORD (SpecialAnimationDesc)
    f90stringUtil*: Object;
    f90nullUtil*: Object;
    f90arrayUtil*: Object;
    f90rectangleCollisionUtil*: Object;
    f90basicColorUtil*: Object;
    f90smallBasicColorCacheFactory*: Object;
    f90touchScreenFactory*: Object;
    f90touchMotionGestureFactory*: Object;
    f90gameTickDisplayInfoSingleton*: Object;
    f90gameTickTimeDelayHelper*: Object;
    f90smallIntegerSingletonFactory*: Object;
    f90groupLayerManagerListener*: Object;
    f90gameGlobalsFactory*: Object;
    f90gdNodes*: Object;
    f90gdNodeStatsFactory*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90gdObjectsFactory*: Object;
    f90imageResources*: Object;
  END;
VAR
  GD1SpecialAnimationExternalConditionGDNodes9090sinit: BOOLEAN;
  GD1SpecialAnimationExternalConditionGDNodes9090sv90instance*: Object;
PROCEDURE GD1SpecialAnimationExternalConditionGDNodes9090sget90instance*(): Object; BEGIN GD1SpecialAnimationExternalConditionGDNodes9090clinit(); RETURN GD1SpecialAnimationExternalConditionGDNodes9090sv90instance END GD1SpecialAnimationExternalConditionGDNodes9090sget90instance;
PROCEDURE GD1SpecialAnimationExternalConditionGDNodes9090sset90instance*(v: Object): Object; BEGIN GD1SpecialAnimationExternalConditionGDNodes9090clinit(); GD1SpecialAnimationExternalConditionGDNodes9090sv90instance := v; RETURN v END GD1SpecialAnimationExternalConditionGDNodes9090sset90instance;
PROCEDURE GD1SpecialAnimationExternalConditionGDNodes9090clinit*();
BEGIN
    IF GD1SpecialAnimationExternalConditionGDNodes9090sinit THEN RETURN END;
    GD1SpecialAnimationExternalConditionGDNodes9090sinit := TRUE;
    SpecialAnimation9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD1SpecialAnimationExternalConditionGDNodes9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD1SpecialAnimationExternalConditionGDNodes9090clinit;
PROCEDURE GD1SpecialAnimationExternalConditionGDNodes9090initFields*(this: GD1SpecialAnimationExternalConditionGDNodes);
BEGIN
    this.f90stringUtil := StringUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90arrayUtil := ArrayUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90rectangleCollisionUtil := RectangleCollisionUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90basicColorUtil := BasicColorUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90smallBasicColorCacheFactory := SmallBasicColorCacheFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90touchScreenFactory := TouchScreenFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90touchMotionGestureFactory := TouchMotionGestureFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameTickDisplayInfoSingleton := GameTickDisplayInfoSingleton9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90smallIntegerSingletonFactory := SmallIntegerSingletonFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90groupLayerManagerListener := GroupLayerManagerListener9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobalsFactory := GameGlobalsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdNodes := jm90getOrCreateInstance9019090hI9090cGDNodeUtil(GDNodeUtil9090s90getInstance9009090h(), 1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdNodeStatsFactory := GDNodeStatsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD1SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdObjectsFactory := GD1GDObjectsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90imageResources := GD1SpecialAnimationImageResources9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD1SpecialAnimationExternalConditionGDNodes9090initFields;
PROCEDURE GD1SpecialAnimationExternalConditionGDNodes9090s90getInstance9009090p*(): Object;
BEGIN
    GD1SpecialAnimationExternalConditionGDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD1SpecialAnimationExternalConditionGDNodes9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD1SpecialAnimationExternalConditionGDNodes9090sget90instance(), GD1SpecialAnimationExternalConditionGDNodes9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD1SpecialAnimationExternalConditionGDNodes(GD1SpecialAnimationExternalConditionGDNodes9090sget90instance());
    RETURN NIL;
END GD1SpecialAnimationExternalConditionGDNodes9090s90getInstance9009090p;
PROCEDURE GD1SpecialAnimationExternalConditionGDNodes9090init9009090p*(this: GD1SpecialAnimationExternalConditionGDNodes);
  VAR
    l90scale: REAL;
    l90scaleLayout: INTEGER;
    l90scaleTouchButtons: REAL;
    l90e: Object;
    jres90N9999442: Object;
    jexc90N9999442: Object;
    jtbrk90N9999442: BOOLEAN;
    jtcont90N9999442: BOOLEAN;
  PROCEDURE jtry90N9999442();
  BEGIN
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90START9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
            l90scale := jgetf90scale9090cGD1LayoutUtil(GD1LayoutUtil9090s90getInstance9009090h());
            IF jr90exc # NIL THEN RETURN END;
            l90scaleLayout := 1;
            l90scaleTouchButtons := jm90getGameScale9039090hFFF9090cGDConfig(GDConfig9090s90getInstance9009090h(), 1.0E0, 1.0E0, 1.0E0);
            IF jr90exc # NIL THEN RETURN END;
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90END9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N9999442;
BEGIN
        SpecialAnimation9090init9019090hO(this, AnimationBehavior9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        GD1SpecialAnimationExternalConditionGDNodes9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        jtbrk90N9999442 := FALSE; jtcont90N9999442 := FALSE; jres90N9999442 := NIL;
        jtry90N9999442(); jres90N9999442 := jr90takeExc();
        IF jres90N9999442 # NIL THEN
            jexc90N9999442 := jr90excObj(jres90N9999442);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N9999442) THEN
                l90e := jexc90N9999442;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N9999442);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END GD1SpecialAnimationExternalConditionGDNodes9090init9009090p;
PROCEDURE GD1SpecialAnimationExternalConditionGDNodes9090new9009090p*(): Object;
  VAR this: GD1SpecialAnimationExternalConditionGDNodes;
BEGIN
    GD1SpecialAnimationExternalConditionGDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD1SpecialAnimationExternalConditionGDNodes9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1SpecialAnimationExternalConditionGDNodes9090new9009090p;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
