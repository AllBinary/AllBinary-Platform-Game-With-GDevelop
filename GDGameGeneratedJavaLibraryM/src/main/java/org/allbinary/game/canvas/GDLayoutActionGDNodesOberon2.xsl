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
<xsl:variable name="node17130" select="number(substring(generate-id($actions[1]),2)) - 65536"/>
<xsl:variable name="node17144" select="number(substring(generate-id($actions[2]),2)) - 65536"/>
<xsl:variable name="node17158" select="number(substring(generate-id($actions[3]),2)) - 65536"/>
<xsl:variable name="node17176" select="number(substring(generate-id($actions[4]),2)) - 65536"/>
<xsl:variable name="node17194" select="number(substring(generate-id($actions[5]),2)) - 65536"/>
<xsl:variable name="node17212" select="number(substring(generate-id($actions[6]),2)) - 65536"/>
<xsl:variable name="node17230" select="number(substring(generate-id($actions[7]),2)) - 65536"/>
<xsl:variable name="node17248" select="number(substring(generate-id($actions[8]),2)) - 65536"/>
<xsl:variable name="node17266" select="number(substring(generate-id($actions[9]),2)) - 65536"/>
<xsl:variable name="node17284" select="number(substring(generate-id($actions[10]),2)) - 65536"/>
<xsl:variable name="node17302" select="number(substring(generate-id($actions[11]),2)) - 65536"/>
<xsl:variable name="node17320" select="number(substring(generate-id($actions[12]),2)) - 65536"/>
<xsl:variable name="node17338" select="number(substring(generate-id($actions[13]),2)) - 65536"/>
<xsl:variable name="node17421" select="number(substring(generate-id($actions[14]),2)) - 65536"/>
<xsl:variable name="node17439" select="number(substring(generate-id($actions[15]),2)) - 65536"/>
<xsl:variable name="node17466" select="number(substring(generate-id($actions[16]),2)) - 65536"/>
<xsl:variable name="node17484" select="number(substring(generate-id($actions[17]),2)) - 65536"/>
<xsl:variable name="node17511" select="number(substring(generate-id($actions[18]),2)) - 65536"/>
<xsl:variable name="node17529" select="number(substring(generate-id($actions[19]),2)) - 65536"/>
<xsl:variable name="node17556" select="number(substring(generate-id($actions[20]),2)) - 65536"/>
<xsl:variable name="node17574" select="number(substring(generate-id($actions[21]),2)) - 65536"/>
<xsl:variable name="node17836" select="number(substring(generate-id($conditions[3]),2)) - 65536"/>
<xsl:variable name="node18005" select="number(substring(generate-id($actions[34]),2)) - 65536"/>
<xsl:variable name="node18556" select="number(substring(generate-id($events[27]),2)) - 65536"/>
<xsl:variable name="node18820" select="number(substring(generate-id($events[32]),2)) - 65536"/>
<xsl:variable name="node19766" select="number(substring(generate-id($conditions[32]),2)) - 65536"/>
<xsl:variable name="node20214" select="number(substring(generate-id($conditions[40]),2)) - 65536"/>
<xsl:variable name="node20310" select="number(substring(generate-id($events[64]),2)) - 65536"/>
<xsl:variable name="node21053" select="number(substring(generate-id($conditions[51]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment9"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutActionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0SpecialAnimationActionGDNodes extends SpecialAnimation*)
TYPE
  GD0SpecialAnimationActionGDNodes* = POINTER TO GD0SpecialAnimationActionGDNodesDesc;
  GD0SpecialAnimationActionGDNodesDesc* = RECORD (SpecialAnimationDesc)
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90abeClientInformation*: Object;
  END;
VAR
  GD0SpecialAnimationActionGDNodes9090sinit: BOOLEAN;
  GD0SpecialAnimationActionGDNodes9090sv90instance*: Object;
PROCEDURE GD0SpecialAnimationActionGDNodes9090sget90instance*(): Object; BEGIN GD0SpecialAnimationActionGDNodes9090clinit(); RETURN GD0SpecialAnimationActionGDNodes9090sv90instance END GD0SpecialAnimationActionGDNodes9090sget90instance;
PROCEDURE GD0SpecialAnimationActionGDNodes9090sset90instance*(v: Object): Object; BEGIN GD0SpecialAnimationActionGDNodes9090clinit(); GD0SpecialAnimationActionGDNodes9090sv90instance := v; RETURN v END GD0SpecialAnimationActionGDNodes9090sset90instance;
PROCEDURE GD0SpecialAnimationActionGDNodes9090clinit*();
BEGIN
    IF GD0SpecialAnimationActionGDNodes9090sinit THEN RETURN END;
    GD0SpecialAnimationActionGDNodes9090sinit := TRUE;
    SpecialAnimation9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD0SpecialAnimationActionGDNodes9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationActionGDNodes9090clinit;
PROCEDURE GD0SpecialAnimationActionGDNodes9090initFields*(this: GD0SpecialAnimationActionGDNodes);
BEGIN
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90abeClientInformation := jcast90AbeClientInformationInterface(GDGameSoftwareInfo9090sget90TEMP90HACK90CLIENT90INFORMATION());
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationActionGDNodes9090initFields;
PROCEDURE GD0SpecialAnimationActionGDNodes9090s90getInstance9009090p*(): Object;
BEGIN
    GD0SpecialAnimationActionGDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD0SpecialAnimationActionGDNodes9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD0SpecialAnimationActionGDNodes9090sget90instance(), GD0SpecialAnimationActionGDNodes9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD0SpecialAnimationActionGDNodes(GD0SpecialAnimationActionGDNodes9090sget90instance());
    RETURN NIL;
END GD0SpecialAnimationActionGDNodes9090s90getInstance9009090p;
PROCEDURE GD0SpecialAnimationActionGDNodes9090init9009090p*(this: GD0SpecialAnimationActionGDNodes);
  VAR
    l90scale: REAL;
    l90scaleLayout: INTEGER;
    l90scaleTouchButtons: REAL;
    l90globalImageResources: Object;
    l90e: Object;
    jres90N13799099: Object;
    jexc90N13799099: Object;
    jtbrk90N13799099: BOOLEAN;
    jtcont90N13799099: BOOLEAN;
  PROCEDURE jtry90N13799099();
  BEGIN
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90START9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
            l90scale := jgetf90scale9090cGD0LayoutUtil(GD0LayoutUtil9090s90getInstance9009090h());
            IF jr90exc # NIL THEN RETURN END;
            l90scaleLayout := 1;
            l90scaleTouchButtons := 1.0E0;
            l90globalImageResources := GDGlobalSpecialAnimationImageResources9090s90getInstanceOrCreate9009090h();
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90171309090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("</xsl:text><xsl:value-of select="$node17130"/><xsl:text>")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90171309090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90171309090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90171449090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("</xsl:text><xsl:value-of select="$node17144"/><xsl:text>")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90171449090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90171449090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90171589090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("</xsl:text><xsl:value-of select="$node17158"/><xsl:text>")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90171589090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90171589090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90171769090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("</xsl:text><xsl:value-of select="$node17176"/><xsl:text>")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90171769090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90171769090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901719949090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("</xsl:text><xsl:value-of select="$node17194"/><xsl:text>")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901719949090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901719949090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90172129090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("</xsl:text><xsl:value-of select="$node17212"/><xsl:text>")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90172129090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90172129090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90172309090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("</xsl:text><xsl:value-of select="$node17230"/><xsl:text>")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90172309090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90172309090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90172489090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("</xsl:text><xsl:value-of select="$node17248"/><xsl:text>")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90172489090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90172489090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90172669090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("</xsl:text><xsl:value-of select="$node17266"/><xsl:text>")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90172669090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90172669090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90172849090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("</xsl:text><xsl:value-of select="$node17284"/><xsl:text>")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90172849090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90172849090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90173029090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("</xsl:text><xsl:value-of select="$node17302"/><xsl:text>")));
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90173029090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90173029090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90173209090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("</xsl:text><xsl:value-of select="$node17320"/><xsl:text>")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90173209090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90173209090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90173389090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("</xsl:text><xsl:value-of select="$node17338"/><xsl:text>")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90173389090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90173389090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90174219090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("</xsl:text><xsl:value-of select="$node17421"/><xsl:text>")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90174219090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90174219090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901743999090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("</xsl:text><xsl:value-of select="$node17439"/><xsl:text>")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901743999090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901743999090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90174669090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("</xsl:text><xsl:value-of select="$node17466"/><xsl:text>")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90174669090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90174669090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90174849090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("</xsl:text><xsl:value-of select="$node17484"/><xsl:text>")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90174849090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90174849090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90175119090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("</xsl:text><xsl:value-of select="$node17511"/><xsl:text>")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90175119090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90175119090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901752999090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("</xsl:text><xsl:value-of select="$node17529"/><xsl:text>")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901752999090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901752999090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90175569090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("</xsl:text><xsl:value-of select="$node17556"/><xsl:text>")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90175569090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90175569090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90175749090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("</xsl:text><xsl:value-of select="$node17574"/><xsl:text>")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90175749090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90175749090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90176349090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("17634")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90176349090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90176349090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9017699999090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("17699")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9017699999090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9017699999090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90177279090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("17727")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90177279090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90177279090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90177489090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("17748")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90177489090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90177489090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90177789090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("17778")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90177789090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90177789090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90178369090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("</xsl:text><xsl:value-of select="$node17836"/><xsl:text>")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90178369090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90178369090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90178649090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("17864")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90178649090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90178649090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90178859090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("17885")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90178859090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90178859090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901799159090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("17915")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901799159090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901799159090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901799339090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("17933")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901799339090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901799339090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90180059090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("</xsl:text><xsl:value-of select="$node18005"/><xsl:text>")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90180059090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90180059090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90180279090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18027")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90180279090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90180279090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90180459090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18045")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90180459090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90180459090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90180679090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18067")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90180679090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90180679090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90180859090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18085")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90180859090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90180859090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90181079090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18107")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90181079090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90181079090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90181329090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18132")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90181329090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90181329090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90181509090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18150")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90181509090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90181509090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90181689090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18168")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90181689090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90181689090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90182649090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18264")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90182649090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90182649090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90182829090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18282")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90182829090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90182829090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90183249090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18324")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90183249090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90183249090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90183389090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18338")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90183389090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90183389090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90183509090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>                jr90throw(RuntimeException9090new9019090hT(jr90str("18350")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90183509090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90183509090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90183629090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18362")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90183629090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90183629090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90184029090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18402")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90184029090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90184029090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90184209090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18420")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90184209090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90184209090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90184389090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18438")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90184389090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90184389090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90185069090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18506")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90185069090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90185069090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90185289090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18528")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90185289090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90185289090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90185569090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("</xsl:text><xsl:value-of select="$node18556"/><xsl:text>")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90185569090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90185569090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90185749090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18574")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90185749090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90185749090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901859929090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18592")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901859929090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901859929090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90186609090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18660")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90186609090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90186609090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90186829090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18682")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90186829090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90186829090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90187169090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18716")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90187169090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90187169090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90187349090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18734")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90187349090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90187349090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90187529090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18752")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90187529090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90187529090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90188209090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("</xsl:text><xsl:value-of select="$node18820"/><xsl:text>")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90188209090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90188209090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90188429090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18842")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90188429090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90188429090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90188609090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18860")));
                IF jr90exc # NIL THEN RETURN END;
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90188609090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90188609090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901889959090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18895")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901889959090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901889959090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9018990999090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18909")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9018990999090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9018990999090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9018999939090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("18993")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9018999939090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9018999939090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901990119090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19011")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901990119090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901990119090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901990529090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19052")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901990529090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901990529090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019909959090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19095")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019909959090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019909959090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901991139090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19113")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901991139090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901991139090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019919909090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19190")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019919909090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019919909090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019925999090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19259")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019925999090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019925999090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901992779090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19277")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901992779090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901992779090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019931999090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19319")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019931999090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019931999090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901993379090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19337")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901993379090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901993379090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019937999090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19379")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019937999090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019937999090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019939979090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19397")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019939979090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019939979090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019943999090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19439")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019943999090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019943999090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901994579090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19457")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901994579090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901994579090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90199499999090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19499")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90199499999090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90199499999090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901995179090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19517")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901995179090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901995179090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901995789090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19578")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901995789090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901995789090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019959929090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19592")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019959929090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019959929090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996069090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19606")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996069090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996069090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996209090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19620")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996209090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996209090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996349090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19634")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996349090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901996349090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90199699999090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19699")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90199699999090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90199699999090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901997669090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("</xsl:text><xsl:value-of select="$node19766"/><xsl:text>")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901997669090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901997669090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901998339090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19833")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901998339090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901998339090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901998559090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19855")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901998559090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901998559090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019999489090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("19948")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019999489090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9019999489090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90200109090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20010")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90200109090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90200109090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90200729090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20072")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90200729090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90200729090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902009949090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20094")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902009949090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902009949090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90201689090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20168")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90201689090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90201689090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90201829090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20182")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90201829090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90201829090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902019969090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20196")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902019969090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902019969090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90202149090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>                jr90throw(RuntimeException9090new9019090hT(jr90str("</xsl:text><xsl:value-of select="$node20214"/><xsl:text>")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90202149090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90202149090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90202329090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20232")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90202329090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90202329090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90202829090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20282")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90202829090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90202829090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902029969090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20296")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902029969090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902029969090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90203109090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("</xsl:text><xsl:value-of select="$node20310"/><xsl:text>")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90203109090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90203109090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90203289090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20328")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90203289090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90203289090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90203789090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20378")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90203789090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90203789090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902039929090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20392")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902039929090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902039929090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90204069090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20406")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90204069090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90204069090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90204379090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20437")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90204379090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90204379090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90204789090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20478")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90204789090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90204789090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90205259090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20525")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90205259090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90205259090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90205669090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20566")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90205669090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90205669090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90205809090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20580")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90205809090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90205809090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90206279090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20627")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90206279090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90206279090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90206419090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20641")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90206419090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90206419090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90206559090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20655")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90206559090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90206559090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90206739090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20673")));
                IF jr90exc # NIL THEN RETURN END;
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90206739090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90206739090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90207679090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20767")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90207679090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90207679090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902078999090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20789")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902078999090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902078999090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90208109090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20810")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90208109090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90208109090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90208479090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20847")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90208479090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90208479090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902099019090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20901")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902099019090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902099019090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902099159090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20915")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902099159090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902099159090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9020992999090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20929")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9020992999090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9020992999090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902099479090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20947")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902099479090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902099479090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902099659090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("20965")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902099659090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902099659090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90210379090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("21037")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90210379090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90210379090cGD0Action1GDNodes(GD0Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90210539090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("</xsl:text><xsl:value-of select="$node21053"/><xsl:text>")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90210539090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90210539090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90211009090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("21100")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90211009090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90211009090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90212249090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("21224")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90212249090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90212249090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90212729090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("21272")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90212729090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90212729090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902129909090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("21290")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902129909090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE902129909090cGD0Action0GDNodes(GD0Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90END9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N13799099;
BEGIN
        SpecialAnimation9090init9019090hO(this, AnimationBehavior9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        GD0SpecialAnimationActionGDNodes9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        jtbrk90N13799099 := FALSE; jtcont90N13799099 := FALSE; jres90N13799099 := NIL;
        jtry90N13799099(); jres90N13799099 := jr90takeExc();
        IF jres90N13799099 # NIL THEN
            jexc90N13799099 := jr90excObj(jres90N13799099);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N13799099) THEN
                l90e := jexc90N13799099;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N13799099);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END GD0SpecialAnimationActionGDNodes9090init9009090p;
PROCEDURE GD0SpecialAnimationActionGDNodes9090new9009090p*(): Object;
  VAR this: GD0SpecialAnimationActionGDNodes;
BEGIN
    GD0SpecialAnimationActionGDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD0SpecialAnimationActionGDNodes9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationActionGDNodes9090new9009090p;

</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD1SpecialAnimationActionGDNodes extends SpecialAnimation*)
TYPE
  GD1SpecialAnimationActionGDNodes* = POINTER TO GD1SpecialAnimationActionGDNodesDesc;
  GD1SpecialAnimationActionGDNodesDesc* = RECORD (SpecialAnimationDesc)
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
    f90abeClientInformation*: Object;
  END;
VAR
  GD1SpecialAnimationActionGDNodes9090sinit: BOOLEAN;
  GD1SpecialAnimationActionGDNodes9090sv90instance*: Object;
PROCEDURE GD1SpecialAnimationActionGDNodes9090sget90instance*(): Object; BEGIN GD1SpecialAnimationActionGDNodes9090clinit(); RETURN GD1SpecialAnimationActionGDNodes9090sv90instance END GD1SpecialAnimationActionGDNodes9090sget90instance;
PROCEDURE GD1SpecialAnimationActionGDNodes9090sset90instance*(v: Object): Object; BEGIN GD1SpecialAnimationActionGDNodes9090clinit(); GD1SpecialAnimationActionGDNodes9090sv90instance := v; RETURN v END GD1SpecialAnimationActionGDNodes9090sset90instance;
PROCEDURE GD1SpecialAnimationActionGDNodes9090clinit*();
BEGIN
    IF GD1SpecialAnimationActionGDNodes9090sinit THEN RETURN END;
    GD1SpecialAnimationActionGDNodes9090sinit := TRUE;
    SpecialAnimation9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD1SpecialAnimationActionGDNodes9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD1SpecialAnimationActionGDNodes9090clinit;
PROCEDURE GD1SpecialAnimationActionGDNodes9090initFields*(this: GD1SpecialAnimationActionGDNodes);
BEGIN
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90abeClientInformation := jcast90AbeClientInformationInterface(GDGameSoftwareInfo9090sget90TEMP90HACK90CLIENT90INFORMATION());
    IF jr90exc # NIL THEN RETURN END;
END GD1SpecialAnimationActionGDNodes9090initFields;
PROCEDURE GD1SpecialAnimationActionGDNodes9090s90getInstance9009090p*(): Object;
BEGIN
    GD1SpecialAnimationActionGDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD1SpecialAnimationActionGDNodes9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD1SpecialAnimationActionGDNodes9090sget90instance(), GD1SpecialAnimationActionGDNodes9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD1SpecialAnimationActionGDNodes(GD1SpecialAnimationActionGDNodes9090sget90instance());
    RETURN NIL;
END GD1SpecialAnimationActionGDNodes9090s90getInstance9009090p;
PROCEDURE GD1SpecialAnimationActionGDNodes9090init9009090p*(this: GD1SpecialAnimationActionGDNodes);
  VAR
    l90scale: REAL;
    l90scaleLayout: INTEGER;
    l90scaleTouchButtons: REAL;
    l90globalImageResources: Object;
    l90e: Object;
    jres90N111742: Object;
    jexc90N111742: Object;
    jtbrk90N111742: BOOLEAN;
    jtcont90N111742: BOOLEAN;
  PROCEDURE jtry90N111742();
  BEGIN
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90START9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
            l90scale := jgetf90scale9090cGD1LayoutUtil(GD1LayoutUtil9090s90getInstance9009090h());
            IF jr90exc # NIL THEN RETURN END;
            l90scaleLayout := 1;
            l90scaleTouchButtons := jm90getGameScale9039090hFFF9090cGDConfig(GDConfig9090s90getInstance9009090h(), 1.0E0, 1.0E0, 1.0E0);
            IF jr90exc # NIL THEN RETURN END;
            l90globalImageResources := GDGlobalSpecialAnimationImageResources9090s90getInstanceOrCreate9009090h();
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90222669090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("22266")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90222669090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90222669090cGD1Action1GDNodes(GD1Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90222849090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("22284")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90222849090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90222849090cGD1Action0GDNodes(GD1Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90223029090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("22302")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90223029090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90223029090cGD1Action0GDNodes(GD1Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90223209090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("22320")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90223209090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90223209090cGD1Action0GDNodes(GD1Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90223389090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("22338")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90223389090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90223389090cGD1Action1GDNodes(GD1Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90224069090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("22406")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90224069090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90224069090cGD1Action1GDNodes(GD1Action1GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90224409090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("22440")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90224409090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE90224409090cGD1Action0GDNodes(GD1Action0GDNodes9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90END9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N111742;
BEGIN
        SpecialAnimation9090init9019090hO(this, AnimationBehavior9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        GD1SpecialAnimationActionGDNodes9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        jtbrk90N111742 := FALSE; jtcont90N111742 := FALSE; jres90N111742 := NIL;
        jtry90N111742(); jres90N111742 := jr90takeExc();
        IF jres90N111742 # NIL THEN
            jexc90N111742 := jr90excObj(jres90N111742);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N111742) THEN
                l90e := jexc90N111742;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N111742);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END GD1SpecialAnimationActionGDNodes9090init9009090p;
PROCEDURE GD1SpecialAnimationActionGDNodes9090new9009090p*(): Object;
  VAR this: GD1SpecialAnimationActionGDNodes;
BEGIN
    GD1SpecialAnimationActionGDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD1SpecialAnimationActionGDNodes9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1SpecialAnimationActionGDNodes9090new9009090p;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
