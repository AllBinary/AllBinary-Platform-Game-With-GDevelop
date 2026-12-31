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
<xsl:variable name="node17091" select="number(substring(generate-id($events[1]),2)) - 65536"/>
<xsl:variable name="node17114" select="number(substring(generate-id($events[2]),2)) - 65536"/>
<xsl:variable name="node17356" select="number(substring(generate-id($events[3]),2)) - 65536"/>
<xsl:variable name="node17386" select="number(substring(generate-id($events[4]),2)) - 65536"/>
<xsl:variable name="node17416" select="number(substring(generate-id($events[5]),2)) - 65536"/>
<xsl:variable name="node17461" select="number(substring(generate-id($events[6]),2)) - 65536"/>
<xsl:variable name="node17506" select="number(substring(generate-id($events[7]),2)) - 65536"/>
<xsl:variable name="node17551" select="number(substring(generate-id($events[8]),2)) - 65536"/>
<xsl:variable name="node17596" select="number(substring(generate-id($events[9]),2)) - 65536"/>
<xsl:variable name="node17626" select="number(substring(generate-id($events[10]),2)) - 65536"/>
<xsl:variable name="node19536" select="number(substring(generate-id($conditions[27]),2)) - 65536"/>
<xsl:variable name="node21119" select="number(substring(generate-id($actions[124]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0 and $partition=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/><xsl:call-template name="fragment13"/><xsl:call-template name="fragment14"/><xsl:call-template name="fragment15"/><xsl:call-template name="fragment16"/><xsl:call-template name="fragment17"/><xsl:call-template name="fragment18"/><xsl:call-template name="fragment19"/><xsl:call-template name="fragment20"/><xsl:call-template name="fragment21"/><xsl:call-template name="fragment22"/><xsl:call-template name="fragment23"/><xsl:call-template name="fragment24"/><xsl:call-template name="fragment25"/><xsl:call-template name="fragment26"/></xsl:when>
<xsl:when test="$index=0 and $partition=1"><xsl:call-template name="fragment27"/><xsl:call-template name="fragment28"/><xsl:call-template name="fragment29"/><xsl:call-template name="fragment30"/><xsl:call-template name="fragment31"/><xsl:call-template name="fragment32"/><xsl:call-template name="fragment33"/><xsl:call-template name="fragment34"/><xsl:call-template name="fragment35"/><xsl:call-template name="fragment36"/><xsl:call-template name="fragment37"/><xsl:call-template name="fragment38"/><xsl:call-template name="fragment39"/><xsl:call-template name="fragment40"/><xsl:call-template name="fragment41"/><xsl:call-template name="fragment42"/><xsl:call-template name="fragment43"/><xsl:call-template name="fragment44"/><xsl:call-template name="fragment45"/><xsl:call-template name="fragment46"/><xsl:call-template name="fragment47"/><xsl:call-template name="fragment48"/><xsl:call-template name="fragment49"/><xsl:call-template name="fragment50"/><xsl:call-template name="fragment51"/><xsl:call-template name="fragment52"/><xsl:call-template name="fragment53"/><xsl:call-template name="fragment54"/></xsl:when>
<xsl:when test="$index=1 and $partition=0"><xsl:call-template name="fragment55"/><xsl:call-template name="fragment56"/></xsl:when>
<xsl:when test="$index=1 and $partition=1"><xsl:call-template name="fragment57"/><xsl:call-template name="fragment58"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDOtherEventGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas.node.builtin*)

(*jclass GD0BuiltIn0GDNodes extends Object*)
TYPE
  GD0BuiltIn0GDNodes* = POINTER TO GD0BuiltIn0GDNodesDesc;
  GD0BuiltIn0GDNodesDesc* = RECORD (ObjectDesc)
    f90logUtil*: Object;
    f90commonStrings*: Object;
    f90nullUtil*: Object;
    f90arrayUtil*: Object;
    f90smallIntegerSingletonFactory*: Object;
    f90gameTickDisplayInfoSingleton*: Object;
    f90gameGlobalsFactory*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90gdObjectsFactory*: Object;
    f90globals*: Object;
    f90imageResources*: Object;
    f90NODE90170991*: Object;
    f90NODE9017114*: Object;
    f90NODE9017461*: Object;
    f90NODE9017551*: Object;
    f90NODE9017722*: Object;
    f90NODE9017773*: Object;
    f90NODE9017801*: Object;
    f90NODE9017831*: Object;
    f90NODE90179910*: Object;
    f90NODE9018211*: Object;
    f90NODE9018241*: Object;
    f90NODE9018301*: Object;
    f90NODE9018551*: Object;
    f90NODE9018610*: Object;
    f90NODE9018701*: Object;
    f90NODE9018711*: Object;
    f90NODE9018770*: Object;
    f90NODE90188990*: Object;
    f90NODE90189970*: Object;
    f90NODE90199072*: Object;
    f90NODE90199652*: Object;
    f90NODE90199743*: Object;
    f90NODE90199810*: Object;
    f90NODE90199883*: Object;
    f90NODE9020030*: Object;
    f90NODE9020121*: Object;
    f90NODE9020144*: Object;
    f90NODE9020354*: Object;
    f90NODE9020432*: Object;
    f90NODE9020520*: Object;
    f90NODE9020543*: Object;
    f90NODE9020603*: Object;
    f90NODE9020722*: Object;
    f90NODE9020744*: Object;
    f90NODE902099991*: Object;
    f90NODE9021014*: Object;
    f90NODE9021072*: Object;
    f90NODE9021142*: Object;
    f90NODE9021172*: Object;
    f90NODE9021241*: Object;
  END;
VAR
  GD0BuiltIn0GDNodes9090sinit: BOOLEAN;
  GD0BuiltIn0GDNodes9090sv90instance*: Object;
PROCEDURE GD0BuiltIn0GDNodes9090sget90instance*(): Object; BEGIN GD0BuiltIn0GDNodes9090clinit(); RETURN GD0BuiltIn0GDNodes9090sv90instance END GD0BuiltIn0GDNodes9090sget90instance;
PROCEDURE GD0BuiltIn0GDNodes9090sset90instance*(v: Object): Object; BEGIN GD0BuiltIn0GDNodes9090clinit(); GD0BuiltIn0GDNodes9090sv90instance := v; RETURN v END GD0BuiltIn0GDNodes9090sset90instance;
PROCEDURE GD0BuiltIn0GDNodes9090clinit*();
BEGIN
    IF GD0BuiltIn0GDNodes9090sinit THEN RETURN END;
    GD0BuiltIn0GDNodes9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD0BuiltIn0GDNodes9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD0BuiltIn0GDNodes9090clinit;
PROCEDURE GD0BuiltIn0GDNodes9090initFields*(this: GD0BuiltIn0GDNodes);
BEGIN
    this.f90logUtil := LogUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90commonStrings := CommonStrings9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90arrayUtil := ArrayUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90smallIntegerSingletonFactory := SmallIntegerSingletonFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameTickDisplayInfoSingleton := GameTickDisplayInfoSingleton9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobalsFactory := GameGlobalsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdObjectsFactory := GD0GDObjectsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90imageResources := GD0SpecialAnimationImageResources9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE90170991 := GD170991GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE9017114 := GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE9017461 := GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE9017551 := GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE9017722 := GD17722GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE9017773 := GD17773GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE9017801 := GD17801GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE9017831 := GD17831GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE90179910 := GD179910GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE9018211 := GD18211GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE9018241 := GD18241GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE9018301 := GD18301GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE9018551 := GD18551GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE9018610 := GD18610GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE9018701 := GD18701GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE9018711 := GD18711GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE9018770 := GD18770GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE90188990 := GD188990GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE90189970 := GD189970GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE90199072 := GD199072GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE90199652 := GD199652GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE90199743 := GD199743GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE90199810 := GD199810GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE90199883 := GD199883GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE9020030 := GD20030GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE9020121 := GD20121GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE9020144 := GD20144GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE9020354 := GD20354GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE9020432 := GD20432GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE9020520 := GD20520GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE9020543 := GD20543GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE9020603 := GD20603GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE9020722 := GD20722GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE9020744 := GD20744GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE902099991 := GD2099991GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE9021014 := GD21014GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE9021072 := GD21072GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE9021142 := GD21142GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE9021172 := GD21172GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE9021241 := GD21241GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
END GD0BuiltIn0GDNodes9090initFields;
PROCEDURE GD0BuiltIn0GDNodes9090s90getInstance9009090p*(): Object;
BEGIN
    GD0BuiltIn0GDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD0BuiltIn0GDNodes9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD0BuiltIn0GDNodes9090sget90instance(), GD0BuiltIn0GDNodes9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes9090sget90instance());
    RETURN NIL;
END GD0BuiltIn0GDNodes9090s90getInstance9009090p;
PROCEDURE GD0BuiltIn0GDNodes9090init9009090p*(this: GD0BuiltIn0GDNodes);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GD0BuiltIn0GDNodes9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GD0BuiltIn0GDNodes9090init9009090p;
PROCEDURE GD0BuiltIn0GDNodes9090new9009090p*(): Object;
  VAR this: GD0BuiltIn0GDNodes;
BEGIN
    GD0BuiltIn0GDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD0BuiltIn0GDNodes9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0BuiltIn0GDNodes9090new9009090p;

(*jclass GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode extends GDNode*)
(*jouter GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD170991GDNode* = POINTER TO GD170991GDNodeDesc;
  GD170991GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD170991GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING90170991*: Object;
  END;
VAR
  GD170991GDNode9090sinit: BOOLEAN;
PROCEDURE GD170991GDNode9090clinit*();
BEGIN
    IF GD170991GDNode9090sinit THEN RETURN END;
    GD170991GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD170991GDNode9090clinit;
PROCEDURE GD170991GDNode9090initFields*(this: GD170991GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING90170991 := jr90str("Event - nodeId=N82627 - </xsl:text><xsl:value-of select="$node17091"/><xsl:text> position=1 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD170991GDNode9090initFields;
PROCEDURE GD170991GDNode9090init9019090pO*(this: GD170991GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD170991GDNode := l90jouter;
            GDNode9090init9019090hI(this, </xsl:text><xsl:value-of select="$node17091"/><xsl:text>);
            IF jr90exc # NIL THEN RETURN END;
            GD170991GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD170991GDNode9090init9019090pO;
PROCEDURE GD170991GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD170991GDNode;
BEGIN
    GD170991GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD170991GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD170991GDNode9090new9019090pO;
PROCEDURE (VAR this: GD170991GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD170991GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD170991GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD170991GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD170991GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD170991GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD170991GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD170991GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD170991GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD170991GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode extends GDNode*)
(*jouter GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode* = POINTER TO GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNodeDesc;
  GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING9017114*: Object;
  END;
VAR
  GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode9090sinit: BOOLEAN;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode9090clinit*();
BEGIN
    IF GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode9090sinit THEN RETURN END;
    GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode9090clinit;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode9090initFields*(this: GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING9017114 := jr90str("Event - nodeId=N82650 - </xsl:text><xsl:value-of select="$node17114"/><xsl:text> position=2 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode9090initFields;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode9090init9019090pO*(this: GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode := l90jouter;
            GDNode9090init9019090hI(this, </xsl:text><xsl:value-of select="$node17114"/><xsl:text>);
            IF jr90exc # NIL THEN RETURN END;
            GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode9090init9019090pO;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode;
BEGIN
    GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode9090new9019090pO;
PROCEDURE (VAR this: GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901711999090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90171309090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90171449090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90171589090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90171769090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901719949090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90172129090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90172309090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90172489090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90172669090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90172849090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90173029090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90173209090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90173389090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90174169090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90174619090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90175069090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90175519090cGDGameGlobals(this.f90gameGlobals)));
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90176269090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90176889090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90178319090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901799569090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90181279090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901711999090cGDGameGlobals(this.f90gameGlobals)), l90index3) THEN
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90171309090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90171449090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90171589090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90171769090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901719949090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90172129090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90172309090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90172489090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90172669090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90172849090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90173029090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90173209090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90173389090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90174169090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90174619090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90175069090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90175519090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90176269090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90176889090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90178319090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901799569090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90181279090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901711999090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput) THEN
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90171309090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90171449090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90171589090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90171769090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901719949090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90172129090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90172309090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90172489090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90172669090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90172849090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90173029090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90173209090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90173389090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90174169090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90174619090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90175069090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90175519090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90176269090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90176889090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90178319090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901799569090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90181279090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901711999090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray) THEN
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90171309090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90171449090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90171589090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90171769090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901719949090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90172129090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90172309090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90172489090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90172669090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90172849090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90173029090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90173209090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90173389090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90174169090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90174619090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90175069090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90175519090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90176269090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90176889090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90178319090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901799569090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90181279090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901711999090cGDGameGlobals(this.f90gameGlobals))) THEN
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90171309090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90171449090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90171589090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90171769090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901719949090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90172129090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90172309090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90172489090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90172669090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90172849090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90173029090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90173209090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90173389090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90174169090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90174619090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90175069090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90175519090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90176269090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90176889090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90178319090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901799569090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90181279090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode extends GDNode*)
(*jouter GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode* = POINTER TO GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNodeDesc;
  GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING9017461*: Object;
  END;
VAR
  GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode9090sinit: BOOLEAN;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode9090clinit*();
BEGIN
    IF GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode9090sinit THEN RETURN END;
    GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode9090clinit;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode9090initFields*(this: GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING9017461 := jr90str("Event - nodeId=N82997 - </xsl:text><xsl:value-of select="$node17461"/><xsl:text> position=4 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode9090initFields;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode9090init9019090pO*(this: GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode := l90jouter;
            GDNode9090init9019090hI(this, </xsl:text><xsl:value-of select="$node17461"/><xsl:text>);
            IF jr90exc # NIL THEN RETURN END;
            GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode9090init9019090pO;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode;
BEGIN
    GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode9090new9019090pO;
PROCEDURE (VAR this: GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
  VAR
    l90gdGameLayerList: Object;
BEGIN
            GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90gdGameLayerList := jgetf90RightGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
            IF jr90exc # NIL THEN RETURN FALSE END;
            GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode9090u90processList9019090hO(this.jself, l90gdGameLayerList);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode9090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90gdGameLayerList: Object;
BEGIN
            GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>            l90gdGameLayerList := jgetf90RightGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
            IF jr90exc # NIL THEN RETURN FALSE END;
            GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode9090u90processList9019090hO(this.jself, l90gdGameLayerList);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode__m_processList_1__pO_rV BasicArrayList*)
PROCEDURE (VAR this: GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNodeDesc) m90processList9019090pO90rV*(l90gdGameLayerList: Object);
  VAR
    l90RightGDGameLayer: Object;
    l90index: INTEGER;
    l90initialSize: INTEGER;
BEGIN
            
            l90index := 0;
            WHILE (l90index &lt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) DO
                IF jr90exc # NIL THEN RETURN END;
                l90initialSize := jm90size9009090h9090cBasicArrayList(l90gdGameLayerList);
                IF jr90exc # NIL THEN RETURN END;
                l90RightGDGameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90gdGameLayerList, l90index));
                IF jr90exc # NIL THEN RETURN END;
                jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 11, l90RightGDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90174669090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90174849090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN END;
                IF (l90initialSize &gt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) THEN
                    l90index := l90index - 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
END m90processList9019090pO90rV;

(*jclass GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode extends GDNode*)
(*jouter GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode* = POINTER TO GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNodeDesc;
  GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING9017551*: Object;
  END;
VAR
  GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode9090sinit: BOOLEAN;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode9090clinit*();
BEGIN
    IF GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode9090sinit THEN RETURN END;
    GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode9090clinit;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode9090initFields*(this: GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING9017551 := jr90str("Event - nodeId=N83087 - </xsl:text><xsl:value-of select="$node17551"/><xsl:text> position=6 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode9090initFields;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode9090init9019090pO*(this: GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode := l90jouter;
            GDNode9090init9019090hI(this, </xsl:text><xsl:value-of select="$node17551"/><xsl:text>);
            IF jr90exc # NIL THEN RETURN END;
            GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode9090init9019090pO;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode;
BEGIN
    GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode9090new9019090pO;
PROCEDURE (VAR this: GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
  VAR
    l90gdGameLayerList: Object;
BEGIN
            GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90gdGameLayerList := jgetf90ShipGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
            IF jr90exc # NIL THEN RETURN FALSE END;
            GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode9090u90processList9019090hO(this.jself, l90gdGameLayerList);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode9090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90gdGameLayerList: Object;
BEGIN
            GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90gdGameLayerList := jgetf90ShipGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
            IF jr90exc # NIL THEN RETURN FALSE END;
            GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode9090u90processList9019090hO(this.jself, l90gdGameLayerList);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode__m_processList_1__pO_rV BasicArrayList*)
PROCEDURE (VAR this: GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNodeDesc) m90processList9019090pO90rV*(l90gdGameLayerList: Object);
  VAR
    l90ShipGDGameLayer: Object;
    l90index: INTEGER;
    l90initialSize: INTEGER;
BEGIN
            
            l90index := 0;
            WHILE (l90index &lt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) DO
                IF jr90exc # NIL THEN RETURN END;
                l90initialSize := jm90size9009090h9090cBasicArrayList(l90gdGameLayerList);
                IF jr90exc # NIL THEN RETURN END;
                l90ShipGDGameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90gdGameLayerList, l90index));
                IF jr90exc # NIL THEN RETURN END;
                jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 7, l90ShipGDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90175569090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90175749090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN END;
                IF (l90initialSize &gt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) THEN
                    l90index := l90index - 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
END m90processList9019090pO90rV;

(*jclass GD17722GDNode extends GDNode*)
(*jouter GD17722GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD17722GDNode* = POINTER TO GD17722GDNodeDesc;
  GD17722GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD17722GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING9017722*: Object;
  END;
VAR
  GD17722GDNode9090sinit: BOOLEAN;
PROCEDURE GD17722GDNode9090clinit*();
BEGIN
    IF GD17722GDNode9090sinit THEN RETURN END;
    GD17722GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD17722GDNode9090clinit;
PROCEDURE GD17722GDNode9090initFields*(this: GD17722GDNode);
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING9017722 := jr90str("Event - nodeId=N83258 - 17722 position=1 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD17722GDNode9090initFields;
PROCEDURE GD17722GDNode9090init9019090pO*(this: GD17722GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD17722GDNode := l90jouter;
            GDNode9090init9019090hI(this, 17722);
            IF jr90exc # NIL THEN RETURN END;
            GD17722GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD17722GDNode9090init9019090pO;
PROCEDURE GD17722GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD17722GDNode;
BEGIN
    GD17722GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD17722GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD17722GDNode9090new9019090pO;
PROCEDURE (VAR this: GD17722GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
  VAR
    l90gdGameLayerList: Object;
BEGIN
            GD17722GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90gdGameLayerList := jgetf90BackgroundGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
            IF jr90exc # NIL THEN RETURN FALSE END;
            GD17722GDNode9090u90processList9019090hO(this.jself, l90gdGameLayerList);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD17722GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD17722GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD17722GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN GD17722GDNode9090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD17722GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90gdGameLayerList: Object;
BEGIN
            GD17722GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90gdGameLayerList := jgetf90BackgroundGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
            IF jr90exc # NIL THEN RETURN FALSE END;
            GD17722GDNode9090u90processList9019090hO(this.jself, l90gdGameLayerList);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD17722GDNode__m_processList_1__pO_rV BasicArrayList*)
PROCEDURE (VAR this: GD17722GDNodeDesc) m90processList9019090pO90rV*(l90gdGameLayerList: Object);
  VAR
    l90BackgroundGDGameLayer: Object;
    l90index: INTEGER;
    l90initialSize: INTEGER;
BEGIN
            
            l90index := 0;
            WHILE (l90index &lt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) DO
                IF jr90exc # NIL THEN RETURN END;
                l90initialSize := jm90size9009090h9090cBasicArrayList(l90gdGameLayerList);
                IF jr90exc # NIL THEN RETURN END;
                l90BackgroundGDGameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90gdGameLayerList, l90index));
                IF jr90exc # NIL THEN RETURN END;
                jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 8, l90BackgroundGDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90177279090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90177489090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN END;
                IF (l90initialSize &gt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) THEN
                    l90index := l90index - 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
END m90processList9019090pO90rV;

(*jclass GD17773GDNode extends GDNode*)
(*jouter GD17773GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD17773GDNode* = POINTER TO GD17773GDNodeDesc;
  GD17773GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD17773GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING9017773*: Object;
  END;
VAR
  GD17773GDNode9090sinit: BOOLEAN;
PROCEDURE GD17773GDNode9090clinit*();
BEGIN
    IF GD17773GDNode9090sinit THEN RETURN END;
    GD17773GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD17773GDNode9090clinit;
PROCEDURE GD17773GDNode9090initFields*(this: GD17773GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING9017773 := jr90str("Event - nodeId=N83309 - 17773 position=2 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD17773GDNode9090initFields;
PROCEDURE GD17773GDNode9090init9019090pO*(this: GD17773GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD17773GDNode := l90jouter;
            GDNode9090init9019090hI(this, 17773);
            IF jr90exc # NIL THEN RETURN END;
            GD17773GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD17773GDNode9090init9019090pO;
PROCEDURE GD17773GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD17773GDNode;
BEGIN
    GD17773GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD17773GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD17773GDNode9090new9019090pO;
PROCEDURE (VAR this: GD17773GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
  VAR
    l90gdGameLayerList: Object;
BEGIN
            GD17773GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90gdGameLayerList := jgetf90BaseGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
            IF jr90exc # NIL THEN RETURN FALSE END;
            GD17773GDNode9090u90processList9019090hO(this.jself, l90gdGameLayerList);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD17773GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD17773GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD17773GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN GD17773GDNode9090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD17773GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90gdGameLayerList: Object;
BEGIN
            GD17773GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90gdGameLayerList := jgetf90BaseGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
            IF jr90exc # NIL THEN RETURN FALSE END;
            GD17773GDNode9090u90processList9019090hO(this.jself, l90gdGameLayerList);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD17773GDNode__m_processList_1__pO_rV BasicArrayList*)
PROCEDURE (VAR this: GD17773GDNodeDesc) m90processList9019090pO90rV*(l90gdGameLayerList: Object);
  VAR
    l90BaseGDGameLayer: Object;
    l90index: INTEGER;
    l90initialSize: INTEGER;
BEGIN
            
            l90index := 0;
            WHILE (l90index &lt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) DO
                IF jr90exc # NIL THEN RETURN END;
                l90initialSize := jm90size9009090h9090cBasicArrayList(l90gdGameLayerList);
                IF jr90exc # NIL THEN RETURN END;
                l90BaseGDGameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90gdGameLayerList, l90index));
                IF jr90exc # NIL THEN RETURN END;
                jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 19, l90BaseGDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90177789090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN END;
                IF (l90initialSize &gt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) THEN
                    l90index := l90index - 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
END m90processList9019090pO90rV;

(*jclass GD17801GDNode extends GDNode*)
(*jouter GD17801GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD17801GDNode* = POINTER TO GD17801GDNodeDesc;
  GD17801GDNodeDesc* = RECORD (GDNodeDesc)
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>    f90jouter90GD17801GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
  END;
VAR
  GD17801GDNode9090sinit: BOOLEAN;
PROCEDURE GD17801GDNode9090clinit*();
BEGIN
    IF GD17801GDNode9090sinit THEN RETURN END;
    GD17801GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD17801GDNode9090clinit;
PROCEDURE GD17801GDNode9090initFields*(this: GD17801GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD17801GDNode9090initFields;
PROCEDURE GD17801GDNode9090init9019090pO*(this: GD17801GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD17801GDNode := l90jouter;
            GDNode9090init9019090hI(this, 17801);
            IF jr90exc # NIL THEN RETURN END;
            GD17801GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD17801GDNode9090init9019090pO;
PROCEDURE GD17801GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD17801GDNode;
BEGIN
    GD17801GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD17801GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD17801GDNode9090new9019090pO;

(*jclass GD17831GDNode extends GDNode*)
(*jouter GD17831GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD17831GDNode* = POINTER TO GD17831GDNodeDesc;
  GD17831GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD17831GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING9017831*: Object;
  END;
VAR
  GD17831GDNode9090sinit: BOOLEAN;
PROCEDURE GD17831GDNode9090clinit*();
BEGIN
    IF GD17831GDNode9090sinit THEN RETURN END;
    GD17831GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD17831GDNode9090clinit;
PROCEDURE GD17831GDNode9090initFields*(this: GD17831GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING9017831 := jr90str("Event - nodeId=N83367 - 17831 position=12 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD17831GDNode9090initFields;
PROCEDURE GD17831GDNode9090init9019090pO*(this: GD17831GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD17831GDNode := l90jouter;
            GDNode9090init9019090hI(this, 17831);
            IF jr90exc # NIL THEN RETURN END;
            GD17831GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD17831GDNode9090init9019090pO;
PROCEDURE GD17831GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD17831GDNode;
BEGIN
    GD17831GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD17831GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD17831GDNode9090new9019090pO;
PROCEDURE (VAR this: GD17831GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD17831GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90178369090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901785999090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901799109090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD17831GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD17831GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90178369090cGDGameGlobals(this.f90gameGlobals)), l90index3);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901785999090cGDGameGlobals(this.f90gameGlobals)), l90index3);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901799109090cGDGameGlobals(this.f90gameGlobals)), l90index3);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD17831GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD17831GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD17831GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90178369090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901785999090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901799109090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD17831GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD17831GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90178369090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901785999090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901799109090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD17831GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD17831GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90178369090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901785999090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901799109090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD17910GDNode extends GDNode*)
(*jouter GD17910GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD179910GDNode* = POINTER TO GD179910GDNodeDesc;
  GD179910GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD179910GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING90179910*: Object;
  END;
VAR
  GD179910GDNode9090sinit: BOOLEAN;
PROCEDURE GD179910GDNode9090clinit*();
BEGIN
    IF GD179910GDNode9090sinit THEN RETURN END;
    GD179910GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD179910GDNode9090clinit;
PROCEDURE GD179910GDNode9090initFields*(this: GD179910GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING90179910 := jr90str("Event - nodeId=N83446 - 17910 position=2 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD179910GDNode9090initFields;
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>PROCEDURE GD179910GDNode9090init9019090pO*(this: GD179910GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD179910GDNode := l90jouter;
            GDNode9090init9019090hI(this, 17910);
            IF jr90exc # NIL THEN RETURN END;
            GD179910GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD179910GDNode9090init9019090pO;
PROCEDURE GD179910GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD179910GDNode;
BEGIN
    GD179910GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD179910GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD179910GDNode9090new9019090pO;
PROCEDURE (VAR this: GD179910GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
  VAR
    l90gdGameLayerList: Object;
BEGIN
            GD179910GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90gdGameLayerList := jgetf90BaseGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
            IF jr90exc # NIL THEN RETURN FALSE END;
            GD179910GDNode9090u90processList9019090hO(this.jself, l90gdGameLayerList);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD17910GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD179910GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD179910GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN GD179910GDNode9090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD179910GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90gdGameLayerList: Object;
BEGIN
            GD179910GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90gdGameLayerList := jgetf90BaseGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
            IF jr90exc # NIL THEN RETURN FALSE END;
            GD179910GDNode9090u90processList9019090hO(this.jself, l90gdGameLayerList);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD17910GDNode__m_processList_1__pO_rV BasicArrayList*)
PROCEDURE (VAR this: GD179910GDNodeDesc) m90processList9019090pO90rV*(l90gdGameLayerList: Object);
  VAR
    l90BaseGDGameLayer: Object;
    l90index: INTEGER;
    l90initialSize: INTEGER;
BEGIN
            
            l90index := 0;
            WHILE (l90index &lt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) DO
                IF jr90exc # NIL THEN RETURN END;
                l90initialSize := jm90size9009090h9090cBasicArrayList(l90gdGameLayerList);
                IF jr90exc # NIL THEN RETURN END;
                l90BaseGDGameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90gdGameLayerList, l90index));
                IF jr90exc # NIL THEN RETURN END;
                jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 19, l90BaseGDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901799159090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901799339090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN END;
                IF (l90initialSize &gt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) THEN
                    l90index := l90index - 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
END m90processList9019090pO90rV;

(*jclass GD18211GDNode extends GDNode*)
(*jouter GD18211GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD18211GDNode* = POINTER TO GD18211GDNodeDesc;
  GD18211GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD18211GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
  END;
VAR
  GD18211GDNode9090sinit: BOOLEAN;
PROCEDURE GD18211GDNode9090clinit*();
BEGIN
    IF GD18211GDNode9090sinit THEN RETURN END;
    GD18211GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD18211GDNode9090clinit;
PROCEDURE GD18211GDNode9090initFields*(this: GD18211GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD18211GDNode9090initFields;
PROCEDURE GD18211GDNode9090init9019090pO*(this: GD18211GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD18211GDNode := l90jouter;
            GDNode9090init9019090hI(this, 18211);
            IF jr90exc # NIL THEN RETURN END;
            GD18211GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD18211GDNode9090init9019090pO;
PROCEDURE GD18211GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD18211GDNode;
BEGIN
    GD18211GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD18211GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD18211GDNode9090new9019090pO;

(*jclass GD18241GDNode extends GDNode*)
(*jouter GD18241GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD18241GDNode* = POINTER TO GD18241GDNodeDesc;
  GD18241GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD18241GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING9018241*: Object;
  END;
VAR
  GD18241GDNode9090sinit: BOOLEAN;
PROCEDURE GD18241GDNode9090clinit*();
BEGIN
    IF GD18241GDNode9090sinit THEN RETURN END;
    GD18241GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD18241GDNode9090clinit;
PROCEDURE GD18241GDNode9090initFields*(this: GD18241GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING9018241 := jr90str("Event - nodeId=N83777 - 18241 position=5 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD18241GDNode9090initFields;
PROCEDURE GD18241GDNode9090init9019090pO*(this: GD18241GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD18241GDNode := l90jouter;
            GDNode9090init9019090hI(this, 18241);
            IF jr90exc # NIL THEN RETURN END;
            GD18241GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD18241GDNode9090init9019090pO;
PROCEDURE GD18241GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD18241GDNode;
BEGIN
    GD18241GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD18241GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD18241GDNode9090new9019090pO;
PROCEDURE (VAR this: GD18241GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD18241GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90182469090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90182649090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90182829090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD18241GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD18241GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90182469090cGDGameGlobals(this.f90gameGlobals)), l90index3) THEN
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90182649090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90182829090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD18241GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD18241GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD18241GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90182469090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput) THEN
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90182649090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90182829090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD18241GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD18241GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90182469090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray) THEN
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90182649090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90182829090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD18241GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD18241GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90182469090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90182649090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90182829090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD18301GDNode extends GDNode*)
(*jouter GD18301GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD18301GDNode* = POINTER TO GD18301GDNodeDesc;
  GD18301GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD18301GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING9018301*: Object;
  END;
VAR
  GD18301GDNode9090sinit: BOOLEAN;
PROCEDURE GD18301GDNode9090clinit*();
BEGIN
    IF GD18301GDNode9090sinit THEN RETURN END;
    GD18301GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD18301GDNode9090clinit;
PROCEDURE GD18301GDNode9090initFields*(this: GD18301GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING9018301 := jr90str("Event - nodeId=N83837 - 18301 position=6 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD18301GDNode9090initFields;
PROCEDURE GD18301GDNode9090init9019090pO*(this: GD18301GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD18301GDNode := l90jouter;
            GDNode9090init9019090hI(this, 18301);
            IF jr90exc # NIL THEN RETURN END;
            GD18301GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD18301GDNode9090init9019090pO;
PROCEDURE GD18301GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD18301GDNode;
BEGIN
    GD18301GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD18301GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD18301GDNode9090new9019090pO;
PROCEDURE (VAR this: GD18301GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD18301GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90183069090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90183249090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90183389090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90183509090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90183629090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD18301GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD18301GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90183069090cGDGameGlobals(this.f90gameGlobals)), l90index3) THEN
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90183249090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90183389090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90183509090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90183629090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD18301GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD18301GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD18301GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90183069090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput) THEN
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90183249090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90183389090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90183509090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90183629090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD18301GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD18301GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90183069090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray) THEN
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90183249090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90183389090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90183509090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90183629090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD18301GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD18301GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90183069090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90183249090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90183389090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90183509090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90183629090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD18551GDNode extends GDNode*)
(*jouter GD18551GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD18551GDNode* = POINTER TO GD18551GDNodeDesc;
  GD18551GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD18551GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING9018551*: Object;
  END;
VAR
  GD18551GDNode9090sinit: BOOLEAN;
PROCEDURE GD18551GDNode9090clinit*();
BEGIN
    IF GD18551GDNode9090sinit THEN RETURN END;
    GD18551GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD18551GDNode9090clinit;
PROCEDURE GD18551GDNode9090initFields*(this: GD18551GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING9018551 := jr90str("Event - nodeId=N84087 - 18551 position=2 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD18551GDNode9090initFields;
PROCEDURE GD18551GDNode9090init9019090pO*(this: GD18551GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD18551GDNode := l90jouter;
            GDNode9090init9019090hI(this, 18551);
            IF jr90exc # NIL THEN RETURN END;
            GD18551GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD18551GDNode9090init9019090pO;
PROCEDURE GD18551GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD18551GDNode;
BEGIN
    GD18551GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD18551GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD18551GDNode9090new9019090pO;
PROCEDURE (VAR this: GD18551GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
  VAR
    l90gdGameLayerList: Object;
BEGIN
            GD18551GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90gdGameLayerList := jgetf90Invader2GDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
            IF jr90exc # NIL THEN RETURN FALSE END;
            GD18551GDNode9090u90processList9019090hO(this.jself, l90gdGameLayerList);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD18551GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD18551GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD18551GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN GD18551GDNode9090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD18551GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90gdGameLayerList: Object;
BEGIN
            GD18551GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90gdGameLayerList := jgetf90Invader2GDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
            IF jr90exc # NIL THEN RETURN FALSE END;
            GD18551GDNode9090u90processList9019090hO(this.jself, l90gdGameLayerList);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD18551GDNode__m_processList_1__pO_rV BasicArrayList*)
PROCEDURE (VAR this: GD18551GDNodeDesc) m90processList9019090pO90rV*(l90gdGameLayerList: Object);
  VAR
    l90Invader2GDGameLayer: Object;
    l90index: INTEGER;
    l90initialSize: INTEGER;
BEGIN
            
            l90index := 0;
            WHILE (l90index &lt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) DO
                IF jr90exc # NIL THEN RETURN END;
                l90initialSize := jm90size9009090h9090cBasicArrayList(l90gdGameLayerList);
                IF jr90exc # NIL THEN RETURN END;
                l90Invader2GDGameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90gdGameLayerList, l90index));
                IF jr90exc # NIL THEN RETURN END;
                jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 5, l90Invader2GDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90185569090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90185749090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901859929090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90186109090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90187019090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN END;
                IF (l90initialSize &gt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) THEN
                    l90index := l90index - 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
END m90processList9019090pO90rV;

(*jclass GD18610GDNode extends GDNode*)
(*jouter GD18610GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD18610GDNode* = POINTER TO GD18610GDNodeDesc;
  GD18610GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD18610GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING9018610*: Object;
  END;
VAR
  GD18610GDNode9090sinit: BOOLEAN;
PROCEDURE GD18610GDNode9090clinit*();
BEGIN
    IF GD18610GDNode9090sinit THEN RETURN END;
    GD18610GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD18610GDNode9090clinit;
PROCEDURE GD18610GDNode9090initFields*(this: GD18610GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING9018610 := jr90str("Event - nodeId=N84146 - 18610 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD18610GDNode9090initFields;
PROCEDURE GD18610GDNode9090init9019090pO*(this: GD18610GDNode; l90jouter: Object);
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>BEGIN
    this.f90jouter90GD18610GDNode := l90jouter;
            GDNode9090init9019090hI(this, 18610);
            IF jr90exc # NIL THEN RETURN END;
            GD18610GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD18610GDNode9090init9019090pO;
PROCEDURE GD18610GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD18610GDNode;
BEGIN
    GD18610GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD18610GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD18610GDNode9090new9019090pO;
PROCEDURE (VAR this: GD18610GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD18610GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90186159090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD18610GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD18610GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90186159090cGDGameGlobals(this.f90gameGlobals)), l90index3);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD18610GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD18610GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD18610GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90186159090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD18610GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD18610GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90186159090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD18610GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD18610GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90186159090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD18701GDNode extends GDNode*)
(*jouter GD18701GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD18701GDNode* = POINTER TO GD18701GDNodeDesc;
  GD18701GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD18701GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING9018701*: Object;
  END;
VAR
  GD18701GDNode9090sinit: BOOLEAN;
PROCEDURE GD18701GDNode9090clinit*();
BEGIN
    IF GD18701GDNode9090sinit THEN RETURN END;
    GD18701GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD18701GDNode9090clinit;
PROCEDURE GD18701GDNode9090initFields*(this: GD18701GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING9018701 := jr90str("Event - nodeId=N84237 - 18701 position=2 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD18701GDNode9090initFields;
PROCEDURE GD18701GDNode9090init9019090pO*(this: GD18701GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD18701GDNode := l90jouter;
            GDNode9090init9019090hI(this, 18701);
            IF jr90exc # NIL THEN RETURN END;
            GD18701GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD18701GDNode9090init9019090pO;
PROCEDURE GD18701GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD18701GDNode;
BEGIN
    GD18701GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD18701GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD18701GDNode9090new9019090pO;
PROCEDURE (VAR this: GD18701GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD18701GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD18701GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD18701GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD18701GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD18701GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD18701GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD18701GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD18701GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD18701GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD18701GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD18711GDNode extends GDNode*)
(*jouter GD18711GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD18711GDNode* = POINTER TO GD18711GDNodeDesc;
  GD18711GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD18711GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING9018711*: Object;
  END;
VAR
  GD18711GDNode9090sinit: BOOLEAN;
PROCEDURE GD18711GDNode9090clinit*();
BEGIN
    IF GD18711GDNode9090sinit THEN RETURN END;
    GD18711GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD18711GDNode9090clinit;
PROCEDURE GD18711GDNode9090initFields*(this: GD18711GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING9018711 := jr90str("Event - nodeId=N84247 - 18711 position=3 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD18711GDNode9090initFields;
PROCEDURE GD18711GDNode9090init9019090pO*(this: GD18711GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD18711GDNode := l90jouter;
            GDNode9090init9019090hI(this, 18711);
            IF jr90exc # NIL THEN RETURN END;
            GD18711GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD18711GDNode9090init9019090pO;
PROCEDURE GD18711GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD18711GDNode;
BEGIN
    GD18711GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD18711GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD18711GDNode9090new9019090pO;
PROCEDURE (VAR this: GD18711GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
  VAR
    l90gdGameLayerList: Object;
BEGIN
            GD18711GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90gdGameLayerList := jgetf90Invader3GDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
            IF jr90exc # NIL THEN RETURN FALSE END;
            GD18711GDNode9090u90processList9019090hO(this.jself, l90gdGameLayerList);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD18711GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD18711GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD18711GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN GD18711GDNode9090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD18711GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90gdGameLayerList: Object;
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>BEGIN
            GD18711GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90gdGameLayerList := jgetf90Invader3GDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
            IF jr90exc # NIL THEN RETURN FALSE END;
            GD18711GDNode9090u90processList9019090hO(this.jself, l90gdGameLayerList);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD18711GDNode__m_processList_1__pO_rV BasicArrayList*)
PROCEDURE (VAR this: GD18711GDNodeDesc) m90processList9019090pO90rV*(l90gdGameLayerList: Object);
  VAR
    l90Invader3GDGameLayer: Object;
    l90index: INTEGER;
    l90initialSize: INTEGER;
BEGIN
            
            l90index := 0;
            WHILE (l90index &lt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) DO
                IF jr90exc # NIL THEN RETURN END;
                l90initialSize := jm90size9009090h9090cBasicArrayList(l90gdGameLayerList);
                IF jr90exc # NIL THEN RETURN END;
                l90Invader3GDGameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90gdGameLayerList, l90index));
                IF jr90exc # NIL THEN RETURN END;
                jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 6, l90Invader3GDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90187169090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90187349090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90187529090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90187709090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN END;
                IF (l90initialSize &gt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) THEN
                    l90index := l90index - 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
END m90processList9019090pO90rV;

(*jclass GD18770GDNode extends GDNode*)
(*jouter GD18770GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD18770GDNode* = POINTER TO GD18770GDNodeDesc;
  GD18770GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD18770GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING9018770*: Object;
  END;
VAR
  GD18770GDNode9090sinit: BOOLEAN;
PROCEDURE GD18770GDNode9090clinit*();
BEGIN
    IF GD18770GDNode9090sinit THEN RETURN END;
    GD18770GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD18770GDNode9090clinit;
PROCEDURE GD18770GDNode9090initFields*(this: GD18770GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING9018770 := jr90str("Event - nodeId=N84306 - 18770 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD18770GDNode9090initFields;
PROCEDURE GD18770GDNode9090init9019090pO*(this: GD18770GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD18770GDNode := l90jouter;
            GDNode9090init9019090hI(this, 18770);
            IF jr90exc # NIL THEN RETURN END;
            GD18770GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD18770GDNode9090init9019090pO;
PROCEDURE GD18770GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD18770GDNode;
BEGIN
    GD18770GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD18770GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD18770GDNode9090new9019090pO;
PROCEDURE (VAR this: GD18770GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD18770GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90187759090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD18770GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD18770GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90187759090cGDGameGlobals(this.f90gameGlobals)), l90index3);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD18770GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD18770GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD18770GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90187759090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD18770GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD18770GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90187759090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD18770GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD18770GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90187759090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD18890GDNode extends GDNode*)
(*jouter GD18890GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD188990GDNode* = POINTER TO GD188990GDNodeDesc;
  GD188990GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD188990GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING90188990*: Object;
  END;
VAR
  GD188990GDNode9090sinit: BOOLEAN;
PROCEDURE GD188990GDNode9090clinit*();
BEGIN
    IF GD188990GDNode9090sinit THEN RETURN END;
    GD188990GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD188990GDNode9090clinit;
PROCEDURE GD188990GDNode9090initFields*(this: GD188990GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING90188990 := jr90str("Event - nodeId=N84426 - 18890 position=4 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD188990GDNode9090initFields;
PROCEDURE GD188990GDNode9090init9019090pO*(this: GD188990GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD188990GDNode := l90jouter;
            GDNode9090init9019090hI(this, 18890);
            IF jr90exc # NIL THEN RETURN END;
            GD188990GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD188990GDNode9090init9019090pO;
PROCEDURE GD188990GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD188990GDNode;
BEGIN
    GD188990GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD188990GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD188990GDNode9090new9019090pO;
PROCEDURE (VAR this: GD188990GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD188990GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901889959090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9018990999090cGDGameGlobals(this.f90gameGlobals)));
</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD188990GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD188990GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901889959090cGDGameGlobals(this.f90gameGlobals)), l90index3);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9018990999090cGDGameGlobals(this.f90gameGlobals)), l90index3);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD18890GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD188990GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD188990GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901889959090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9018990999090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD188990GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD188990GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901889959090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9018990999090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD188990GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD188990GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901889959090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9018990999090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD18970GDNode extends GDNode*)
(*jouter GD18970GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD189970GDNode* = POINTER TO GD189970GDNodeDesc;
  GD189970GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD189970GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING90189970*: Object;
  END;
VAR
  GD189970GDNode9090sinit: BOOLEAN;
PROCEDURE GD189970GDNode9090clinit*();
BEGIN
    IF GD189970GDNode9090sinit THEN RETURN END;
    GD189970GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD189970GDNode9090clinit;
PROCEDURE GD189970GDNode9090initFields*(this: GD189970GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING90189970 := jr90str("Event - nodeId=N84506 - 18970 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD189970GDNode9090initFields;
PROCEDURE GD189970GDNode9090init9019090pO*(this: GD189970GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD189970GDNode := l90jouter;
            GDNode9090init9019090hI(this, 18970);
            IF jr90exc # NIL THEN RETURN END;
            GD189970GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD189970GDNode9090init9019090pO;
PROCEDURE GD189970GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD189970GDNode;
BEGIN
    GD189970GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD189970GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD189970GDNode9090new9019090pO;
PROCEDURE (VAR this: GD189970GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD189970GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901899759090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9018999939090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901990119090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019902999090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD189970GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD189970GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901899759090cGDGameGlobals(this.f90gameGlobals)), l90index3) THEN
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9018999939090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901990119090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019902999090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD18970GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD189970GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD189970GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901899759090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput) THEN
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9018999939090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901990119090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019902999090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD189970GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD189970GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901899759090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray) THEN
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9018999939090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901990119090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
</xsl:text>
</xsl:template>

<xsl:template name="fragment14">
<xsl:text>                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019902999090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD189970GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD189970GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901899759090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9018999939090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901990119090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019902999090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD19072GDNode extends GDNode*)
(*jouter GD19072GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD199072GDNode* = POINTER TO GD199072GDNodeDesc;
  GD199072GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD199072GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING90199072*: Object;
  END;
VAR
  GD199072GDNode9090sinit: BOOLEAN;
PROCEDURE GD199072GDNode9090clinit*();
BEGIN
    IF GD199072GDNode9090sinit THEN RETURN END;
    GD199072GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD199072GDNode9090clinit;
PROCEDURE GD199072GDNode9090initFields*(this: GD199072GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING90199072 := jr90str("Event - nodeId=N84608 - 19072 position=2 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD199072GDNode9090initFields;
PROCEDURE GD199072GDNode9090init9019090pO*(this: GD199072GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD199072GDNode := l90jouter;
            GDNode9090init9019090hI(this, 19072);
            IF jr90exc # NIL THEN RETURN END;
            GD199072GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD199072GDNode9090init9019090pO;
PROCEDURE GD199072GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD199072GDNode;
BEGIN
    GD199072GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD199072GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD199072GDNode9090new9019090pO;
PROCEDURE (VAR this: GD199072GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD199072GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901990779090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019909959090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901991139090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD199072GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD199072GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901990779090cGDGameGlobals(this.f90gameGlobals)), l90index3) THEN
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019909959090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901991139090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD19072GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD199072GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD199072GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901990779090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput) THEN
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019909959090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901991139090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD199072GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD199072GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901990779090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray) THEN
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019909959090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901991139090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD199072GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD199072GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901990779090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019909959090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901991139090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD19652GDNode extends GDNode*)
(*jouter GD19652GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD199652GDNode* = POINTER TO GD199652GDNodeDesc;
  GD199652GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD199652GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING90199652*: Object;
  END;
VAR
  GD199652GDNode9090sinit: BOOLEAN;
PROCEDURE GD199652GDNode9090clinit*();
BEGIN
    IF GD199652GDNode9090sinit THEN RETURN END;
    GD199652GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD199652GDNode9090clinit;
PROCEDURE GD199652GDNode9090initFields*(this: GD199652GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
</xsl:text>
</xsl:template>

<xsl:template name="fragment15">
<xsl:text>    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING90199652 := jr90str("Event - nodeId=N85188 - 19652 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD199652GDNode9090initFields;
PROCEDURE GD199652GDNode9090init9019090pO*(this: GD199652GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD199652GDNode := l90jouter;
            GDNode9090init9019090hI(this, 19652);
            IF jr90exc # NIL THEN RETURN END;
            GD199652GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD199652GDNode9090init9019090pO;
PROCEDURE GD199652GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD199652GDNode;
BEGIN
    GD199652GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD199652GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD199652GDNode9090new9019090pO;
PROCEDURE (VAR this: GD199652GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD199652GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD199652GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD199652GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD19652GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD199652GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD199652GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996579090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput) THEN
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996769090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD199652GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD199652GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996579090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray) THEN
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996769090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD199652GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD199652GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996579090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996769090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD19743GDNode extends GDNode*)
(*jouter GD19743GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD199743GDNode* = POINTER TO GD199743GDNodeDesc;
  GD199743GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD199743GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING90199743*: Object;
  END;
VAR
  GD199743GDNode9090sinit: BOOLEAN;
PROCEDURE GD199743GDNode9090clinit*();
BEGIN
    IF GD199743GDNode9090sinit THEN RETURN END;
    GD199743GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD199743GDNode9090clinit;
PROCEDURE GD199743GDNode9090initFields*(this: GD199743GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING90199743 := jr90str("Event - nodeId=N85279 - 19743 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD199743GDNode9090initFields;
PROCEDURE GD199743GDNode9090init9019090pO*(this: GD199743GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD199743GDNode := l90jouter;
            GDNode9090init9019090hI(this, 19743);
            IF jr90exc # NIL THEN RETURN END;
            GD199743GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD199743GDNode9090init9019090pO;
PROCEDURE GD199743GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD199743GDNode;
BEGIN
    GD199743GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD199743GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD199743GDNode9090new9019090pO;
PROCEDURE (VAR this: GD199743GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD199743GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901997489090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901997669090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD199743GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD199743GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901997489090cGDGameGlobals(this.f90gameGlobals)), l90index3) THEN
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901997669090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD19743GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD199743GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD199743GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901997489090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput) THEN
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901997669090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD199743GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD199743GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901997489090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray) THEN
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901997669090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD199743GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD199743GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901997489090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901997669090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
</xsl:text>
</xsl:template>

<xsl:template name="fragment16">
<xsl:text>    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD19810GDNode extends GDNode*)
(*jouter GD19810GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD199810GDNode* = POINTER TO GD199810GDNodeDesc;
  GD199810GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD199810GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING90199810*: Object;
  END;
VAR
  GD199810GDNode9090sinit: BOOLEAN;
PROCEDURE GD199810GDNode9090clinit*();
BEGIN
    IF GD199810GDNode9090sinit THEN RETURN END;
    GD199810GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD199810GDNode9090clinit;
PROCEDURE GD199810GDNode9090initFields*(this: GD199810GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING90199810 := jr90str("Event - nodeId=N85346 - 19810 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD199810GDNode9090initFields;
PROCEDURE GD199810GDNode9090init9019090pO*(this: GD199810GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD199810GDNode := l90jouter;
            GDNode9090init9019090hI(this, 19810);
            IF jr90exc # NIL THEN RETURN END;
            GD199810GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD199810GDNode9090init9019090pO;
PROCEDURE GD199810GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD199810GDNode;
BEGIN
    GD199810GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD199810GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD199810GDNode9090new9019090pO;
PROCEDURE (VAR this: GD199810GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD199810GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901998159090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90processCreate9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901998339090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901998559090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processEnd9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901998339090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD199810GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD199810GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901998159090cGDGameGlobals(this.f90gameGlobals)), l90index3) THEN
                jm90processCreate9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901998339090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901998559090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processEnd9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901998339090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD19810GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD199810GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD199810GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901998159090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput) THEN
                jm90processCreate9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901998339090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901998559090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processEnd9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901998339090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD199810GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD199810GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901998159090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray) THEN
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901998339090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901998559090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processEnd9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901998339090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD199810GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD199810GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901998159090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901998559090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901998339090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD19883GDNode extends GDNode*)
(*jouter GD19883GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD199883GDNode* = POINTER TO GD199883GDNodeDesc;
  GD199883GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD199883GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING90199883*: Object;
  END;
VAR
  GD199883GDNode9090sinit: BOOLEAN;
PROCEDURE GD199883GDNode9090clinit*();
BEGIN
    IF GD199883GDNode9090sinit THEN RETURN END;
    GD199883GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD199883GDNode9090clinit;
PROCEDURE GD199883GDNode9090initFields*(this: GD199883GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING90199883 := jr90str("Event - nodeId=N85419 - 19883 position=16 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD199883GDNode9090initFields;
PROCEDURE GD199883GDNode9090init9019090pO*(this: GD199883GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD199883GDNode := l90jouter;
            GDNode9090init9019090hI(this, 19883);
            IF jr90exc # NIL THEN RETURN END;
            GD199883GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD199883GDNode9090init9019090pO;
PROCEDURE GD199883GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD199883GDNode;
BEGIN
    GD199883GDNode9090clinit();
</xsl:text>
</xsl:template>

<xsl:template name="fragment17">
<xsl:text>    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD199883GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD199883GDNode9090new9019090pO;
PROCEDURE (VAR this: GD199883GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD199883GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD199883GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD199883GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD19883GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD199883GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD199883GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD199883GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD199883GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD199883GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD199883GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD20030GDNode extends GDNode*)
(*jouter GD20030GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD20030GDNode* = POINTER TO GD20030GDNodeDesc;
  GD20030GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD20030GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING9020030*: Object;
  END;
VAR
  GD20030GDNode9090sinit: BOOLEAN;
PROCEDURE GD20030GDNode9090clinit*();
BEGIN
    IF GD20030GDNode9090sinit THEN RETURN END;
    GD20030GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD20030GDNode9090clinit;
PROCEDURE GD20030GDNode9090initFields*(this: GD20030GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING9020030 := jr90str("Event - nodeId=N85566 - 20030 position=19 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD20030GDNode9090initFields;
PROCEDURE GD20030GDNode9090init9019090pO*(this: GD20030GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD20030GDNode := l90jouter;
            GDNode9090init9019090hI(this, 20030);
            IF jr90exc # NIL THEN RETURN END;
            GD20030GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD20030GDNode9090init9019090pO;
PROCEDURE GD20030GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD20030GDNode;
BEGIN
    GD20030GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD20030GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD20030GDNode9090new9019090pO;
PROCEDURE (VAR this: GD20030GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD20030GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD20030GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD20030GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD20030GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD20030GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD20030GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90200359090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput) THEN
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902004999090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD20030GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD20030GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90200359090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray) THEN
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902004999090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD20030GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD20030GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90200359090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902004999090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD20121GDNode extends GDNode*)
(*jouter GD20121GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD20121GDNode* = POINTER TO GD20121GDNodeDesc;
  GD20121GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD20121GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING9020121*: Object;
  END;
VAR
  GD20121GDNode9090sinit: BOOLEAN;
PROCEDURE GD20121GDNode9090clinit*();
BEGIN
    IF GD20121GDNode9090sinit THEN RETURN END;
    GD20121GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD20121GDNode9090clinit;
PROCEDURE GD20121GDNode9090initFields*(this: GD20121GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING9020121 := jr90str("Event - nodeId=N85657 - 20121 position=20 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD20121GDNode9090initFields;
PROCEDURE GD20121GDNode9090init9019090pO*(this: GD20121GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD20121GDNode := l90jouter;
            GDNode9090init9019090hI(this, 20121);
            IF jr90exc # NIL THEN RETURN END;
            GD20121GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD20121GDNode9090init9019090pO;
PROCEDURE GD20121GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD20121GDNode;
BEGIN
    GD20121GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD20121GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD20121GDNode9090new9019090pO;
PROCEDURE (VAR this: GD20121GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD20121GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD20121GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD20121GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD20121GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD20121GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD20121GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD20121GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD20121GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
</xsl:text>
</xsl:template>

<xsl:template name="fragment18">
<xsl:text>            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD20121GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD20121GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD20144GDNode extends GDNode*)
(*jouter GD20144GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD20144GDNode* = POINTER TO GD20144GDNodeDesc;
  GD20144GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD20144GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING9020144*: Object;
  END;
VAR
  GD20144GDNode9090sinit: BOOLEAN;
PROCEDURE GD20144GDNode9090clinit*();
BEGIN
    IF GD20144GDNode9090sinit THEN RETURN END;
    GD20144GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD20144GDNode9090clinit;
PROCEDURE GD20144GDNode9090initFields*(this: GD20144GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING9020144 := jr90str("Event - nodeId=N85680 - 20144 position=21 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD20144GDNode9090initFields;
PROCEDURE GD20144GDNode9090init9019090pO*(this: GD20144GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD20144GDNode := l90jouter;
            GDNode9090init9019090hI(this, 20144);
            IF jr90exc # NIL THEN RETURN END;
            GD20144GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD20144GDNode9090init9019090pO;
PROCEDURE GD20144GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD20144GDNode;
BEGIN
    GD20144GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD20144GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD20144GDNode9090new9019090pO;
PROCEDURE (VAR this: GD20144GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD20144GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902014999090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90201689090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90201829090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902019969090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90202149090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90202329090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD20144GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD20144GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902014999090cGDGameGlobals(this.f90gameGlobals)), l90index3) THEN
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90201689090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90201829090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902019969090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90202149090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90202329090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD20144GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD20144GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD20144GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902014999090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput) THEN
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90201689090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90201829090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902019969090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90202149090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90202329090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD20144GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD20144GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902014999090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray) THEN
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90201689090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90201829090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902019969090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90202149090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90202329090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD20144GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD20144GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902014999090cGDGameGlobals(this.f90gameGlobals))) THEN
</xsl:text>
</xsl:template>

<xsl:template name="fragment19">
<xsl:text>                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90201689090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90201829090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902019969090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90202149090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90202329090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD20354GDNode extends GDNode*)
(*jouter GD20354GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD20354GDNode* = POINTER TO GD20354GDNodeDesc;
  GD20354GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD20354GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING9020354*: Object;
  END;
VAR
  GD20354GDNode9090sinit: BOOLEAN;
PROCEDURE GD20354GDNode9090clinit*();
BEGIN
    IF GD20354GDNode9090sinit THEN RETURN END;
    GD20354GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD20354GDNode9090clinit;
PROCEDURE GD20354GDNode9090initFields*(this: GD20354GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING9020354 := jr90str("Event - nodeId=N85890 - 20354 position=23 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD20354GDNode9090initFields;
PROCEDURE GD20354GDNode9090init9019090pO*(this: GD20354GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD20354GDNode := l90jouter;
            GDNode9090init9019090hI(this, 20354);
            IF jr90exc # NIL THEN RETURN END;
            GD20354GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD20354GDNode9090init9019090pO;
PROCEDURE GD20354GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD20354GDNode;
BEGIN
    GD20354GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD20354GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD20354GDNode9090new9019090pO;
PROCEDURE (VAR this: GD20354GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD20354GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902035999090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90203789090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902039929090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90204069090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD20354GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD20354GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902035999090cGDGameGlobals(this.f90gameGlobals)), l90index3) THEN
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90203789090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902039929090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90204069090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD20354GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD20354GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD20354GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902035999090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput) THEN
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90203789090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902039929090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90204069090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD20354GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD20354GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902035999090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray) THEN
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90203789090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902039929090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90204069090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD20354GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD20354GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902035999090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90203789090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902039929090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90204069090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD20432GDNode extends GDNode*)
(*jouter GD20432GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD20432GDNode* = POINTER TO GD20432GDNodeDesc;
  GD20432GDNodeDesc* = RECORD (GDNodeDesc)
</xsl:text>
</xsl:template>

<xsl:template name="fragment20">
<xsl:text>    f90jouter90GD20432GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING9020432*: Object;
  END;
VAR
  GD20432GDNode9090sinit: BOOLEAN;
PROCEDURE GD20432GDNode9090clinit*();
BEGIN
    IF GD20432GDNode9090sinit THEN RETURN END;
    GD20432GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD20432GDNode9090clinit;
PROCEDURE GD20432GDNode9090initFields*(this: GD20432GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING9020432 := jr90str("Event - nodeId=N85968 - 20432 position=24 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD20432GDNode9090initFields;
PROCEDURE GD20432GDNode9090init9019090pO*(this: GD20432GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD20432GDNode := l90jouter;
            GDNode9090init9019090hI(this, 20432);
            IF jr90exc # NIL THEN RETURN END;
            GD20432GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD20432GDNode9090init9019090pO;
PROCEDURE GD20432GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD20432GDNode;
BEGIN
    GD20432GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD20432GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD20432GDNode9090new9019090pO;
PROCEDURE (VAR this: GD20432GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
  VAR
    l90gdGameLayerList: Object;
BEGIN
            GD20432GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90gdGameLayerList := jgetf90BulletGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
            IF jr90exc # NIL THEN RETURN FALSE END;
            GD20432GDNode9090u90processList9019090hO(this.jself, l90gdGameLayerList);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD20432GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD20432GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD20432GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN GD20432GDNode9090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD20432GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90gdGameLayerList: Object;
BEGIN
            GD20432GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90gdGameLayerList := jgetf90BulletGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
            IF jr90exc # NIL THEN RETURN FALSE END;
            GD20432GDNode9090u90processList9019090hO(this.jself, l90gdGameLayerList);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD20432GDNode__m_processList_1__pO_rV BasicArrayList*)
PROCEDURE (VAR this: GD20432GDNodeDesc) m90processList9019090pO90rV*(l90gdGameLayerList: Object);
  VAR
    l90BulletGDGameLayer: Object;
    l90index: INTEGER;
    l90initialSize: INTEGER;
BEGIN
            
            l90index := 0;
            WHILE (l90index &lt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) DO
                IF jr90exc # NIL THEN RETURN END;
                l90initialSize := jm90size9009090h9090cBasicArrayList(l90gdGameLayerList);
                IF jr90exc # NIL THEN RETURN END;
                l90BulletGDGameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90gdGameLayerList, l90index));
                IF jr90exc # NIL THEN RETURN END;
                jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 9, l90BulletGDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90204379090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90204559090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN END;
                IF (l90initialSize &gt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) THEN
                    l90index := l90index - 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
END m90processList9019090pO90rV;

(*jclass GD20520GDNode extends GDNode*)
(*jouter GD20520GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD20520GDNode* = POINTER TO GD20520GDNodeDesc;
  GD20520GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD20520GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING9020520*: Object;
  END;
VAR
  GD20520GDNode9090sinit: BOOLEAN;
PROCEDURE GD20520GDNode9090clinit*();
BEGIN
    IF GD20520GDNode9090sinit THEN RETURN END;
    GD20520GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD20520GDNode9090clinit;
PROCEDURE GD20520GDNode9090initFields*(this: GD20520GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING9020520 := jr90str("Event - nodeId=N86056 - 20520 position=26 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD20520GDNode9090initFields;
PROCEDURE GD20520GDNode9090init9019090pO*(this: GD20520GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD20520GDNode := l90jouter;
            GDNode9090init9019090hI(this, 20520);
            IF jr90exc # NIL THEN RETURN END;
            GD20520GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD20520GDNode9090init9019090pO;
PROCEDURE GD20520GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD20520GDNode;
BEGIN
    GD20520GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD20520GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD20520GDNode9090new9019090pO;
PROCEDURE (VAR this: GD20520GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
  VAR
    l90gdGameLayerList: Object;
BEGIN
            GD20520GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90gdGameLayerList := jgetf90BombGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
            IF jr90exc # NIL THEN RETURN FALSE END;
            GD20520GDNode9090u90processList9019090hO(this.jself, l90gdGameLayerList);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD20520GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD20520GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD20520GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN GD20520GDNode9090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD20520GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90gdGameLayerList: Object;
BEGIN
            GD20520GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90gdGameLayerList := jgetf90BombGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
            IF jr90exc # NIL THEN RETURN FALSE END;
            GD20520GDNode9090u90processList9019090hO(this.jself, l90gdGameLayerList);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD20520GDNode__m_processList_1__pO_rV BasicArrayList*)
PROCEDURE (VAR this: GD20520GDNodeDesc) m90processList9019090pO90rV*(l90gdGameLayerList: Object);
  VAR
    l90BombGDGameLayer: Object;
    l90index: INTEGER;
    l90initialSize: INTEGER;
BEGIN
            
            l90index := 0;
            WHILE (l90index &lt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) DO
                IF jr90exc # NIL THEN RETURN END;
                l90initialSize := jm90size9009090h9090cBasicArrayList(l90gdGameLayerList);
                IF jr90exc # NIL THEN RETURN END;
                l90BombGDGameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90gdGameLayerList, l90index));
                IF jr90exc # NIL THEN RETURN END;
                jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 16, l90BombGDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90205259090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN END;
</xsl:text>
</xsl:template>

<xsl:template name="fragment21">
<xsl:text>                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90205439090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN END;
                IF (l90initialSize &gt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) THEN
                    l90index := l90index - 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
END m90processList9019090pO90rV;

(*jclass GD20543GDNode extends GDNode*)
(*jouter GD20543GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD20543GDNode* = POINTER TO GD20543GDNodeDesc;
  GD20543GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD20543GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING9020543*: Object;
  END;
VAR
  GD20543GDNode9090sinit: BOOLEAN;
PROCEDURE GD20543GDNode9090clinit*();
BEGIN
    IF GD20543GDNode9090sinit THEN RETURN END;
    GD20543GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD20543GDNode9090clinit;
PROCEDURE GD20543GDNode9090initFields*(this: GD20543GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING9020543 := jr90str("Event - nodeId=N86079 - 20543 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD20543GDNode9090initFields;
PROCEDURE GD20543GDNode9090init9019090pO*(this: GD20543GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD20543GDNode := l90jouter;
            GDNode9090init9019090hI(this, 20543);
            IF jr90exc # NIL THEN RETURN END;
            GD20543GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD20543GDNode9090init9019090pO;
PROCEDURE GD20543GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD20543GDNode;
BEGIN
    GD20543GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD20543GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD20543GDNode9090new9019090pO;
PROCEDURE (VAR this: GD20543GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD20543GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90205489090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90205669090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90205809090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD20543GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD20543GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90205489090cGDGameGlobals(this.f90gameGlobals)), l90index3) THEN
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90205669090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90205809090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD20543GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD20543GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD20543GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90205489090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput) THEN
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90205669090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90205809090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD20543GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD20543GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90205489090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray) THEN
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90205669090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90205809090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD20543GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD20543GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90205489090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90205669090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90205809090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD20603GDNode extends GDNode*)
(*jouter GD20603GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD20603GDNode* = POINTER TO GD20603GDNodeDesc;
  GD20603GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD20603GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING9020603*: Object;
  END;
VAR
  GD20603GDNode9090sinit: BOOLEAN;
PROCEDURE GD20603GDNode9090clinit*();
BEGIN
    IF GD20603GDNode9090sinit THEN RETURN END;
    GD20603GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD20603GDNode9090clinit;
PROCEDURE GD20603GDNode9090initFields*(this: GD20603GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING9020603 := jr90str("Event - nodeId=N86139 - 20603 position=27 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD20603GDNode9090initFields;
PROCEDURE GD20603GDNode9090init9019090pO*(this: GD20603GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD20603GDNode := l90jouter;
            GDNode9090init9019090hI(this, 20603);
            IF jr90exc # NIL THEN RETURN END;
            GD20603GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD20603GDNode9090init9019090pO;
PROCEDURE GD20603GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD20603GDNode;
BEGIN
    GD20603GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD20603GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD20603GDNode9090new9019090pO;
PROCEDURE (VAR this: GD20603GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD20603GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
</xsl:text>
</xsl:template>

<xsl:template name="fragment22">
<xsl:text>            IF jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90206089090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90206279090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90206419090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90206559090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90206739090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD20603GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD20603GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90206089090cGDGameGlobals(this.f90gameGlobals)), l90index3) THEN
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90206279090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90206419090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90206559090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90206739090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD20603GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD20603GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD20603GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90206089090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput) THEN
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90206279090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90206419090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90206559090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90206739090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD20603GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD20603GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90206089090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray) THEN
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90206279090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90206419090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90206559090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90206739090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD20603GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD20603GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90206089090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90206279090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90206419090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90206559090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90206739090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD20722GDNode extends GDNode*)
(*jouter GD20722GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD20722GDNode* = POINTER TO GD20722GDNodeDesc;
  GD20722GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD20722GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING9020722*: Object;
  END;
VAR
  GD20722GDNode9090sinit: BOOLEAN;
PROCEDURE GD20722GDNode9090clinit*();
BEGIN
    IF GD20722GDNode9090sinit THEN RETURN END;
    GD20722GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD20722GDNode9090clinit;
PROCEDURE GD20722GDNode9090initFields*(this: GD20722GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING9020722 := jr90str("Event - nodeId=N86258 - 20722 position=29 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD20722GDNode9090initFields;
PROCEDURE GD20722GDNode9090init9019090pO*(this: GD20722GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD20722GDNode := l90jouter;
            GDNode9090init9019090hI(this, 20722);
            IF jr90exc # NIL THEN RETURN END;
            GD20722GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD20722GDNode9090init9019090pO;
PROCEDURE GD20722GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD20722GDNode;
BEGIN
    GD20722GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD20722GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD20722GDNode9090new9019090pO;
PROCEDURE (VAR this: GD20722GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD20722GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90207279090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90207449090cGDGameGlobals(this.f90gameGlobals)));
</xsl:text>
</xsl:template>

<xsl:template name="fragment23">
<xsl:text>                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD20722GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD20722GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90207279090cGDGameGlobals(this.f90gameGlobals)), l90index3) THEN
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90207449090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD20722GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD20722GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD20722GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90207279090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput) THEN
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90207449090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD20722GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD20722GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90207279090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray) THEN
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90207449090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD20722GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD20722GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90207279090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90207449090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD20744GDNode extends GDNode*)
(*jouter GD20744GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD20744GDNode* = POINTER TO GD20744GDNodeDesc;
  GD20744GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD20744GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING9020744*: Object;
  END;
VAR
  GD20744GDNode9090sinit: BOOLEAN;
PROCEDURE GD20744GDNode9090clinit*();
BEGIN
    IF GD20744GDNode9090sinit THEN RETURN END;
    GD20744GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD20744GDNode9090clinit;
PROCEDURE GD20744GDNode9090initFields*(this: GD20744GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING9020744 := jr90str("Event - nodeId=N86280 - 20744 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD20744GDNode9090initFields;
PROCEDURE GD20744GDNode9090init9019090pO*(this: GD20744GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD20744GDNode := l90jouter;
            GDNode9090init9019090hI(this, 20744);
            IF jr90exc # NIL THEN RETURN END;
            GD20744GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD20744GDNode9090init9019090pO;
PROCEDURE GD20744GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD20744GDNode;
BEGIN
    GD20744GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD20744GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD20744GDNode9090new9019090pO;
PROCEDURE (VAR this: GD20744GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD20744GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902074999090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90processCreate9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90207679090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902078999090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processEnd9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90207679090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD20744GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD20744GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902074999090cGDGameGlobals(this.f90gameGlobals)), l90index3) THEN
                jm90processCreate9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90207679090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902078999090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processEnd9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90207679090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD20744GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD20744GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD20744GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902074999090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput) THEN
                jm90processCreate9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90207679090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902078999090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processEnd9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90207679090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD20744GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD20744GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902074999090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray) THEN
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90207679090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
</xsl:text>
</xsl:template>

<xsl:template name="fragment24">
<xsl:text>                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902078999090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processEnd9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90207679090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD20744GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD20744GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902074999090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902078999090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90207679090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD20991GDNode extends GDNode*)
(*jouter GD20991GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD2099991GDNode* = POINTER TO GD2099991GDNodeDesc;
  GD2099991GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD2099991GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING902099991*: Object;
  END;
VAR
  GD2099991GDNode9090sinit: BOOLEAN;
PROCEDURE GD2099991GDNode9090clinit*();
BEGIN
    IF GD2099991GDNode9090sinit THEN RETURN END;
    GD2099991GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD2099991GDNode9090clinit;
PROCEDURE GD2099991GDNode9090initFields*(this: GD2099991GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING902099991 := jr90str("Event - nodeId=N86527 - 20991 position=32 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD2099991GDNode9090initFields;
PROCEDURE GD2099991GDNode9090init9019090pO*(this: GD2099991GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD2099991GDNode := l90jouter;
            GDNode9090init9019090hI(this, 20991);
            IF jr90exc # NIL THEN RETURN END;
            GD2099991GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD2099991GDNode9090init9019090pO;
PROCEDURE GD2099991GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD2099991GDNode;
BEGIN
    GD2099991GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD2099991GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD2099991GDNode9090new9019090pO;
PROCEDURE (VAR this: GD2099991GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD2099991GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD2099991GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD2099991GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD20991GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD2099991GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD2099991GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD2099991GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD2099991GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD2099991GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD2099991GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD21014GDNode extends GDNode*)
(*jouter GD21014GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD21014GDNode* = POINTER TO GD21014GDNodeDesc;
  GD21014GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD21014GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING9021014*: Object;
  END;
VAR
  GD21014GDNode9090sinit: BOOLEAN;
PROCEDURE GD21014GDNode9090clinit*();
BEGIN
    IF GD21014GDNode9090sinit THEN RETURN END;
    GD21014GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD21014GDNode9090clinit;
PROCEDURE GD21014GDNode9090initFields*(this: GD21014GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING9021014 := jr90str("Event - nodeId=N86550 - 21014 position=33 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD21014GDNode9090initFields;
PROCEDURE GD21014GDNode9090init9019090pO*(this: GD21014GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD21014GDNode := l90jouter;
            GDNode9090init9019090hI(this, 21014);
            IF jr90exc # NIL THEN RETURN END;
            GD21014GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD21014GDNode9090init9019090pO;
PROCEDURE GD21014GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD21014GDNode;
BEGIN
    GD21014GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD21014GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD21014GDNode9090new9019090pO;
PROCEDURE (VAR this: GD21014GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD21014GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902101999090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90210379090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90210539090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD21014GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD21014GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902101999090cGDGameGlobals(this.f90gameGlobals)), l90index3) THEN
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90210379090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90210539090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD21014GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD21014GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD21014GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902101999090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput) THEN
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90210379090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
</xsl:text>
</xsl:template>

<xsl:template name="fragment25">
<xsl:text>                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90210539090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD21014GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD21014GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902101999090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray) THEN
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90210379090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90210539090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD21014GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD21014GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902101999090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90210379090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90210539090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD21072GDNode extends GDNode*)
(*jouter GD21072GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD21072GDNode* = POINTER TO GD21072GDNodeDesc;
  GD21072GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD21072GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING9021072*: Object;
  END;
VAR
  GD21072GDNode9090sinit: BOOLEAN;
PROCEDURE GD21072GDNode9090clinit*();
BEGIN
    IF GD21072GDNode9090sinit THEN RETURN END;
    GD21072GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD21072GDNode9090clinit;
PROCEDURE GD21072GDNode9090initFields*(this: GD21072GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING9021072 := jr90str("Event - nodeId=N86608 - 21072 position=34 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD21072GDNode9090initFields;
PROCEDURE GD21072GDNode9090init9019090pO*(this: GD21072GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD21072GDNode := l90jouter;
            GDNode9090init9019090hI(this, 21072);
            IF jr90exc # NIL THEN RETURN END;
            GD21072GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD21072GDNode9090init9019090pO;
PROCEDURE GD21072GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD21072GDNode;
BEGIN
    GD21072GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD21072GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD21072GDNode9090new9019090pO;
PROCEDURE (VAR this: GD21072GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD21072GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD21072GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD21072GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD21072GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD21072GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD21072GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD21072GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD21072GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD21072GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD21072GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD21142GDNode extends GDNode*)
(*jouter GD21142GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD21142GDNode* = POINTER TO GD21142GDNodeDesc;
  GD21142GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD21142GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
  END;
VAR
  GD21142GDNode9090sinit: BOOLEAN;
PROCEDURE GD21142GDNode9090clinit*();
BEGIN
    IF GD21142GDNode9090sinit THEN RETURN END;
    GD21142GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD21142GDNode9090clinit;
PROCEDURE GD21142GDNode9090initFields*(this: GD21142GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD21142GDNode9090initFields;
PROCEDURE GD21142GDNode9090init9019090pO*(this: GD21142GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD21142GDNode := l90jouter;
            GDNode9090init9019090hI(this, 21142);
            IF jr90exc # NIL THEN RETURN END;
            GD21142GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD21142GDNode9090init9019090pO;
PROCEDURE GD21142GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD21142GDNode;
BEGIN
    GD21142GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD21142GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD21142GDNode9090new9019090pO;

(*jclass GD21172GDNode extends GDNode*)
(*jouter GD21172GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD21172GDNode* = POINTER TO GD21172GDNodeDesc;
  GD21172GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD21172GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING9021172*: Object;
  END;
VAR
  GD21172GDNode9090sinit: BOOLEAN;
PROCEDURE GD21172GDNode9090clinit*();
BEGIN
    IF GD21172GDNode9090sinit THEN RETURN END;
    GD21172GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD21172GDNode9090clinit;
PROCEDURE GD21172GDNode9090initFields*(this: GD21172GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING9021172 := jr90str("Event - nodeId=N86708 - 21172 position=38 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD21172GDNode9090initFields;
PROCEDURE GD21172GDNode9090init9019090pO*(this: GD21172GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD21172GDNode := l90jouter;
            GDNode9090init9019090hI(this, 21172);
            IF jr90exc # NIL THEN RETURN END;
            GD21172GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD21172GDNode9090init9019090pO;
PROCEDURE GD21172GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD21172GDNode;
BEGIN
    GD21172GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD21172GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD21172GDNode9090new9019090pO;
PROCEDURE (VAR this: GD21172GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD21172GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
</xsl:text>
</xsl:template>

<xsl:template name="fragment26">
<xsl:text>            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90211779090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD21172GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD21172GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90211779090cGDGameGlobals(this.f90gameGlobals)), l90index3);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD21172GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD21172GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD21172GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90211779090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD21172GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD21172GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90211779090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD21172GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD21172GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90211779090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD21241GDNode extends GDNode*)
(*jouter GD21241GDNode GD0BuiltIn0GDNodes inner*)
TYPE
  GD21241GDNode* = POINTER TO GD21241GDNodeDesc;
  GD21241GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD21241GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING9021241*: Object;
  END;
VAR
  GD21241GDNode9090sinit: BOOLEAN;
PROCEDURE GD21241GDNode9090clinit*();
BEGIN
    IF GD21241GDNode9090sinit THEN RETURN END;
    GD21241GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD21241GDNode9090clinit;
PROCEDURE GD21241GDNode9090initFields*(this: GD21241GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING9021241 := jr90str("Event - nodeId=N86777 - 21241 position=39 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=true");
    IF jr90exc # NIL THEN RETURN END;
END GD21241GDNode9090initFields;
PROCEDURE GD21241GDNode9090init9019090pO*(this: GD21241GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD21241GDNode := l90jouter;
            GDNode9090init9019090hI(this, 21241);
            IF jr90exc # NIL THEN RETURN END;
            GD21241GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD21241GDNode9090init9019090pO;
PROCEDURE GD21241GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD21241GDNode;
BEGIN
    GD21241GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD21241GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD21241GDNode9090new9019090pO;

</xsl:text>
</xsl:template>

<xsl:template name="fragment27">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas.node.builtin*)

(*jclass GD0BuiltIn1GDNodes extends Object*)
TYPE
  GD0BuiltIn1GDNodes* = POINTER TO GD0BuiltIn1GDNodesDesc;
  GD0BuiltIn1GDNodesDesc* = RECORD (ObjectDesc)
    f90logUtil*: Object;
    f90commonStrings*: Object;
    f90nullUtil*: Object;
    f90arrayUtil*: Object;
    f90smallIntegerSingletonFactory*: Object;
    f90gameTickDisplayInfoSingleton*: Object;
    f90gameGlobalsFactory*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90gdObjectsFactory*: Object;
    f90globals*: Object;
    f90imageResources*: Object;
    f90NODE9017356*: Object;
    f90NODE9017386*: Object;
    f90NODE9017416*: Object;
    f90NODE9017506*: Object;
    f90NODE90175996*: Object;
    f90NODE9017626*: Object;
    f90NODE9017658*: Object;
    f90NODE9017688*: Object;
    f90NODE90178599*: Object;
    f90NODE90179956*: Object;
    f90NODE901799799*: Object;
    f90NODE9018127*: Object;
    f90NODE9018188*: Object;
    f90NODE9018375*: Object;
    f90NODE90183997*: Object;
    f90NODE9018456*: Object;
    f90NODE90189935*: Object;
    f90NODE90189965*: Object;
    f90NODE901990299*: Object;
    f90NODE90199136*: Object;
    f90NODE90199166*: Object;
    f90NODE90199206*: Object;
    f90NODE90199236*: Object;
    f90NODE901992996*: Object;
    f90NODE90199356*: Object;
    f90NODE90199416*: Object;
    f90NODE90199476*: Object;
    f90NODE90199536*: Object;
    f90NODE901995599*: Object;
    f90NODE90199676*: Object;
    f90NODE901997199*: Object;
    f90NODE90199786*: Object;
    f90NODE901999906*: Object;
    f90NODE901999925*: Object;
    f90NODE901999968*: Object;
    f90NODE901999987*: Object;
    f90NODE90200499*: Object;
    f90NODE9020258*: Object;
    f90NODE9020455*: Object;
    f90NODE90204997*: Object;
    f90NODE902069999*: Object;
    f90NODE9020805*: Object;
    f90NODE9020828*: Object;
    f90NODE9020877*: Object;
    f90NODE90210995*: Object;
    f90NODE90211199*: Object;
    f90NODE9021267*: Object;
  END;
VAR
  GD0BuiltIn1GDNodes9090sinit: BOOLEAN;
  GD0BuiltIn1GDNodes9090sv90instance*: Object;
PROCEDURE GD0BuiltIn1GDNodes9090sget90instance*(): Object; BEGIN GD0BuiltIn1GDNodes9090clinit(); RETURN GD0BuiltIn1GDNodes9090sv90instance END GD0BuiltIn1GDNodes9090sget90instance;
PROCEDURE GD0BuiltIn1GDNodes9090sset90instance*(v: Object): Object; BEGIN GD0BuiltIn1GDNodes9090clinit(); GD0BuiltIn1GDNodes9090sv90instance := v; RETURN v END GD0BuiltIn1GDNodes9090sset90instance;
PROCEDURE GD0BuiltIn1GDNodes9090clinit*();
BEGIN
    IF GD0BuiltIn1GDNodes9090sinit THEN RETURN END;
    GD0BuiltIn1GDNodes9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD0BuiltIn1GDNodes9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD0BuiltIn1GDNodes9090clinit;
PROCEDURE GD0BuiltIn1GDNodes9090initFields*(this: GD0BuiltIn1GDNodes);
BEGIN
    this.f90logUtil := LogUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90commonStrings := CommonStrings9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90arrayUtil := ArrayUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90smallIntegerSingletonFactory := SmallIntegerSingletonFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameTickDisplayInfoSingleton := GameTickDisplayInfoSingleton9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobalsFactory := GameGlobalsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdObjectsFactory := GD0GDObjectsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90imageResources := GD0SpecialAnimationImageResources9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE9017356 := GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE9017386 := GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE9017416 := GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE9017506 := GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE90175996 := GD175996GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE9017626 := GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE9017658 := GD17658GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE9017688 := GD17688GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE90178599 := GD178599GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE90179956 := GD179956GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE901799799 := GD1799799GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE9018127 := GD18127GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE9018188 := GD18188GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE9018375 := GD18375GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE90183997 := GD183997GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE9018456 := GD18456GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE90189935 := GD189935GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE90189965 := GD189965GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE901990299 := GD1990299GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE90199136 := GD199136GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE90199166 := GD199166GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE90199206 := GD199206GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE90199236 := GD199236GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE901992996 := GD1992996GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE90199356 := GD199356GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE90199416 := GD199416GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE90199476 := GD199476GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE90199536 := GD199536GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE901995599 := GD1995599GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE90199676 := GD199676GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE901997199 := GD1997199GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE90199786 := GD199786GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE901999906 := GD1999906GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE901999925 := GD1999925GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE901999968 := GD1999968GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE901999987 := GD1999987GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE90200499 := GD200499GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE9020258 := GD20258GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE9020455 := GD20455GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE90204997 := GD204997GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE902069999 := GD2069999GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE9020805 := GD20805GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE9020828 := GD20828GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE9020877 := GD20877GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE90210995 := GD210995GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE90211199 := GD211199GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE9021267 := GD21267GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
END GD0BuiltIn1GDNodes9090initFields;
PROCEDURE GD0BuiltIn1GDNodes9090s90getInstance9009090p*(): Object;
BEGIN
    GD0BuiltIn1GDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD0BuiltIn1GDNodes9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD0BuiltIn1GDNodes9090sget90instance(), GD0BuiltIn1GDNodes9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes9090sget90instance());
    RETURN NIL;
END GD0BuiltIn1GDNodes9090s90getInstance9009090p;
PROCEDURE GD0BuiltIn1GDNodes9090init9009090p*(this: GD0BuiltIn1GDNodes);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GD0BuiltIn1GDNodes9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GD0BuiltIn1GDNodes9090init9009090p;
PROCEDURE GD0BuiltIn1GDNodes9090new9009090p*(): Object;
  VAR this: GD0BuiltIn1GDNodes;
BEGIN
    GD0BuiltIn1GDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD0BuiltIn1GDNodes9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0BuiltIn1GDNodes9090new9009090p;

(*jclass GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode extends GDNode*)
</xsl:text>
</xsl:template>

<xsl:template name="fragment28">
<xsl:text>(*jouter GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode* = POINTER TO GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNodeDesc;
  GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
  END;
VAR
  GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode9090sinit: BOOLEAN;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode9090clinit*();
BEGIN
    IF GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode9090sinit THEN RETURN END;
    GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode9090clinit;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode9090initFields*(this: GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode9090initFields;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode9090init9019090pO*(this: GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode := l90jouter;
            GDNode9090init9019090hI(this, </xsl:text><xsl:value-of select="$node17356"/><xsl:text>);
            IF jr90exc # NIL THEN RETURN END;
            GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode9090init9019090pO;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode;
BEGIN
    GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode9090new9019090pO;

(*jclass GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode extends GDNode*)
(*jouter GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode* = POINTER TO GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNodeDesc;
  GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
  END;
VAR
  GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode9090sinit: BOOLEAN;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode9090clinit*();
BEGIN
    IF GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode9090sinit THEN RETURN END;
    GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode9090clinit;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode9090initFields*(this: GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode9090initFields;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode9090init9019090pO*(this: GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode := l90jouter;
            GDNode9090init9019090hI(this, </xsl:text><xsl:value-of select="$node17386"/><xsl:text>);
            IF jr90exc # NIL THEN RETURN END;
            GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode9090init9019090pO;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode;
BEGIN
    GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode9090new9019090pO;

(*jclass GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode extends GDNode*)
(*jouter GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode* = POINTER TO GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNodeDesc;
  GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING9017416*: Object;
  END;
VAR
  GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode9090sinit: BOOLEAN;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode9090clinit*();
BEGIN
    IF GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode9090sinit THEN RETURN END;
    GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode9090clinit;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode9090initFields*(this: GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING9017416 := jr90str("Event - nodeId=N82952 - </xsl:text><xsl:value-of select="$node17416"/><xsl:text> position=3 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode9090initFields;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode9090init9019090pO*(this: GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode := l90jouter;
            GDNode9090init9019090hI(this, </xsl:text><xsl:value-of select="$node17416"/><xsl:text>);
            IF jr90exc # NIL THEN RETURN END;
            GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode9090init9019090pO;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode;
BEGIN
    GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode9090new9019090pO;
PROCEDURE (VAR this: GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
  VAR
    l90gdGameLayerList: Object;
BEGIN
            GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90gdGameLayerList := jgetf90LeftGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
            IF jr90exc # NIL THEN RETURN FALSE END;
            GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode9090u90processList9019090hO(this.jself, l90gdGameLayerList);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
</xsl:text>
</xsl:template>

<xsl:template name="fragment29">
<xsl:text>BEGIN
            GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode9090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90gdGameLayerList: Object;
BEGIN
            GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90gdGameLayerList := jgetf90LeftGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
            IF jr90exc # NIL THEN RETURN FALSE END;
            GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode9090u90processList9019090hO(this.jself, l90gdGameLayerList);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode__m_processList_1__pO_rV BasicArrayList*)
PROCEDURE (VAR this: GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNodeDesc) m90processList9019090pO90rV*(l90gdGameLayerList: Object);
  VAR
    l90LeftGDGameLayer: Object;
    l90index: INTEGER;
    l90initialSize: INTEGER;
BEGIN
            
            l90index := 0;
            WHILE (l90index &lt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) DO
                IF jr90exc # NIL THEN RETURN END;
                l90initialSize := jm90size9009090h9090cBasicArrayList(l90gdGameLayerList);
                IF jr90exc # NIL THEN RETURN END;
                l90LeftGDGameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90gdGameLayerList, l90index));
                IF jr90exc # NIL THEN RETURN END;
                jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 10, l90LeftGDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90174219090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901743999090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN END;
                IF (l90initialSize &gt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) THEN
                    l90index := l90index - 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
END m90processList9019090pO90rV;

(*jclass GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode extends GDNode*)
(*jouter GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode* = POINTER TO GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNodeDesc;
  GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING9017506*: Object;
  END;
VAR
  GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode9090sinit: BOOLEAN;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode9090clinit*();
BEGIN
    IF GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode9090sinit THEN RETURN END;
    GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode9090clinit;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode9090initFields*(this: GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING9017506 := jr90str("Event - nodeId=N83042 - </xsl:text><xsl:value-of select="$node17506"/><xsl:text> position=5 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode9090initFields;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode9090init9019090pO*(this: GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode := l90jouter;
            GDNode9090init9019090hI(this, </xsl:text><xsl:value-of select="$node17506"/><xsl:text>);
            IF jr90exc # NIL THEN RETURN END;
            GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode9090init9019090pO;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode;
BEGIN
    GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode9090new9019090pO;
PROCEDURE (VAR this: GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
  VAR
    l90gdGameLayerList: Object;
BEGIN
            GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90gdGameLayerList := jgetf90FireGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
            IF jr90exc # NIL THEN RETURN FALSE END;
            GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode9090u90processList9019090hO(this.jself, l90gdGameLayerList);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode9090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90gdGameLayerList: Object;
BEGIN
            GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90gdGameLayerList := jgetf90FireGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
            IF jr90exc # NIL THEN RETURN FALSE END;
            GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode9090u90processList9019090hO(this.jself, l90gdGameLayerList);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode__m_processList_1__pO_rV BasicArrayList*)
PROCEDURE (VAR this: GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNodeDesc) m90processList9019090pO90rV*(l90gdGameLayerList: Object);
  VAR
    l90FireGDGameLayer: Object;
    l90index: INTEGER;
    l90initialSize: INTEGER;
BEGIN
            
            l90index := 0;
            WHILE (l90index &lt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) DO
                IF jr90exc # NIL THEN RETURN END;
                l90initialSize := jm90size9009090h9090cBasicArrayList(l90gdGameLayerList);
                IF jr90exc # NIL THEN RETURN END;
                l90FireGDGameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90gdGameLayerList, l90index));
                IF jr90exc # NIL THEN RETURN END;
                jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 12, l90FireGDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90175119090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901752999090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN END;
                IF (l90initialSize &gt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) THEN
                    l90index := l90index - 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
</xsl:text>
</xsl:template>

<xsl:template name="fragment30">
<xsl:text>END m90processList9019090pO90rV;

(*jclass GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode extends GDNode*)
(*jouter GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD175996GDNode* = POINTER TO GD175996GDNodeDesc;
  GD175996GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD175996GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
  END;
VAR
  GD175996GDNode9090sinit: BOOLEAN;
PROCEDURE GD175996GDNode9090clinit*();
BEGIN
    IF GD175996GDNode9090sinit THEN RETURN END;
    GD175996GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD175996GDNode9090clinit;
PROCEDURE GD175996GDNode9090initFields*(this: GD175996GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD175996GDNode9090initFields;
PROCEDURE GD175996GDNode9090init9019090pO*(this: GD175996GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD175996GDNode := l90jouter;
            GDNode9090init9019090hI(this, </xsl:text><xsl:value-of select="$node17596"/><xsl:text>);
            IF jr90exc # NIL THEN RETURN END;
            GD175996GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD175996GDNode9090init9019090pO;
PROCEDURE GD175996GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD175996GDNode;
BEGIN
    GD175996GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD175996GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD175996GDNode9090new9019090pO;

(*jclass GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode extends GDNode*)
(*jouter GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode* = POINTER TO GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNodeDesc;
  GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING9017626*: Object;
  END;
VAR
  GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode9090sinit: BOOLEAN;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode9090clinit*();
BEGIN
    IF GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode9090sinit THEN RETURN END;
    GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode9090clinit;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode9090initFields*(this: GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING9017626 := jr90str("Event - nodeId=N83162 - </xsl:text><xsl:value-of select="$node17626"/><xsl:text> position=8 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=true");
    IF jr90exc # NIL THEN RETURN END;
END GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode9090initFields;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode9090init9019090pO*(this: GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode := l90jouter;
            GDNode9090init9019090hI(this, </xsl:text><xsl:value-of select="$node17626"/><xsl:text>);
            IF jr90exc # NIL THEN RETURN END;
            GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode9090init9019090pO;
PROCEDURE GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode;
BEGIN
    GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode9090new9019090pO;

(*jclass GD17658GDNode extends GDNode*)
(*jouter GD17658GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD17658GDNode* = POINTER TO GD17658GDNodeDesc;
  GD17658GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD17658GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
  END;
VAR
  GD17658GDNode9090sinit: BOOLEAN;
PROCEDURE GD17658GDNode9090clinit*();
BEGIN
    IF GD17658GDNode9090sinit THEN RETURN END;
    GD17658GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD17658GDNode9090clinit;
PROCEDURE GD17658GDNode9090initFields*(this: GD17658GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD17658GDNode9090initFields;
PROCEDURE GD17658GDNode9090init9019090pO*(this: GD17658GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD17658GDNode := l90jouter;
            GDNode9090init9019090hI(this, 17658);
            IF jr90exc # NIL THEN RETURN END;
            GD17658GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD17658GDNode9090init9019090pO;
PROCEDURE GD17658GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD17658GDNode;
BEGIN
    GD17658GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD17658GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD17658GDNode9090new9019090pO;

(*jclass GD17688GDNode extends GDNode*)
(*jouter GD17688GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD17688GDNode* = POINTER TO GD17688GDNodeDesc;
  GD17688GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD17688GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING9017688*: Object;
  END;
VAR
  GD17688GDNode9090sinit: BOOLEAN;
PROCEDURE GD17688GDNode9090clinit*();
BEGIN
    IF GD17688GDNode9090sinit THEN RETURN END;
    GD17688GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD17688GDNode9090clinit;
PROCEDURE GD17688GDNode9090initFields*(this: GD17688GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING9017688 := jr90str("Event - nodeId=N83224 - 17688 position=10 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=true");
    IF jr90exc # NIL THEN RETURN END;
END GD17688GDNode9090initFields;
PROCEDURE GD17688GDNode9090init9019090pO*(this: GD17688GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD17688GDNode := l90jouter;
            GDNode9090init9019090hI(this, 17688);
            IF jr90exc # NIL THEN RETURN END;
            GD17688GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD17688GDNode9090init9019090pO;
PROCEDURE GD17688GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD17688GDNode;
BEGIN
    GD17688GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD17688GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD17688GDNode9090new9019090pO;

(*jclass GD17859GDNode extends GDNode*)
(*jouter GD17859GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD178599GDNode* = POINTER TO GD178599GDNodeDesc;
  GD178599GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD178599GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING90178599*: Object;
  END;
VAR
  GD178599GDNode9090sinit: BOOLEAN;
PROCEDURE GD178599GDNode9090clinit*();
BEGIN
    IF GD178599GDNode9090sinit THEN RETURN END;
    GD178599GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD178599GDNode9090clinit;
PROCEDURE GD178599GDNode9090initFields*(this: GD178599GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
</xsl:text>
</xsl:template>

<xsl:template name="fragment31">
<xsl:text>    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING90178599 := jr90str("Event - nodeId=N83395 - 17859 position=1 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD178599GDNode9090initFields;
PROCEDURE GD178599GDNode9090init9019090pO*(this: GD178599GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD178599GDNode := l90jouter;
            GDNode9090init9019090hI(this, 17859);
            IF jr90exc # NIL THEN RETURN END;
            GD178599GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD178599GDNode9090init9019090pO;
PROCEDURE GD178599GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD178599GDNode;
BEGIN
    GD178599GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD178599GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD178599GDNode9090new9019090pO;
PROCEDURE (VAR this: GD178599GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
  VAR
    l90gdGameLayerList: Object;
BEGIN
            GD178599GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90gdGameLayerList := jgetf90BackgroundGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
            IF jr90exc # NIL THEN RETURN FALSE END;
            GD178599GDNode9090u90processList9019090hO(this.jself, l90gdGameLayerList);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD17859GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD178599GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD178599GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN GD178599GDNode9090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD178599GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90gdGameLayerList: Object;
BEGIN
            GD178599GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90gdGameLayerList := jgetf90BackgroundGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
            IF jr90exc # NIL THEN RETURN FALSE END;
            GD178599GDNode9090u90processList9019090hO(this.jself, l90gdGameLayerList);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD17859GDNode__m_processList_1__pO_rV BasicArrayList*)
PROCEDURE (VAR this: GD178599GDNodeDesc) m90processList9019090pO90rV*(l90gdGameLayerList: Object);
  VAR
    l90BackgroundGDGameLayer: Object;
    l90index: INTEGER;
    l90initialSize: INTEGER;
BEGIN
            
            l90index := 0;
            WHILE (l90index &lt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) DO
                IF jr90exc # NIL THEN RETURN END;
                l90initialSize := jm90size9009090h9090cBasicArrayList(l90gdGameLayerList);
                IF jr90exc # NIL THEN RETURN END;
                l90BackgroundGDGameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90gdGameLayerList, l90index));
                IF jr90exc # NIL THEN RETURN END;
                jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 8, l90BackgroundGDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90178649090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90178859090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN END;
                IF (l90initialSize &gt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) THEN
                    l90index := l90index - 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
END m90processList9019090pO90rV;

(*jclass GD17956GDNode extends GDNode*)
(*jouter GD17956GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD179956GDNode* = POINTER TO GD179956GDNodeDesc;
  GD179956GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD179956GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING90179956*: Object;
  END;
VAR
  GD179956GDNode9090sinit: BOOLEAN;
PROCEDURE GD179956GDNode9090clinit*();
BEGIN
    IF GD179956GDNode9090sinit THEN RETURN END;
    GD179956GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD179956GDNode9090clinit;
PROCEDURE GD179956GDNode9090initFields*(this: GD179956GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING90179956 := jr90str("Event - nodeId=N83492 - 17956 position=13 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD179956GDNode9090initFields;
PROCEDURE GD179956GDNode9090init9019090pO*(this: GD179956GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD179956GDNode := l90jouter;
            GDNode9090init9019090hI(this, 17956);
            IF jr90exc # NIL THEN RETURN END;
            GD179956GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD179956GDNode9090init9019090pO;
PROCEDURE GD179956GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD179956GDNode;
BEGIN
    GD179956GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD179956GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD179956GDNode9090new9019090pO;
PROCEDURE (VAR this: GD179956GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD179956GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901799619090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9017997999090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD179956GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD179956GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901799619090cGDGameGlobals(this.f90gameGlobals)), l90index3) THEN
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9017997999090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD17956GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD179956GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD179956GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901799619090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput) THEN
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9017997999090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD179956GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD179956GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901799619090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray) THEN
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9017997999090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD179956GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD179956GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
</xsl:text>
</xsl:template>

<xsl:template name="fragment32">
<xsl:text>            IF jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901799619090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9017997999090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD17979GDNode extends GDNode*)
(*jouter GD17979GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD1799799GDNode* = POINTER TO GD1799799GDNodeDesc;
  GD1799799GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD1799799GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90gdStrings*: Object;
    f90EVENT90AS90STRING901799799*: Object;
    f90iterationTotal*: LONGINT;
  END;
VAR
  GD1799799GDNode9090sinit: BOOLEAN;
PROCEDURE GD1799799GDNode9090clinit*();
BEGIN
    IF GD1799799GDNode9090sinit THEN RETURN END;
    GD1799799GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD1799799GDNode9090clinit;
PROCEDURE GD1799799GDNode9090initFields*(this: GD1799799GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdStrings := GDStrings9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING901799799 := jr90str("Event - nodeId=N83515 - 17979 position=1 totalRecursions=2 type=BuiltinCommonInstructions::While disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD1799799GDNode9090initFields;
PROCEDURE GD1799799GDNode9090init9019090pO*(this: GD1799799GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD1799799GDNode := l90jouter;
            GDNode9090init9019090hI(this, 17979);
            IF jr90exc # NIL THEN RETURN END;
            GD1799799GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD1799799GDNode9090init9019090pO;
PROCEDURE GD1799799GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD1799799GDNode;
BEGIN
    GD1799799GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD1799799GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1799799GDNode9090new9019090pO;
PROCEDURE (VAR this: GD1799799GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD1799799GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            this.f90iterationTotal := 0;
            WHILE jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901799819090cGDGameGlobals(this.f90gameGlobals))) DO
                IF jr90exc # NIL THEN RETURN FALSE END;
                this.f90iterationTotal := this.f90iterationTotal + 1;
                IF (jr90lrem(this.f90iterationTotal, 10000) = 0) THEN
                    jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90concat(jr90concat(this.f90EVENT90AS90STRING901799799, jgetf90LONG90RUNNING90WHILE90LOOP9090cGDStrings(this.f90gdStrings)), jr90strJ(this.f90iterationTotal)), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processCreate9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90180059090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90180279090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processCreate9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90180459090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90180679090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processCreate9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90180859090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90181079090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processEnd9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90180059090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processEnd9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90180459090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processEnd9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90180859090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD1799799GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD1799799GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            this.f90iterationTotal := 0;
            WHILE jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901799819090cGDGameGlobals(this.f90gameGlobals)), l90index3) DO
                IF jr90exc # NIL THEN RETURN FALSE END;
                this.f90iterationTotal := this.f90iterationTotal + 1;
                IF (jr90lrem(this.f90iterationTotal, 10000) = 0) THEN
                    jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90concat(jr90concat(this.f90EVENT90AS90STRING901799799, jgetf90LONG90RUNNING90WHILE90LOOP9090cGDStrings(this.f90gdStrings)), jr90strJ(this.f90iterationTotal)), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processCreate9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90180059090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90180279090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processCreate9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90180459090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90180679090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processCreate9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90180859090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90181079090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processEnd9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90180059090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processEnd9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90180459090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processEnd9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90180859090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD17979GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD1799799GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD1799799GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            this.f90iterationTotal := 0;
            WHILE jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901799819090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput) DO
                IF jr90exc # NIL THEN RETURN FALSE END;
                this.f90iterationTotal := this.f90iterationTotal + 1;
                IF (jr90lrem(this.f90iterationTotal, 10000) = 0) THEN
                    jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90concat(jr90concat(this.f90EVENT90AS90STRING901799799, jgetf90LONG90RUNNING90WHILE90LOOP9090cGDStrings(this.f90gdStrings)), jr90strJ(this.f90iterationTotal)), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings));
</xsl:text>
</xsl:template>

<xsl:template name="fragment33">
<xsl:text>                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processCreate9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90180059090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90180279090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processCreate9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90180459090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90180679090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processCreate9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90180859090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90181079090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processEnd9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90180059090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processEnd9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90180459090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processEnd9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90180859090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD1799799GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD1799799GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            this.f90iterationTotal := 0;
            WHILE jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901799819090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray) DO
                IF jr90exc # NIL THEN RETURN FALSE END;
                this.f90iterationTotal := this.f90iterationTotal + 1;
                IF (jr90lrem(this.f90iterationTotal, 10000) = 0) THEN
                    jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90concat(jr90concat(this.f90EVENT90AS90STRING901799799, jgetf90LONG90RUNNING90WHILE90LOOP9090cGDStrings(this.f90gdStrings)), jr90strJ(this.f90iterationTotal)), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90180059090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90180279090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90180459090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90180679090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90180859090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90181079090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processEnd9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90180059090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processEnd9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90180459090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processEnd9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90180859090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;

(*jclass GD18127GDNode extends GDNode*)
(*jouter GD18127GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD18127GDNode* = POINTER TO GD18127GDNodeDesc;
  GD18127GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD18127GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING9018127*: Object;
  END;
VAR
  GD18127GDNode9090sinit: BOOLEAN;
PROCEDURE GD18127GDNode9090clinit*();
BEGIN
    IF GD18127GDNode9090sinit THEN RETURN END;
    GD18127GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD18127GDNode9090clinit;
PROCEDURE GD18127GDNode9090initFields*(this: GD18127GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING9018127 := jr90str("Event - nodeId=N83663 - 18127 position=14 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD18127GDNode9090initFields;
PROCEDURE GD18127GDNode9090init9019090pO*(this: GD18127GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD18127GDNode := l90jouter;
            GDNode9090init9019090hI(this, 18127);
            IF jr90exc # NIL THEN RETURN END;
            GD18127GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD18127GDNode9090init9019090pO;
PROCEDURE GD18127GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD18127GDNode;
BEGIN
    GD18127GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD18127GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD18127GDNode9090new9019090pO;
PROCEDURE (VAR this: GD18127GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD18127GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90181329090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90181509090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90181689090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD18127GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD18127GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90181329090cGDGameGlobals(this.f90gameGlobals)), l90index3);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90181509090cGDGameGlobals(this.f90gameGlobals)), l90index3);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90181689090cGDGameGlobals(this.f90gameGlobals)), l90index3);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD18127GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD18127GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD18127GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90181329090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
</xsl:text>
</xsl:template>

<xsl:template name="fragment34">
<xsl:text>            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90181509090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90181689090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD18127GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD18127GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90181329090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90181509090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90181689090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD18127GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD18127GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90181329090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90181509090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90181689090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD18188GDNode extends GDNode*)
(*jouter GD18188GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD18188GDNode* = POINTER TO GD18188GDNodeDesc;
  GD18188GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD18188GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING9018188*: Object;
  END;
VAR
  GD18188GDNode9090sinit: BOOLEAN;
PROCEDURE GD18188GDNode9090clinit*();
BEGIN
    IF GD18188GDNode9090sinit THEN RETURN END;
    GD18188GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD18188GDNode9090clinit;
PROCEDURE GD18188GDNode9090initFields*(this: GD18188GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING9018188 := jr90str("Event - nodeId=N83724 - 18188 position=3 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD18188GDNode9090initFields;
PROCEDURE GD18188GDNode9090init9019090pO*(this: GD18188GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD18188GDNode := l90jouter;
            GDNode9090init9019090hI(this, 18188);
            IF jr90exc # NIL THEN RETURN END;
            GD18188GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD18188GDNode9090init9019090pO;
PROCEDURE GD18188GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD18188GDNode;
BEGIN
    GD18188GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD18188GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD18188GDNode9090new9019090pO;
PROCEDURE (VAR this: GD18188GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD18188GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD18188GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD18188GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD18188GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD18188GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD18188GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD18188GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD18188GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD18188GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD18188GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD18375GDNode extends GDNode*)
(*jouter GD18375GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD18375GDNode* = POINTER TO GD18375GDNodeDesc;
  GD18375GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD18375GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING9018375*: Object;
  END;
VAR
  GD18375GDNode9090sinit: BOOLEAN;
PROCEDURE GD18375GDNode9090clinit*();
BEGIN
    IF GD18375GDNode9090sinit THEN RETURN END;
    GD18375GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD18375GDNode9090clinit;
PROCEDURE GD18375GDNode9090initFields*(this: GD18375GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING9018375 := jr90str("Event - nodeId=N83911 - 18375 position=7 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD18375GDNode9090initFields;
PROCEDURE GD18375GDNode9090init9019090pO*(this: GD18375GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD18375GDNode := l90jouter;
            GDNode9090init9019090hI(this, 18375);
            IF jr90exc # NIL THEN RETURN END;
            GD18375GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD18375GDNode9090init9019090pO;
PROCEDURE GD18375GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD18375GDNode;
BEGIN
    GD18375GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD18375GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD18375GDNode9090new9019090pO;
PROCEDURE (VAR this: GD18375GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD18375GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90183809090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901839979090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90185519090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90187119090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901889909090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901899659090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901991669090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD18375GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
</xsl:text>
</xsl:template>

<xsl:template name="fragment35">
<xsl:text>BEGIN
            GD18375GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90183809090cGDGameGlobals(this.f90gameGlobals)), l90index3) THEN
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901839979090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90185519090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90187119090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901889909090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901899659090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901991669090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD18375GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD18375GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD18375GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90183809090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput) THEN
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901839979090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90185519090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90187119090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901889909090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901899659090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901991669090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD18375GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD18375GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90183809090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray) THEN
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901839979090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90185519090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90187119090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901889909090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901899659090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901991669090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD18375GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD18375GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90183809090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901839979090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90185519090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90187119090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901889909090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901899659090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901991669090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD18397GDNode extends GDNode*)
(*jouter GD18397GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD183997GDNode* = POINTER TO GD183997GDNodeDesc;
  GD183997GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD183997GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING90183997*: Object;
  END;
VAR
  GD183997GDNode9090sinit: BOOLEAN;
PROCEDURE GD183997GDNode9090clinit*();
BEGIN
    IF GD183997GDNode9090sinit THEN RETURN END;
    GD183997GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD183997GDNode9090clinit;
PROCEDURE GD183997GDNode9090initFields*(this: GD183997GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING90183997 := jr90str("Event - nodeId=N83933 - 18397 position=1 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD183997GDNode9090initFields;
PROCEDURE GD183997GDNode9090init9019090pO*(this: GD183997GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD183997GDNode := l90jouter;
            GDNode9090init9019090hI(this, 18397);
            IF jr90exc # NIL THEN RETURN END;
            GD183997GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD183997GDNode9090init9019090pO;
PROCEDURE GD183997GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD183997GDNode;
BEGIN
    GD183997GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD183997GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
</xsl:text>
</xsl:template>

<xsl:template name="fragment36">
<xsl:text>    RETURN this;
END GD183997GDNode9090new9019090pO;
PROCEDURE (VAR this: GD183997GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
  VAR
    l90gdGameLayerList: Object;
BEGIN
            GD183997GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90gdGameLayerList := jgetf90Invader1GDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
            IF jr90exc # NIL THEN RETURN FALSE END;
            GD183997GDNode9090u90processList9019090hO(this.jself, l90gdGameLayerList);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD18397GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD183997GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD183997GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN GD183997GDNode9090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD183997GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90gdGameLayerList: Object;
BEGIN
            GD183997GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90gdGameLayerList := jgetf90Invader1GDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
            IF jr90exc # NIL THEN RETURN FALSE END;
            GD183997GDNode9090u90processList9019090hO(this.jself, l90gdGameLayerList);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD18397GDNode__m_processList_1__pO_rV BasicArrayList*)
PROCEDURE (VAR this: GD183997GDNodeDesc) m90processList9019090pO90rV*(l90gdGameLayerList: Object);
  VAR
    l90Invader1GDGameLayer: Object;
    l90index: INTEGER;
    l90initialSize: INTEGER;
BEGIN
            
            l90index := 0;
            WHILE (l90index &lt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) DO
                IF jr90exc # NIL THEN RETURN END;
                l90initialSize := jm90size9009090h9090cBasicArrayList(l90gdGameLayerList);
                IF jr90exc # NIL THEN RETURN END;
                l90Invader1GDGameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90gdGameLayerList, l90index));
                IF jr90exc # NIL THEN RETURN END;
                jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 4, l90Invader1GDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90184029090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90184209090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90184389090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90184569090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN END;
                IF (l90initialSize &gt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) THEN
                    l90index := l90index - 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
END m90processList9019090pO90rV;

(*jclass GD18456GDNode extends GDNode*)
(*jouter GD18456GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD18456GDNode* = POINTER TO GD18456GDNodeDesc;
  GD18456GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD18456GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING9018456*: Object;
  END;
VAR
  GD18456GDNode9090sinit: BOOLEAN;
PROCEDURE GD18456GDNode9090clinit*();
BEGIN
    IF GD18456GDNode9090sinit THEN RETURN END;
    GD18456GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD18456GDNode9090clinit;
PROCEDURE GD18456GDNode9090initFields*(this: GD18456GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING9018456 := jr90str("Event - nodeId=N83992 - 18456 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD18456GDNode9090initFields;
PROCEDURE GD18456GDNode9090init9019090pO*(this: GD18456GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD18456GDNode := l90jouter;
            GDNode9090init9019090hI(this, 18456);
            IF jr90exc # NIL THEN RETURN END;
            GD18456GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD18456GDNode9090init9019090pO;
PROCEDURE GD18456GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD18456GDNode;
BEGIN
    GD18456GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD18456GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD18456GDNode9090new9019090pO;
PROCEDURE (VAR this: GD18456GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD18456GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90184619090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD18456GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD18456GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90184619090cGDGameGlobals(this.f90gameGlobals)), l90index3);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD18456GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD18456GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD18456GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90184619090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD18456GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD18456GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90184619090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD18456GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD18456GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90184619090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD18935GDNode extends GDNode*)
(*jouter GD18935GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD189935GDNode* = POINTER TO GD189935GDNodeDesc;
  GD189935GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD189935GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
  END;
VAR
  GD189935GDNode9090sinit: BOOLEAN;
PROCEDURE GD189935GDNode9090clinit*();
BEGIN
    IF GD189935GDNode9090sinit THEN RETURN END;
    GD189935GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD189935GDNode9090clinit;
PROCEDURE GD189935GDNode9090initFields*(this: GD189935GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD189935GDNode9090initFields;
PROCEDURE GD189935GDNode9090init9019090pO*(this: GD189935GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD189935GDNode := l90jouter;
            GDNode9090init9019090hI(this, 18935);
</xsl:text>
</xsl:template>

<xsl:template name="fragment37">
<xsl:text>            IF jr90exc # NIL THEN RETURN END;
            GD189935GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD189935GDNode9090init9019090pO;
PROCEDURE GD189935GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD189935GDNode;
BEGIN
    GD189935GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD189935GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD189935GDNode9090new9019090pO;

(*jclass GD18965GDNode extends GDNode*)
(*jouter GD18965GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD189965GDNode* = POINTER TO GD189965GDNodeDesc;
  GD189965GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD189965GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING90189965*: Object;
  END;
VAR
  GD189965GDNode9090sinit: BOOLEAN;
PROCEDURE GD189965GDNode9090clinit*();
BEGIN
    IF GD189965GDNode9090sinit THEN RETURN END;
    GD189965GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD189965GDNode9090clinit;
PROCEDURE GD189965GDNode9090initFields*(this: GD189965GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING90189965 := jr90str("Event - nodeId=N84501 - 18965 position=6 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD189965GDNode9090initFields;
PROCEDURE GD189965GDNode9090init9019090pO*(this: GD189965GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD189965GDNode := l90jouter;
            GDNode9090init9019090hI(this, 18965);
            IF jr90exc # NIL THEN RETURN END;
            GD189965GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD189965GDNode9090init9019090pO;
PROCEDURE GD189965GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD189965GDNode;
BEGIN
    GD189965GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD189965GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD189965GDNode9090new9019090pO;
PROCEDURE (VAR this: GD189965GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
  VAR
    l90size3: INTEGER;
    l90gdGameLayerList: Object;
    l90index3: INTEGER;
BEGIN
            GD189965GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90size3 := jm90size9009090h9090cBasicArrayList(jgetf90EnemyGDGameLayerListOfList9090cGD0SpecialAnimationGlobals(this.f90globals));
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90index3 := 0;
            WHILE (l90index3 &lt; l90size3) DO
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90gdGameLayerList := jcast90BasicArrayList(jm90get9019090hI9090cBasicArrayList(jgetf90EnemyGDGameLayerListOfList9090cGD0SpecialAnimationGlobals(this.f90globals), l90index3));
                IF jr90exc # NIL THEN RETURN FALSE END;
                GD189965GDNode9090u90processList9019090hO(this.jself, l90gdGameLayerList);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90index3 := l90index3 + 1;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD18965GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD189965GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD189965GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN GD189965GDNode9090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD189965GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90size3: INTEGER;
    l90gdGameLayerList: Object;
    l90index3: INTEGER;
BEGIN
            GD189965GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90size3 := jm90size9009090h9090cBasicArrayList(jgetf90EnemyGDGameLayerListOfList9090cGD0SpecialAnimationGlobals(this.f90globals));
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90index3 := 0;
            WHILE (l90index3 &lt; l90size3) DO
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90gdGameLayerList := jcast90BasicArrayList(jm90get9019090hI9090cBasicArrayList(jgetf90EnemyGDGameLayerListOfList9090cGD0SpecialAnimationGlobals(this.f90globals), l90index3));
                IF jr90exc # NIL THEN RETURN FALSE END;
                GD189965GDNode9090u90processList9019090hO(this.jself, l90gdGameLayerList);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90index3 := l90index3 + 1;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD18965GDNode__m_processList_1__pO_rV BasicArrayList*)
PROCEDURE (VAR this: GD189965GDNodeDesc) m90processList9019090pO90rV*(l90gdGameLayerList: Object);
  VAR
    l90EnemyGDGameLayer: Object;
    l90index: INTEGER;
    l90initialSize: INTEGER;
BEGIN
            
            l90index := 0;
            WHILE (l90index &lt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) DO
                IF jr90exc # NIL THEN RETURN END;
                l90initialSize := jm90size9009090h9090cBasicArrayList(l90gdGameLayerList);
                IF jr90exc # NIL THEN RETURN END;
                l90EnemyGDGameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90gdGameLayerList, l90index));
                IF jr90exc # NIL THEN RETURN END;
                jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 0, l90EnemyGDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901899709090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901990729090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN END;
                IF (l90initialSize &gt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) THEN
                    l90index := l90index - 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
END m90processList9019090pO90rV;

(*jclass GD19029GDNode extends GDNode*)
(*jouter GD19029GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD1990299GDNode* = POINTER TO GD1990299GDNodeDesc;
  GD1990299GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD1990299GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING901990299*: Object;
  END;
VAR
  GD1990299GDNode9090sinit: BOOLEAN;
PROCEDURE GD1990299GDNode9090clinit*();
BEGIN
    IF GD1990299GDNode9090sinit THEN RETURN END;
    GD1990299GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD1990299GDNode9090clinit;
PROCEDURE GD1990299GDNode9090initFields*(this: GD1990299GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING901990299 := jr90str("Event - nodeId=N84565 - 19029 position=1 totalRecursions=3 type=BuiltinCommonInstructions::Standard disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD1990299GDNode9090initFields;
PROCEDURE GD1990299GDNode9090init9019090pO*(this: GD1990299GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD1990299GDNode := l90jouter;
            GDNode9090init9019090hI(this, 19029);
            IF jr90exc # NIL THEN RETURN END;
            GD1990299GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD1990299GDNode9090init9019090pO;
PROCEDURE GD1990299GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD1990299GDNode;
BEGIN
    GD1990299GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD1990299GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1990299GDNode9090new9019090pO;
PROCEDURE (VAR this: GD1990299GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD1990299GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901990349090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901990529090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD1990299GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD1990299GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901990349090cGDGameGlobals(this.f90gameGlobals)), l90index3) THEN
</xsl:text>
</xsl:template>

<xsl:template name="fragment38">
<xsl:text>                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901990529090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD19029GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD1990299GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD1990299GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901990349090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput) THEN
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901990529090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD1990299GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD1990299GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901990349090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray) THEN
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901990529090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD1990299GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD1990299GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901990349090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901990529090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD19136GDNode extends GDNode*)
(*jouter GD19136GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD199136GDNode* = POINTER TO GD199136GDNodeDesc;
  GD199136GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD199136GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
  END;
VAR
  GD199136GDNode9090sinit: BOOLEAN;
PROCEDURE GD199136GDNode9090clinit*();
BEGIN
    IF GD199136GDNode9090sinit THEN RETURN END;
    GD199136GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD199136GDNode9090clinit;
PROCEDURE GD199136GDNode9090initFields*(this: GD199136GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD199136GDNode9090initFields;
PROCEDURE GD199136GDNode9090init9019090pO*(this: GD199136GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD199136GDNode := l90jouter;
            GDNode9090init9019090hI(this, 19136);
            IF jr90exc # NIL THEN RETURN END;
            GD199136GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD199136GDNode9090init9019090pO;
PROCEDURE GD199136GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD199136GDNode;
BEGIN
    GD199136GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD199136GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD199136GDNode9090new9019090pO;

(*jclass GD19166GDNode extends GDNode*)
(*jouter GD19166GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD199166GDNode* = POINTER TO GD199166GDNodeDesc;
  GD199166GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD199166GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING90199166*: Object;
  END;
VAR
  GD199166GDNode9090sinit: BOOLEAN;
PROCEDURE GD199166GDNode9090clinit*();
BEGIN
    IF GD199166GDNode9090sinit THEN RETURN END;
    GD199166GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD199166GDNode9090clinit;
PROCEDURE GD199166GDNode9090initFields*(this: GD199166GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING90199166 := jr90str("Event - nodeId=N84702 - 19166 position=8 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD199166GDNode9090initFields;
PROCEDURE GD199166GDNode9090init9019090pO*(this: GD199166GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD199166GDNode := l90jouter;
            GDNode9090init9019090hI(this, 19166);
            IF jr90exc # NIL THEN RETURN END;
            GD199166GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD199166GDNode9090init9019090pO;
PROCEDURE GD199166GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD199166GDNode;
BEGIN
    GD199166GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD199166GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD199166GDNode9090new9019090pO;
PROCEDURE (VAR this: GD199166GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD199166GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901991719090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019919909090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD199166GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD199166GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901991719090cGDGameGlobals(this.f90gameGlobals)), l90index3) THEN
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019919909090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD19166GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD199166GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD199166GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901991719090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput) THEN
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019919909090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD199166GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD199166GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901991719090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray) THEN
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019919909090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
</xsl:text>
</xsl:template>

<xsl:template name="fragment39">
<xsl:text>            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD199166GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD199166GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901991719090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019919909090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD19206GDNode extends GDNode*)
(*jouter GD19206GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD199206GDNode* = POINTER TO GD199206GDNodeDesc;
  GD199206GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD199206GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
  END;
VAR
  GD199206GDNode9090sinit: BOOLEAN;
PROCEDURE GD199206GDNode9090clinit*();
BEGIN
    IF GD199206GDNode9090sinit THEN RETURN END;
    GD199206GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD199206GDNode9090clinit;
PROCEDURE GD199206GDNode9090initFields*(this: GD199206GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD199206GDNode9090initFields;
PROCEDURE GD199206GDNode9090init9019090pO*(this: GD199206GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD199206GDNode := l90jouter;
            GDNode9090init9019090hI(this, 19206);
            IF jr90exc # NIL THEN RETURN END;
            GD199206GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD199206GDNode9090init9019090pO;
PROCEDURE GD199206GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD199206GDNode;
BEGIN
    GD199206GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD199206GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD199206GDNode9090new9019090pO;

(*jclass GD19236GDNode extends GDNode*)
(*jouter GD19236GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD199236GDNode* = POINTER TO GD199236GDNodeDesc;
  GD199236GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD199236GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING90199236*: Object;
  END;
VAR
  GD199236GDNode9090sinit: BOOLEAN;
PROCEDURE GD199236GDNode9090clinit*();
BEGIN
    IF GD199236GDNode9090sinit THEN RETURN END;
    GD199236GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD199236GDNode9090clinit;
PROCEDURE GD199236GDNode9090initFields*(this: GD199236GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING90199236 := jr90str("Event - nodeId=N84772 - 19236 position=9 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD199236GDNode9090initFields;
PROCEDURE GD199236GDNode9090init9019090pO*(this: GD199236GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD199236GDNode := l90jouter;
            GDNode9090init9019090hI(this, 19236);
            IF jr90exc # NIL THEN RETURN END;
            GD199236GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD199236GDNode9090init9019090pO;
PROCEDURE GD199236GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD199236GDNode;
BEGIN
    GD199236GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD199236GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD199236GDNode9090new9019090pO;
PROCEDURE (VAR this: GD199236GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD199236GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901992419090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019925999090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901992779090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD199236GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD199236GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901992419090cGDGameGlobals(this.f90gameGlobals)), l90index3) THEN
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019925999090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901992779090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD19236GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD199236GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD199236GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901992419090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput) THEN
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019925999090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901992779090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD199236GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD199236GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901992419090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray) THEN
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019925999090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901992779090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD199236GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD199236GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901992419090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019925999090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901992779090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD19296GDNode extends GDNode*)
(*jouter GD19296GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD1992996GDNode* = POINTER TO GD1992996GDNodeDesc;
</xsl:text>
</xsl:template>

<xsl:template name="fragment40">
<xsl:text>  GD1992996GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD1992996GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING901992996*: Object;
  END;
VAR
  GD1992996GDNode9090sinit: BOOLEAN;
PROCEDURE GD1992996GDNode9090clinit*();
BEGIN
    IF GD1992996GDNode9090sinit THEN RETURN END;
    GD1992996GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD1992996GDNode9090clinit;
PROCEDURE GD1992996GDNode9090initFields*(this: GD1992996GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING901992996 := jr90str("Event - nodeId=N84832 - 19296 position=10 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD1992996GDNode9090initFields;
PROCEDURE GD1992996GDNode9090init9019090pO*(this: GD1992996GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD1992996GDNode := l90jouter;
            GDNode9090init9019090hI(this, 19296);
            IF jr90exc # NIL THEN RETURN END;
            GD1992996GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD1992996GDNode9090init9019090pO;
PROCEDURE GD1992996GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD1992996GDNode;
BEGIN
    GD1992996GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD1992996GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1992996GDNode9090new9019090pO;
PROCEDURE (VAR this: GD1992996GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD1992996GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901993019090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019931999090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901993379090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD1992996GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD1992996GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901993019090cGDGameGlobals(this.f90gameGlobals)), l90index3) THEN
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019931999090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901993379090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD19296GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD1992996GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD1992996GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901993019090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput) THEN
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019931999090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901993379090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD1992996GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD1992996GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901993019090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray) THEN
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019931999090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901993379090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD1992996GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD1992996GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901993019090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019931999090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901993379090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD19356GDNode extends GDNode*)
(*jouter GD19356GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD199356GDNode* = POINTER TO GD199356GDNodeDesc;
  GD199356GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD199356GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING90199356*: Object;
  END;
VAR
  GD199356GDNode9090sinit: BOOLEAN;
PROCEDURE GD199356GDNode9090clinit*();
BEGIN
    IF GD199356GDNode9090sinit THEN RETURN END;
    GD199356GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD199356GDNode9090clinit;
PROCEDURE GD199356GDNode9090initFields*(this: GD199356GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING90199356 := jr90str("Event - nodeId=N84892 - 19356 position=11 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD199356GDNode9090initFields;
PROCEDURE GD199356GDNode9090init9019090pO*(this: GD199356GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD199356GDNode := l90jouter;
            GDNode9090init9019090hI(this, 19356);
            IF jr90exc # NIL THEN RETURN END;
            GD199356GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD199356GDNode9090init9019090pO;
PROCEDURE GD199356GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD199356GDNode;
BEGIN
    GD199356GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD199356GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD199356GDNode9090new9019090pO;
PROCEDURE (VAR this: GD199356GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD199356GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901993619090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019937999090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019939979090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
</xsl:text>
</xsl:template>

<xsl:template name="fragment41">
<xsl:text>            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD199356GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD199356GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901993619090cGDGameGlobals(this.f90gameGlobals)), l90index3) THEN
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019937999090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019939979090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD19356GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD199356GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD199356GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901993619090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput) THEN
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019937999090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019939979090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD199356GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD199356GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901993619090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray) THEN
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019937999090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019939979090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD199356GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD199356GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901993619090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019937999090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019939979090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD19416GDNode extends GDNode*)
(*jouter GD19416GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD199416GDNode* = POINTER TO GD199416GDNodeDesc;
  GD199416GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD199416GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING90199416*: Object;
  END;
VAR
  GD199416GDNode9090sinit: BOOLEAN;
PROCEDURE GD199416GDNode9090clinit*();
BEGIN
    IF GD199416GDNode9090sinit THEN RETURN END;
    GD199416GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD199416GDNode9090clinit;
PROCEDURE GD199416GDNode9090initFields*(this: GD199416GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING90199416 := jr90str("Event - nodeId=N84952 - 19416 position=12 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD199416GDNode9090initFields;
PROCEDURE GD199416GDNode9090init9019090pO*(this: GD199416GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD199416GDNode := l90jouter;
            GDNode9090init9019090hI(this, 19416);
            IF jr90exc # NIL THEN RETURN END;
            GD199416GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD199416GDNode9090init9019090pO;
PROCEDURE GD199416GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD199416GDNode;
BEGIN
    GD199416GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD199416GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD199416GDNode9090new9019090pO;
PROCEDURE (VAR this: GD199416GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD199416GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901994219090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019943999090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901994579090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD199416GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD199416GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901994219090cGDGameGlobals(this.f90gameGlobals)), l90index3) THEN
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019943999090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901994579090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD19416GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD199416GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD199416GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901994219090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput) THEN
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019943999090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901994579090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD199416GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD199416GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901994219090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray) THEN
</xsl:text>
</xsl:template>

<xsl:template name="fragment42">
<xsl:text>                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019943999090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901994579090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD199416GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD199416GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901994219090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019943999090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901994579090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD19476GDNode extends GDNode*)
(*jouter GD19476GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD199476GDNode* = POINTER TO GD199476GDNodeDesc;
  GD199476GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD199476GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING90199476*: Object;
  END;
VAR
  GD199476GDNode9090sinit: BOOLEAN;
PROCEDURE GD199476GDNode9090clinit*();
BEGIN
    IF GD199476GDNode9090sinit THEN RETURN END;
    GD199476GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD199476GDNode9090clinit;
PROCEDURE GD199476GDNode9090initFields*(this: GD199476GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING90199476 := jr90str("Event - nodeId=N85012 - 19476 position=13 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD199476GDNode9090initFields;
PROCEDURE GD199476GDNode9090init9019090pO*(this: GD199476GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD199476GDNode := l90jouter;
            GDNode9090init9019090hI(this, 19476);
            IF jr90exc # NIL THEN RETURN END;
            GD199476GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD199476GDNode9090init9019090pO;
PROCEDURE GD199476GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD199476GDNode;
BEGIN
    GD199476GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD199476GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD199476GDNode9090new9019090pO;
PROCEDURE (VAR this: GD199476GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD199476GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901994819090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90199499999090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901995179090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD199476GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD199476GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901994819090cGDGameGlobals(this.f90gameGlobals)), l90index3) THEN
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90199499999090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901995179090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD19476GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD199476GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD199476GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901994819090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput) THEN
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90199499999090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901995179090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD199476GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD199476GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901994819090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray) THEN
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90199499999090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901995179090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD199476GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD199476GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901994819090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90199499999090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901995179090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode extends GDNode*)
(*jouter GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD199536GDNode* = POINTER TO GD199536GDNodeDesc;
  GD199536GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD199536GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING90199536*: Object;
  END;
VAR
  GD199536GDNode9090sinit: BOOLEAN;
PROCEDURE GD199536GDNode9090clinit*();
BEGIN
    IF GD199536GDNode9090sinit THEN RETURN END;
    GD199536GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD199536GDNode9090clinit;
PROCEDURE GD199536GDNode9090initFields*(this: GD199536GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
</xsl:text>
</xsl:template>

<xsl:template name="fragment43">
<xsl:text>    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING90199536 := jr90str("Event - nodeId=N85072 - </xsl:text><xsl:value-of select="$node19536"/><xsl:text> position=14 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD199536GDNode9090initFields;
PROCEDURE GD199536GDNode9090init9019090pO*(this: GD199536GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD199536GDNode := l90jouter;
            GDNode9090init9019090hI(this, </xsl:text><xsl:value-of select="$node19536"/><xsl:text>);
            IF jr90exc # NIL THEN RETURN END;
            GD199536GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD199536GDNode9090init9019090pO;
PROCEDURE GD199536GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD199536GDNode;
BEGIN
    GD199536GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD199536GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD199536GDNode9090new9019090pO;
PROCEDURE (VAR this: GD199536GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD199536GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD199536GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD199536GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD199536GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD199536GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD199536GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD199536GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD199536GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD199536GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD19559GDNode extends GDNode*)
(*jouter GD19559GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD1995599GDNode* = POINTER TO GD1995599GDNodeDesc;
  GD1995599GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD1995599GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING901995599*: Object;
  END;
VAR
  GD1995599GDNode9090sinit: BOOLEAN;
PROCEDURE GD1995599GDNode9090clinit*();
BEGIN
    IF GD1995599GDNode9090sinit THEN RETURN END;
    GD1995599GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD1995599GDNode9090clinit;
PROCEDURE GD1995599GDNode9090initFields*(this: GD1995599GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING901995599 := jr90str("Event - nodeId=N85095 - 19559 position=15 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD1995599GDNode9090initFields;
PROCEDURE GD1995599GDNode9090init9019090pO*(this: GD1995599GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD1995599GDNode := l90jouter;
            GDNode9090init9019090hI(this, 19559);
            IF jr90exc # NIL THEN RETURN END;
            GD1995599GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD1995599GDNode9090init9019090pO;
PROCEDURE GD1995599GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD1995599GDNode;
BEGIN
    GD1995599GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD1995599GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1995599GDNode9090new9019090pO;
PROCEDURE (VAR this: GD1995599GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD1995599GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD1995599GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD1995599GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD19559GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD1995599GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD1995599GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901995649090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput) THEN
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901995789090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019959929090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996069090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996209090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996349090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996529090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019971999090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901997869090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD1995599GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD1995599GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901995649090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray) THEN
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901995789090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019959929090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996069090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996209090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996349090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996529090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
</xsl:text>
</xsl:template>

<xsl:template name="fragment44">
<xsl:text>                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019971999090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901997869090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD1995599GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD1995599GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901995649090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901995789090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019959929090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996069090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996209090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996349090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996529090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019971999090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901997869090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD19676GDNode extends GDNode*)
(*jouter GD19676GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD199676GDNode* = POINTER TO GD199676GDNodeDesc;
  GD199676GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD199676GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING90199676*: Object;
  END;
VAR
  GD199676GDNode9090sinit: BOOLEAN;
PROCEDURE GD199676GDNode9090clinit*();
BEGIN
    IF GD199676GDNode9090sinit THEN RETURN END;
    GD199676GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD199676GDNode9090clinit;
PROCEDURE GD199676GDNode9090initFields*(this: GD199676GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING90199676 := jr90str("Event - nodeId=N85212 - 19676 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD199676GDNode9090initFields;
PROCEDURE GD199676GDNode9090init9019090pO*(this: GD199676GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD199676GDNode := l90jouter;
            GDNode9090init9019090hI(this, 19676);
            IF jr90exc # NIL THEN RETURN END;
            GD199676GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD199676GDNode9090init9019090pO;
PROCEDURE GD199676GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD199676GDNode;
BEGIN
    GD199676GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD199676GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD199676GDNode9090new9019090pO;
PROCEDURE (VAR this: GD199676GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD199676GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996819090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90199699999090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD199676GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD199676GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996819090cGDGameGlobals(this.f90gameGlobals)), l90index3) THEN
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90199699999090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD19676GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD199676GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD199676GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996819090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput) THEN
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90199699999090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD199676GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD199676GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996819090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray) THEN
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90199699999090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD199676GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD199676GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996819090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90199699999090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD19719GDNode extends GDNode*)
(*jouter GD19719GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD1997199GDNode* = POINTER TO GD1997199GDNodeDesc;
  GD1997199GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD1997199GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING901997199*: Object;
  END;
VAR
  GD1997199GDNode9090sinit: BOOLEAN;
PROCEDURE GD1997199GDNode9090clinit*();
BEGIN
    IF GD1997199GDNode9090sinit THEN RETURN END;
    GD1997199GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD1997199GDNode9090clinit;
PROCEDURE GD1997199GDNode9090initFields*(this: GD1997199GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
</xsl:text>
</xsl:template>

<xsl:template name="fragment45">
<xsl:text>    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING901997199 := jr90str("Event - nodeId=N85255 - 19719 position=2 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD1997199GDNode9090initFields;
PROCEDURE GD1997199GDNode9090init9019090pO*(this: GD1997199GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD1997199GDNode := l90jouter;
            GDNode9090init9019090hI(this, 19719);
            IF jr90exc # NIL THEN RETURN END;
            GD1997199GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD1997199GDNode9090init9019090pO;
PROCEDURE GD1997199GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD1997199GDNode;
BEGIN
    GD1997199GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD1997199GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1997199GDNode9090new9019090pO;
PROCEDURE (VAR this: GD1997199GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD1997199GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD1997199GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD1997199GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD19719GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD1997199GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD1997199GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901997249090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput) THEN
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901997439090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD1997199GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD1997199GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901997249090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray) THEN
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901997439090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD1997199GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD1997199GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901997249090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901997439090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD19786GDNode extends GDNode*)
(*jouter GD19786GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD199786GDNode* = POINTER TO GD199786GDNodeDesc;
  GD199786GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD199786GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING90199786*: Object;
  END;
VAR
  GD199786GDNode9090sinit: BOOLEAN;
PROCEDURE GD199786GDNode9090clinit*();
BEGIN
    IF GD199786GDNode9090sinit THEN RETURN END;
    GD199786GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD199786GDNode9090clinit;
PROCEDURE GD199786GDNode9090initFields*(this: GD199786GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING90199786 := jr90str("Event - nodeId=N85322 - 19786 position=3 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD199786GDNode9090initFields;
PROCEDURE GD199786GDNode9090init9019090pO*(this: GD199786GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD199786GDNode := l90jouter;
            GDNode9090init9019090hI(this, 19786);
            IF jr90exc # NIL THEN RETURN END;
            GD199786GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD199786GDNode9090init9019090pO;
PROCEDURE GD199786GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD199786GDNode;
BEGIN
    GD199786GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD199786GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD199786GDNode9090new9019090pO;
PROCEDURE (VAR this: GD199786GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD199786GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD199786GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD199786GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD19786GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD199786GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD199786GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019979919090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput) THEN
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901998109090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD199786GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD199786GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019979919090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray) THEN
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901998109090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD199786GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD199786GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019979919090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901998109090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD19906GDNode extends GDNode*)
(*jouter GD19906GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD1999906GDNode* = POINTER TO GD1999906GDNodeDesc;
  GD1999906GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD1999906GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING901999906*: Object;
  END;
VAR
  GD1999906GDNode9090sinit: BOOLEAN;
PROCEDURE GD1999906GDNode9090clinit*();
BEGIN
    IF GD1999906GDNode9090sinit THEN RETURN END;
    GD1999906GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD1999906GDNode9090clinit;
PROCEDURE GD1999906GDNode9090initFields*(this: GD1999906GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
</xsl:text>
</xsl:template>

<xsl:template name="fragment46">
<xsl:text>    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING901999906 := jr90str("Event - nodeId=N85442 - 19906 position=17 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD1999906GDNode9090initFields;
PROCEDURE GD1999906GDNode9090init9019090pO*(this: GD1999906GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD1999906GDNode := l90jouter;
            GDNode9090init9019090hI(this, 19906);
            IF jr90exc # NIL THEN RETURN END;
            GD1999906GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD1999906GDNode9090init9019090pO;
PROCEDURE GD1999906GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD1999906GDNode;
BEGIN
    GD1999906GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD1999906GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1999906GDNode9090new9019090pO;
PROCEDURE (VAR this: GD1999906GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD1999906GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD1999906GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD1999906GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD19906GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD1999906GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD1999906GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019999119090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput) THEN
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019999259090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD1999906GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD1999906GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019999119090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray) THEN
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019999259090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD1999906GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD1999906GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019999119090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019999259090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD19925GDNode extends GDNode*)
(*jouter GD19925GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD1999925GDNode* = POINTER TO GD1999925GDNodeDesc;
  GD1999925GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD1999925GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING901999925*: Object;
  END;
VAR
  GD1999925GDNode9090sinit: BOOLEAN;
PROCEDURE GD1999925GDNode9090clinit*();
BEGIN
    IF GD1999925GDNode9090sinit THEN RETURN END;
    GD1999925GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD1999925GDNode9090clinit;
PROCEDURE GD1999925GDNode9090initFields*(this: GD1999925GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING901999925 := jr90str("Event - nodeId=N85461 - 19925 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD1999925GDNode9090initFields;
PROCEDURE GD1999925GDNode9090init9019090pO*(this: GD1999925GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD1999925GDNode := l90jouter;
            GDNode9090init9019090hI(this, 19925);
            IF jr90exc # NIL THEN RETURN END;
            GD1999925GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD1999925GDNode9090init9019090pO;
PROCEDURE GD1999925GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD1999925GDNode;
BEGIN
    GD1999925GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD1999925GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1999925GDNode9090new9019090pO;
PROCEDURE (VAR this: GD1999925GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD1999925GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019999309090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019999489090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD1999925GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD1999925GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019999309090cGDGameGlobals(this.f90gameGlobals)), l90index3) THEN
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019999489090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD19925GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD1999925GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD1999925GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019999309090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput) THEN
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019999489090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD1999925GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD1999925GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019999309090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray) THEN
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019999489090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD1999925GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD1999925GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019999309090cGDGameGlobals(this.f90gameGlobals))) THEN
</xsl:text>
</xsl:template>

<xsl:template name="fragment47">
<xsl:text>                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019999489090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD19968GDNode extends GDNode*)
(*jouter GD19968GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD1999968GDNode* = POINTER TO GD1999968GDNodeDesc;
  GD1999968GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD1999968GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING901999968*: Object;
  END;
VAR
  GD1999968GDNode9090sinit: BOOLEAN;
PROCEDURE GD1999968GDNode9090clinit*();
BEGIN
    IF GD1999968GDNode9090sinit THEN RETURN END;
    GD1999968GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD1999968GDNode9090clinit;
PROCEDURE GD1999968GDNode9090initFields*(this: GD1999968GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING901999968 := jr90str("Event - nodeId=N85504 - 19968 position=18 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD1999968GDNode9090initFields;
PROCEDURE GD1999968GDNode9090init9019090pO*(this: GD1999968GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD1999968GDNode := l90jouter;
            GDNode9090init9019090hI(this, 19968);
            IF jr90exc # NIL THEN RETURN END;
            GD1999968GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD1999968GDNode9090init9019090pO;
PROCEDURE GD1999968GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD1999968GDNode;
BEGIN
    GD1999968GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD1999968GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1999968GDNode9090new9019090pO;
PROCEDURE (VAR this: GD1999968GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD1999968GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD1999968GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD1999968GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD19968GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD1999968GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD1999968GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019999739090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput) THEN
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019999879090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD1999968GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD1999968GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019999739090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray) THEN
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019999879090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD1999968GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD1999968GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019999739090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019999879090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD19987GDNode extends GDNode*)
(*jouter GD19987GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD1999987GDNode* = POINTER TO GD1999987GDNodeDesc;
  GD1999987GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD1999987GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING901999987*: Object;
  END;
VAR
  GD1999987GDNode9090sinit: BOOLEAN;
PROCEDURE GD1999987GDNode9090clinit*();
BEGIN
    IF GD1999987GDNode9090sinit THEN RETURN END;
    GD1999987GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD1999987GDNode9090clinit;
PROCEDURE GD1999987GDNode9090initFields*(this: GD1999987GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING901999987 := jr90str("Event - nodeId=N85523 - 19987 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD1999987GDNode9090initFields;
PROCEDURE GD1999987GDNode9090init9019090pO*(this: GD1999987GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD1999987GDNode := l90jouter;
            GDNode9090init9019090hI(this, 19987);
            IF jr90exc # NIL THEN RETURN END;
            GD1999987GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD1999987GDNode9090init9019090pO;
PROCEDURE GD1999987GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD1999987GDNode;
BEGIN
    GD1999987GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD1999987GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1999987GDNode9090new9019090pO;
PROCEDURE (VAR this: GD1999987GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD1999987GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90199999929090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90200109090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD1999987GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD1999987GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90199999929090cGDGameGlobals(this.f90gameGlobals)), l90index3) THEN
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90200109090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD19987GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD1999987GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD1999987GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90199999929090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput) THEN
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90200109090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
</xsl:text>
</xsl:template>

<xsl:template name="fragment48">
<xsl:text>            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD1999987GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD1999987GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90199999929090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray) THEN
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90200109090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD1999987GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD1999987GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90199999929090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90200109090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD20049GDNode extends GDNode*)
(*jouter GD20049GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD200499GDNode* = POINTER TO GD200499GDNodeDesc;
  GD200499GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD200499GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING90200499*: Object;
  END;
VAR
  GD200499GDNode9090sinit: BOOLEAN;
PROCEDURE GD200499GDNode9090clinit*();
BEGIN
    IF GD200499GDNode9090sinit THEN RETURN END;
    GD200499GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD200499GDNode9090clinit;
PROCEDURE GD200499GDNode9090initFields*(this: GD200499GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING90200499 := jr90str("Event - nodeId=N85585 - 20049 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD200499GDNode9090initFields;
PROCEDURE GD200499GDNode9090init9019090pO*(this: GD200499GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD200499GDNode := l90jouter;
            GDNode9090init9019090hI(this, 20049);
            IF jr90exc # NIL THEN RETURN END;
            GD200499GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD200499GDNode9090init9019090pO;
PROCEDURE GD200499GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD200499GDNode;
BEGIN
    GD200499GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD200499GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD200499GDNode9090new9019090pO;
PROCEDURE (VAR this: GD200499GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD200499GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90200549090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90processCreate9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90200729090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902009949090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processEnd9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90200729090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD200499GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD200499GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90200549090cGDGameGlobals(this.f90gameGlobals)), l90index3) THEN
                jm90processCreate9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90200729090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902009949090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processEnd9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90200729090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD20049GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD200499GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD200499GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90200549090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput) THEN
                jm90processCreate9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90200729090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902009949090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processEnd9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90200729090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD200499GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD200499GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90200549090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray) THEN
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90200729090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902009949090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processEnd9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90200729090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD200499GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD200499GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90200549090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902009949090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90200729090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD20258GDNode extends GDNode*)
(*jouter GD20258GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD20258GDNode* = POINTER TO GD20258GDNodeDesc;
  GD20258GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD20258GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
</xsl:text>
</xsl:template>

<xsl:template name="fragment49">
<xsl:text>    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING9020258*: Object;
  END;
VAR
  GD20258GDNode9090sinit: BOOLEAN;
PROCEDURE GD20258GDNode9090clinit*();
BEGIN
    IF GD20258GDNode9090sinit THEN RETURN END;
    GD20258GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD20258GDNode9090clinit;
PROCEDURE GD20258GDNode9090initFields*(this: GD20258GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING9020258 := jr90str("Event - nodeId=N85794 - 20258 position=22 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD20258GDNode9090initFields;
PROCEDURE GD20258GDNode9090init9019090pO*(this: GD20258GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD20258GDNode := l90jouter;
            GDNode9090init9019090hI(this, 20258);
            IF jr90exc # NIL THEN RETURN END;
            GD20258GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD20258GDNode9090init9019090pO;
PROCEDURE GD20258GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD20258GDNode;
BEGIN
    GD20258GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD20258GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD20258GDNode9090new9019090pO;
PROCEDURE (VAR this: GD20258GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD20258GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90202639090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90202829090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902029969090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90203109090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90203289090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD20258GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD20258GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90202639090cGDGameGlobals(this.f90gameGlobals)), l90index3) THEN
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90202829090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902029969090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90203109090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90203289090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD20258GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD20258GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD20258GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90202639090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput) THEN
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90202829090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902029969090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90203109090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90203289090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD20258GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD20258GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90202639090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray) THEN
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90202829090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902029969090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90203109090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90203289090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD20258GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD20258GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90202639090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90202829090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902029969090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90203109090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90203289090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD20455GDNode extends GDNode*)
(*jouter GD20455GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD20455GDNode* = POINTER TO GD20455GDNodeDesc;
  GD20455GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD20455GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING9020455*: Object;
  END;
VAR
  GD20455GDNode9090sinit: BOOLEAN;
PROCEDURE GD20455GDNode9090clinit*();
BEGIN
    IF GD20455GDNode9090sinit THEN RETURN END;
</xsl:text>
</xsl:template>

<xsl:template name="fragment50">
<xsl:text>    GD20455GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD20455GDNode9090clinit;
PROCEDURE GD20455GDNode9090initFields*(this: GD20455GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING9020455 := jr90str("Event - nodeId=N85991 - 20455 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD20455GDNode9090initFields;
PROCEDURE GD20455GDNode9090init9019090pO*(this: GD20455GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD20455GDNode := l90jouter;
            GDNode9090init9019090hI(this, 20455);
            IF jr90exc # NIL THEN RETURN END;
            GD20455GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD20455GDNode9090init9019090pO;
PROCEDURE GD20455GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD20455GDNode;
BEGIN
    GD20455GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD20455GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD20455GDNode9090new9019090pO;
PROCEDURE (VAR this: GD20455GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD20455GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90204609090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90204789090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD20455GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD20455GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90204609090cGDGameGlobals(this.f90gameGlobals)), l90index3) THEN
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90204789090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD20455GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD20455GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD20455GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90204609090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput) THEN
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90204789090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD20455GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD20455GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90204609090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray) THEN
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90204789090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD20455GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD20455GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90204609090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90204789090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD20497GDNode extends GDNode*)
(*jouter GD20497GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD204997GDNode* = POINTER TO GD204997GDNodeDesc;
  GD204997GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD204997GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING90204997*: Object;
  END;
VAR
  GD204997GDNode9090sinit: BOOLEAN;
PROCEDURE GD204997GDNode9090clinit*();
BEGIN
    IF GD204997GDNode9090sinit THEN RETURN END;
    GD204997GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD204997GDNode9090clinit;
PROCEDURE GD204997GDNode9090initFields*(this: GD204997GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING90204997 := jr90str("Event - nodeId=N86033 - 20497 position=25 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD204997GDNode9090initFields;
PROCEDURE GD204997GDNode9090init9019090pO*(this: GD204997GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD204997GDNode := l90jouter;
            GDNode9090init9019090hI(this, 20497);
            IF jr90exc # NIL THEN RETURN END;
            GD204997GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD204997GDNode9090init9019090pO;
PROCEDURE GD204997GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD204997GDNode;
BEGIN
    GD204997GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD204997GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD204997GDNode9090new9019090pO;
PROCEDURE (VAR this: GD204997GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD204997GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD204997GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD204997GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD20497GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD204997GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD204997GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD204997GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD204997GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD204997GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD204997GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD20699GDNode extends GDNode*)
(*jouter GD20699GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD2069999GDNode* = POINTER TO GD2069999GDNodeDesc;
  GD2069999GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD2069999GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING902069999*: Object;
  END;
VAR
  GD2069999GDNode9090sinit: BOOLEAN;
PROCEDURE GD2069999GDNode9090clinit*();
BEGIN
    IF GD2069999GDNode9090sinit THEN RETURN END;
    GD2069999GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD2069999GDNode9090clinit;
PROCEDURE GD2069999GDNode9090initFields*(this: GD2069999GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
</xsl:text>
</xsl:template>

<xsl:template name="fragment51">
<xsl:text>    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING902069999 := jr90str("Event - nodeId=N86235 - 20699 position=28 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD2069999GDNode9090initFields;
PROCEDURE GD2069999GDNode9090init9019090pO*(this: GD2069999GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD2069999GDNode := l90jouter;
            GDNode9090init9019090hI(this, 20699);
            IF jr90exc # NIL THEN RETURN END;
            GD2069999GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD2069999GDNode9090init9019090pO;
PROCEDURE GD2069999GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD2069999GDNode;
BEGIN
    GD2069999GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD2069999GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD2069999GDNode9090new9019090pO;
PROCEDURE (VAR this: GD2069999GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD2069999GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD2069999GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD2069999GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD20699GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD2069999GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD2069999GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD2069999GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD2069999GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD2069999GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD2069999GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD20805GDNode extends GDNode*)
(*jouter GD20805GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD20805GDNode* = POINTER TO GD20805GDNodeDesc;
  GD20805GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD20805GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING9020805*: Object;
  END;
VAR
  GD20805GDNode9090sinit: BOOLEAN;
PROCEDURE GD20805GDNode9090clinit*();
BEGIN
    IF GD20805GDNode9090sinit THEN RETURN END;
    GD20805GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD20805GDNode9090clinit;
PROCEDURE GD20805GDNode9090initFields*(this: GD20805GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING9020805 := jr90str("Event - nodeId=N86341 - 20805 position=30 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD20805GDNode9090initFields;
PROCEDURE GD20805GDNode9090init9019090pO*(this: GD20805GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD20805GDNode := l90jouter;
            GDNode9090init9019090hI(this, 20805);
            IF jr90exc # NIL THEN RETURN END;
            GD20805GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD20805GDNode9090init9019090pO;
PROCEDURE GD20805GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD20805GDNode;
BEGIN
    GD20805GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD20805GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD20805GDNode9090new9019090pO;
PROCEDURE (VAR this: GD20805GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
  VAR
    l90gdGameLayerList: Object;
BEGIN
            GD20805GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90gdGameLayerList := jgetf90UFOGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
            IF jr90exc # NIL THEN RETURN FALSE END;
            GD20805GDNode9090u90processList9019090hO(this.jself, l90gdGameLayerList);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
(*jparams GD20805GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD20805GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD20805GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN GD20805GDNode9090u90process9009090h(this.jself);
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD20805GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l90gdGameLayerList: Object;
BEGIN
            GD20805GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90gdGameLayerList := jgetf90UFOGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals);
            IF jr90exc # NIL THEN RETURN FALSE END;
            GD20805GDNode9090u90processList9019090hO(this.jself, l90gdGameLayerList);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
(*jparams GD20805GDNode__m_processList_1__pO_rV BasicArrayList*)
PROCEDURE (VAR this: GD20805GDNodeDesc) m90processList9019090pO90rV*(l90gdGameLayerList: Object);
  VAR
    l90UFOGDGameLayer: Object;
    l90index: INTEGER;
    l90initialSize: INTEGER;
BEGIN
            
            l90index := 0;
            WHILE (l90index &lt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) DO
                IF jr90exc # NIL THEN RETURN END;
                l90initialSize := jm90size9009090h9090cBasicArrayList(l90gdGameLayerList);
                IF jr90exc # NIL THEN RETURN END;
                l90UFOGDGameLayer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90gdGameLayerList, l90index));
                IF jr90exc # NIL THEN RETURN END;
                jr90asetObjArray(jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals), 15, l90UFOGDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90208109090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90208289090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN END;
                IF (l90initialSize &gt; jm90size9009090h9090cBasicArrayList(l90gdGameLayerList)) THEN
                    l90index := l90index - 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
END m90processList9019090pO90rV;

(*jclass GD20828GDNode extends GDNode*)
(*jouter GD20828GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD20828GDNode* = POINTER TO GD20828GDNodeDesc;
  GD20828GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD20828GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING9020828*: Object;
  END;
VAR
  GD20828GDNode9090sinit: BOOLEAN;
PROCEDURE GD20828GDNode9090clinit*();
BEGIN
    IF GD20828GDNode9090sinit THEN RETURN END;
    GD20828GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD20828GDNode9090clinit;
PROCEDURE GD20828GDNode9090initFields*(this: GD20828GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING9020828 := jr90str("Event - nodeId=N86364 - 20828 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD20828GDNode9090initFields;
PROCEDURE GD20828GDNode9090init9019090pO*(this: GD20828GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD20828GDNode := l90jouter;
            GDNode9090init9019090hI(this, 20828);
            IF jr90exc # NIL THEN RETURN END;
            GD20828GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD20828GDNode9090init9019090pO;
PROCEDURE GD20828GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD20828GDNode;
BEGIN
    GD20828GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD20828GDNode9090init9019090pO(this, l90jouter);
</xsl:text>
</xsl:template>

<xsl:template name="fragment52">
<xsl:text>    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD20828GDNode9090new9019090pO;
PROCEDURE (VAR this: GD20828GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD20828GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90208339090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90208479090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD20828GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD20828GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90208339090cGDGameGlobals(this.f90gameGlobals)), l90index3) THEN
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90208479090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD20828GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD20828GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD20828GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90208339090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput) THEN
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90208479090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD20828GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD20828GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90208339090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray) THEN
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90208479090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD20828GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD20828GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90208339090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90208479090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD20877GDNode extends GDNode*)
(*jouter GD20877GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD20877GDNode* = POINTER TO GD20877GDNodeDesc;
  GD20877GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD20877GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING9020877*: Object;
  END;
VAR
  GD20877GDNode9090sinit: BOOLEAN;
PROCEDURE GD20877GDNode9090clinit*();
BEGIN
    IF GD20877GDNode9090sinit THEN RETURN END;
    GD20877GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD20877GDNode9090clinit;
PROCEDURE GD20877GDNode9090initFields*(this: GD20877GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING9020877 := jr90str("Event - nodeId=N86413 - 20877 position=31 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD20877GDNode9090initFields;
PROCEDURE GD20877GDNode9090init9019090pO*(this: GD20877GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD20877GDNode := l90jouter;
            GDNode9090init9019090hI(this, 20877);
            IF jr90exc # NIL THEN RETURN END;
            GD20877GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD20877GDNode9090init9019090pO;
PROCEDURE GD20877GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD20877GDNode;
BEGIN
    GD20877GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD20877GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD20877GDNode9090new9019090pO;
PROCEDURE (VAR this: GD20877GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD20877GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90208829090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902099019090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902099159090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9020992999090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902099479090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902099659090cGDGameGlobals(this.f90gameGlobals)), jgetf90tempGameLayerArray9090cGDGameGlobals(this.f90gameGlobals));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD20877GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD20877GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90208829090cGDGameGlobals(this.f90gameGlobals)), l90index3) THEN
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902099019090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902099159090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9020992999090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902099479090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902099659090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD20877GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD20877GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD20877GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
</xsl:text>
</xsl:template>

<xsl:template name="fragment53">
<xsl:text>            IF jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90208829090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput) THEN
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902099019090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902099159090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9020992999090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902099479090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902099659090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD20877GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD20877GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90208829090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray) THEN
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902099019090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902099159090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9020992999090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902099479090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902099659090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD20877GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD20877GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90208829090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902099019090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902099159090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9020992999090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902099479090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902099659090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD21095GDNode extends GDNode*)
(*jouter GD21095GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD210995GDNode* = POINTER TO GD210995GDNodeDesc;
  GD210995GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD210995GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING90210995*: Object;
  END;
VAR
  GD210995GDNode9090sinit: BOOLEAN;
PROCEDURE GD210995GDNode9090clinit*();
BEGIN
    IF GD210995GDNode9090sinit THEN RETURN END;
    GD210995GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD210995GDNode9090clinit;
PROCEDURE GD210995GDNode9090initFields*(this: GD210995GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING90210995 := jr90str("Event - nodeId=N86631 - 21095 position=35 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD210995GDNode9090initFields;
PROCEDURE GD210995GDNode9090init9019090pO*(this: GD210995GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD210995GDNode := l90jouter;
            GDNode9090init9019090hI(this, 21095);
            IF jr90exc # NIL THEN RETURN END;
            GD210995GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD210995GDNode9090init9019090pO;
PROCEDURE GD210995GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD210995GDNode;
BEGIN
    GD210995GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD210995GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD210995GDNode9090new9019090pO;
PROCEDURE (VAR this: GD210995GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD210995GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90211009090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD210995GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD210995GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90211009090cGDGameGlobals(this.f90gameGlobals)), l90index3);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD21095GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD210995GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD210995GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90211009090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD210995GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD210995GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90211009090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD210995GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD210995GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90211009090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode extends GDNode*)
(*jouter GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode GD0BuiltIn1GDNodes inner*)
</xsl:text>
</xsl:template>

<xsl:template name="fragment54">
<xsl:text>TYPE
  GD211199GDNode* = POINTER TO GD211199GDNodeDesc;
  GD211199GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD211199GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING90211199*: Object;
  END;
VAR
  GD211199GDNode9090sinit: BOOLEAN;
PROCEDURE GD211199GDNode9090clinit*();
BEGIN
    IF GD211199GDNode9090sinit THEN RETURN END;
    GD211199GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD211199GDNode9090clinit;
PROCEDURE GD211199GDNode9090initFields*(this: GD211199GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING90211199 := jr90str("Event - nodeId=N86655 - </xsl:text><xsl:value-of select="$node21119"/><xsl:text> position=36 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD211199GDNode9090initFields;
PROCEDURE GD211199GDNode9090init9019090pO*(this: GD211199GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD211199GDNode := l90jouter;
            GDNode9090init9019090hI(this, </xsl:text><xsl:value-of select="$node21119"/><xsl:text>);
            IF jr90exc # NIL THEN RETURN END;
            GD211199GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD211199GDNode9090init9019090pO;
PROCEDURE GD211199GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD211199GDNode;
BEGIN
    GD211199GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD211199GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD211199GDNode9090new9019090pO;
PROCEDURE (VAR this: GD211199GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD211199GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD211199GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD211199GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD211199GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD211199GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD211199GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD211199GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD211199GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD211199GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD21267GDNode extends GDNode*)
(*jouter GD21267GDNode GD0BuiltIn1GDNodes inner*)
TYPE
  GD21267GDNode* = POINTER TO GD21267GDNodeDesc;
  GD21267GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD21267GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING9021267*: Object;
  END;
VAR
  GD21267GDNode9090sinit: BOOLEAN;
PROCEDURE GD21267GDNode9090clinit*();
BEGIN
    IF GD21267GDNode9090sinit THEN RETURN END;
    GD21267GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD21267GDNode9090clinit;
PROCEDURE GD21267GDNode9090initFields*(this: GD21267GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING9021267 := jr90str("Event - nodeId=N86803 - 21267 position=40 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD21267GDNode9090initFields;
PROCEDURE GD21267GDNode9090init9019090pO*(this: GD21267GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD21267GDNode := l90jouter;
            GDNode9090init9019090hI(this, 21267);
            IF jr90exc # NIL THEN RETURN END;
            GD21267GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD21267GDNode9090init9019090pO;
PROCEDURE GD21267GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD21267GDNode;
BEGIN
    GD21267GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD21267GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD21267GDNode9090new9019090pO;
PROCEDURE (VAR this: GD21267GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD21267GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90212729090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902129909090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD21267GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD21267GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90212729090cGDGameGlobals(this.f90gameGlobals)), l90index3);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902129909090cGDGameGlobals(this.f90gameGlobals)), l90index3);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD21267GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD21267GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD21267GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90212729090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902129909090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD21267GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD21267GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90212729090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902129909090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD21267GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD21267GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90212729090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902129909090cGDGameGlobals(this.f90gameGlobals)));
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

</xsl:text>
</xsl:template>

<xsl:template name="fragment55">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas.node.builtin*)

(*jclass GD1BuiltIn0GDNodes extends Object*)
TYPE
  GD1BuiltIn0GDNodes* = POINTER TO GD1BuiltIn0GDNodesDesc;
  GD1BuiltIn0GDNodesDesc* = RECORD (ObjectDesc)
    f90logUtil*: Object;
    f90commonStrings*: Object;
    f90nullUtil*: Object;
    f90arrayUtil*: Object;
    f90smallIntegerSingletonFactory*: Object;
    f90gameTickDisplayInfoSingleton*: Object;
    f90gameGlobalsFactory*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90gdObjectsFactory*: Object;
    f90globals*: Object;
    f90imageResources*: Object;
    f90NODE9022250*: Object;
    f90NODE9022424*: Object;
  END;
VAR
  GD1BuiltIn0GDNodes9090sinit: BOOLEAN;
  GD1BuiltIn0GDNodes9090sv90instance*: Object;
PROCEDURE GD1BuiltIn0GDNodes9090sget90instance*(): Object; BEGIN GD1BuiltIn0GDNodes9090clinit(); RETURN GD1BuiltIn0GDNodes9090sv90instance END GD1BuiltIn0GDNodes9090sget90instance;
PROCEDURE GD1BuiltIn0GDNodes9090sset90instance*(v: Object): Object; BEGIN GD1BuiltIn0GDNodes9090clinit(); GD1BuiltIn0GDNodes9090sv90instance := v; RETURN v END GD1BuiltIn0GDNodes9090sset90instance;
PROCEDURE GD1BuiltIn0GDNodes9090clinit*();
BEGIN
    IF GD1BuiltIn0GDNodes9090sinit THEN RETURN END;
    GD1BuiltIn0GDNodes9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD1BuiltIn0GDNodes9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD1BuiltIn0GDNodes9090clinit;
PROCEDURE GD1BuiltIn0GDNodes9090initFields*(this: GD1BuiltIn0GDNodes);
BEGIN
    this.f90logUtil := LogUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90commonStrings := CommonStrings9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90arrayUtil := ArrayUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90smallIntegerSingletonFactory := SmallIntegerSingletonFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameTickDisplayInfoSingleton := GameTickDisplayInfoSingleton9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobalsFactory := GameGlobalsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdObjectsFactory := GD1GDObjectsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD1SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90imageResources := GD1SpecialAnimationImageResources9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE9022250 := GD22250GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE9022424 := GD22424GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
END GD1BuiltIn0GDNodes9090initFields;
PROCEDURE GD1BuiltIn0GDNodes9090s90getInstance9009090p*(): Object;
BEGIN
    GD1BuiltIn0GDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD1BuiltIn0GDNodes9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD1BuiltIn0GDNodes9090sget90instance(), GD1BuiltIn0GDNodes9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD1BuiltIn0GDNodes(GD1BuiltIn0GDNodes9090sget90instance());
    RETURN NIL;
END GD1BuiltIn0GDNodes9090s90getInstance9009090p;
PROCEDURE GD1BuiltIn0GDNodes9090init9009090p*(this: GD1BuiltIn0GDNodes);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GD1BuiltIn0GDNodes9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GD1BuiltIn0GDNodes9090init9009090p;
PROCEDURE GD1BuiltIn0GDNodes9090new9009090p*(): Object;
  VAR this: GD1BuiltIn0GDNodes;
BEGIN
    GD1BuiltIn0GDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD1BuiltIn0GDNodes9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1BuiltIn0GDNodes9090new9009090p;

(*jclass GD22250GDNode extends GDNode*)
(*jouter GD22250GDNode GD1BuiltIn0GDNodes inner*)
TYPE
  GD22250GDNode* = POINTER TO GD22250GDNodeDesc;
  GD22250GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD22250GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING9022250*: Object;
  END;
VAR
  GD22250GDNode9090sinit: BOOLEAN;
PROCEDURE GD22250GDNode9090clinit*();
BEGIN
    IF GD22250GDNode9090sinit THEN RETURN END;
    GD22250GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD22250GDNode9090clinit;
PROCEDURE GD22250GDNode9090initFields*(this: GD22250GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD1SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING9022250 := jr90str("Event - nodeId=N87786 - 22250 position=1 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD22250GDNode9090initFields;
PROCEDURE GD22250GDNode9090init9019090pO*(this: GD22250GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD22250GDNode := l90jouter;
            GDNode9090init9019090hI(this, 22250);
            IF jr90exc # NIL THEN RETURN END;
            GD22250GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD22250GDNode9090init9019090pO;
PROCEDURE GD22250GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD22250GDNode;
BEGIN
    GD22250GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD22250GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD22250GDNode9090new9019090pO;
PROCEDURE (VAR this: GD22250GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD22250GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90222559090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90222669090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90222849090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90223029090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90223209090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90process9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90223389090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD22250GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD22250GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90222559090cGDGameGlobals(this.f90gameGlobals)), l90index3) THEN
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90222669090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90222849090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90223029090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90223209090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processIndex9019090hI9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90223389090cGDGameGlobals(this.f90gameGlobals)), l90index3);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD22250GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD22250GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD22250GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90222559090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput) THEN
</xsl:text>
</xsl:template>

<xsl:template name="fragment56">
<xsl:text>                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90222669090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90222849090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90223029090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90223209090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90223389090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD22250GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD22250GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90222559090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray) THEN
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90222669090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90222849090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90223029090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90223209090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90223389090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD22250GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD22250GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90222559090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90222669090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90222849090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90223029090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90223209090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90223389090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

(*jclass GD22424GDNode extends GDNode*)
(*jouter GD22424GDNode GD1BuiltIn0GDNodes inner*)
TYPE
  GD22424GDNode* = POINTER TO GD22424GDNodeDesc;
  GD22424GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD22424GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING9022424*: Object;
  END;
VAR
  GD22424GDNode9090sinit: BOOLEAN;
PROCEDURE GD22424GDNode9090clinit*();
BEGIN
    IF GD22424GDNode9090sinit THEN RETURN END;
    GD22424GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD22424GDNode9090clinit;
PROCEDURE GD22424GDNode9090initFields*(this: GD22424GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD1SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING9022424 := jr90str("Event - nodeId=N87960 - 22424 position=4 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD22424GDNode9090initFields;
PROCEDURE GD22424GDNode9090init9019090pO*(this: GD22424GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD22424GDNode := l90jouter;
            GDNode9090init9019090hI(this, 22424);
            IF jr90exc # NIL THEN RETURN END;
            GD22424GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD22424GDNode9090init9019090pO;
PROCEDURE GD22424GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD22424GDNode;
BEGIN
    GD22424GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD22424GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD22424GDNode9090new9019090pO;
PROCEDURE (VAR this: GD22424GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD22424GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD22424GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD22424GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD22424GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD22424GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD22424GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902242999090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput) THEN
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90224409090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD22424GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD22424GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902242999090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray) THEN
                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90224409090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD22424GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD22424GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902242999090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90224409090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

</xsl:text>
</xsl:template>

<xsl:template name="fragment57">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas.node.builtin*)

(*jclass GD1BuiltIn1GDNodes extends Object*)
TYPE
  GD1BuiltIn1GDNodes* = POINTER TO GD1BuiltIn1GDNodesDesc;
  GD1BuiltIn1GDNodesDesc* = RECORD (ObjectDesc)
    f90logUtil*: Object;
    f90commonStrings*: Object;
    f90nullUtil*: Object;
    f90arrayUtil*: Object;
    f90smallIntegerSingletonFactory*: Object;
    f90gameTickDisplayInfoSingleton*: Object;
    f90gameGlobalsFactory*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90gdObjectsFactory*: Object;
    f90globals*: Object;
    f90imageResources*: Object;
    f90NODE9022357*: Object;
    f90NODE9022387*: Object;
  END;
VAR
  GD1BuiltIn1GDNodes9090sinit: BOOLEAN;
  GD1BuiltIn1GDNodes9090sv90instance*: Object;
PROCEDURE GD1BuiltIn1GDNodes9090sget90instance*(): Object; BEGIN GD1BuiltIn1GDNodes9090clinit(); RETURN GD1BuiltIn1GDNodes9090sv90instance END GD1BuiltIn1GDNodes9090sget90instance;
PROCEDURE GD1BuiltIn1GDNodes9090sset90instance*(v: Object): Object; BEGIN GD1BuiltIn1GDNodes9090clinit(); GD1BuiltIn1GDNodes9090sv90instance := v; RETURN v END GD1BuiltIn1GDNodes9090sset90instance;
PROCEDURE GD1BuiltIn1GDNodes9090clinit*();
BEGIN
    IF GD1BuiltIn1GDNodes9090sinit THEN RETURN END;
    GD1BuiltIn1GDNodes9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD1BuiltIn1GDNodes9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD1BuiltIn1GDNodes9090clinit;
PROCEDURE GD1BuiltIn1GDNodes9090initFields*(this: GD1BuiltIn1GDNodes);
BEGIN
    this.f90logUtil := LogUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90commonStrings := CommonStrings9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90arrayUtil := ArrayUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90smallIntegerSingletonFactory := SmallIntegerSingletonFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameTickDisplayInfoSingleton := GameTickDisplayInfoSingleton9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobalsFactory := GameGlobalsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdObjectsFactory := GD1GDObjectsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD1SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90imageResources := GD1SpecialAnimationImageResources9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE9022357 := GD22357GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
    this.f90NODE9022387 := GD22387GDNode9090new9019090hO(this);
    IF jr90exc # NIL THEN RETURN END;
END GD1BuiltIn1GDNodes9090initFields;
PROCEDURE GD1BuiltIn1GDNodes9090s90getInstance9009090p*(): Object;
BEGIN
    GD1BuiltIn1GDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD1BuiltIn1GDNodes9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD1BuiltIn1GDNodes9090sget90instance(), GD1BuiltIn1GDNodes9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD1BuiltIn1GDNodes(GD1BuiltIn1GDNodes9090sget90instance());
    RETURN NIL;
END GD1BuiltIn1GDNodes9090s90getInstance9009090p;
PROCEDURE GD1BuiltIn1GDNodes9090init9009090p*(this: GD1BuiltIn1GDNodes);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GD1BuiltIn1GDNodes9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GD1BuiltIn1GDNodes9090init9009090p;
PROCEDURE GD1BuiltIn1GDNodes9090new9009090p*(): Object;
  VAR this: GD1BuiltIn1GDNodes;
BEGIN
    GD1BuiltIn1GDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD1BuiltIn1GDNodes9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1BuiltIn1GDNodes9090new9009090p;

(*jclass GD22357GDNode extends GDNode*)
(*jouter GD22357GDNode GD1BuiltIn1GDNodes inner*)
TYPE
  GD22357GDNode* = POINTER TO GD22357GDNodeDesc;
  GD22357GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD22357GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
  END;
VAR
  GD22357GDNode9090sinit: BOOLEAN;
PROCEDURE GD22357GDNode9090clinit*();
BEGIN
    IF GD22357GDNode9090sinit THEN RETURN END;
    GD22357GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD22357GDNode9090clinit;
PROCEDURE GD22357GDNode9090initFields*(this: GD22357GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD1SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD22357GDNode9090initFields;
PROCEDURE GD22357GDNode9090init9019090pO*(this: GD22357GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD22357GDNode := l90jouter;
            GDNode9090init9019090hI(this, 22357);
            IF jr90exc # NIL THEN RETURN END;
            GD22357GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD22357GDNode9090init9019090pO;
PROCEDURE GD22357GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD22357GDNode;
BEGIN
    GD22357GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD22357GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD22357GDNode9090new9019090pO;

(*jclass GD22387GDNode extends GDNode*)
(*jouter GD22387GDNode GD1BuiltIn1GDNodes inner*)
TYPE
  GD22387GDNode* = POINTER TO GD22387GDNodeDesc;
  GD22387GDNodeDesc* = RECORD (GDNodeDesc)
    f90jouter90GD22387GDNode*: Object;
    f90nullUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90globals*: Object;
    f90EVENT90AS90STRING9022387*: Object;
  END;
VAR
  GD22387GDNode9090sinit: BOOLEAN;
PROCEDURE GD22387GDNode9090clinit*();
BEGIN
    IF GD22387GDNode9090sinit THEN RETURN END;
    GD22387GDNode9090sinit := TRUE;
    GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GD22387GDNode9090clinit;
PROCEDURE GD22387GDNode9090initFields*(this: GD22387GDNode);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90globals := GD1SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING9022387 := jr90str("Event - nodeId=N87923 - 22387 position=3 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD22387GDNode9090initFields;
PROCEDURE GD22387GDNode9090init9019090pO*(this: GD22387GDNode; l90jouter: Object);
BEGIN
    this.f90jouter90GD22387GDNode := l90jouter;
            GDNode9090init9019090hI(this, 22387);
            IF jr90exc # NIL THEN RETURN END;
            GD22387GDNode9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GD22387GDNode9090init9019090pO;
PROCEDURE GD22387GDNode9090new9019090pO*(l90jouter: Object): Object;
  VAR this: GD22387GDNode;
BEGIN
    GD22387GDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD22387GDNode9090init9019090pO(this, l90jouter);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD22387GDNode9090new9019090pO;
PROCEDURE (VAR this: GD22387GDNodeDesc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
            GD22387GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;
PROCEDURE (VAR this: GD22387GDNodeDesc) m90processIndex9019090pI90rZ*(l90index3: INTEGER): BOOLEAN;
BEGIN
            GD22387GDNode9090super90processStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processIndex9019090pI90rZ;
(*jparams GD22387GDNode__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (VAR this: GD22387GDNodeDesc) m90processMotion9029090pOO90rZ*(l90motionGestureEvent: Object; l90lastMotionGestureInput: Object): BOOLEAN;
BEGIN
            GD22387GDNode9090super90processMotionStats9019090hO(this.jself, l90motionGestureEvent);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902239929090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput) THEN
                jm90processMotion9029090hOO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90224069090cGDGameGlobals(this.f90gameGlobals)), l90motionGestureEvent, l90lastMotionGestureInput);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processMotion9029090pOO90rZ;
PROCEDURE (VAR this: GD22387GDNodeDesc) m90processGD9019090pAO90rZ*(l90gameLayerArray: JObjArray): BOOLEAN;
BEGIN
            GD22387GDNode9090super90processGDStats9019090hAO(this.jself, l90gameLayerArray);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902239929090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray) THEN
</xsl:text>
</xsl:template>

<xsl:template name="fragment58">
<xsl:text>                jm90processGD9019090hAO9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90224069090cGDGameGlobals(this.f90gameGlobals)), l90gameLayerArray);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
    RETURN FALSE;
END m90processGD9019090pAO90rZ;
PROCEDURE (VAR this: GD22387GDNodeDesc) m90processReleased9009090p90rZ*(): BOOLEAN;
BEGIN
            GD22387GDNode9090super90processReleasedStats9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902239929090cGDGameGlobals(this.f90gameGlobals))) THEN
                jm90processReleased9009090h9090cGDNode(jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90224069090cGDGameGlobals(this.f90gameGlobals)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN FALSE;
    RETURN FALSE;
END m90processReleased9009090p90rZ;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
