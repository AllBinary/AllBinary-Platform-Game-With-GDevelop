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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutExternalOtherEventGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0SpecialAnimationExternalOtherEventGDNodes extends SpecialAnimation*)
TYPE
  GD0SpecialAnimationExternalOtherEventGDNodes* = POINTER TO GD0SpecialAnimationExternalOtherEventGDNodesDesc;
  GD0SpecialAnimationExternalOtherEventGDNodesDesc* = RECORD (SpecialAnimationDesc)
    f90stringUtil*: Object;
    f90nullUtil*: Object;
    f90arrayUtil*: Object;
    f90objectStrings*: Object;
    f90gameTickDisplayInfoSingleton*: Object;
    f90smallIntegerSingletonFactory*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90gdObjectsFactory*: Object;
    f90imageResources*: Object;
    f90resources*: Object;
  END;
VAR
  GD0SpecialAnimationExternalOtherEventGDNodes9090sinit: BOOLEAN;
  GD0SpecialAnimationExternalOtherEventGDNodes9090sv90instance*: Object;
PROCEDURE GD0SpecialAnimationExternalOtherEventGDNodes9090sget90instance*(): Object; BEGIN GD0SpecialAnimationExternalOtherEventGDNodes9090clinit(); RETURN GD0SpecialAnimationExternalOtherEventGDNodes9090sv90instance END GD0SpecialAnimationExternalOtherEventGDNodes9090sget90instance;
PROCEDURE GD0SpecialAnimationExternalOtherEventGDNodes9090sset90instance*(v: Object): Object; BEGIN GD0SpecialAnimationExternalOtherEventGDNodes9090clinit(); GD0SpecialAnimationExternalOtherEventGDNodes9090sv90instance := v; RETURN v END GD0SpecialAnimationExternalOtherEventGDNodes9090sset90instance;
PROCEDURE GD0SpecialAnimationExternalOtherEventGDNodes9090clinit*();
BEGIN
    IF GD0SpecialAnimationExternalOtherEventGDNodes9090sinit THEN RETURN END;
    GD0SpecialAnimationExternalOtherEventGDNodes9090sinit := TRUE;
    SpecialAnimation9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD0SpecialAnimationExternalOtherEventGDNodes9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationExternalOtherEventGDNodes9090clinit;
PROCEDURE GD0SpecialAnimationExternalOtherEventGDNodes9090initFields*(this: GD0SpecialAnimationExternalOtherEventGDNodes);
BEGIN
    this.f90stringUtil := StringUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90arrayUtil := ArrayUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90objectStrings := GDObjectStrings9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameTickDisplayInfoSingleton := GameTickDisplayInfoSingleton9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90smallIntegerSingletonFactory := SmallIntegerSingletonFactory9090s90getInstance9009090h();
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
    this.f90resources := GD0SpecialAnimationGDResources9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationExternalOtherEventGDNodes9090initFields;
PROCEDURE GD0SpecialAnimationExternalOtherEventGDNodes9090s90getInstance9009090p*(): Object;
BEGIN
    GD0SpecialAnimationExternalOtherEventGDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD0SpecialAnimationExternalOtherEventGDNodes9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD0SpecialAnimationExternalOtherEventGDNodes9090sget90instance(), GD0SpecialAnimationExternalOtherEventGDNodes9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD0SpecialAnimationExternalOtherEventGDNodes(GD0SpecialAnimationExternalOtherEventGDNodes9090sget90instance());
    RETURN NIL;
END GD0SpecialAnimationExternalOtherEventGDNodes9090s90getInstance9009090p;
PROCEDURE GD0SpecialAnimationExternalOtherEventGDNodes9090init9009090p*(this: GD0SpecialAnimationExternalOtherEventGDNodes);
  VAR
    l90scale: REAL;
    l90scaleLayout: INTEGER;
    l90scaleTouchButtons: REAL;
    l90e: Object;
    jres90N102067: Object;
    jexc90N102067: Object;
    jtbrk90N102067: BOOLEAN;
    jtcont90N102067: BOOLEAN;
  PROCEDURE jtry90N102067();
  BEGIN
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90START9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
            l90scale := jgetf90scale9090cGD0LayoutUtil(GD0LayoutUtil9090s90getInstance9009090h());
            IF jr90exc # NIL THEN RETURN END;
            l90scaleLayout := 1;
            l90scaleTouchButtons := 1.0E0;
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90END9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N102067;
BEGIN
        SpecialAnimation9090init9019090hO(this, AnimationBehavior9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        GD0SpecialAnimationExternalOtherEventGDNodes9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        jtbrk90N102067 := FALSE; jtcont90N102067 := FALSE; jres90N102067 := NIL;
        jtry90N102067(); jres90N102067 := jr90takeExc();
        IF jres90N102067 # NIL THEN
            jexc90N102067 := jr90excObj(jres90N102067);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N102067) THEN
                l90e := jexc90N102067;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N102067);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END GD0SpecialAnimationExternalOtherEventGDNodes9090init9009090p;
PROCEDURE GD0SpecialAnimationExternalOtherEventGDNodes9090new9009090p*(): Object;
  VAR this: GD0SpecialAnimationExternalOtherEventGDNodes;
BEGIN
    GD0SpecialAnimationExternalOtherEventGDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD0SpecialAnimationExternalOtherEventGDNodes9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationExternalOtherEventGDNodes9090new9009090p;

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD1SpecialAnimationExternalOtherEventGDNodes extends SpecialAnimation*)
TYPE
  GD1SpecialAnimationExternalOtherEventGDNodes* = POINTER TO GD1SpecialAnimationExternalOtherEventGDNodesDesc;
  GD1SpecialAnimationExternalOtherEventGDNodesDesc* = RECORD (SpecialAnimationDesc)
    f90stringUtil*: Object;
    f90nullUtil*: Object;
    f90arrayUtil*: Object;
    f90objectStrings*: Object;
    f90gameTickDisplayInfoSingleton*: Object;
    f90smallIntegerSingletonFactory*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90gdObjectsFactory*: Object;
    f90imageResources*: Object;
    f90resources*: Object;
  END;
VAR
  GD1SpecialAnimationExternalOtherEventGDNodes9090sinit: BOOLEAN;
  GD1SpecialAnimationExternalOtherEventGDNodes9090sv90instance*: Object;
PROCEDURE GD1SpecialAnimationExternalOtherEventGDNodes9090sget90instance*(): Object; BEGIN GD1SpecialAnimationExternalOtherEventGDNodes9090clinit(); RETURN GD1SpecialAnimationExternalOtherEventGDNodes9090sv90instance END GD1SpecialAnimationExternalOtherEventGDNodes9090sget90instance;
PROCEDURE GD1SpecialAnimationExternalOtherEventGDNodes9090sset90instance*(v: Object): Object; BEGIN GD1SpecialAnimationExternalOtherEventGDNodes9090clinit(); GD1SpecialAnimationExternalOtherEventGDNodes9090sv90instance := v; RETURN v END GD1SpecialAnimationExternalOtherEventGDNodes9090sset90instance;
PROCEDURE GD1SpecialAnimationExternalOtherEventGDNodes9090clinit*();
BEGIN
    IF GD1SpecialAnimationExternalOtherEventGDNodes9090sinit THEN RETURN END;
    GD1SpecialAnimationExternalOtherEventGDNodes9090sinit := TRUE;
    SpecialAnimation9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD1SpecialAnimationExternalOtherEventGDNodes9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD1SpecialAnimationExternalOtherEventGDNodes9090clinit;
PROCEDURE GD1SpecialAnimationExternalOtherEventGDNodes9090initFields*(this: GD1SpecialAnimationExternalOtherEventGDNodes);
BEGIN
    this.f90stringUtil := StringUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90arrayUtil := ArrayUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90objectStrings := GDObjectStrings9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameTickDisplayInfoSingleton := GameTickDisplayInfoSingleton9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90smallIntegerSingletonFactory := SmallIntegerSingletonFactory9090s90getInstance9009090h();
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
    this.f90resources := GD1SpecialAnimationGDResources9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD1SpecialAnimationExternalOtherEventGDNodes9090initFields;
PROCEDURE GD1SpecialAnimationExternalOtherEventGDNodes9090s90getInstance9009090p*(): Object;
BEGIN
    GD1SpecialAnimationExternalOtherEventGDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD1SpecialAnimationExternalOtherEventGDNodes9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD1SpecialAnimationExternalOtherEventGDNodes9090sget90instance(), GD1SpecialAnimationExternalOtherEventGDNodes9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD1SpecialAnimationExternalOtherEventGDNodes(GD1SpecialAnimationExternalOtherEventGDNodes9090sget90instance());
    RETURN NIL;
END GD1SpecialAnimationExternalOtherEventGDNodes9090s90getInstance9009090p;
PROCEDURE GD1SpecialAnimationExternalOtherEventGDNodes9090init9009090p*(this: GD1SpecialAnimationExternalOtherEventGDNodes);
  VAR
    l90scale: REAL;
    l90scaleLayout: INTEGER;
    l90scaleTouchButtons: REAL;
    l90e: Object;
    jres90N100458: Object;
    jexc90N100458: Object;
    jtbrk90N100458: BOOLEAN;
    jtcont90N100458: BOOLEAN;
  PROCEDURE jtry90N100458();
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
  END jtry90N100458;
BEGIN
        SpecialAnimation9090init9019090hO(this, AnimationBehavior9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        GD1SpecialAnimationExternalOtherEventGDNodes9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        jtbrk90N100458 := FALSE; jtcont90N100458 := FALSE; jres90N100458 := NIL;
        jtry90N100458(); jres90N100458 := jr90takeExc();
        IF jres90N100458 # NIL THEN
            jexc90N100458 := jr90excObj(jres90N100458);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N100458) THEN
                l90e := jexc90N100458;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N100458);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END GD1SpecialAnimationExternalOtherEventGDNodes9090init9009090p;
PROCEDURE GD1SpecialAnimationExternalOtherEventGDNodes9090new9009090p*(): Object;
  VAR this: GD1SpecialAnimationExternalOtherEventGDNodes;
BEGIN
    GD1SpecialAnimationExternalOtherEventGDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD1SpecialAnimationExternalOtherEventGDNodes9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1SpecialAnimationExternalOtherEventGDNodes9090new9009090p;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
