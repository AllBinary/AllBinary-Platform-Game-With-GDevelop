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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutObjectEventGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0SpecialAnimationObjectEventGDNodes extends SpecialAnimation*)
TYPE
  GD0SpecialAnimationObjectEventGDNodes* = POINTER TO GD0SpecialAnimationObjectEventGDNodesDesc;
  GD0SpecialAnimationObjectEventGDNodesDesc* = RECORD (SpecialAnimationDesc)
    f90stringUtil*: Object;
    f90nullUtil*: Object;
    f90arrayUtil*: Object;
    f90gameTickDisplayInfoSingleton*: Object;
    f90smallIntegerSingletonFactory*: Object;
    f90objectStrings*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90globals*: Object;
  END;
VAR
  GD0SpecialAnimationObjectEventGDNodes9090sinit: BOOLEAN;
  GD0SpecialAnimationObjectEventGDNodes9090sv90instance*: Object;
PROCEDURE GD0SpecialAnimationObjectEventGDNodes9090sget90instance*(): Object; BEGIN GD0SpecialAnimationObjectEventGDNodes9090clinit(); RETURN GD0SpecialAnimationObjectEventGDNodes9090sv90instance END GD0SpecialAnimationObjectEventGDNodes9090sget90instance;
PROCEDURE GD0SpecialAnimationObjectEventGDNodes9090sset90instance*(v: Object): Object; BEGIN GD0SpecialAnimationObjectEventGDNodes9090clinit(); GD0SpecialAnimationObjectEventGDNodes9090sv90instance := v; RETURN v END GD0SpecialAnimationObjectEventGDNodes9090sset90instance;
PROCEDURE GD0SpecialAnimationObjectEventGDNodes9090clinit*();
BEGIN
    IF GD0SpecialAnimationObjectEventGDNodes9090sinit THEN RETURN END;
    GD0SpecialAnimationObjectEventGDNodes9090sinit := TRUE;
    SpecialAnimation9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD0SpecialAnimationObjectEventGDNodes9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationObjectEventGDNodes9090clinit;
PROCEDURE GD0SpecialAnimationObjectEventGDNodes9090initFields*(this: GD0SpecialAnimationObjectEventGDNodes);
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
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationObjectEventGDNodes9090initFields;
PROCEDURE GD0SpecialAnimationObjectEventGDNodes9090s90getInstance9009090p*(): Object;
BEGIN
    GD0SpecialAnimationObjectEventGDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD0SpecialAnimationObjectEventGDNodes9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD0SpecialAnimationObjectEventGDNodes9090sget90instance(), GD0SpecialAnimationObjectEventGDNodes9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD0SpecialAnimationObjectEventGDNodes(GD0SpecialAnimationObjectEventGDNodes9090sget90instance());
    RETURN NIL;
END GD0SpecialAnimationObjectEventGDNodes9090s90getInstance9009090p;
PROCEDURE GD0SpecialAnimationObjectEventGDNodes9090init9009090p*(this: GD0SpecialAnimationObjectEventGDNodes);
  VAR
    l90e: Object;
    jres90N995547: Object;
    jexc90N995547: Object;
    jtbrk90N995547: BOOLEAN;
    jtcont90N995547: BOOLEAN;
  PROCEDURE jtry90N995547();
  BEGIN
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90START9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90END9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N995547;
BEGIN
        SpecialAnimation9090init9019090hO(this, AnimationBehavior9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        GD0SpecialAnimationObjectEventGDNodes9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        jtbrk90N995547 := FALSE; jtcont90N995547 := FALSE; jres90N995547 := NIL;
        jtry90N995547(); jres90N995547 := jr90takeExc();
        IF jres90N995547 # NIL THEN
            jexc90N995547 := jr90excObj(jres90N995547);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N995547) THEN
                l90e := jexc90N995547;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N995547);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END GD0SpecialAnimationObjectEventGDNodes9090init9009090p;
PROCEDURE GD0SpecialAnimationObjectEventGDNodes9090new9009090p*(): Object;
  VAR this: GD0SpecialAnimationObjectEventGDNodes;
BEGIN
    GD0SpecialAnimationObjectEventGDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD0SpecialAnimationObjectEventGDNodes9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationObjectEventGDNodes9090new9009090p;

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD1SpecialAnimationObjectEventGDNodes extends SpecialAnimation*)
TYPE
  GD1SpecialAnimationObjectEventGDNodes* = POINTER TO GD1SpecialAnimationObjectEventGDNodesDesc;
  GD1SpecialAnimationObjectEventGDNodesDesc* = RECORD (SpecialAnimationDesc)
    f90stringUtil*: Object;
    f90nullUtil*: Object;
    f90arrayUtil*: Object;
    f90gameTickDisplayInfoSingleton*: Object;
    f90smallIntegerSingletonFactory*: Object;
    f90objectStrings*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90globals*: Object;
  END;
VAR
  GD1SpecialAnimationObjectEventGDNodes9090sinit: BOOLEAN;
  GD1SpecialAnimationObjectEventGDNodes9090sv90instance*: Object;
PROCEDURE GD1SpecialAnimationObjectEventGDNodes9090sget90instance*(): Object; BEGIN GD1SpecialAnimationObjectEventGDNodes9090clinit(); RETURN GD1SpecialAnimationObjectEventGDNodes9090sv90instance END GD1SpecialAnimationObjectEventGDNodes9090sget90instance;
PROCEDURE GD1SpecialAnimationObjectEventGDNodes9090sset90instance*(v: Object): Object; BEGIN GD1SpecialAnimationObjectEventGDNodes9090clinit(); GD1SpecialAnimationObjectEventGDNodes9090sv90instance := v; RETURN v END GD1SpecialAnimationObjectEventGDNodes9090sset90instance;
PROCEDURE GD1SpecialAnimationObjectEventGDNodes9090clinit*();
BEGIN
    IF GD1SpecialAnimationObjectEventGDNodes9090sinit THEN RETURN END;
    GD1SpecialAnimationObjectEventGDNodes9090sinit := TRUE;
    SpecialAnimation9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD1SpecialAnimationObjectEventGDNodes9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD1SpecialAnimationObjectEventGDNodes9090clinit;
PROCEDURE GD1SpecialAnimationObjectEventGDNodes9090initFields*(this: GD1SpecialAnimationObjectEventGDNodes);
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
    this.f90globals := GD1SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD1SpecialAnimationObjectEventGDNodes9090initFields;
PROCEDURE GD1SpecialAnimationObjectEventGDNodes9090s90getInstance9009090p*(): Object;
BEGIN
    GD1SpecialAnimationObjectEventGDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD1SpecialAnimationObjectEventGDNodes9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD1SpecialAnimationObjectEventGDNodes9090sget90instance(), GD1SpecialAnimationObjectEventGDNodes9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD1SpecialAnimationObjectEventGDNodes(GD1SpecialAnimationObjectEventGDNodes9090sget90instance());
    RETURN NIL;
END GD1SpecialAnimationObjectEventGDNodes9090s90getInstance9009090p;
PROCEDURE GD1SpecialAnimationObjectEventGDNodes9090init9009090p*(this: GD1SpecialAnimationObjectEventGDNodes);
  VAR
    l90e: Object;
    jres90N994858: Object;
    jexc90N994858: Object;
    jtbrk90N994858: BOOLEAN;
    jtcont90N994858: BOOLEAN;
  PROCEDURE jtry90N994858();
  BEGIN
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90START9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90END9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N994858;
BEGIN
        SpecialAnimation9090init9019090hO(this, AnimationBehavior9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        GD1SpecialAnimationObjectEventGDNodes9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        jtbrk90N994858 := FALSE; jtcont90N994858 := FALSE; jres90N994858 := NIL;
        jtry90N994858(); jres90N994858 := jr90takeExc();
        IF jres90N994858 # NIL THEN
            jexc90N994858 := jr90excObj(jres90N994858);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N994858) THEN
                l90e := jexc90N994858;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N994858);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END GD1SpecialAnimationObjectEventGDNodes9090init9009090p;
PROCEDURE GD1SpecialAnimationObjectEventGDNodes9090new9009090p*(): Object;
  VAR this: GD1SpecialAnimationObjectEventGDNodes;
BEGIN
    GD1SpecialAnimationObjectEventGDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD1SpecialAnimationObjectEventGDNodes9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1SpecialAnimationObjectEventGDNodes9090new9009090p;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
