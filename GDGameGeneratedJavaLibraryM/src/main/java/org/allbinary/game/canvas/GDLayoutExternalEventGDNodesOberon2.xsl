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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutExternalEventGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0SpecialAnimationExternalEventGDNodes extends SpecialAnimation*)
TYPE
  GD0SpecialAnimationExternalEventGDNodes* = POINTER TO GD0SpecialAnimationExternalEventGDNodesDesc;
  GD0SpecialAnimationExternalEventGDNodesDesc* = RECORD (SpecialAnimationDesc)
    f90stringUtil*: Object;
    f90nullUtil*: Object;
    f90arrayUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
  END;
VAR
  GD0SpecialAnimationExternalEventGDNodes9090sinit: BOOLEAN;
  GD0SpecialAnimationExternalEventGDNodes9090sv90instance*: Object;
PROCEDURE GD0SpecialAnimationExternalEventGDNodes9090sget90instance*(): Object; BEGIN GD0SpecialAnimationExternalEventGDNodes9090clinit(); RETURN GD0SpecialAnimationExternalEventGDNodes9090sv90instance END GD0SpecialAnimationExternalEventGDNodes9090sget90instance;
PROCEDURE GD0SpecialAnimationExternalEventGDNodes9090sset90instance*(v: Object): Object; BEGIN GD0SpecialAnimationExternalEventGDNodes9090clinit(); GD0SpecialAnimationExternalEventGDNodes9090sv90instance := v; RETURN v END GD0SpecialAnimationExternalEventGDNodes9090sset90instance;
PROCEDURE GD0SpecialAnimationExternalEventGDNodes9090clinit*();
BEGIN
    IF GD0SpecialAnimationExternalEventGDNodes9090sinit THEN RETURN END;
    GD0SpecialAnimationExternalEventGDNodes9090sinit := TRUE;
    SpecialAnimation9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD0SpecialAnimationExternalEventGDNodes9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationExternalEventGDNodes9090clinit;
PROCEDURE GD0SpecialAnimationExternalEventGDNodes9090initFields*(this: GD0SpecialAnimationExternalEventGDNodes);
BEGIN
    this.f90stringUtil := StringUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90arrayUtil := ArrayUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationExternalEventGDNodes9090initFields;
PROCEDURE GD0SpecialAnimationExternalEventGDNodes9090s90getInstance9009090p*(): Object;
BEGIN
    GD0SpecialAnimationExternalEventGDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD0SpecialAnimationExternalEventGDNodes9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD0SpecialAnimationExternalEventGDNodes9090sget90instance(), GD0SpecialAnimationExternalEventGDNodes9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD0SpecialAnimationExternalEventGDNodes(GD0SpecialAnimationExternalEventGDNodes9090sget90instance());
    RETURN NIL;
END GD0SpecialAnimationExternalEventGDNodes9090s90getInstance9009090p;
PROCEDURE GD0SpecialAnimationExternalEventGDNodes9090init9009090p*(this: GD0SpecialAnimationExternalEventGDNodes);
  VAR
    l90e: Object;
    jres90N882099: Object;
    jexc90N882099: Object;
    jtbrk90N882099: BOOLEAN;
    jtcont90N882099: BOOLEAN;
  PROCEDURE jtry90N882099();
  BEGIN
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90START9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90END9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N882099;
BEGIN
        SpecialAnimation9090init9019090hO(this, AnimationBehavior9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        GD0SpecialAnimationExternalEventGDNodes9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        jtbrk90N882099 := FALSE; jtcont90N882099 := FALSE; jres90N882099 := NIL;
        jtry90N882099(); jres90N882099 := jr90takeExc();
        IF jres90N882099 # NIL THEN
            jexc90N882099 := jr90excObj(jres90N882099);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N882099) THEN
                l90e := jexc90N882099;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N882099);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END GD0SpecialAnimationExternalEventGDNodes9090init9009090p;
PROCEDURE GD0SpecialAnimationExternalEventGDNodes9090new9009090p*(): Object;
  VAR this: GD0SpecialAnimationExternalEventGDNodes;
BEGIN
    GD0SpecialAnimationExternalEventGDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD0SpecialAnimationExternalEventGDNodes9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationExternalEventGDNodes9090new9009090p;

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD1SpecialAnimationExternalEventGDNodes extends SpecialAnimation*)
TYPE
  GD1SpecialAnimationExternalEventGDNodes* = POINTER TO GD1SpecialAnimationExternalEventGDNodesDesc;
  GD1SpecialAnimationExternalEventGDNodesDesc* = RECORD (SpecialAnimationDesc)
    f90stringUtil*: Object;
    f90nullUtil*: Object;
    f90arrayUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
  END;
VAR
  GD1SpecialAnimationExternalEventGDNodes9090sinit: BOOLEAN;
  GD1SpecialAnimationExternalEventGDNodes9090sv90instance*: Object;
PROCEDURE GD1SpecialAnimationExternalEventGDNodes9090sget90instance*(): Object; BEGIN GD1SpecialAnimationExternalEventGDNodes9090clinit(); RETURN GD1SpecialAnimationExternalEventGDNodes9090sv90instance END GD1SpecialAnimationExternalEventGDNodes9090sget90instance;
PROCEDURE GD1SpecialAnimationExternalEventGDNodes9090sset90instance*(v: Object): Object; BEGIN GD1SpecialAnimationExternalEventGDNodes9090clinit(); GD1SpecialAnimationExternalEventGDNodes9090sv90instance := v; RETURN v END GD1SpecialAnimationExternalEventGDNodes9090sset90instance;
PROCEDURE GD1SpecialAnimationExternalEventGDNodes9090clinit*();
BEGIN
    IF GD1SpecialAnimationExternalEventGDNodes9090sinit THEN RETURN END;
    GD1SpecialAnimationExternalEventGDNodes9090sinit := TRUE;
    SpecialAnimation9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD1SpecialAnimationExternalEventGDNodes9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD1SpecialAnimationExternalEventGDNodes9090clinit;
PROCEDURE GD1SpecialAnimationExternalEventGDNodes9090initFields*(this: GD1SpecialAnimationExternalEventGDNodes);
BEGIN
    this.f90stringUtil := StringUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90arrayUtil := ArrayUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD1SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD1SpecialAnimationExternalEventGDNodes9090initFields;
PROCEDURE GD1SpecialAnimationExternalEventGDNodes9090s90getInstance9009090p*(): Object;
BEGIN
    GD1SpecialAnimationExternalEventGDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD1SpecialAnimationExternalEventGDNodes9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD1SpecialAnimationExternalEventGDNodes9090sget90instance(), GD1SpecialAnimationExternalEventGDNodes9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD1SpecialAnimationExternalEventGDNodes(GD1SpecialAnimationExternalEventGDNodes9090sget90instance());
    RETURN NIL;
END GD1SpecialAnimationExternalEventGDNodes9090s90getInstance9009090p;
PROCEDURE GD1SpecialAnimationExternalEventGDNodes9090init9009090p*(this: GD1SpecialAnimationExternalEventGDNodes);
  VAR
    l90e: Object;
    jres90N87520: Object;
    jexc90N87520: Object;
    jtbrk90N87520: BOOLEAN;
    jtcont90N87520: BOOLEAN;
  PROCEDURE jtry90N87520();
  BEGIN
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90START9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90END9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N87520;
BEGIN
        SpecialAnimation9090init9019090hO(this, AnimationBehavior9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        GD1SpecialAnimationExternalEventGDNodes9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        jtbrk90N87520 := FALSE; jtcont90N87520 := FALSE; jres90N87520 := NIL;
        jtry90N87520(); jres90N87520 := jr90takeExc();
        IF jres90N87520 # NIL THEN
            jexc90N87520 := jr90excObj(jres90N87520);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N87520) THEN
                l90e := jexc90N87520;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N87520);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END GD1SpecialAnimationExternalEventGDNodes9090init9009090p;
PROCEDURE GD1SpecialAnimationExternalEventGDNodes9090new9009090p*(): Object;
  VAR this: GD1SpecialAnimationExternalEventGDNodes;
BEGIN
    GD1SpecialAnimationExternalEventGDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD1SpecialAnimationExternalEventGDNodes9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1SpecialAnimationExternalEventGDNodes9090new9009090p;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
