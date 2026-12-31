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
<xsl:variable name="node17416" select="number(substring(generate-id($events[5]),2)) - 65536"/>
<xsl:variable name="node17461" select="number(substring(generate-id($events[6]),2)) - 65536"/>
<xsl:variable name="node17506" select="number(substring(generate-id($events[7]),2)) - 65536"/>
<xsl:variable name="node17551" select="number(substring(generate-id($events[8]),2)) - 65536"/>
<xsl:variable name="node17626" select="number(substring(generate-id($events[10]),2)) - 65536"/>
<xsl:variable name="node19536" select="number(substring(generate-id($conditions[27]),2)) - 65536"/>
<xsl:variable name="node21119" select="number(substring(generate-id($actions[124]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment6"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutOtherEventGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0SpecialAnimationOtherEventGDNodes extends SpecialAnimation*)
TYPE
  GD0SpecialAnimationOtherEventGDNodes* = POINTER TO GD0SpecialAnimationOtherEventGDNodesDesc;
  GD0SpecialAnimationOtherEventGDNodesDesc* = RECORD (SpecialAnimationDesc)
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
    f90gdObjectsFactory*: Object;
    f90imageResources*: Object;
    f90resources*: Object;
  END;
VAR
  GD0SpecialAnimationOtherEventGDNodes9090sinit: BOOLEAN;
  GD0SpecialAnimationOtherEventGDNodes9090sv90instance*: Object;
PROCEDURE GD0SpecialAnimationOtherEventGDNodes9090sget90instance*(): Object; BEGIN GD0SpecialAnimationOtherEventGDNodes9090clinit(); RETURN GD0SpecialAnimationOtherEventGDNodes9090sv90instance END GD0SpecialAnimationOtherEventGDNodes9090sget90instance;
PROCEDURE GD0SpecialAnimationOtherEventGDNodes9090sset90instance*(v: Object): Object; BEGIN GD0SpecialAnimationOtherEventGDNodes9090clinit(); GD0SpecialAnimationOtherEventGDNodes9090sv90instance := v; RETURN v END GD0SpecialAnimationOtherEventGDNodes9090sset90instance;
PROCEDURE GD0SpecialAnimationOtherEventGDNodes9090clinit*();
BEGIN
    IF GD0SpecialAnimationOtherEventGDNodes9090sinit THEN RETURN END;
    GD0SpecialAnimationOtherEventGDNodes9090sinit := TRUE;
    SpecialAnimation9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD0SpecialAnimationOtherEventGDNodes9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationOtherEventGDNodes9090clinit;
PROCEDURE GD0SpecialAnimationOtherEventGDNodes9090initFields*(this: GD0SpecialAnimationOtherEventGDNodes);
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
    this.f90gdObjectsFactory := GD0GDObjectsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90imageResources := GD0SpecialAnimationImageResources9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90resources := GD0SpecialAnimationGDResources9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationOtherEventGDNodes9090initFields;
PROCEDURE GD0SpecialAnimationOtherEventGDNodes9090s90getInstance9009090p*(): Object;
BEGIN
    GD0SpecialAnimationOtherEventGDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD0SpecialAnimationOtherEventGDNodes9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD0SpecialAnimationOtherEventGDNodes9090sget90instance(), GD0SpecialAnimationOtherEventGDNodes9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD0SpecialAnimationOtherEventGDNodes(GD0SpecialAnimationOtherEventGDNodes9090sget90instance());
    RETURN NIL;
END GD0SpecialAnimationOtherEventGDNodes9090s90getInstance9009090p;
PROCEDURE GD0SpecialAnimationOtherEventGDNodes9090init9009090p*(this: GD0SpecialAnimationOtherEventGDNodes);
  VAR
    l90scale: REAL;
    l90scaleLayout: INTEGER;
    l90scaleTouchButtons: REAL;
    l90e: Object;
    jres90N111252: Object;
    jexc90N111252: Object;
    jtbrk90N111252: BOOLEAN;
    jtcont90N111252: BOOLEAN;
  PROCEDURE jtry90N111252();
  BEGIN
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90START9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
            l90scale := jgetf90scale9090cGD0LayoutUtil(GD0LayoutUtil9090s90getInstance9009090h());
            IF jr90exc # NIL THEN RETURN END;
            l90scaleLayout := 1;
            l90scaleTouchButtons := 1.0E0;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901709919090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("</xsl:text><xsl:value-of select="$node17091"/><xsl:text>")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901709919090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901709919090cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90171149090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("</xsl:text><xsl:value-of select="$node17114"/><xsl:text>")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90171149090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90171149090cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90174169090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("</xsl:text><xsl:value-of select="$node17416"/><xsl:text>")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90174169090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90174169090cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90174619090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("</xsl:text><xsl:value-of select="$node17461"/><xsl:text>")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90174619090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90174619090cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90175069090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("</xsl:text><xsl:value-of select="$node17506"/><xsl:text>")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90175069090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90175069090cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90175519090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("</xsl:text><xsl:value-of select="$node17551"/><xsl:text>")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90175519090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90175519090cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90176269090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("</xsl:text><xsl:value-of select="$node17626"/><xsl:text>")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90176269090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90176269090cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90176889090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("17688")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90176889090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90176889090cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90177229090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("17722")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90177229090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90177229090cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes9090s90getInstance9009090h()));
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90177739090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("17773")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90177739090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90177739090cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90178319090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("17831")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90178319090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90178319090cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901785999090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("17859")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901785999090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901785999090cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901799109090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("17910")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901799109090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901799109090cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901799569090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("17956")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901799569090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901799569090cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9017997999090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("17979")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9017997999090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9017997999090cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90181279090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18127")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90181279090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90181279090cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90181889090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18188")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90181889090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90181889090cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90182419090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18241")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90182419090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90182419090cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90183019090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18301")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90183019090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90183019090cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90183759090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18375")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90183759090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90183759090cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901839979090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18397")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901839979090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901839979090cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90184569090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18456")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90184569090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90184569090cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90185519090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18551")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90185519090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90185519090cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90186109090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18610")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90186109090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90186109090cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90187019090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18701")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90187019090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90187019090cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90187119090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18711")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90187119090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90187119090cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90187709090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>                jr90throw(RuntimeException9090new9019090hT(jr90str("18770")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90187709090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90187709090cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901889909090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18890")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901889909090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901889909090cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901899659090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18965")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901899659090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901899659090cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901899709090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18970")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901899709090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901899709090cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019902999090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19029")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019902999090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019902999090cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901990729090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19072")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901990729090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901990729090cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901991669090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19166")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901991669090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901991669090cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901992369090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19236")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901992369090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901992369090cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019929969090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19296")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019929969090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019929969090cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901993569090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19356")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901993569090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901993569090cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901994169090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19416")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901994169090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901994169090cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901994769090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19476")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901994769090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901994769090cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901995369090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("</xsl:text><xsl:value-of select="$node19536"/><xsl:text>")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901995369090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901995369090cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019955999090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19559")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019955999090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019955999090cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996529090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19652")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996529090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996529090cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996769090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19676")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996769090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996769090cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019971999090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19719")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019971999090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019971999090cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901997439090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19743")));
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901997439090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901997439090cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901997869090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19786")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901997869090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901997869090cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901998109090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19810")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901998109090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901998109090cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901998839090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19883")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901998839090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901998839090cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019999069090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19906")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019999069090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019999069090cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019999259090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19925")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019999259090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019999259090cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019999689090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19968")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019999689090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019999689090cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019999879090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19987")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019999879090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019999879090cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90200309090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20030")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90200309090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90200309090cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902004999090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20049")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902004999090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902004999090cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90201219090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20121")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90201219090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90201219090cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90201449090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20144")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90201449090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90201449090cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90202589090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20258")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90202589090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90202589090cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90203549090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20354")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90203549090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90203549090cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90204329090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20432")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90204329090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90204329090cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90204559090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20455")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90204559090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90204559090cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902049979090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20497")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902049979090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902049979090cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90205209090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20520")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90205209090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90205209090cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes9090s90getInstance9009090h()));
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90205439090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20543")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90205439090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90205439090cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90206039090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20603")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90206039090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90206039090cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9020699999090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20699")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9020699999090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9020699999090cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90207229090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20722")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90207229090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90207229090cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90207449090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20744")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90207449090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90207449090cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90208059090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20805")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90208059090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90208059090cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90208289090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20828")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90208289090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90208289090cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90208779090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20877")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90208779090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90208779090cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9020999919090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20991")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9020999919090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9020999919090cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90210149090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("21014")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90210149090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90210149090cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90210729090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("21072")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90210729090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90210729090cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902109959090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("21095")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902109959090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902109959090cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902111999090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("</xsl:text><xsl:value-of select="$node21119"/><xsl:text>")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902111999090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902111999090cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90211729090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("21172")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90211729090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90211729090cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90212419090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("21241")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90212419090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90212419090cGD0BuiltIn0GDNodes(GD0BuiltIn0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90212679090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("21267")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90212679090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90212679090cGD0BuiltIn1GDNodes(GD0BuiltIn1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90END9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N111252;
BEGIN
        SpecialAnimation9090init9019090hO(this, AnimationBehavior9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        GD0SpecialAnimationOtherEventGDNodes9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        jtbrk90N111252 := FALSE; jtcont90N111252 := FALSE; jres90N111252 := NIL;
        jtry90N111252(); jres90N111252 := jr90takeExc();
        IF jres90N111252 # NIL THEN
            jexc90N111252 := jr90excObj(jres90N111252);
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N111252) THEN
                l90e := jexc90N111252;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N111252);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END GD0SpecialAnimationOtherEventGDNodes9090init9009090p;
PROCEDURE GD0SpecialAnimationOtherEventGDNodes9090new9009090p*(): Object;
  VAR this: GD0SpecialAnimationOtherEventGDNodes;
BEGIN
    GD0SpecialAnimationOtherEventGDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD0SpecialAnimationOtherEventGDNodes9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationOtherEventGDNodes9090new9009090p;

</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD1SpecialAnimationOtherEventGDNodes extends SpecialAnimation*)
TYPE
  GD1SpecialAnimationOtherEventGDNodes* = POINTER TO GD1SpecialAnimationOtherEventGDNodesDesc;
  GD1SpecialAnimationOtherEventGDNodesDesc* = RECORD (SpecialAnimationDesc)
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
    f90gdObjectsFactory*: Object;
    f90imageResources*: Object;
    f90resources*: Object;
  END;
VAR
  GD1SpecialAnimationOtherEventGDNodes9090sinit: BOOLEAN;
  GD1SpecialAnimationOtherEventGDNodes9090sv90instance*: Object;
PROCEDURE GD1SpecialAnimationOtherEventGDNodes9090sget90instance*(): Object; BEGIN GD1SpecialAnimationOtherEventGDNodes9090clinit(); RETURN GD1SpecialAnimationOtherEventGDNodes9090sv90instance END GD1SpecialAnimationOtherEventGDNodes9090sget90instance;
PROCEDURE GD1SpecialAnimationOtherEventGDNodes9090sset90instance*(v: Object): Object; BEGIN GD1SpecialAnimationOtherEventGDNodes9090clinit(); GD1SpecialAnimationOtherEventGDNodes9090sv90instance := v; RETURN v END GD1SpecialAnimationOtherEventGDNodes9090sset90instance;
PROCEDURE GD1SpecialAnimationOtherEventGDNodes9090clinit*();
BEGIN
    IF GD1SpecialAnimationOtherEventGDNodes9090sinit THEN RETURN END;
    GD1SpecialAnimationOtherEventGDNodes9090sinit := TRUE;
    SpecialAnimation9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD1SpecialAnimationOtherEventGDNodes9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD1SpecialAnimationOtherEventGDNodes9090clinit;
PROCEDURE GD1SpecialAnimationOtherEventGDNodes9090initFields*(this: GD1SpecialAnimationOtherEventGDNodes);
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
    this.f90gdObjectsFactory := GD1GDObjectsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90imageResources := GD1SpecialAnimationImageResources9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90resources := GD1SpecialAnimationGDResources9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD1SpecialAnimationOtherEventGDNodes9090initFields;
PROCEDURE GD1SpecialAnimationOtherEventGDNodes9090s90getInstance9009090p*(): Object;
BEGIN
    GD1SpecialAnimationOtherEventGDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD1SpecialAnimationOtherEventGDNodes9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD1SpecialAnimationOtherEventGDNodes9090sget90instance(), GD1SpecialAnimationOtherEventGDNodes9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD1SpecialAnimationOtherEventGDNodes(GD1SpecialAnimationOtherEventGDNodes9090sget90instance());
    RETURN NIL;
END GD1SpecialAnimationOtherEventGDNodes9090s90getInstance9009090p;
PROCEDURE GD1SpecialAnimationOtherEventGDNodes9090init9009090p*(this: GD1SpecialAnimationOtherEventGDNodes);
  VAR
    l90scale: REAL;
    l90scaleLayout: INTEGER;
    l90scaleTouchButtons: REAL;
    l90e: Object;
    jres90N100866: Object;
    jexc90N100866: Object;
    jtbrk90N100866: BOOLEAN;
    jtcont90N100866: BOOLEAN;
  PROCEDURE jtry90N100866();
  BEGIN
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90START9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
            l90scale := jgetf90scale9090cGD1LayoutUtil(GD1LayoutUtil9090s90getInstance9009090h());
            IF jr90exc # NIL THEN RETURN END;
            l90scaleLayout := 1;
            l90scaleTouchButtons := jm90getGameScale9039090hFFF9090cGDConfig(GDConfig9090s90getInstance9009090h(), 1.0E0, 1.0E0, 1.0E0);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90222509090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("22250")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90222509090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90222509090cGD1BuiltIn0GDNodes(GD1BuiltIn0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90223879090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("22387")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90223879090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90223879090cGD1BuiltIn1GDNodes(GD1BuiltIn1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90224249090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("22424")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90224249090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90224249090cGD1BuiltIn0GDNodes(GD1BuiltIn0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90END9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N100866;
BEGIN
        SpecialAnimation9090init9019090hO(this, AnimationBehavior9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        GD1SpecialAnimationOtherEventGDNodes9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        jtbrk90N100866 := FALSE; jtcont90N100866 := FALSE; jres90N100866 := NIL;
        jtry90N100866(); jres90N100866 := jr90takeExc();
        IF jres90N100866 # NIL THEN
            jexc90N100866 := jr90excObj(jres90N100866);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N100866) THEN
                l90e := jexc90N100866;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N100866);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END GD1SpecialAnimationOtherEventGDNodes9090init9009090p;
PROCEDURE GD1SpecialAnimationOtherEventGDNodes9090new9009090p*(): Object;
  VAR this: GD1SpecialAnimationOtherEventGDNodes;
BEGIN
    GD1SpecialAnimationOtherEventGDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD1SpecialAnimationOtherEventGDNodes9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1SpecialAnimationOtherEventGDNodes9090new9009090p;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
