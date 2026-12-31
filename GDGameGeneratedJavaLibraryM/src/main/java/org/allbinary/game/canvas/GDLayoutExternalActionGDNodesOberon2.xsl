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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutExternalActionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0SpecialAnimationExternalActionGDNodes extends SpecialAnimation*)
TYPE
  GD0SpecialAnimationExternalActionGDNodes* = POINTER TO GD0SpecialAnimationExternalActionGDNodesDesc;
  GD0SpecialAnimationExternalActionGDNodesDesc* = RECORD (SpecialAnimationDesc)
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90abeClientInformation*: Object;
  END;
VAR
  GD0SpecialAnimationExternalActionGDNodes9090sinit: BOOLEAN;
  GD0SpecialAnimationExternalActionGDNodes9090sv90instance*: Object;
PROCEDURE GD0SpecialAnimationExternalActionGDNodes9090sget90instance*(): Object; BEGIN GD0SpecialAnimationExternalActionGDNodes9090clinit(); RETURN GD0SpecialAnimationExternalActionGDNodes9090sv90instance END GD0SpecialAnimationExternalActionGDNodes9090sget90instance;
PROCEDURE GD0SpecialAnimationExternalActionGDNodes9090sset90instance*(v: Object): Object; BEGIN GD0SpecialAnimationExternalActionGDNodes9090clinit(); GD0SpecialAnimationExternalActionGDNodes9090sv90instance := v; RETURN v END GD0SpecialAnimationExternalActionGDNodes9090sset90instance;
PROCEDURE GD0SpecialAnimationExternalActionGDNodes9090clinit*();
BEGIN
    IF GD0SpecialAnimationExternalActionGDNodes9090sinit THEN RETURN END;
    GD0SpecialAnimationExternalActionGDNodes9090sinit := TRUE;
    SpecialAnimation9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD0SpecialAnimationExternalActionGDNodes9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationExternalActionGDNodes9090clinit;
PROCEDURE GD0SpecialAnimationExternalActionGDNodes9090initFields*(this: GD0SpecialAnimationExternalActionGDNodes);
BEGIN
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90abeClientInformation := jcast90AbeClientInformationInterface(GDGameSoftwareInfo9090sget90TEMP90HACK90CLIENT90INFORMATION());
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationExternalActionGDNodes9090initFields;
PROCEDURE GD0SpecialAnimationExternalActionGDNodes9090s90getInstance9009090p*(): Object;
BEGIN
    GD0SpecialAnimationExternalActionGDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD0SpecialAnimationExternalActionGDNodes9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD0SpecialAnimationExternalActionGDNodes9090sget90instance(), GD0SpecialAnimationExternalActionGDNodes9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD0SpecialAnimationExternalActionGDNodes(GD0SpecialAnimationExternalActionGDNodes9090sget90instance());
    RETURN NIL;
END GD0SpecialAnimationExternalActionGDNodes9090s90getInstance9009090p;
PROCEDURE GD0SpecialAnimationExternalActionGDNodes9090init9009090p*(this: GD0SpecialAnimationExternalActionGDNodes);
  VAR
    l90scale: REAL;
    l90scaleLayout: INTEGER;
    l90scaleTouchButtons: REAL;
    l90e: Object;
    jres90N994432: Object;
    jexc90N994432: Object;
    jtbrk90N994432: BOOLEAN;
    jtcont90N994432: BOOLEAN;
  PROCEDURE jtry90N994432();
  BEGIN
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90START9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
            l90scale := jgetf90scale9090cGD0LayoutUtil(GD0LayoutUtil9090s90getInstance9009090h());
            IF jr90exc # NIL THEN RETURN END;
            l90scaleLayout := 1;
            l90scaleTouchButtons := 1.0E0;
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90END9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N994432;
BEGIN
        SpecialAnimation9090init9019090hO(this, AnimationBehavior9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        GD0SpecialAnimationExternalActionGDNodes9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        jtbrk90N994432 := FALSE; jtcont90N994432 := FALSE; jres90N994432 := NIL;
        jtry90N994432(); jres90N994432 := jr90takeExc();
        IF jres90N994432 # NIL THEN
            jexc90N994432 := jr90excObj(jres90N994432);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N994432) THEN
                l90e := jexc90N994432;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N994432);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END GD0SpecialAnimationExternalActionGDNodes9090init9009090p;
PROCEDURE GD0SpecialAnimationExternalActionGDNodes9090new9009090p*(): Object;
  VAR this: GD0SpecialAnimationExternalActionGDNodes;
BEGIN
    GD0SpecialAnimationExternalActionGDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD0SpecialAnimationExternalActionGDNodes9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationExternalActionGDNodes9090new9009090p;

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD1SpecialAnimationExternalActionGDNodes extends SpecialAnimation*)
TYPE
  GD1SpecialAnimationExternalActionGDNodes* = POINTER TO GD1SpecialAnimationExternalActionGDNodesDesc;
  GD1SpecialAnimationExternalActionGDNodesDesc* = RECORD (SpecialAnimationDesc)
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90abeClientInformation*: Object;
  END;
VAR
  GD1SpecialAnimationExternalActionGDNodes9090sinit: BOOLEAN;
  GD1SpecialAnimationExternalActionGDNodes9090sv90instance*: Object;
PROCEDURE GD1SpecialAnimationExternalActionGDNodes9090sget90instance*(): Object; BEGIN GD1SpecialAnimationExternalActionGDNodes9090clinit(); RETURN GD1SpecialAnimationExternalActionGDNodes9090sv90instance END GD1SpecialAnimationExternalActionGDNodes9090sget90instance;
PROCEDURE GD1SpecialAnimationExternalActionGDNodes9090sset90instance*(v: Object): Object; BEGIN GD1SpecialAnimationExternalActionGDNodes9090clinit(); GD1SpecialAnimationExternalActionGDNodes9090sv90instance := v; RETURN v END GD1SpecialAnimationExternalActionGDNodes9090sset90instance;
PROCEDURE GD1SpecialAnimationExternalActionGDNodes9090clinit*();
BEGIN
    IF GD1SpecialAnimationExternalActionGDNodes9090sinit THEN RETURN END;
    GD1SpecialAnimationExternalActionGDNodes9090sinit := TRUE;
    SpecialAnimation9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD1SpecialAnimationExternalActionGDNodes9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD1SpecialAnimationExternalActionGDNodes9090clinit;
PROCEDURE GD1SpecialAnimationExternalActionGDNodes9090initFields*(this: GD1SpecialAnimationExternalActionGDNodes);
BEGIN
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90abeClientInformation := jcast90AbeClientInformationInterface(GDGameSoftwareInfo9090sget90TEMP90HACK90CLIENT90INFORMATION());
    IF jr90exc # NIL THEN RETURN END;
END GD1SpecialAnimationExternalActionGDNodes9090initFields;
PROCEDURE GD1SpecialAnimationExternalActionGDNodes9090s90getInstance9009090p*(): Object;
BEGIN
    GD1SpecialAnimationExternalActionGDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD1SpecialAnimationExternalActionGDNodes9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD1SpecialAnimationExternalActionGDNodes9090sget90instance(), GD1SpecialAnimationExternalActionGDNodes9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD1SpecialAnimationExternalActionGDNodes(GD1SpecialAnimationExternalActionGDNodes9090sget90instance());
    RETURN NIL;
END GD1SpecialAnimationExternalActionGDNodes9090s90getInstance9009090p;
PROCEDURE GD1SpecialAnimationExternalActionGDNodes9090init9009090p*(this: GD1SpecialAnimationExternalActionGDNodes);
  VAR
    l90scale: REAL;
    l90scaleLayout: INTEGER;
    l90scaleTouchButtons: REAL;
    l90e: Object;
    jres90N994432: Object;
    jexc90N994432: Object;
    jtbrk90N994432: BOOLEAN;
    jtcont90N994432: BOOLEAN;
  PROCEDURE jtry90N994432();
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
  END jtry90N994432;
BEGIN
        SpecialAnimation9090init9019090hO(this, AnimationBehavior9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        GD1SpecialAnimationExternalActionGDNodes9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        jtbrk90N994432 := FALSE; jtcont90N994432 := FALSE; jres90N994432 := NIL;
        jtry90N994432(); jres90N994432 := jr90takeExc();
        IF jres90N994432 # NIL THEN
            jexc90N994432 := jr90excObj(jres90N994432);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N994432) THEN
                l90e := jexc90N994432;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N994432);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END GD1SpecialAnimationExternalActionGDNodes9090init9009090p;
PROCEDURE GD1SpecialAnimationExternalActionGDNodes9090new9009090p*(): Object;
  VAR this: GD1SpecialAnimationExternalActionGDNodes;
BEGIN
    GD1SpecialAnimationExternalActionGDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD1SpecialAnimationExternalActionGDNodes9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1SpecialAnimationExternalActionGDNodes9090new9009090p;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
