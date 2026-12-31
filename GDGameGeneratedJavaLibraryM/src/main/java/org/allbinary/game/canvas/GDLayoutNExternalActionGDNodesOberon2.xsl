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
<xsl:when test="$index=0 and $partition=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=0 and $partition=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:when test="$index=1 and $partition=0"><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$index=1 and $partition=1"><xsl:call-template name="fragment3"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutNExternalActionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas.node.action*)

(*jclass GD0ExternalAction0GDNodes extends Object*)
TYPE
  GD0ExternalAction0GDNodes* = POINTER TO GD0ExternalAction0GDNodesDesc;
  GD0ExternalAction0GDNodesDesc* = RECORD (ObjectDesc)
    f90stringUtil*: Object;
    f90EMPTY90STRING*: Object;
    f90nullUtil*: Object;
    f90arrayUtil*: Object;
    f90basicColorUtil*: Object;
    f90smallBasicColorCacheFactory*: Object;
    f90pointFactory*: Object;
    f90gameTickTimeDelayHelper*: Object;
    f90gameTickDisplayInfoSingleton*: Object;
    f90smallIntegerSingletonFactory*: Object;
    f90gameGlobalsFactory*: Object;
    f90gdBehaviorUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90gdObjectsFactory*: Object;
    f90imageResources*: Object;
    f90resources*: Object;
    f90abeClientInformation*: Object;
    f90scale*: REAL;
    f90halfScale*: REAL;
    f90scaleTouchButtons*: REAL;
  END;
VAR
  GD0ExternalAction0GDNodes9090sinit: BOOLEAN;
  GD0ExternalAction0GDNodes9090sv90instance*: Object;
PROCEDURE GD0ExternalAction0GDNodes9090sget90instance*(): Object; BEGIN GD0ExternalAction0GDNodes9090clinit(); RETURN GD0ExternalAction0GDNodes9090sv90instance END GD0ExternalAction0GDNodes9090sget90instance;
PROCEDURE GD0ExternalAction0GDNodes9090sset90instance*(v: Object): Object; BEGIN GD0ExternalAction0GDNodes9090clinit(); GD0ExternalAction0GDNodes9090sv90instance := v; RETURN v END GD0ExternalAction0GDNodes9090sset90instance;
PROCEDURE GD0ExternalAction0GDNodes9090clinit*();
BEGIN
    IF GD0ExternalAction0GDNodes9090sinit THEN RETURN END;
    GD0ExternalAction0GDNodes9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD0ExternalAction0GDNodes9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD0ExternalAction0GDNodes9090clinit;
PROCEDURE GD0ExternalAction0GDNodes9090initFields*(this: GD0ExternalAction0GDNodes);
BEGIN
    this.f90stringUtil := StringUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EMPTY90STRING := jgetf90EMPTY90STRING9090cStringUtil(this.f90stringUtil);
    IF jr90exc # NIL THEN RETURN END;
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90arrayUtil := ArrayUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90basicColorUtil := BasicColorUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90smallBasicColorCacheFactory := SmallBasicColorCacheFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90pointFactory := PointFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameTickDisplayInfoSingleton := GameTickDisplayInfoSingleton9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90smallIntegerSingletonFactory := SmallIntegerSingletonFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobalsFactory := GameGlobalsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdBehaviorUtil := GDBehaviorUtil9090s90getInstance9009090h();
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
    this.f90abeClientInformation := jcast90AbeClientInformationInterface(GDGameSoftwareInfo9090sget90TEMP90HACK90CLIENT90INFORMATION());
    IF jr90exc # NIL THEN RETURN END;
    this.f90scale := jgetf90scale9090cGD0LayoutUtil(GD0LayoutUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
    this.f90halfScale := ((this.f90scale) / jr90d2f(jr90d(2.0E0)));
    IF jr90exc # NIL THEN RETURN END;
    this.f90scaleTouchButtons := 1.0E0;
END GD0ExternalAction0GDNodes9090initFields;
PROCEDURE GD0ExternalAction0GDNodes9090init9009090p*(this: GD0ExternalAction0GDNodes);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GD0ExternalAction0GDNodes9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GD0ExternalAction0GDNodes9090init9009090p;
PROCEDURE GD0ExternalAction0GDNodes9090new9009090p*(): Object;
  VAR this: GD0ExternalAction0GDNodes;
BEGIN
    GD0ExternalAction0GDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD0ExternalAction0GDNodes9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0ExternalAction0GDNodes9090new9009090p;
PROCEDURE GD0ExternalAction0GDNodes9090s90getInstance9009090p*(): Object;
BEGIN
    GD0ExternalAction0GDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD0ExternalAction0GDNodes9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD0ExternalAction0GDNodes9090sget90instance(), GD0ExternalAction0GDNodes9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD0ExternalAction0GDNodes(GD0ExternalAction0GDNodes9090sget90instance());
    RETURN NIL;
END GD0ExternalAction0GDNodes9090s90getInstance9009090p;

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas.node.action*)

(*jclass GD0ExternalAction1GDNodes extends Object*)
TYPE
  GD0ExternalAction1GDNodes* = POINTER TO GD0ExternalAction1GDNodesDesc;
  GD0ExternalAction1GDNodesDesc* = RECORD (ObjectDesc)
    f90stringUtil*: Object;
    f90EMPTY90STRING*: Object;
    f90nullUtil*: Object;
    f90arrayUtil*: Object;
    f90basicColorUtil*: Object;
    f90smallBasicColorCacheFactory*: Object;
    f90pointFactory*: Object;
    f90gameTickTimeDelayHelper*: Object;
    f90gameTickDisplayInfoSingleton*: Object;
    f90smallIntegerSingletonFactory*: Object;
    f90gameGlobalsFactory*: Object;
    f90gdBehaviorUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90gdObjectsFactory*: Object;
    f90imageResources*: Object;
    f90resources*: Object;
    f90abeClientInformation*: Object;
    f90scale*: REAL;
    f90halfScale*: REAL;
    f90scaleTouchButtons*: REAL;
  END;
VAR
  GD0ExternalAction1GDNodes9090sinit: BOOLEAN;
  GD0ExternalAction1GDNodes9090sv90instance*: Object;
PROCEDURE GD0ExternalAction1GDNodes9090sget90instance*(): Object; BEGIN GD0ExternalAction1GDNodes9090clinit(); RETURN GD0ExternalAction1GDNodes9090sv90instance END GD0ExternalAction1GDNodes9090sget90instance;
PROCEDURE GD0ExternalAction1GDNodes9090sset90instance*(v: Object): Object; BEGIN GD0ExternalAction1GDNodes9090clinit(); GD0ExternalAction1GDNodes9090sv90instance := v; RETURN v END GD0ExternalAction1GDNodes9090sset90instance;
PROCEDURE GD0ExternalAction1GDNodes9090clinit*();
BEGIN
    IF GD0ExternalAction1GDNodes9090sinit THEN RETURN END;
    GD0ExternalAction1GDNodes9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD0ExternalAction1GDNodes9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD0ExternalAction1GDNodes9090clinit;
PROCEDURE GD0ExternalAction1GDNodes9090initFields*(this: GD0ExternalAction1GDNodes);
BEGIN
    this.f90stringUtil := StringUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EMPTY90STRING := jgetf90EMPTY90STRING9090cStringUtil(this.f90stringUtil);
    IF jr90exc # NIL THEN RETURN END;
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90arrayUtil := ArrayUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90basicColorUtil := BasicColorUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90smallBasicColorCacheFactory := SmallBasicColorCacheFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90pointFactory := PointFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameTickDisplayInfoSingleton := GameTickDisplayInfoSingleton9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90smallIntegerSingletonFactory := SmallIntegerSingletonFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobalsFactory := GameGlobalsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdBehaviorUtil := GDBehaviorUtil9090s90getInstance9009090h();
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
    this.f90abeClientInformation := jcast90AbeClientInformationInterface(GDGameSoftwareInfo9090sget90TEMP90HACK90CLIENT90INFORMATION());
    IF jr90exc # NIL THEN RETURN END;
    this.f90scale := jgetf90scale9090cGD0LayoutUtil(GD0LayoutUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
    this.f90halfScale := ((this.f90scale) / jr90d2f(jr90d(2.0E0)));
    IF jr90exc # NIL THEN RETURN END;
    this.f90scaleTouchButtons := 1.0E0;
END GD0ExternalAction1GDNodes9090initFields;
PROCEDURE GD0ExternalAction1GDNodes9090init9009090p*(this: GD0ExternalAction1GDNodes);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GD0ExternalAction1GDNodes9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GD0ExternalAction1GDNodes9090init9009090p;
PROCEDURE GD0ExternalAction1GDNodes9090new9009090p*(): Object;
  VAR this: GD0ExternalAction1GDNodes;
BEGIN
    GD0ExternalAction1GDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD0ExternalAction1GDNodes9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0ExternalAction1GDNodes9090new9009090p;
PROCEDURE GD0ExternalAction1GDNodes9090s90getInstance9009090p*(): Object;
BEGIN
    GD0ExternalAction1GDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD0ExternalAction1GDNodes9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD0ExternalAction1GDNodes9090sget90instance(), GD0ExternalAction1GDNodes9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD0ExternalAction1GDNodes(GD0ExternalAction1GDNodes9090sget90instance());
    RETURN NIL;
END GD0ExternalAction1GDNodes9090s90getInstance9009090p;

</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas.node.action*)

(*jclass GD1ExternalAction0GDNodes extends Object*)
TYPE
  GD1ExternalAction0GDNodes* = POINTER TO GD1ExternalAction0GDNodesDesc;
  GD1ExternalAction0GDNodesDesc* = RECORD (ObjectDesc)
    f90stringUtil*: Object;
    f90EMPTY90STRING*: Object;
    f90nullUtil*: Object;
    f90arrayUtil*: Object;
    f90basicColorUtil*: Object;
    f90smallBasicColorCacheFactory*: Object;
    f90pointFactory*: Object;
    f90gameTickTimeDelayHelper*: Object;
    f90gameTickDisplayInfoSingleton*: Object;
    f90smallIntegerSingletonFactory*: Object;
    f90gameGlobalsFactory*: Object;
    f90gdBehaviorUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90gdObjectsFactory*: Object;
    f90imageResources*: Object;
    f90resources*: Object;
    f90abeClientInformation*: Object;
    f90scale*: REAL;
    f90halfScale*: REAL;
    f90scaleTouchButtons*: REAL;
  END;
VAR
  GD1ExternalAction0GDNodes9090sinit: BOOLEAN;
  GD1ExternalAction0GDNodes9090sv90instance*: Object;
PROCEDURE GD1ExternalAction0GDNodes9090sget90instance*(): Object; BEGIN GD1ExternalAction0GDNodes9090clinit(); RETURN GD1ExternalAction0GDNodes9090sv90instance END GD1ExternalAction0GDNodes9090sget90instance;
PROCEDURE GD1ExternalAction0GDNodes9090sset90instance*(v: Object): Object; BEGIN GD1ExternalAction0GDNodes9090clinit(); GD1ExternalAction0GDNodes9090sv90instance := v; RETURN v END GD1ExternalAction0GDNodes9090sset90instance;
PROCEDURE GD1ExternalAction0GDNodes9090clinit*();
BEGIN
    IF GD1ExternalAction0GDNodes9090sinit THEN RETURN END;
    GD1ExternalAction0GDNodes9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD1ExternalAction0GDNodes9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD1ExternalAction0GDNodes9090clinit;
PROCEDURE GD1ExternalAction0GDNodes9090initFields*(this: GD1ExternalAction0GDNodes);
BEGIN
    this.f90stringUtil := StringUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EMPTY90STRING := jgetf90EMPTY90STRING9090cStringUtil(this.f90stringUtil);
    IF jr90exc # NIL THEN RETURN END;
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90arrayUtil := ArrayUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90basicColorUtil := BasicColorUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90smallBasicColorCacheFactory := SmallBasicColorCacheFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90pointFactory := PointFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameTickDisplayInfoSingleton := GameTickDisplayInfoSingleton9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90smallIntegerSingletonFactory := SmallIntegerSingletonFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobalsFactory := GameGlobalsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdBehaviorUtil := GDBehaviorUtil9090s90getInstance9009090h();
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
    this.f90abeClientInformation := jcast90AbeClientInformationInterface(GDGameSoftwareInfo9090sget90TEMP90HACK90CLIENT90INFORMATION());
    IF jr90exc # NIL THEN RETURN END;
    this.f90scale := jgetf90scale9090cGD1LayoutUtil(GD1LayoutUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
    this.f90halfScale := ((this.f90scale) / jr90d2f(jr90d(2.0E0)));
    IF jr90exc # NIL THEN RETURN END;
    this.f90scaleTouchButtons := jm90getGameScale9039090hFFF9090cGDConfig(GDConfig9090s90getInstance9009090h(), 1.0E0, 1.0E0, 1.0E0);
    IF jr90exc # NIL THEN RETURN END;
END GD1ExternalAction0GDNodes9090initFields;
PROCEDURE GD1ExternalAction0GDNodes9090init9009090p*(this: GD1ExternalAction0GDNodes);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GD1ExternalAction0GDNodes9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GD1ExternalAction0GDNodes9090init9009090p;
PROCEDURE GD1ExternalAction0GDNodes9090new9009090p*(): Object;
  VAR this: GD1ExternalAction0GDNodes;
BEGIN
    GD1ExternalAction0GDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD1ExternalAction0GDNodes9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1ExternalAction0GDNodes9090new9009090p;
PROCEDURE GD1ExternalAction0GDNodes9090s90getInstance9009090p*(): Object;
BEGIN
    GD1ExternalAction0GDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD1ExternalAction0GDNodes9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD1ExternalAction0GDNodes9090sget90instance(), GD1ExternalAction0GDNodes9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD1ExternalAction0GDNodes(GD1ExternalAction0GDNodes9090sget90instance());
    RETURN NIL;
END GD1ExternalAction0GDNodes9090s90getInstance9009090p;

</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas.node.action*)

(*jclass GD1ExternalAction1GDNodes extends Object*)
TYPE
  GD1ExternalAction1GDNodes* = POINTER TO GD1ExternalAction1GDNodesDesc;
  GD1ExternalAction1GDNodesDesc* = RECORD (ObjectDesc)
    f90stringUtil*: Object;
    f90EMPTY90STRING*: Object;
    f90nullUtil*: Object;
    f90arrayUtil*: Object;
    f90basicColorUtil*: Object;
    f90smallBasicColorCacheFactory*: Object;
    f90pointFactory*: Object;
    f90gameTickTimeDelayHelper*: Object;
    f90gameTickDisplayInfoSingleton*: Object;
    f90smallIntegerSingletonFactory*: Object;
    f90gameGlobalsFactory*: Object;
    f90gdBehaviorUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90gdObjectsFactory*: Object;
    f90imageResources*: Object;
    f90resources*: Object;
    f90abeClientInformation*: Object;
    f90scale*: REAL;
    f90halfScale*: REAL;
    f90scaleTouchButtons*: REAL;
  END;
VAR
  GD1ExternalAction1GDNodes9090sinit: BOOLEAN;
  GD1ExternalAction1GDNodes9090sv90instance*: Object;
PROCEDURE GD1ExternalAction1GDNodes9090sget90instance*(): Object; BEGIN GD1ExternalAction1GDNodes9090clinit(); RETURN GD1ExternalAction1GDNodes9090sv90instance END GD1ExternalAction1GDNodes9090sget90instance;
PROCEDURE GD1ExternalAction1GDNodes9090sset90instance*(v: Object): Object; BEGIN GD1ExternalAction1GDNodes9090clinit(); GD1ExternalAction1GDNodes9090sv90instance := v; RETURN v END GD1ExternalAction1GDNodes9090sset90instance;
PROCEDURE GD1ExternalAction1GDNodes9090clinit*();
BEGIN
    IF GD1ExternalAction1GDNodes9090sinit THEN RETURN END;
    GD1ExternalAction1GDNodes9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD1ExternalAction1GDNodes9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD1ExternalAction1GDNodes9090clinit;
PROCEDURE GD1ExternalAction1GDNodes9090initFields*(this: GD1ExternalAction1GDNodes);
BEGIN
    this.f90stringUtil := StringUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EMPTY90STRING := jgetf90EMPTY90STRING9090cStringUtil(this.f90stringUtil);
    IF jr90exc # NIL THEN RETURN END;
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90arrayUtil := ArrayUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90basicColorUtil := BasicColorUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90smallBasicColorCacheFactory := SmallBasicColorCacheFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90pointFactory := PointFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameTickDisplayInfoSingleton := GameTickDisplayInfoSingleton9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90smallIntegerSingletonFactory := SmallIntegerSingletonFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobalsFactory := GameGlobalsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdBehaviorUtil := GDBehaviorUtil9090s90getInstance9009090h();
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
    this.f90abeClientInformation := jcast90AbeClientInformationInterface(GDGameSoftwareInfo9090sget90TEMP90HACK90CLIENT90INFORMATION());
    IF jr90exc # NIL THEN RETURN END;
    this.f90scale := jgetf90scale9090cGD1LayoutUtil(GD1LayoutUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
    this.f90halfScale := ((this.f90scale) / jr90d2f(jr90d(2.0E0)));
    IF jr90exc # NIL THEN RETURN END;
    this.f90scaleTouchButtons := jm90getGameScale9039090hFFF9090cGDConfig(GDConfig9090s90getInstance9009090h(), 1.0E0, 1.0E0, 1.0E0);
    IF jr90exc # NIL THEN RETURN END;
END GD1ExternalAction1GDNodes9090initFields;
PROCEDURE GD1ExternalAction1GDNodes9090init9009090p*(this: GD1ExternalAction1GDNodes);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GD1ExternalAction1GDNodes9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GD1ExternalAction1GDNodes9090init9009090p;
PROCEDURE GD1ExternalAction1GDNodes9090new9009090p*(): Object;
  VAR this: GD1ExternalAction1GDNodes;
BEGIN
    GD1ExternalAction1GDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD1ExternalAction1GDNodes9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1ExternalAction1GDNodes9090new9009090p;
PROCEDURE GD1ExternalAction1GDNodes9090s90getInstance9009090p*(): Object;
BEGIN
    GD1ExternalAction1GDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD1ExternalAction1GDNodes9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD1ExternalAction1GDNodes9090sget90instance(), GD1ExternalAction1GDNodes9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD1ExternalAction1GDNodes(GD1ExternalAction1GDNodes9090sget90instance());
    RETURN NIL;
END GD1ExternalAction1GDNodes9090s90getInstance9009090p;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
