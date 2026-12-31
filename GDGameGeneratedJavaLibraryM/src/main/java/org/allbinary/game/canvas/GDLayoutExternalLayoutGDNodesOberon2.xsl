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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutExternalLayoutGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0SpecialAnimationExternalLayoutGDNodes extends SpecialAnimation*)
TYPE
  GD0SpecialAnimationExternalLayoutGDNodes* = POINTER TO GD0SpecialAnimationExternalLayoutGDNodesDesc;
  GD0SpecialAnimationExternalLayoutGDNodesDesc* = RECORD (SpecialAnimationDesc)
    f90globals*: Object;
    f90layoutNameList*: Object;
    f90layoutGDNodeList*: Object;
  END;
VAR
  GD0SpecialAnimationExternalLayoutGDNodes9090sinit: BOOLEAN;
  GD0SpecialAnimationExternalLayoutGDNodes9090sv90instance*: Object;
PROCEDURE GD0SpecialAnimationExternalLayoutGDNodes9090sget90instance*(): Object; BEGIN GD0SpecialAnimationExternalLayoutGDNodes9090clinit(); RETURN GD0SpecialAnimationExternalLayoutGDNodes9090sv90instance END GD0SpecialAnimationExternalLayoutGDNodes9090sget90instance;
PROCEDURE GD0SpecialAnimationExternalLayoutGDNodes9090sset90instance*(v: Object): Object; BEGIN GD0SpecialAnimationExternalLayoutGDNodes9090clinit(); GD0SpecialAnimationExternalLayoutGDNodes9090sv90instance := v; RETURN v END GD0SpecialAnimationExternalLayoutGDNodes9090sset90instance;
PROCEDURE GD0SpecialAnimationExternalLayoutGDNodes9090clinit*();
BEGIN
    IF GD0SpecialAnimationExternalLayoutGDNodes9090sinit THEN RETURN END;
    GD0SpecialAnimationExternalLayoutGDNodes9090sinit := TRUE;
    SpecialAnimation9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD0SpecialAnimationExternalLayoutGDNodes9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationExternalLayoutGDNodes9090clinit;
PROCEDURE GD0SpecialAnimationExternalLayoutGDNodes9090initFields*(this: GD0SpecialAnimationExternalLayoutGDNodes);
BEGIN
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90layoutNameList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90layoutGDNodeList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationExternalLayoutGDNodes9090initFields;
PROCEDURE GD0SpecialAnimationExternalLayoutGDNodes9090s90getInstance9009090p*(): Object;
BEGIN
    GD0SpecialAnimationExternalLayoutGDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD0SpecialAnimationExternalLayoutGDNodes9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD0SpecialAnimationExternalLayoutGDNodes9090sget90instance(), GD0SpecialAnimationExternalLayoutGDNodes9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD0SpecialAnimationExternalLayoutGDNodes(GD0SpecialAnimationExternalLayoutGDNodes9090sget90instance());
    RETURN NIL;
END GD0SpecialAnimationExternalLayoutGDNodes9090s90getInstance9009090p;
PROCEDURE (VAR this: GD0SpecialAnimationExternalLayoutGDNodesDesc) m90createSpecialAnimationImageResources9009090p90rO*(): Object;
  VAR
    l90e: Object;
    jres90N82417: Object;
    jexc90N82417: Object;
    jtbrk90N82417: BOOLEAN;
    jtcont90N82417: BOOLEAN;
    jret: BOOLEAN;
    jretv: Object;
  PROCEDURE jtry90N82417();
  BEGIN
            jretv := GD0SpecialAnimationImageResources9090s90getInstanceOrCreate9009090h(); jret := TRUE; RETURN;
  END jtry90N82417;
BEGIN
        jtbrk90N82417 := FALSE; jtcont90N82417 := FALSE; jres90N82417 := NIL;
        jtry90N82417(); jres90N82417 := jr90takeExc();
        IF jres90N82417 # NIL THEN
            jexc90N82417 := jr90excObj(jres90N82417);
            IF jr90exc # NIL THEN RETURN NIL END;
            IF jisa90Exception(jexc90N82417) THEN
                l90e := jexc90N82417;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), jr90str("GD0SpecialAnimationImageResources")), this.jself, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN NIL END;
            ELSE
                jr90throw(jres90N82417);
                IF jr90exc # NIL THEN RETURN NIL END;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jret THEN RETURN jretv END;
        RETURN NIL;
    RETURN NIL;
END m90createSpecialAnimationImageResources9009090p90rO;
PROCEDURE (VAR this: GD0SpecialAnimationExternalLayoutGDNodesDesc) m90createSpecialAnimationGDResources9009090p90rO*(): Object;
  VAR
    l90e: Object;
    jres90N82600: Object;
    jexc90N82600: Object;
    jtbrk90N82600: BOOLEAN;
    jtcont90N82600: BOOLEAN;
    jret: BOOLEAN;
    jretv: Object;
  PROCEDURE jtry90N82600();
  BEGIN
            jretv := GD0SpecialAnimationGDResources9090s90getInstanceOrCreate9009090h(); jret := TRUE; RETURN;
  END jtry90N82600;
BEGIN
        jtbrk90N82600 := FALSE; jtcont90N82600 := FALSE; jres90N82600 := NIL;
        jtry90N82600(); jres90N82600 := jr90takeExc();
        IF jres90N82600 # NIL THEN
            jexc90N82600 := jr90excObj(jres90N82600);
            IF jr90exc # NIL THEN RETURN NIL END;
            IF jisa90Exception(jexc90N82600) THEN
                l90e := jexc90N82600;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN NIL END;
            ELSE
                jr90throw(jres90N82600);
                IF jr90exc # NIL THEN RETURN NIL END;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jret THEN RETURN jretv END;
        RETURN NIL;
    RETURN NIL;
END m90createSpecialAnimationGDResources9009090p90rO;
PROCEDURE GD0SpecialAnimationExternalLayoutGDNodes9090init9009090p*(this: GD0SpecialAnimationExternalLayoutGDNodes);
  VAR
    l90imageResources: Object;
    l90resources: Object;
    l90e: Object;
    jres90N827998: Object;
    jexc90N827998: Object;
    jtbrk90N827998: BOOLEAN;
    jtcont90N827998: BOOLEAN;
  PROCEDURE jtry90N827998();
  BEGIN
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90START9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
            l90imageResources := GD0SpecialAnimationExternalLayoutGDNodes9090u90createSpecialAnimationImageResources9009090h(this);
            IF jr90exc # NIL THEN RETURN END;
            l90resources := GD0SpecialAnimationExternalLayoutGDNodes9090u90createSpecialAnimationGDResources9009090h(this);
            IF jr90exc # NIL THEN RETURN END;
            jm90init9029090hOO9090cGD0Game0ExternalLinkLayoutGDNode(GD0Game0ExternalLinkLayoutGDNode9090s90getInstance9009090h(), l90imageResources, l90resources);
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hT9090cBasicArrayList(this.f90layoutNameList, jr90str("LandscapeBases"));
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(this.f90layoutGDNodeList, jgetf90LandscapeBasesGDNode9090cGD0SpecialAnimationGlobals(this.f90globals));
            IF jr90exc # NIL THEN RETURN END;
            jm90init9029090hOO9090cGD0Game1ExternalLinkLayoutGDNode(GD0Game1ExternalLinkLayoutGDNode9090s90getInstance9009090h(), l90imageResources, l90resources);
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hT9090cBasicArrayList(this.f90layoutNameList, jr90str("PortraitBases"));
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(this.f90layoutGDNodeList, jgetf90PortraitBasesGDNode9090cGD0SpecialAnimationGlobals(this.f90globals));
            IF jr90exc # NIL THEN RETURN END;
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90END9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N827998;
BEGIN
        SpecialAnimation9090init9019090hO(this, AnimationBehavior9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        GD0SpecialAnimationExternalLayoutGDNodes9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        jtbrk90N827998 := FALSE; jtcont90N827998 := FALSE; jres90N827998 := NIL;
        jtry90N827998(); jres90N827998 := jr90takeExc();
        IF jres90N827998 # NIL THEN
            jexc90N827998 := jr90excObj(jres90N827998);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N827998) THEN
                l90e := jexc90N827998;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N827998);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END GD0SpecialAnimationExternalLayoutGDNodes9090init9009090p;
PROCEDURE GD0SpecialAnimationExternalLayoutGDNodes9090new9009090p*(): Object;
  VAR this: GD0SpecialAnimationExternalLayoutGDNodes;
BEGIN
    GD0SpecialAnimationExternalLayoutGDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD0SpecialAnimationExternalLayoutGDNodes9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationExternalLayoutGDNodes9090new9009090p;

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD1SpecialAnimationExternalLayoutGDNodes extends SpecialAnimation*)
TYPE
  GD1SpecialAnimationExternalLayoutGDNodes* = POINTER TO GD1SpecialAnimationExternalLayoutGDNodesDesc;
  GD1SpecialAnimationExternalLayoutGDNodesDesc* = RECORD (SpecialAnimationDesc)
    f90globals*: Object;
    f90layoutNameList*: Object;
    f90layoutGDNodeList*: Object;
  END;
VAR
  GD1SpecialAnimationExternalLayoutGDNodes9090sinit: BOOLEAN;
  GD1SpecialAnimationExternalLayoutGDNodes9090sv90instance*: Object;
PROCEDURE GD1SpecialAnimationExternalLayoutGDNodes9090sget90instance*(): Object; BEGIN GD1SpecialAnimationExternalLayoutGDNodes9090clinit(); RETURN GD1SpecialAnimationExternalLayoutGDNodes9090sv90instance END GD1SpecialAnimationExternalLayoutGDNodes9090sget90instance;
PROCEDURE GD1SpecialAnimationExternalLayoutGDNodes9090sset90instance*(v: Object): Object; BEGIN GD1SpecialAnimationExternalLayoutGDNodes9090clinit(); GD1SpecialAnimationExternalLayoutGDNodes9090sv90instance := v; RETURN v END GD1SpecialAnimationExternalLayoutGDNodes9090sset90instance;
PROCEDURE GD1SpecialAnimationExternalLayoutGDNodes9090clinit*();
BEGIN
    IF GD1SpecialAnimationExternalLayoutGDNodes9090sinit THEN RETURN END;
    GD1SpecialAnimationExternalLayoutGDNodes9090sinit := TRUE;
    SpecialAnimation9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD1SpecialAnimationExternalLayoutGDNodes9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD1SpecialAnimationExternalLayoutGDNodes9090clinit;
PROCEDURE GD1SpecialAnimationExternalLayoutGDNodes9090initFields*(this: GD1SpecialAnimationExternalLayoutGDNodes);
BEGIN
    this.f90globals := GD1SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90layoutNameList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90layoutGDNodeList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD1SpecialAnimationExternalLayoutGDNodes9090initFields;
PROCEDURE GD1SpecialAnimationExternalLayoutGDNodes9090s90getInstance9009090p*(): Object;
BEGIN
    GD1SpecialAnimationExternalLayoutGDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD1SpecialAnimationExternalLayoutGDNodes9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD1SpecialAnimationExternalLayoutGDNodes9090sget90instance(), GD1SpecialAnimationExternalLayoutGDNodes9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD1SpecialAnimationExternalLayoutGDNodes(GD1SpecialAnimationExternalLayoutGDNodes9090sget90instance());
    RETURN NIL;
END GD1SpecialAnimationExternalLayoutGDNodes9090s90getInstance9009090p;
PROCEDURE (VAR this: GD1SpecialAnimationExternalLayoutGDNodesDesc) m90createSpecialAnimationImageResources9009090p90rO*(): Object;
  VAR
    l90e: Object;
    jres90N80527: Object;
    jexc90N80527: Object;
    jtbrk90N80527: BOOLEAN;
    jtcont90N80527: BOOLEAN;
    jret: BOOLEAN;
    jretv: Object;
  PROCEDURE jtry90N80527();
  BEGIN
            jretv := GD1SpecialAnimationImageResources9090s90getInstanceOrCreate9009090h(); jret := TRUE; RETURN;
  END jtry90N80527;
BEGIN
        jtbrk90N80527 := FALSE; jtcont90N80527 := FALSE; jres90N80527 := NIL;
        jtry90N80527(); jres90N80527 := jr90takeExc();
        IF jres90N80527 # NIL THEN
            jexc90N80527 := jr90excObj(jres90N80527);
            IF jr90exc # NIL THEN RETURN NIL END;
            IF jisa90Exception(jexc90N80527) THEN
                l90e := jexc90N80527;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jr90concat(jgetf90EXCEPTION90LABEL9090cCommonStrings(this.f90commonStrings), jr90str("GD1SpecialAnimationImageResources")), this.jself, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN NIL END;
            ELSE
                jr90throw(jres90N80527);
                IF jr90exc # NIL THEN RETURN NIL END;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jret THEN RETURN jretv END;
        RETURN NIL;
    RETURN NIL;
END m90createSpecialAnimationImageResources9009090p90rO;
PROCEDURE (VAR this: GD1SpecialAnimationExternalLayoutGDNodesDesc) m90createSpecialAnimationGDResources9009090p90rO*(): Object;
  VAR
    l90e: Object;
    jres90N80710: Object;
    jexc90N80710: Object;
    jtbrk90N80710: BOOLEAN;
    jtcont90N80710: BOOLEAN;
    jret: BOOLEAN;
    jretv: Object;
  PROCEDURE jtry90N80710();
  BEGIN
            jretv := GD1SpecialAnimationGDResources9090s90getInstanceOrCreate9009090h(); jret := TRUE; RETURN;
  END jtry90N80710;
BEGIN
        jtbrk90N80710 := FALSE; jtcont90N80710 := FALSE; jres90N80710 := NIL;
        jtry90N80710(); jres90N80710 := jr90takeExc();
        IF jres90N80710 # NIL THEN
            jexc90N80710 := jr90excObj(jres90N80710);
            IF jr90exc # NIL THEN RETURN NIL END;
            IF jisa90Exception(jexc90N80710) THEN
                l90e := jexc90N80710;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN NIL END;
            ELSE
                jr90throw(jres90N80710);
                IF jr90exc # NIL THEN RETURN NIL END;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jret THEN RETURN jretv END;
        RETURN NIL;
    RETURN NIL;
END m90createSpecialAnimationGDResources9009090p90rO;
PROCEDURE GD1SpecialAnimationExternalLayoutGDNodes9090init9009090p*(this: GD1SpecialAnimationExternalLayoutGDNodes);
  VAR
    l90imageResources: Object;
    l90resources: Object;
    l90e: Object;
    jres90N809908: Object;
    jexc90N809908: Object;
    jtbrk90N809908: BOOLEAN;
    jtcont90N809908: BOOLEAN;
  PROCEDURE jtry90N809908();
  BEGIN
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90START9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
            l90imageResources := GD1SpecialAnimationExternalLayoutGDNodes9090u90createSpecialAnimationImageResources9009090h(this);
            IF jr90exc # NIL THEN RETURN END;
            l90resources := GD1SpecialAnimationExternalLayoutGDNodes9090u90createSpecialAnimationGDResources9009090h(this);
            IF jr90exc # NIL THEN RETURN END;
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90END9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N809908;
BEGIN
        SpecialAnimation9090init9019090hO(this, AnimationBehavior9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        GD1SpecialAnimationExternalLayoutGDNodes9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        jtbrk90N809908 := FALSE; jtcont90N809908 := FALSE; jres90N809908 := NIL;
        jtry90N809908(); jres90N809908 := jr90takeExc();
        IF jres90N809908 # NIL THEN
            jexc90N809908 := jr90excObj(jres90N809908);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N809908) THEN
                l90e := jexc90N809908;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N809908);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END GD1SpecialAnimationExternalLayoutGDNodes9090init9009090p;
PROCEDURE GD1SpecialAnimationExternalLayoutGDNodes9090new9009090p*(): Object;
  VAR this: GD1SpecialAnimationExternalLayoutGDNodes;
BEGIN
    GD1SpecialAnimationExternalLayoutGDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD1SpecialAnimationExternalLayoutGDNodes9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1SpecialAnimationExternalLayoutGDNodes9090new9009090p;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
