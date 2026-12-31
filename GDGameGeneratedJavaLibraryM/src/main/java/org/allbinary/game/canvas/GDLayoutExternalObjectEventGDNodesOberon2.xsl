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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutExternalObjectEventGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0SpecialAnimationExternalObjectEventGDNodes extends SpecialAnimation*)
TYPE
  GD0SpecialAnimationExternalObjectEventGDNodes* = POINTER TO GD0SpecialAnimationExternalObjectEventGDNodesDesc;
  GD0SpecialAnimationExternalObjectEventGDNodesDesc* = RECORD (SpecialAnimationDesc)
    f90stringUtil*: Object;
    f90nullUtil*: Object;
    f90arrayUtil*: Object;
    f90gameTickDisplayInfoSingleton*: Object;
    f90smallIntegerSingletonFactory*: Object;
    f90objectStrings*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
  END;
VAR
  GD0SpecialAnimationExternalObjectEventGDNodes9090sinit: BOOLEAN;
  GD0SpecialAnimationExternalObjectEventGDNodes9090sv90instance*: Object;
PROCEDURE GD0SpecialAnimationExternalObjectEventGDNodes9090sget90instance*(): Object; BEGIN GD0SpecialAnimationExternalObjectEventGDNodes9090clinit(); RETURN GD0SpecialAnimationExternalObjectEventGDNodes9090sv90instance END GD0SpecialAnimationExternalObjectEventGDNodes9090sget90instance;
PROCEDURE GD0SpecialAnimationExternalObjectEventGDNodes9090sset90instance*(v: Object): Object; BEGIN GD0SpecialAnimationExternalObjectEventGDNodes9090clinit(); GD0SpecialAnimationExternalObjectEventGDNodes9090sv90instance := v; RETURN v END GD0SpecialAnimationExternalObjectEventGDNodes9090sset90instance;
PROCEDURE GD0SpecialAnimationExternalObjectEventGDNodes9090clinit*();
BEGIN
    IF GD0SpecialAnimationExternalObjectEventGDNodes9090sinit THEN RETURN END;
    GD0SpecialAnimationExternalObjectEventGDNodes9090sinit := TRUE;
    SpecialAnimation9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD0SpecialAnimationExternalObjectEventGDNodes9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationExternalObjectEventGDNodes9090clinit;
PROCEDURE GD0SpecialAnimationExternalObjectEventGDNodes9090initFields*(this: GD0SpecialAnimationExternalObjectEventGDNodes);
BEGIN
    this.f90stringUtil := StringUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90arrayUtil := ArrayUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameTickDisplayInfoSingleton := GameTickDisplayInfoSingleton9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90smallIntegerSingletonFactory := SmallIntegerSingletonFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90objectStrings := GDObjectStrings9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationExternalObjectEventGDNodes9090initFields;
PROCEDURE GD0SpecialAnimationExternalObjectEventGDNodes9090s90getInstance9009090p*(): Object;
BEGIN
    GD0SpecialAnimationExternalObjectEventGDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD0SpecialAnimationExternalObjectEventGDNodes9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD0SpecialAnimationExternalObjectEventGDNodes9090sget90instance(), GD0SpecialAnimationExternalObjectEventGDNodes9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD0SpecialAnimationExternalObjectEventGDNodes(GD0SpecialAnimationExternalObjectEventGDNodes9090sget90instance());
    RETURN NIL;
END GD0SpecialAnimationExternalObjectEventGDNodes9090s90getInstance9009090p;
PROCEDURE GD0SpecialAnimationExternalObjectEventGDNodes9090init9009090p*(this: GD0SpecialAnimationExternalObjectEventGDNodes);
  VAR
    l90e: Object;
    jres90N88616: Object;
    jexc90N88616: Object;
    jtbrk90N88616: BOOLEAN;
    jtcont90N88616: BOOLEAN;
  PROCEDURE jtry90N88616();
  BEGIN
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90START9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90END9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N88616;
BEGIN
        SpecialAnimation9090init9019090hO(this, AnimationBehavior9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        GD0SpecialAnimationExternalObjectEventGDNodes9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        jtbrk90N88616 := FALSE; jtcont90N88616 := FALSE; jres90N88616 := NIL;
        jtry90N88616(); jres90N88616 := jr90takeExc();
        IF jres90N88616 # NIL THEN
            jexc90N88616 := jr90excObj(jres90N88616);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N88616) THEN
                l90e := jexc90N88616;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N88616);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END GD0SpecialAnimationExternalObjectEventGDNodes9090init9009090p;
PROCEDURE GD0SpecialAnimationExternalObjectEventGDNodes9090new9009090p*(): Object;
  VAR this: GD0SpecialAnimationExternalObjectEventGDNodes;
BEGIN
    GD0SpecialAnimationExternalObjectEventGDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD0SpecialAnimationExternalObjectEventGDNodes9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationExternalObjectEventGDNodes9090new9009090p;

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD1SpecialAnimationExternalObjectEventGDNodes extends SpecialAnimation*)
TYPE
  GD1SpecialAnimationExternalObjectEventGDNodes* = POINTER TO GD1SpecialAnimationExternalObjectEventGDNodesDesc;
  GD1SpecialAnimationExternalObjectEventGDNodesDesc* = RECORD (SpecialAnimationDesc)
    f90stringUtil*: Object;
    f90nullUtil*: Object;
    f90arrayUtil*: Object;
    f90gameTickDisplayInfoSingleton*: Object;
    f90smallIntegerSingletonFactory*: Object;
    f90objectStrings*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
  END;
VAR
  GD1SpecialAnimationExternalObjectEventGDNodes9090sinit: BOOLEAN;
  GD1SpecialAnimationExternalObjectEventGDNodes9090sv90instance*: Object;
PROCEDURE GD1SpecialAnimationExternalObjectEventGDNodes9090sget90instance*(): Object; BEGIN GD1SpecialAnimationExternalObjectEventGDNodes9090clinit(); RETURN GD1SpecialAnimationExternalObjectEventGDNodes9090sv90instance END GD1SpecialAnimationExternalObjectEventGDNodes9090sget90instance;
PROCEDURE GD1SpecialAnimationExternalObjectEventGDNodes9090sset90instance*(v: Object): Object; BEGIN GD1SpecialAnimationExternalObjectEventGDNodes9090clinit(); GD1SpecialAnimationExternalObjectEventGDNodes9090sv90instance := v; RETURN v END GD1SpecialAnimationExternalObjectEventGDNodes9090sset90instance;
PROCEDURE GD1SpecialAnimationExternalObjectEventGDNodes9090clinit*();
BEGIN
    IF GD1SpecialAnimationExternalObjectEventGDNodes9090sinit THEN RETURN END;
    GD1SpecialAnimationExternalObjectEventGDNodes9090sinit := TRUE;
    SpecialAnimation9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD1SpecialAnimationExternalObjectEventGDNodes9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD1SpecialAnimationExternalObjectEventGDNodes9090clinit;
PROCEDURE GD1SpecialAnimationExternalObjectEventGDNodes9090initFields*(this: GD1SpecialAnimationExternalObjectEventGDNodes);
BEGIN
    this.f90stringUtil := StringUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90arrayUtil := ArrayUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameTickDisplayInfoSingleton := GameTickDisplayInfoSingleton9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90smallIntegerSingletonFactory := SmallIntegerSingletonFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90objectStrings := GDObjectStrings9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD1SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD1SpecialAnimationExternalObjectEventGDNodes9090initFields;
PROCEDURE GD1SpecialAnimationExternalObjectEventGDNodes9090s90getInstance9009090p*(): Object;
BEGIN
    GD1SpecialAnimationExternalObjectEventGDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD1SpecialAnimationExternalObjectEventGDNodes9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD1SpecialAnimationExternalObjectEventGDNodes9090sget90instance(), GD1SpecialAnimationExternalObjectEventGDNodes9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD1SpecialAnimationExternalObjectEventGDNodes(GD1SpecialAnimationExternalObjectEventGDNodes9090sget90instance());
    RETURN NIL;
END GD1SpecialAnimationExternalObjectEventGDNodes9090s90getInstance9009090p;
PROCEDURE GD1SpecialAnimationExternalObjectEventGDNodes9090init9009090p*(this: GD1SpecialAnimationExternalObjectEventGDNodes);
  VAR
    l90e: Object;
    jres90N879927: Object;
    jexc90N879927: Object;
    jtbrk90N879927: BOOLEAN;
    jtcont90N879927: BOOLEAN;
  PROCEDURE jtry90N879927();
  BEGIN
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90START9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90END9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N879927;
BEGIN
        SpecialAnimation9090init9019090hO(this, AnimationBehavior9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        GD1SpecialAnimationExternalObjectEventGDNodes9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        jtbrk90N879927 := FALSE; jtcont90N879927 := FALSE; jres90N879927 := NIL;
        jtry90N879927(); jres90N879927 := jr90takeExc();
        IF jres90N879927 # NIL THEN
            jexc90N879927 := jr90excObj(jres90N879927);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N879927) THEN
                l90e := jexc90N879927;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N879927);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END GD1SpecialAnimationExternalObjectEventGDNodes9090init9009090p;
PROCEDURE GD1SpecialAnimationExternalObjectEventGDNodes9090new9009090p*(): Object;
  VAR this: GD1SpecialAnimationExternalObjectEventGDNodes;
BEGIN
    GD1SpecialAnimationExternalObjectEventGDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD1SpecialAnimationExternalObjectEventGDNodes9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1SpecialAnimationExternalObjectEventGDNodes9090new9009090p;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
